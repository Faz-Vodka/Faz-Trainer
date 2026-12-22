.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildVehiclesSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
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

    .line 471
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 19

    .line 474
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$host:Lc/v;

    iget-object v3, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$ctx:Landroid/content/Context;

    iget-object v4, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$theme:Lg/a;

    sget-object v6, Lcom/d4trainer/bodyguard/BodyguardCatalog;->VEHICLE_MODES:[Ljava/lang/String;

    iget-object v2, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 475
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getVehicleMode()I

    move-result v7

    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6$1;

    invoke-direct {v9, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;)V

    .line 474
    const-string v5, "Vehicle Behavior"

    const/4 v8, 0x0

    move-object/from16 v2, p1

    invoke-static/range {v1 .. v9}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 487
    iget-object v10, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$host:Lc/v;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$ctx:Landroid/content/Context;

    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$theme:Lg/a;

    sget-object v15, Lcom/d4trainer/bodyguard/BodyguardCatalog;->SEAT_PREFS:[Ljava/lang/String;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 488
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getSeatPref()I

    move-result v16

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6$2;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;)V

    .line 487
    const-string v14, "Seat Preference"

    const/16 v17, 0x0

    move-object/from16 v11, p1

    move-object/from16 v18, v1

    invoke-static/range {v10 .. v18}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 499
    iget-object v10, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$host:Lc/v;

    iget-object v12, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$ctx:Landroid/content/Context;

    iget-object v13, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$theme:Lg/a;

    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 500
    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isAllowDriveby()Z

    move-result v15

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6$3;

    invoke-direct {v1, v0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;)V

    .line 499
    const-string v14, "Allow Drive-By Shooting"

    const/16 v16, 0x0

    move-object/from16 v17, v1

    invoke-static/range {v10 .. v17}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 511
    iget-object v1, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$ctx:Landroid/content/Context;

    iget-object v0, v0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$6;->val$theme:Lg/a;

    const-string v2, "Own Escort SUV spawns a shared Granger SUV that follows your vehicle."

    invoke-static {v11, v1, v0, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V

    .line 513
    return-void
.end method
