.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildRelationshipsSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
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
.method constructor <init>(Landroid/content/Context;Lg/a;Lc/v;Lcom/d4trainer/bodyguard/BodyguardConfig;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;Lcom/d4trainer/bodyguard/BodyguardManager;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 335
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$theme:Lg/a;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$host:Lc/v;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 13

    .line 338
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$theme:Lg/a;

    const-string v2, "Player Attitude"

    const-string v3, "Always Friend"

    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addInfoRow(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;Ljava/lang/String;)V

    .line 340
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$host:Lc/v;

    iget-object v6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$theme:Lg/a;

    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ATTITUDES:[Ljava/lang/String;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 341
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getPoliceAttitude()I

    move-result v10

    new-instance v12, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4$1;

    invoke-direct {v12, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;)V

    .line 340
    const-string v8, "Police Attitude"

    const/4 v11, 0x0

    move-object v5, p1

    invoke-static/range {v4 .. v12}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 352
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$host:Lc/v;

    iget-object v6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$theme:Lg/a;

    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardCatalog;->ATTITUDES:[Ljava/lang/String;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 353
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getPedAttitude()I

    move-result v10

    new-instance v12, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4$2;

    invoke-direct {v12, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;)V

    .line 352
    const-string v8, "Pedestrian Attitude"

    invoke-static/range {v4 .. v12}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 364
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$host:Lc/v;

    iget-object v6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$ctx:Landroid/content/Context;

    iget-object v7, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$theme:Lg/a;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 365
    invoke-virtual {v0}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isFriendlyFire()Z

    move-result v9

    new-instance v11, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4$3;

    invoke-direct {v11, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$4;)V

    .line 364
    const-string v8, "Friendly Fire"

    const/4 v10, 0x0

    invoke-static/range {v4 .. v11}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 375
    return-void
.end method
