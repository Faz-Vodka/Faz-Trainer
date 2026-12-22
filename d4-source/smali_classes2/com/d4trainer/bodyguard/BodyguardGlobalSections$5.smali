.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildFormationSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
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
.method constructor <init>(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 391
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 22

    .line 394
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$host:Lc/v;

    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$ctx:Landroid/content/Context;

    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$theme:Lg/a;

    sget-object v6, Lcom/d4trainer/bodyguard/BodyguardCatalog;->FORMATIONS:[Ljava/lang/String;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 395
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getFormation()I

    move-result v7

    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$1;

    invoke-direct {v9, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;)V

    .line 394
    const-string v5, "Formation"

    const/4 v8, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v9}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 406
    iget-object v10, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$host:Lc/v;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$ctx:Landroid/content/Context;

    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$theme:Lg/a;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 407
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getFollowDistance()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v18

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$2;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;)V

    .line 406
    const-string v14, "Follow Distance"

    const/4 v15, 0x2

    const/16 v16, 0xf

    const/16 v17, 0x1

    const-string v19, " m"

    const/16 v20, 0x0

    move-object/from16 v11, p1

    move-object/from16 v21, v1

    invoke-static/range {v10 .. v21}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 419
    iget-object v10, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$host:Lc/v;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$ctx:Landroid/content/Context;

    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$theme:Lg/a;

    sget-object v15, Lcom/d4trainer/bodyguard/BodyguardCatalog;->FOLLOW_SPEEDS:[Ljava/lang/String;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 420
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getFollowSpeed()I

    move-result v16

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$3;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;)V

    .line 419
    const-string v14, "Follow Speed"

    const/16 v17, 0x0

    move-object/from16 v18, v1

    invoke-static/range {v10 .. v18}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 431
    iget-object v10, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$host:Lc/v;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$ctx:Landroid/content/Context;

    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$theme:Lg/a;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 432
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isAutoTeleport()Z

    move-result v15

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$4;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$4;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;)V

    .line 431
    const-string v14, "Auto-Teleport If Far"

    const/16 v16, 0x0

    move-object/from16 v17, v1

    invoke-static/range {v10 .. v17}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 443
    iget-object v10, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$host:Lc/v;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$ctx:Landroid/content/Context;

    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$theme:Lg/a;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 444
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAutoTeleportDist()F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v18

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5$5;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$5;)V

    .line 443
    const-string v14, "Auto-TP Distance"

    const/16 v15, 0x14

    const/16 v16, 0x96

    const/16 v17, 0x5

    const-string v19, " m"

    move-object/from16 v21, v1

    invoke-static/range {v10 .. v21}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 455
    return-void
.end method
