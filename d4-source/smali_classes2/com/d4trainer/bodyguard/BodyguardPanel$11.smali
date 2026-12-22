.class Lcom/d4trainer/bodyguard/BodyguardPanel$11;
.super Ljava/lang/Object;
.source "BodyguardPanel.java"

# interfaces
.implements Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/bodyguard/BodyguardPanel;->buildModelSelectorCard(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Landroid/widget/LinearLayout;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

.field final synthetic val$theme:Lg/a;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lg/a;Lcom/d4trainer/bodyguard/BodyguardConfig;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 623
    iput-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iput-object p3, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$theme:Lg/a;

    iput-object p4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public build(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 626
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardCatalog;->getPresets()Ljava/util/List;

    move-result-object v0

    .line 627
    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 628
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    const/4 v8, -0x2

    if-ge v4, v5, :cond_2

    .line 629
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    invoke-direct {v5, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 630
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 632
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    .line 633
    iget-object v10, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v10, v9}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smcreatePresetButton(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)Landroid/widget/TextView;

    move-result-object v10

    .line 634
    iget-object v11, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v11, v11, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetButtons:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 635
    iget-object v11, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v11, v11, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetModels:Ljava/util/ArrayList;

    iget-object v9, v9, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 637
    add-int/lit8 v9, v4, 0x1

    .line 638
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v11

    if-ge v9, v11, :cond_0

    .line 639
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 640
    iput v1, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 641
    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    invoke-interface {v0, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;

    .line 644
    iget-object v10, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {v10, v9}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smcreatePresetButton(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;)Landroid/widget/TextView;

    move-result-object v10

    .line 645
    iget-object v11, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v11, v11, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetButtons:Ljava/util/ArrayList;

    invoke-virtual {v11, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 646
    iget-object v11, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v11, v11, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->presetModels:Ljava/util/ArrayList;

    iget-object v9, v9, Lcom/d4trainer/bodyguard/BodyguardCatalog$Preset;->modelName:Ljava/lang/String;

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 647
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 648
    goto :goto_1

    .line 649
    :cond_0
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 652
    :goto_1
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 653
    if-lez v4, :cond_1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 654
    :cond_1
    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 628
    add-int/lit8 v4, v4, 0x2

    goto :goto_0

    .line 657
    :cond_2
    new-instance v0, Landroid/widget/TextView;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 658
    const-string v4, "CUSTOM MODEL NAME OR HASH"

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 659
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$theme:Lg/a;

    iget v4, v4, Lg/a;->v:I

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 660
    const/high16 v4, 0x41280000    # 10.5f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 661
    sget-object v4, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_MED:Landroid/graphics/Typeface;

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 662
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 663
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    const/high16 v9, 0x41100000    # 9.0f

    invoke-static {v5, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 664
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v5, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 665
    invoke-virtual {p1, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 667
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 668
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 670
    iget-object v4, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$theme:Lg/a;

    const-string v9, "e.g. s_m_y_swat_01 or 0x8D8F1B10"

    invoke-static {v4, v5, v9}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    .line 671
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCustomModel()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_3

    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCustomModel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    .line 672
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$cfg:Lcom/d4trainer/bodyguard/BodyguardConfig;

    invoke-virtual {v5}, Lcom/d4trainer/bodyguard/BodyguardConfig;->getCustomModel()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 674
    :cond_3
    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardPanel$11$1;

    invoke-direct {v5, p0, v4}, Lcom/d4trainer/bodyguard/BodyguardPanel$11$1;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$11;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 680
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    iget-object v5, v5, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->allInputs:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 681
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 683
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$theme:Lg/a;

    iget v3, v3, Lg/a;->n:I

    .line 684
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    const-wide/high16 v9, 0x4012000000000000L    # 4.5

    invoke-static {v7, v3, v9, v10}, La/i;->L(IID)I

    move-result v6

    iget-object v9, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$theme:Lg/a;

    iget v9, v9, Lg/a;->w:I

    const-string v10, "USE"

    invoke-static {v5, v10, v3, v6, v9}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v3

    .line 685
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    const/high16 v6, 0x42700000    # 60.0f

    invoke-static {v5, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 686
    iget-object v5, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-static {v5, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 687
    new-instance v5, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;

    invoke-direct {v5, p0, v4}, Lcom/d4trainer/bodyguard/BodyguardPanel$11$2;-><init>(Lcom/d4trainer/bodyguard/BodyguardPanel$11;Landroid/widget/EditText;)V

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 706
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 707
    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 708
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 709
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 710
    iget-object v3, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    invoke-static {v3, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 711
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 713
    iget-object v0, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$ctx:Landroid/content/Context;

    iget-object v1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$theme:Lg/a;

    const-string v2, "Global model changes apply on next spawn. Tap a bodyguard in Active Squad to swap model live."

    invoke-static {p1, v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V

    .line 715
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;->lastPresetSelectionKey:Ljava/lang/String;

    .line 716
    iget-object p1, p0, Lcom/d4trainer/bodyguard/BodyguardPanel$11;->val$refs:Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->-$$Nest$smrefreshPresetSelection(Lcom/d4trainer/bodyguard/BodyguardPanel$ViewRefs;)V

    .line 717
    return-void
.end method
