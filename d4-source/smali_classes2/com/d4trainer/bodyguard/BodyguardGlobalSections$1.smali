.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildWeaponsSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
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

    .line 75
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 13

    .line 78
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getWeapons()Ljava/util/List;

    move-result-object v1

    .line 79
    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    .line 80
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getWeaponLabels()[Ljava/lang/String;

    move-result-object v6

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getWeaponId()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->findWeaponIndex(Ljava/lang/String;)I

    move-result v7

    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;

    invoke-direct {v9, p0, v1}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;Ljava/util/List;)V

    .line 79
    const-string v5, "Weapon"

    const/4 v8, 0x0

    move-object v1, v2

    move-object v2, p1

    invoke-static/range {v1 .. v9}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 92
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 93
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isRandomWeapon()Z

    move-result v6

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$2;

    invoke-direct {v8, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;)V

    .line 92
    const-string v5, "Random Weapon Per Guard"

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 104
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 105
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAmmo()I

    move-result v9

    new-instance v12, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$3;

    invoke-direct {v12, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;)V

    .line 104
    const-string v5, "Ammo Count"

    const/4 v6, 0x0

    const/16 v7, 0x270f

    const/16 v8, 0x64

    const-string v10, ""

    const/4 v11, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v12}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    .line 117
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 118
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isInfiniteAmmo()Z

    move-result v6

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$4;

    invoke-direct {v8, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$4;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;)V

    .line 117
    const-string v5, "Infinite Ammo"

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 129
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    const-string v4, "Attachments"

    const/4 v5, 0x0

    invoke-static {v1, v3, v4, v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeRowLabel(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 130
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 131
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v4, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 132
    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v1}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getAttachMask()I

    move-result v1

    filled-new-array {v1}, [I

    move-result-object v5

    .line 135
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    new-instance v6, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;

    invoke-direct {v6, p0, v5}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$5;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;[I)V

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/bodyguard/BodyguardInspectorView;->buildAttachmentChips(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[ILjava/lang/Runnable;)V

    .line 145
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    sget-object v6, Lcom/d4trainer/bodyguard/BodyguardCatalog;->WEAPON_TINTS:[Ljava/lang/String;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 146
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getWeaponTint()I

    move-result v7

    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$6;

    invoke-direct {v9, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1$6;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;)V

    .line 145
    const-string v5, "Weapon Tint"

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v9}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 157
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$1;->val$theme:Lg/a;

    const-string v3, "Attachments & tints apply automatically only to compatible firearms."

    invoke-static {p1, v1, v0, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V

    .line 159
    return-void
.end method
