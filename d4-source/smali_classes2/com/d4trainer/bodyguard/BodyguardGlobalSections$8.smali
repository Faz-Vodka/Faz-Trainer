.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildAutoRespawnSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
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

    .line 633
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 21

    .line 636
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$host:Lc/v;

    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$ctx:Landroid/content/Context;

    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$theme:Lg/a;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 637
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isAutoRespawnDead()Z

    move-result v6

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$1;

    invoke-direct {v8, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;)V

    .line 636
    const-string v5, "Auto-Respawn Dead"

    const/4 v7, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 647
    iget-object v9, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$host:Lc/v;

    iget-object v11, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$ctx:Landroid/content/Context;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$theme:Lg/a;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 648
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getRespawnDelaySec()I

    move-result v17

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$2;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;)V

    .line 647
    const-string v13, "Respawn Delay"

    const/4 v14, 0x2

    const/16 v15, 0x1e

    const/16 v16, 0x1

    const-string v18, " s"

    const/16 v19, 0x0

    move-object/from16 v10, p1

    move-object/from16 v20, v1

    invoke-static/range {v9 .. v20}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 659
    iget-object v9, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$host:Lc/v;

    iget-object v11, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$ctx:Landroid/content/Context;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$theme:Lg/a;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 660
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isAutoReplaceMissing()Z

    move-result v14

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;)V

    .line 659
    const-string v13, "Auto-Replace Missing/Stuck"

    const/4 v15, 0x0

    move-object/from16 v16, v1

    invoke-static/range {v9 .. v16}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 670
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$ctx:Landroid/content/Context;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$8;->val$theme:Lg/a;

    const-string v2, "Pauses safely during death screens, fades, and character switches."

    invoke-static {v10, v1, v0, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V

    .line 672
    return-void
.end method
