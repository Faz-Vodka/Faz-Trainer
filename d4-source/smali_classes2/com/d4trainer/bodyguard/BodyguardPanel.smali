.class public final Lcom/d4trainer/bodyguard/BodyguardPanel;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;
    }
.end annotation


# static fields
.field private static final COLOR_DANGER:I = -0x23d9da

.field public static final SUBMENU_ID:Ljava/lang/String; = "player_bodyguard"

.field private static activeRefs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

.field private static final modelExpanded:[Z

.field private static final quickCmdExpanded:[Z

.field private static selectedSlotId:I

.field private static final squadExpanded:[Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetactiveRefs()Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;
    .locals 1

    sget-object v0, Lcom/d4trainer/bodyguard/BodyguardPanel;->activeRefs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetselectedSlotId()I
    .locals 1

    sget v0, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputselectedSlotId(I)V
    .locals 0

    sput p0, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smclearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->clearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcreatePresetButton(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)Landroid/widget/TextView;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->createPresetButton(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrefreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshDynamicViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshDynamicViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrefreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 85
    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    .line 86
    const/4 v0, 0x1

    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v0, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardPanel;->quickCmdExpanded:[Z

    .line 87
    new-array v1, v0, [Z

    aput-boolean v0, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardPanel;->squadExpanded:[Z

    .line 88
    new-array v1, v0, [Z

    aput-boolean v0, v1, v2

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardPanel;->modelExpanded:[Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 91
    return-void
.end method

.method private static addThreeRowButtons(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V
    .locals 4

    .line 576
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, 0x0

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 577
    iput p4, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 578
    invoke-virtual {p0, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 579
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 580
    iput p4, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 581
    invoke-virtual {p0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 582
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 583
    return-void
.end method

.method private static buildActiveSquadCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
    .locals 8

    .line 590
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 591
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 592
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    const-string v3, "ACTIVE SQUAD (0)"

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardPanel;->squadExpanded:[Z

    invoke-static {v2, v0, v1, v3, v4}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[Z)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object v1

    .line 594
    iget-object v2, v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->titleView:Landroid/widget/TextView;

    iput-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->squadHeaderTitle:Landroid/widget/TextView;

    .line 596
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 597
    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 598
    iput-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->squadListContainer:Landroid/widget/LinearLayout;

    .line 599
    iget-object v4, v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->content:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 602
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 603
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 604
    iput-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorContainer:Landroid/widget/LinearLayout;

    .line 605
    iget-object p0, v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->content:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 608
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 609
    iget-object v0, v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 610
    return-void
.end method

.method private static buildModelSelectorCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
    .locals 6

    .line 617
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 618
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 619
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v0

    .line 621
    move-object v3, v0

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardPanel;->modelExpanded:[Z

    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardPanel$11;

    invoke-direct {v5, v1, p0, v2, v3}, Lcom/d4trainer/bodyguard/BodyguardPanel$11;-><init>(Landroid/content/Context;Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;)V

    const-string v3, "PED MODEL (GLOBAL)"

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    .line 720
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 721
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 722
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p1, p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 723
    return-void
.end method

.method private static buildQuickCommandsCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
    .locals 12

    .line 506
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 507
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 508
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    const-string v3, "QUICK COMMANDS"

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardPanel;->quickCmdExpanded:[Z

    invoke-static {v2, v0, v1, v3, v4}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[Z)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object v2

    .line 510
    iget-object v3, v2, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->content:Landroid/widget/LinearLayout;

    .line 511
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v0, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    .line 514
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 515
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 516
    const-string v7, "Follow"

    const/4 v8, 0x1

    invoke-static {p0, v7, v8, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdFollowBtn:Landroid/widget/TextView;

    .line 517
    const-string v7, "Hold Pos"

    const/4 v8, 0x2

    invoke-static {p0, v7, v8, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdHoldBtn:Landroid/widget/TextView;

    .line 518
    const-string v7, "Attack Target"

    const/4 v8, 0x3

    invoke-static {p0, v7, v8, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdAttackBtn:Landroid/widget/TextView;

    .line 519
    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdFollowBtn:Landroid/widget/TextView;

    iget-object v8, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdHoldBtn:Landroid/widget/TextView;

    iget-object v9, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdAttackBtn:Landroid/widget/TextView;

    invoke-static {v5, v7, v8, v9, v4}, Lcom/d4trainer/bodyguard/BodyguardPanel;->addThreeRowButtons(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 520
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 521
    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 522
    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 525
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 526
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 527
    const-string v7, "Cease Fire"

    const/4 v10, 0x4

    invoke-static {p0, v7, v10, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdCeaseBtn:Landroid/widget/TextView;

    .line 528
    const-string v7, "TP To Me"

    const/4 v10, 0x5

    invoke-static {p0, v7, v10, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    .line 529
    const-string v10, "Heal All"

    const/4 v11, 0x6

    invoke-static {p0, v10, v11, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v10

    .line 530
    iget-object v11, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdCeaseBtn:Landroid/widget/TextView;

    invoke-static {v5, v11, v7, v10, v4}, Lcom/d4trainer/bodyguard/BodyguardPanel;->addThreeRowButtons(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 531
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 532
    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 533
    invoke-virtual {v3, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 537
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 538
    const-string v7, "Rearm All"

    const/4 v10, 0x7

    invoke-static {p0, v7, v10, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v7

    .line 539
    const-string v10, "Revive Dead"

    const/16 v11, 0x8

    invoke-static {p0, v10, v11, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;

    move-result-object v6

    .line 540
    const-string v10, "Dismiss All"

    const v11, -0x23d9da

    invoke-static {v0, v1, v10, v11, v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v1

    .line 541
    const/high16 v10, 0x42100000    # 36.0f

    invoke-static {v0, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 542
    new-instance v10, Lcom/d4trainer/bodyguard/BodyguardPanel$9;

    invoke-direct {v10, p0}, Lcom/d4trainer/bodyguard/BodyguardPanel$9;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 552
    invoke-static {v5, v7, v6, v1, v4}, Lcom/d4trainer/bodyguard/BodyguardPanel;->addThreeRowButtons(Landroid/widget/LinearLayout;Landroid/view/View;Landroid/view/View;Landroid/view/View;I)V

    .line 553
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 555
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 556
    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 557
    iget-object v0, v2, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;->card:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 558
    return-void
.end method

.method private static buildResetCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
    .locals 6

    .line 746
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 747
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 748
    invoke-static {v0, v1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCardContainer(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 750
    invoke-virtual {v1}, Lg/a;->i()Z

    move-result v3

    if-eqz v3, :cond_0

    const v3, -0x222018

    goto :goto_0

    :cond_0
    const v3, -0xd4d0c8

    .line 751
    :goto_0
    iget v4, v1, Lg/a;->i:I

    iget v1, v1, Lg/a;->w:I

    const-string v5, "RESET GLOBAL SETTINGS TO DEFAULT"

    invoke-static {v0, v5, v3, v4, v1}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    .line 752
    const/high16 v3, 0x42200000    # 40.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 754
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardPanel$13;

    invoke-direct {v0, p0}, Lcom/d4trainer/bodyguard/BodyguardPanel$13;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 764
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v3, -0x2

    invoke-direct {p0, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 766
    return-void
.end method

.method private static buildSpawnControlCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
    .locals 16

    .line 363
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 364
    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 365
    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v3}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v3

    .line 367
    invoke-static {v1, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCardContainer(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 369
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 370
    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 371
    const/16 v7, 0x10

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 373
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 374
    const-string v9, "SPAWN QUANTITY"

    invoke-static {v9}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 375
    iget v9, v2, Lg/a;->v:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 376
    const/high16 v9, 0x41380000    # 11.5f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 377
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_MED:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 378
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v6, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 380
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 381
    iget v9, v2, Lg/a;->n:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 382
    const/high16 v9, 0x41580000    # 13.5f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 383
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 384
    iput-object v8, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->countBadge:Landroid/widget/TextView;

    .line 385
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 387
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 388
    const/high16 v12, 0x40a00000    # 5.0f

    invoke-static {v1, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 389
    invoke-virtual {v4, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 391
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 393
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 395
    const-string v7, "\u2212"

    invoke-static {v1, v2, v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 396
    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardPanel$4;

    invoke-direct {v8, v0, v3}, Lcom/d4trainer/bodyguard/BodyguardPanel$4;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 407
    const/high16 v8, 0x42080000    # 34.0f

    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    .line 408
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    new-instance v7, Landroid/widget/SeekBar;

    invoke-direct {v7, v1}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 411
    const/4 v12, 0x6

    invoke-virtual {v7, v12}, Landroid/widget/SeekBar;->setMax(I)V

    .line 412
    invoke-virtual {v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result v12

    const/4 v13, 0x1

    sub-int/2addr v12, v13

    invoke-virtual {v7, v12}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 413
    new-instance v12, Lcom/d4trainer/bodyguard/BodyguardPanel$5;

    invoke-direct {v12, v3, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel$5;-><init>(Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v7, v12}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 431
    iput-object v7, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->countSeekBar:Landroid/widget/SeekBar;

    .line 432
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v6, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 433
    const/high16 v14, 0x40c00000    # 6.0f

    invoke-static {v1, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    .line 434
    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 435
    iput v15, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 436
    invoke-virtual {v5, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 438
    const-string v7, "+"

    invoke-static {v1, v2, v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    .line 439
    new-instance v12, Lcom/d4trainer/bodyguard/BodyguardPanel$6;

    invoke-direct {v12, v0, v3}, Lcom/d4trainer/bodyguard/BodyguardPanel$6;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardConfig;)V

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 450
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 452
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 453
    const/high16 v8, 0x41100000    # 9.0f

    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 454
    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 457
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 458
    iget v7, v2, Lg/a;->n:I

    .line 459
    const-wide/high16 v11, 0x4012000000000000L    # 4.5

    invoke-static {v9, v7, v11, v12}, La/i;->L(IID)I

    move-result v11

    .line 461
    invoke-virtual {v3}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result v3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "SPAWN ("

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, ")"

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget v12, v2, Lg/a;->w:I

    invoke-static {v1, v3, v7, v11, v12}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 462
    const/high16 v7, 0x42280000    # 42.0f

    invoke-static {v1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 464
    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardPanel$7;

    invoke-direct {v11, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel$7;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 473
    iput-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->spawnButton:Landroid/widget/TextView;

    .line 474
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const v12, 0x3f933333    # 1.15f

    invoke-direct {v11, v6, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 475
    invoke-static {v1, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 476
    invoke-virtual {v5, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 478
    const v3, -0x23d9da

    iget v2, v2, Lg/a;->w:I

    const-string v11, "DISMISS ALL"

    invoke-static {v1, v11, v3, v9, v2}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    .line 479
    invoke-static {v1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 481
    new-instance v3, Lcom/d4trainer/bodyguard/BodyguardPanel$8;

    invoke-direct {v3, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel$8;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 491
    iput-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->dismissAllButton:Landroid/widget/TextView;

    .line 492
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v6, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 497
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 498
    move-object/from16 v1, p1

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 499
    return-void
.end method

.method private static buildStatusCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
    .locals 16

    .line 275
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 276
    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 278
    invoke-static {v1, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCardContainer(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 279
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 280
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 282
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 283
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 284
    iget v8, v2, Lg/a;->n:I

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 285
    const/high16 v8, 0x40000000    # 2.0f

    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 286
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 287
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x40600000    # 3.5f

    invoke-static {v1, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x42100000    # 36.0f

    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v7, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 288
    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v1, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 289
    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 294
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 295
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 296
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 298
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 299
    iget v10, v2, Lg/a;->i:I

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 300
    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 301
    sget-object v10, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 304
    iput-object v5, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->statusTitle:Landroid/widget/TextView;

    .line 305
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 307
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 308
    iget v10, v2, Lg/a;->n:I

    const-wide/high16 v13, 0x4012000000000000L    # 4.5

    const/4 v15, -0x1

    invoke-static {v15, v10, v13, v14}, La/i;->L(IID)I

    move-result v10

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 309
    const/high16 v10, 0x41180000    # 9.5f

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 310
    sget-object v10, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 311
    const/16 v10, 0x11

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 312
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    .line 313
    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    .line 314
    invoke-virtual {v5, v13, v14, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 315
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 316
    iget v14, v2, Lg/a;->n:I

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 317
    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 318
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 319
    iput-object v5, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->orderBadge:Landroid/widget/TextView;

    .line 320
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 321
    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 322
    invoke-virtual {v9, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 324
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 326
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 327
    iget v9, v2, Lg/a;->v:I

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 328
    const/high16 v9, 0x41380000    # 11.5f

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 329
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 332
    iput-object v5, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->statusSubtitle:Landroid/widget/TextView;

    .line 333
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 334
    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 335
    invoke-virtual {v6, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 337
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 339
    invoke-virtual {v2}, Lg/a;->i()Z

    move-result v4

    if-eqz v4, :cond_0

    const v4, -0x222018

    goto :goto_0

    :cond_0
    const v4, -0xd4d0c8

    .line 340
    :goto_0
    const-string v5, "SYNC"

    iget v6, v2, Lg/a;->i:I

    invoke-static {v1, v2, v5, v4, v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v2

    .line 341
    new-instance v4, Lcom/d4trainer/bodyguard/BodyguardPanel$3;

    invoke-direct {v4, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 349
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 350
    invoke-static {v1, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 351
    invoke-virtual {v3, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 354
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 355
    move-object/from16 v1, p1

    invoke-virtual {v1, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 356
    return-void
.end method

.method private static clearAllInputFocus(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 4

    .line 1124
    if-nez p0, :cond_0

    return-void

    .line 1125
    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->allInputs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1126
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->allInputs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 1127
    if-eqz v2, :cond_1

    .line 1128
    invoke-virtual {v2}, Landroid/widget/EditText;->clearFocus()V

    .line 1125
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1131
    :cond_2
    move v1, v0

    :goto_1
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorInputs:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 1132
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorInputs:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    .line 1133
    if-eqz v2, :cond_3

    .line 1134
    invoke-virtual {v2}, Landroid/widget/EditText;->clearFocus()V

    .line 1131
    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 1137
    :cond_4
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object v1, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Lcom/d4trainer/overlay/TrainerOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    .line 1138
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object v2, v2, Lc/v;->B:Landroid/widget/ScrollView;

    .line 1139
    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1140
    invoke-virtual {v2}, Landroid/widget/ScrollView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 1142
    :cond_5
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    invoke-virtual {v1, v0}, Lc/v;->u(Z)V

    .line 1143
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    .line 1144
    return-void
.end method

.method private static computeSquadSignature(Ljava/util/List;I)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/bodyguard/BodyguardEntry;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 898
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    .line 899
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 v1, 0x7c

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 900
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge p1, v1, :cond_0

    .line 901
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/bodyguard/BodyguardEntry;

    .line 902
    const/16 v2, 0x3b

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v3, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    .line 903
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->state:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    .line 904
    invoke-virtual {v4}, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->ordinal()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->health:I

    .line 905
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v4, 0x2f

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->maxHealth:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->armor:I

    .line 906
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->overrideMask:I

    .line 907
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->weaponName:Ljava/lang/String;

    .line 908
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v4, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->modelName:Ljava/lang/String;

    .line 909
    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Lcom/d4trainer/bodyguard/BodyguardEntry;->labelText:Ljava/lang/String;

    .line 910
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 900
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 912
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static createPresetButton(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)Landroid/widget/TextView;
    .locals 4

    .line 726
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    iget-object v2, p1, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->label:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v0

    .line 727
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardPanel$12;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/bodyguard/BodyguardPanel$12;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 738
    return-object v0
.end method

.method public static hide(Lc/v;)V
    .locals 4

    .line 212
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onLeave(Lc/v;)V

    .line 213
    if-nez p0, :cond_0

    .line 214
    return-void

    .line 216
    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    .line 217
    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    .line 218
    const/4 v1, 0x0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getVisibility()I

    move-result v2

    if-nez v2, :cond_4

    .line 219
    iget-object v2, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Lcom/d4trainer/overlay/TrainerOverlayService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    .line 220
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    .line 221
    if-eqz v2, :cond_1

    if-eqz v3, :cond_1

    .line 222
    invoke-virtual {v2, v3, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 224
    :cond_1
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 225
    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 226
    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    .line 227
    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_2
    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-nez v0, :cond_4

    .line 228
    :cond_3
    invoke-virtual {p0, v1}, Lc/v;->u(Z)V

    .line 231
    :cond_4
    iget-object v0, p0, Lc/v;->o:Lc/o;

    .line 232
    if-eqz v0, :cond_5

    iget-boolean p0, p0, Lc/v;->v:Z

    if-nez p0, :cond_5

    .line 233
    invoke-virtual {v0, v1}, Lc/o;->setVisibility(I)V

    .line 235
    :cond_5
    return-void
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 1

    .line 94
    const-string v0, "player_bodyguard"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static makeQuickCmdBtn(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Ljava/lang/String;IZ)Landroid/widget/TextView;
    .locals 2

    .line 561
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    invoke-static {v0, v1, p1, p3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeChipBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    .line 562
    iget-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    const/high16 v0, 0x42100000    # 36.0f

    invoke-static {p3, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 563
    new-instance p3, Lcom/d4trainer/bodyguard/BodyguardPanel$10;

    invoke-direct {p3, p0, p2}, Lcom/d4trainer/bodyguard/BodyguardPanel$10;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;I)V

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 572
    return-object p1
.end method

.method public static onGameSessionEnded(Lc/v;)V
    .locals 0

    .line 254
    const/4 p0, -0x1

    sput p0, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    .line 255
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardManager;->peekInstance()Lcom/d4trainer/bodyguard/BodyguardManager;

    move-result-object p0

    .line 256
    if-eqz p0, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->onGameSessionEnded()V

    .line 259
    :cond_0
    return-void
.end method

.method public static onLeave(Lc/v;)V
    .locals 2

    .line 203
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardManager;->peekInstance()Lcom/d4trainer/bodyguard/BodyguardManager;

    move-result-object p0

    .line 204
    const/4 v0, 0x0

    if-eqz p0, :cond_0

    .line 205
    invoke-virtual {p0, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->setListener(Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;)V

    .line 206
    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->setPanelVisible(Z)V

    .line 208
    :cond_0
    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardPanel;->activeRefs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    .line 209
    return-void
.end method

.method public static onPeek(Lc/v;Z)V
    .locals 1

    .line 238
    if-eqz p0, :cond_5

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-nez v0, :cond_0

    goto :goto_0

    .line 241
    :cond_0
    const/16 v0, 0x8

    if-eqz p1, :cond_1

    .line 242
    iget-object p0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 243
    return-void

    .line 245
    :cond_1
    iget-object p1, p0, Lc/v;->i:Ljava/lang/String;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    :cond_2
    iget-object p1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 246
    iget-object p1, p0, Lc/v;->o:Lc/o;

    if-eqz p1, :cond_3

    .line 247
    iget-object p1, p0, Lc/v;->o:Lc/o;

    invoke-virtual {p1, v0}, Lc/o;->setVisibility(I)V

    .line 249
    :cond_3
    iget-object p0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 251
    :cond_4
    return-void

    .line 239
    :cond_5
    :goto_0
    return-void
.end method

.method public static onTrainerDestroy(Lc/v;)V
    .locals 0

    .line 262
    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/bodyguard/BodyguardPanel;->activeRefs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    .line 263
    const/4 p0, -0x1

    sput p0, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    .line 264
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardManager;->peekInstance()Lcom/d4trainer/bodyguard/BodyguardManager;

    move-result-object p0

    .line 265
    if-eqz p0, :cond_0

    .line 266
    invoke-virtual {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->onTrainerShutdown()V

    .line 268
    :cond_0
    return-void
.end method

.method private static refreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 5

    .line 781
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v0

    .line 782
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSpawnCount()I

    move-result v0

    .line 783
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getMaxBodyguards()I

    move-result v1

    .line 784
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->countBadge:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    .line 785
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->countBadge:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " / "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 787
    :cond_0
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->spawnButton:Landroid/widget/TextView;

    if-eqz v1, :cond_1

    .line 788
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->spawnButton:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "SPAWN ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 790
    :cond_1
    return-void
.end method

.method private static refreshDynamicViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V
    .locals 0

    .line 773
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshCountViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 774
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 775
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 776
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshQuickCommandHighlight(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 777
    invoke-static {p0, p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    .line 778
    return-void
.end method

.method private static refreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 16

    .line 813
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetButtons:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 814
    return-void

    .line 816
    :cond_0
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v1

    .line 817
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isUseCustomModel()Z

    move-result v2

    .line 818
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getEffectiveModel()Ljava/lang/String;

    move-result-object v1

    .line 819
    if-eqz v2, :cond_1

    const-string v3, "1:"

    goto :goto_0

    :cond_1
    const-string v3, "0:"

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 820
    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastPresetSelectionKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    .line 821
    return-void

    .line 823
    :cond_2
    iput-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastPresetSelectionKey:Ljava/lang/String;

    .line 825
    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 826
    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 827
    invoke-virtual {v4}, Lg/a;->i()Z

    move-result v5

    .line 828
    if-eqz v5, :cond_3

    const v6, -0x1d1710

    goto :goto_1

    :cond_3
    const v6, -0xdcd4c5

    .line 829
    :goto_1
    iget v7, v4, Lg/a;->n:I

    if-eqz v5, :cond_4

    const/16 v5, 0x30

    goto :goto_2

    :cond_4
    const/16 v5, 0x40

    :goto_2
    invoke-static {v7, v5}, La/i;->N(II)I

    move-result v5

    .line 830
    const/4 v7, 0x4

    iget v8, v4, Lg/a;->w:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v3, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    .line 831
    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v3, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    .line 832
    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v3, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    .line 834
    const/4 v10, 0x0

    :goto_3
    iget-object v11, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetButtons:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v10, v11, :cond_b

    .line 835
    iget-object v11, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetButtons:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    .line 836
    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetModels:Ljava/util/ArrayList;

    invoke-virtual {v12, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    .line 837
    if-nez v2, :cond_5

    invoke-virtual {v12, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_5

    const/4 v12, 0x1

    goto :goto_4

    :cond_5
    const/4 v12, 0x0

    .line 838
    :goto_4
    if-eqz v12, :cond_6

    move v13, v5

    goto :goto_5

    :cond_6
    move v13, v6

    :goto_5
    int-to-float v14, v7

    .line 839
    if-eqz v12, :cond_7

    move v15, v3

    goto :goto_6

    :cond_7
    move v15, v8

    :goto_6
    if-eqz v12, :cond_8

    iget v9, v4, Lg/a;->n:I

    goto :goto_7

    :cond_8
    iget v9, v4, Lg/a;->q:I

    .line 838
    :goto_7
    invoke-static {v11, v13, v14, v15, v9}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->reuseBg(Landroid/view/View;IFII)Landroid/graphics/drawable/GradientDrawable;

    .line 840
    if-eqz v12, :cond_9

    iget v9, v4, Lg/a;->n:I

    goto :goto_8

    :cond_9
    iget v9, v4, Lg/a;->i:I

    :goto_8
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 841
    if-eqz v12, :cond_a

    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    goto :goto_9

    :cond_a
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    :goto_9
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 834
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 843
    :cond_b
    return-void
.end method

.method private static refreshQuickCommandHighlight(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 7

    .line 793
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getOrderMode()I

    move-result v0

    .line 794
    iget v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastOrderMode:I

    if-ne v0, v1, :cond_0

    .line 795
    return-void

    .line 797
    :cond_0
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastOrderMode:I

    .line 798
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdFollowBtn:Landroid/widget/TextView;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    .line 799
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdFollowBtn:Landroid/widget/TextView;

    if-nez v0, :cond_1

    move v6, v3

    goto :goto_0

    :cond_1
    move v6, v2

    :goto_0
    invoke-static {v1, v4, v5, v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 801
    :cond_2
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdHoldBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    .line 802
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdHoldBtn:Landroid/widget/TextView;

    if-ne v0, v3, :cond_3

    move v6, v3

    goto :goto_1

    :cond_3
    move v6, v2

    :goto_1
    invoke-static {v1, v4, v5, v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 804
    :cond_4
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdCeaseBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_6

    .line 805
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdCeaseBtn:Landroid/widget/TextView;

    const/4 v6, 0x2

    if-ne v0, v6, :cond_5

    move v6, v3

    goto :goto_2

    :cond_5
    move v6, v2

    :goto_2
    invoke-static {v1, v4, v5, v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 807
    :cond_6
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdAttackBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_8

    .line 808
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->qcmdAttackBtn:Landroid/widget/TextView;

    const/4 v5, 0x3

    if-ne v0, v5, :cond_7

    move v2, v3

    :cond_7
    invoke-static {v1, v4, p0, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 810
    :cond_8
    return-void
.end method

.method private static refreshSquadList(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V
    .locals 22

    .line 916
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->squadListContainer:Landroid/widget/LinearLayout;

    .line 917
    if-nez v1, :cond_0

    .line 918
    return-void

    .line 920
    :cond_0
    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    .line 921
    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    .line 922
    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-virtual {v4}, Lcom/d4trainer/bodyguard/BodyguardManager;->getEntries()Ljava/util/List;

    move-result-object v4

    .line 925
    nop

    .line 926
    const/4 v5, 0x0

    move v6, v5

    :goto_0
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_2

    .line 927
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/d4trainer/bodyguard/BodyguardEntry;

    iget v7, v7, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    sget v8, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    if-ne v7, v8, :cond_1

    .line 928
    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/d4trainer/bodyguard/BodyguardEntry;

    .line 929
    goto :goto_1

    .line 926
    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    const/4 v6, 0x0

    .line 932
    :goto_1
    const/4 v7, -0x1

    if-nez v6, :cond_3

    .line 933
    sput v7, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    .line 936
    :cond_3
    sget v8, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    invoke-static {v4, v8}, Lcom/d4trainer/bodyguard/BodyguardPanel;->computeSquadSignature(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v8

    .line 937
    if-nez p1, :cond_4

    iget-object v9, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastSquadSignature:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4

    iget v9, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->renderedInspectorSlotId:I

    sget v10, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    if-ne v9, v10, :cond_4

    .line 939
    return-void

    .line 941
    :cond_4
    iput-object v8, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastSquadSignature:Ljava/lang/String;

    .line 943
    iget-object v8, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->squadHeaderTitle:Landroid/widget/TextView;

    if-eqz v8, :cond_5

    .line 944
    iget-object v8, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->squadHeaderTitle:Landroid/widget/TextView;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "ACTIVE SQUAD ("

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, ")"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 947
    :cond_5
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 948
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    if-eqz v8, :cond_7

    .line 949
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 950
    const-string v6, "No active bodyguards. Tap Spawn above or load a Profile."

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 951
    iget v3, v3, Lg/a;->v:I

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 952
    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 953
    invoke-static {v2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    .line 954
    invoke-virtual {v4, v5, v2, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 955
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 956
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorContainer:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_6

    .line 957
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 958
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorContainer:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 959
    iput v7, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->renderedInspectorSlotId:I

    .line 961
    :cond_6
    return-void

    .line 964
    :cond_7
    invoke-static {v2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    .line 965
    invoke-virtual {v3}, Lg/a;->i()Z

    move-result v10

    .line 966
    if-eqz v10, :cond_8

    const v11, -0x1d1710

    goto :goto_2

    :cond_8
    const v11, -0xdcd4c5

    .line 967
    :goto_2
    iget v12, v3, Lg/a;->n:I

    if-eqz v10, :cond_9

    const/16 v10, 0x2a

    goto :goto_3

    :cond_9
    const/16 v10, 0x3c

    :goto_3
    invoke-static {v12, v10}, La/i;->N(II)I

    move-result v10

    .line 969
    move v12, v5

    :goto_4
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v13

    if-ge v12, v13, :cond_14

    .line 970
    invoke-interface {v4, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/d4trainer/bodyguard/BodyguardEntry;

    .line 971
    iget v14, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    sget v15, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    if-ne v14, v15, :cond_a

    const/4 v14, 0x1

    goto :goto_5

    :cond_a
    move v14, v5

    .line 973
    :goto_5
    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 974
    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 975
    const/16 v5, 0x10

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 977
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 978
    if-eqz v14, :cond_b

    move v7, v10

    goto :goto_6

    :cond_b
    move v7, v11

    :goto_6
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 979
    iget v7, v3, Lg/a;->w:I

    add-int/lit8 v7, v7, -0x2

    const/4 v9, 0x4

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    int-to-float v7, v7

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 980
    if-eqz v14, :cond_c

    const v16, 0x3fe66666    # 1.8f

    move/from16 v21, v16

    move/from16 v16, v9

    move/from16 v9, v21

    goto :goto_7

    :cond_c
    move/from16 v16, v9

    const/high16 v9, 0x3f800000    # 1.0f

    :goto_7
    invoke-static {v2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    if-eqz v14, :cond_d

    iget v7, v3, Lg/a;->n:I

    goto :goto_8

    :cond_d
    iget v7, v3, Lg/a;->q:I

    :goto_8
    invoke-virtual {v5, v9, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 981
    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 982
    const/high16 v5, 0x41100000    # 9.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    .line 983
    const/high16 v7, 0x40c00000    # 6.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    .line 984
    invoke-virtual {v15, v5, v9, v5, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 986
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 987
    const/4 v9, 0x1

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 989
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 990
    iget v7, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    move-object/from16 v17, v4

    invoke-virtual {v13}, Lcom/d4trainer/bodyguard/BodyguardEntry;->getDisplayLabel()Ljava/lang/String;

    move-result-object v4

    .line 991
    invoke-virtual {v13}, Lcom/d4trainer/bodyguard/BodyguardEntry;->hasAnyOverride()Z

    move-result v18

    if-eqz v18, :cond_e

    const-string v18, "  [OVR]"

    goto :goto_9

    :cond_e
    const-string v18, ""

    :goto_9
    move/from16 v19, v10

    move-object/from16 v10, v18

    move/from16 v18, v11

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    move/from16 v20, v12

    const-string v12, "#"

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, "  "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 992
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 993
    if-eqz v14, :cond_f

    iget v4, v3, Lg/a;->n:I

    goto :goto_a

    :cond_f
    iget v4, v3, Lg/a;->i:I

    :goto_a
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 994
    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 995
    if-eqz v14, :cond_10

    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    goto :goto_b

    :cond_10
    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    :goto_b
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 998
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v10, -0x1

    invoke-direct {v4, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1000
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1001
    iget-object v9, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->weaponName:Ljava/lang/String;

    invoke-static {v9}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findWeaponLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1002
    iget v10, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->health:I

    iget v11, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->maxHealth:I

    iget v12, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->armor:I

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "HP "

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, "/"

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " \u2022 Arm "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v10, " \u2022 "

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1004
    iget v7, v3, Lg/a;->v:I

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1005
    const/high16 v7, 0x41280000    # 10.5f

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1008
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1010
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    invoke-direct {v4, v10, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1015
    iget-object v4, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->state:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->ALIVE:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    const v7, -0x23d9da

    if-ne v4, v5, :cond_11

    .line 1016
    iget v4, v3, Lg/a;->o:I

    .line 1017
    const-string v5, "ALIVE"

    goto :goto_c

    .line 1018
    :cond_11
    iget-object v4, v13, Lcom/d4trainer/bodyguard/BodyguardEntry;->state:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardEntry$State;->DEAD:Lcom/d4trainer/bodyguard/BodyguardEntry$State;

    if-ne v4, v5, :cond_12

    .line 1019
    nop

    .line 1020
    const-string v5, "DEAD"

    move v4, v7

    goto :goto_c

    .line 1022
    :cond_12
    iget v4, v3, Lg/a;->p:I

    .line 1023
    const-string v5, "MISSING"

    .line 1025
    :goto_c
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1026
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1027
    const-wide/high16 v10, 0x4012000000000000L    # 4.5

    const/4 v5, -0x1

    invoke-static {v5, v4, v10, v11}, La/i;->L(IID)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1028
    const/high16 v5, 0x41180000    # 9.5f

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1029
    sget-object v5, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1030
    const/16 v5, 0x11

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 1031
    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    .line 1032
    const/high16 v10, 0x40000000    # 2.0f

    invoke-static {v2, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    .line 1033
    invoke-virtual {v9, v5, v10, v5, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1034
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1035
    invoke-virtual {v5, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1036
    const/high16 v4, 0x40a00000    # 5.0f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v5, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1037
    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1038
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v5, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1039
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1040
    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1041
    invoke-virtual {v15, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1044
    iget v5, v3, Lg/a;->w:I

    add-int/lit8 v5, v5, -0x4

    move/from16 v9, v16

    invoke-static {v9, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const-string v9, "\u2715"

    const/4 v10, -0x1

    invoke-static {v2, v9, v7, v10, v5}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    .line 1045
    const/high16 v7, 0x42000000    # 32.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1046
    const/high16 v7, 0x41f00000    # 30.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 1047
    const/high16 v7, 0x40e00000    # 7.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    .line 1048
    const/4 v10, 0x0

    invoke-virtual {v5, v7, v10, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1049
    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardPanel$14;

    invoke-direct {v7, v0, v13}, Lcom/d4trainer/bodyguard/BodyguardPanel$14;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardEntry;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1061
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1064
    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardPanel$15;

    invoke-direct {v5, v0, v13}, Lcom/d4trainer/bodyguard/BodyguardPanel$15;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardEntry;)V

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1074
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1075
    if-lez v20, :cond_13

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1076
    :cond_13
    invoke-virtual {v1, v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    add-int/lit8 v12, v20, 0x1

    move v9, v4

    move v5, v10

    move-object/from16 v4, v17

    move/from16 v11, v18

    move/from16 v10, v19

    goto/16 :goto_4

    .line 1080
    :cond_14
    if-nez p1, :cond_15

    iget v1, v0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->renderedInspectorSlotId:I

    sget v2, Lcom/d4trainer/bodyguard/BodyguardPanel;->selectedSlotId:I

    if-eq v1, v2, :cond_16

    .line 1081
    :cond_15
    invoke-static {v0, v6}, Lcom/d4trainer/bodyguard/BodyguardPanel;->renderInspector(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardEntry;)V

    .line 1083
    :cond_16
    return-void
.end method

.method private static refreshStatusViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V
    .locals 12

    .line 846
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    .line 847
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getConfig()Lcom/d4trainer/bodyguard/BodyguardConfig;

    move-result-object v1

    .line 848
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getAliveCount()I

    move-result v2

    .line 849
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getDeadCount()I

    move-result v3

    .line 850
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getMissingCount()I

    move-result v4

    .line 851
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getPendingCount()I

    move-result v5

    .line 852
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getMaxBodyguards()I

    move-result v6

    .line 853
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getOrderMode()I

    move-result v7

    .line 854
    if-ltz v7, :cond_0

    sget-object v8, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ORDER_MODES:[Ljava/lang/String;

    array-length v8, v8

    if-ge v7, v8, :cond_0

    .line 855
    sget-object v8, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ORDER_MODES:[Ljava/lang/String;

    aget-object v7, v8, v7

    goto :goto_0

    :cond_0
    const-string v7, "FOLLOW"

    .line 857
    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 858
    const-string v9, "Active: "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " / "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 859
    if-lez v5, :cond_1

    .line 860
    const-string v9, " (+"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v9, ")"

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 862
    :cond_1
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->statusTitle:Landroid/widget/TextView;

    if-eqz v5, :cond_2

    .line 863
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->statusTitle:Landroid/widget/TextView;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 865
    :cond_2
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->orderBadge:Landroid/widget/TextView;

    if-eqz v5, :cond_3

    .line 866
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->orderBadge:Landroid/widget/TextView;

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 869
    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    .line 870
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getLastNativeError()Ljava/lang/String;

    move-result-object v8

    .line 871
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isGameConnected()Z

    move-result v9

    const-string v11, " \u2022 "

    if-nez v9, :cond_4

    .line 872
    const-string v3, "Standby \u2022 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getEffectiveDisplayLabel()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 873
    :cond_4
    if-eqz v8, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    .line 874
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    .line 876
    :cond_5
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getEffectiveDisplayLabel()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 877
    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    .line 878
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isRandomWeapon()Z

    move-result v9

    if-eqz v9, :cond_6

    const-string v1, "Random Wpn"

    goto :goto_1

    :cond_6
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getWeaponId()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findWeaponLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_1
    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 879
    if-lez v3, :cond_7

    const-string v1, " \u2022 Dead: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 880
    :cond_7
    if-lez v4, :cond_8

    const-string v1, " \u2022 Missing: "

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 882
    :cond_8
    :goto_2
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->statusSubtitle:Landroid/widget/TextView;

    if-eqz v1, :cond_9

    .line 883
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->statusSubtitle:Landroid/widget/TextView;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 886
    :cond_9
    iget-object p0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object p0, p0, Lc/v;->p:Lc/l;

    .line 887
    if-eqz p0, :cond_b

    .line 888
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lc/l;->g:Ljava/lang/String;

    .line 889
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->isGameConnected()Z

    move-result v0

    if-eqz v0, :cond_a

    .line 890
    const-string v0, "Tap any active bodyguard to inspect or override settings."

    goto :goto_3

    .line 891
    :cond_a
    const-string v0, "Launch Story mode to spawn bodyguards."

    :goto_3
    iput-object v0, p0, Lc/l;->h:Ljava/lang/String;

    .line 892
    invoke-virtual {p0}, Lc/l;->b()V

    .line 893
    invoke-virtual {p0}, Lc/l;->invalidate()V

    .line 895
    :cond_b
    return-void
.end method

.method private static renderInspector(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardEntry;)V
    .locals 8

    .line 1086
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorContainer:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 1087
    :cond_0
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorInputs:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 1088
    if-eqz p1, :cond_1

    iget v0, p1, Lcom/d4trainer/bodyguard/BodyguardEntry;->id:I

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    :goto_0
    iput v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->renderedInspectorSlotId:I

    .line 1089
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->menuHost:Lc/v;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->theme:Lg/a;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->inspectorContainer:Landroid/widget/LinearLayout;

    new-instance v7, Lcom/d4trainer/bodyguard/BodyguardPanel$16;

    invoke-direct {v7, p0}, Lcom/d4trainer/bodyguard/BodyguardPanel$16;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    move-object v6, p1

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->render(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardEntry;Lcom/d4trainer/bodyguard/BodyguardInspectorView$HostActions;)V

    .line 1121
    return-void
.end method

.method public static show(Lc/v;)V
    .locals 10

    .line 98
    if-eqz p0, :cond_5

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 101
    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v2

    .line 102
    iget-object v0, p0, Lc/v;->t:Lc/w;

    .line 103
    iget-object v3, v0, Lc/w;->a:Lg/a;

    .line 104
    iget v1, v0, Lc/w;->d:I

    .line 105
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v4

    const/4 v0, 0x1

    .line 107
    iget-object v5, p0, Lc/v;->B:Landroid/widget/ScrollView;

    .line 108
    if-nez v5, :cond_1

    .line 109
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 110
    invoke-virtual {v5, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 111
    iput-object v5, p0, Lc/v;->B:Landroid/widget/ScrollView;

    .line 112
    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 113
    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    iget-object v1, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v4, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v7, v5

    goto :goto_0

    .line 116
    :cond_1
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v7, v5

    .line 119
    :goto_0
    iget-object v1, p0, Lc/v;->o:Lc/o;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Lc/o;->setVisibility(I)V

    .line 120
    iget-boolean v1, p0, Lc/v;->v:Z

    const/4 v8, 0x0

    if-eqz v1, :cond_2

    goto :goto_1

    :cond_2
    move v4, v8

    :goto_1
    invoke-virtual {v7, v4}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 121
    iget v1, v3, Lg/a;->h:I

    invoke-virtual {v7, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    .line 122
    invoke-virtual {v7}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 123
    const/4 v1, 0x0

    invoke-virtual {v7, v1}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 125
    invoke-static {p0, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    .line 126
    invoke-virtual {p0, v8}, Lc/v;->u(Z)V

    .line 128
    invoke-static {p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->getInstance(Lc/v;)Lcom/d4trainer/bodyguard/BodyguardManager;

    move-result-object v4

    .line 129
    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-direct {v9, p0, v2, v3, v4}, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;-><init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;)V

    .line 130
    sput-object v9, Lcom/d4trainer/bodyguard/BodyguardPanel;->activeRefs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    .line 132
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 133
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 134
    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 135
    invoke-virtual {v5, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 138
    invoke-static {v9, v5}, Lcom/d4trainer/bodyguard/BodyguardPanel;->buildStatusCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V

    .line 140
    invoke-static {v9, v5}, Lcom/d4trainer/bodyguard/BodyguardPanel;->buildSpawnControlCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V

    .line 142
    invoke-static {v9, v5}, Lcom/d4trainer/bodyguard/BodyguardPanel;->buildQuickCommandsCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V

    .line 144
    invoke-static {v9, v5}, Lcom/d4trainer/bodyguard/BodyguardPanel;->buildActiveSquadCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V

    .line 146
    invoke-static {v9, v5}, Lcom/d4trainer/bodyguard/BodyguardPanel;->buildModelSelectorCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V

    .line 148
    new-instance v6, Lcom/d4trainer/bodyguard/BodyguardPanel$1;

    invoke-direct {v6, v9}, Lcom/d4trainer/bodyguard/BodyguardPanel$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildAll(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V

    .line 177
    invoke-static {v9, v5}, Lcom/d4trainer/bodyguard/BodyguardPanel;->buildResetCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V

    .line 179
    invoke-virtual {v7, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 180
    invoke-virtual {v7, v8, v8}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 182
    invoke-virtual {v1}, Lc/v;->z()V

    .line 183
    iget-object p0, v1, Lc/v;->n:Lc/C;

    .line 184
    if-eqz p0, :cond_4

    .line 185
    iget-object v2, v1, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 186
    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    const-string v1, ""

    :goto_2
    iput-object v1, p0, Lc/C;->l:Ljava/lang/String;

    .line 187
    invoke-virtual {p0}, Lc/C;->d()V

    .line 190
    :cond_4
    new-instance p0, Lcom/d4trainer/bodyguard/BodyguardPanel$2;

    invoke-direct {p0, v9}, Lcom/d4trainer/bodyguard/BodyguardPanel$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    invoke-virtual {v4, p0}, Lcom/d4trainer/bodyguard/BodyguardManager;->setListener(Lcom/d4trainer/bodyguard/BodyguardManager$StatusListener;)V

    .line 198
    invoke-static {v9, v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->refreshDynamicViews(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Z)V

    .line 199
    invoke-virtual {v4, v0}, Lcom/d4trainer/bodyguard/BodyguardManager;->setPanelVisible(Z)V

    .line 200
    return-void

    .line 99
    :cond_5
    :goto_3
    return-void
.end method
