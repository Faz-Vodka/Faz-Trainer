.class Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;
.super Ljava/lang/Object;
.source "BodyguardGlobalSections.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardGlobalSections;->buildAppearanceSection(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/bodyguard/BodyguardManager;Landroid/widget/LinearLayout;Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;)V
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

    .line 529
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    iput-object p5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    iput-object p6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$manager:Lcom/d4trainer/bodyguard/BodyguardManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 532
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 533
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isBlipEnabled()Z

    move-result v6

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$1;

    invoke-direct {v8, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;)V

    .line 532
    const-string v5, "Map Blip"

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 544
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    sget-object v6, Lcom/d4trainer/bodyguard/BodyguardCatalog;->BLIP_COLORS:[Ljava/lang/String;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 545
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getBlipColor()I

    move-result v7

    new-instance v9, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;

    invoke-direct {v9, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;)V

    .line 544
    const-string v5, "Blip Color"

    const/4 v8, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v9}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;

    .line 556
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iget-object v2, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 557
    invoke-virtual {v2}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isLabelEnabled()Z

    move-result v6

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$3;

    invoke-direct {v8, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$3;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;)V

    .line 556
    const-string v5, "Overhead Name Label"

    const/4 v7, 0x0

    move-object v2, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 568
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 569
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 570
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    const-string v6, "Custom overhead label..."

    invoke-static {v4, v5, v6}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    .line 571
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getLabelText()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 572
    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$4;

    invoke-direct {v5, p0, v4}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$4;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 578
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cb:Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;

    invoke-interface {v5, v4}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$HostCallbacks;->registerInput(Landroid/widget/EditText;)V

    .line 579
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v5, v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 581
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iget-object v6, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iget v6, v6, Lg/a;->n:I

    iget-object v8, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iget v8, v8, Lg/a;->n:I

    .line 582
    const/4 v9, -0x1

    const-wide/high16 v10, 0x4012000000000000L    # 4.5

    invoke-static {v9, v8, v10, v11}, La/i;->L(IID)I

    move-result v8

    .line 581
    const-string v10, "SET"

    invoke-static {v3, v5, v10, v6, v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;

    move-result-object v3

    .line 583
    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;

    invoke-direct {v5, p0, v4}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$5;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;Landroid/widget/EditText;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 596
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 597
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v5, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 598
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 600
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    invoke-static {v4, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 601
    invoke-virtual {p1, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 603
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$host:Lc/v;

    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    .line 604
    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->isRandomOutfit()Z

    move-result v6

    new-instance v8, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$6;

    invoke-direct {v8, p0}, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7$6;-><init>(Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;)V

    .line 603
    const-string v5, "Random Outfit Variation"

    const/4 v7, 0x0

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;

    .line 615
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$ctx:Landroid/content/Context;

    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardGlobalSections$7;->val$theme:Lg/a;

    const-string v3, "Random outfit only alters models with multiple asset variations."

    invoke-static {p1, v1, v0, v3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V

    .line 617
    return-void
.end method
