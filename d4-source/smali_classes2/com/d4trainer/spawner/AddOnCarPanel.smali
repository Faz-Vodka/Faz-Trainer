.class public final Lcom/d4trainer/spawner/AddOnCarPanel;
.super Ljava/lang/Object;
.source "SourceFile"


# direct methods
.method public static addCar(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 6

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    :cond_1
    const-string v0, "Enter Title and Model Code"

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object v2, p0, Lc/v;->c:Lf/a;

    invoke-static {v2}, Lcom/d4trainer/spawner/AddOnCarPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v0, v4, v5

    const/4 v5, 0x1

    aput-object v1, v4, v5

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v2, v3}, Lcom/d4trainer/spawner/AddOnCarPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1, p2}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Added: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->show(Lc/v;)V

    :cond_3
    return-void
.end method

.method public static buildAddOns(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V
    .locals 11

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget v1, p3, Lg/a;->n:I

    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    invoke-static {v1, v1, v2, v3}, La/i;->L(IID)I

    move-result v2

    iget v3, p3, Lg/a;->w:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "MANAGE CAR LIST ("

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, ")"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {p2, v4, v1, v2, v3}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/spawner/AddOnCarAction;

    const/4 v3, 0x0

    const-string v4, "veh_manage_cars"

    invoke-direct {v2, v3, p0, v4, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    if-nez v0, :cond_0

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "No saved add-on cars. Open Manage Car List to add."

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, p3, Lg/a;->v:I

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {p2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    aget-object v8, v7, v3

    const/4 v9, 0x1

    aget-object v7, v7, v9

    invoke-static {p2, p3, v8, v9}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    new-instance v10, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v10, v9, p0, v7, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v7, v2, 0x1

    if-ge v7, v0, :cond_1

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v10, v3, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v1, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v6, v8, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    aget-object v8, v7, v3

    const/4 v10, 0x1

    aget-object v7, v7, v10

    invoke-static {p2, p3, v8, v10}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v9, v10, p0, v7, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_1
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static buildCategories(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;)V
    .locals 12

    invoke-static {}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryCount()I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    :goto_0
    if-ge v2, v0, :cond_1

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v2}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryName(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v2}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v9

    array-length v9, v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x1

    invoke-static {p2, p3, v7, v9}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "veh_cat_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v10, v3, p0, v9, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v7, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    add-int/lit8 v9, v2, 0x1

    if-ge v9, v0, :cond_0

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v3, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v1, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v6, v7, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v9}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryName(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v9}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v8

    array-length v8, v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    invoke-static {p2, p3, v7, v8}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "veh_cat_"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v9, v3, p0, v8, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v7, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v3, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_0
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x2

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method public static buildCategoryModels(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;I)V
    .locals 11

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, -0x2

    iget v1, p3, Lg/a;->n:I

    const-wide/high16 v6, 0x4012000000000000L    # 4.5

    invoke-static {v1, v1, v6, v7}, La/i;->L(IID)I

    move-result v2

    iget v6, p3, Lg/a;->w:I

    const-string v7, "ALL CATEGORIES"

    invoke-static {p2, v7, v1, v2, v6}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/spawner/AddOnCarAction;

    const-string v6, "veh_categories"

    invoke-direct {v2, v3, p0, v6, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {p2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p4}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v0

    array-length v2, v0

    const/4 v6, 0x0

    :goto_0
    if-ge v6, v2, :cond_3

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    aget-object v8, v0, v6

    const/16 v9, 0x3a

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-lez v10, :cond_0

    invoke-virtual {v8, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_0
    move-object v9, v8

    :goto_1
    const/4 v10, 0x1

    invoke-static {p2, p3, v9, v10}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    new-instance v4, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v4, v10, p0, v8, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v9, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v4, -0x1

    add-int/lit8 v8, v6, 0x1

    if-ge v8, v2, :cond_2

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v10, v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v1, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    aget-object v8, v0, v8

    const/16 v9, 0x3a

    invoke-virtual {v8, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-lez v10, :cond_1

    invoke-virtual {v8, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_1
    move-object v9, v8

    :goto_2
    const/4 v10, 0x1

    invoke-static {p2, p3, v9, v10}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    new-instance v4, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v4, v10, p0, v8, v3}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v9, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v3, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, -0x1

    goto :goto_3

    :cond_2
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x2

    goto/16 :goto_0

    :cond_3
    return-void
.end method

.method public static buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V
    .locals 11

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    const/4 v4, -0x2

    iget v5, p3, Lg/a;->n:I

    const-wide/high16 v6, 0x4012000000000000L    # 4.5

    invoke-static {v5, v5, v6, v7}, La/i;->L(IID)I

    move-result v6

    iget v7, p3, Lg/a;->w:I

    const-string v8, "BACK TO MY ADD ON CARS"

    invoke-static {p2, v8, v5, v6, v7}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/spawner/AddOnCarAction;

    const-string v10, "veh_addons"

    invoke-direct {v9, v2, p0, v10, v2}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v10, 0x41200000    # 10.0f

    invoke-static {p2, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "ADD CUSTOM CAR TO LIST"

    invoke-static {v9}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v9, p3, Lg/a;->v:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v9, 0x41380000    # 11.5f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v9, "sans-serif-medium"

    invoke-static {v9, v2}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v8, "Title (e.g. Lada Vesta)"

    invoke-static {p2, p3, v8}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v9, p0, v8}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v9, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v10, "Model code (e.g. vesta)"

    invoke-static {p2, p3, v10}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v10

    new-instance v2, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v2, p0, v10}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v10, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const-string v2, "ADD"

    invoke-static {p2, v2, v5, v6, v7}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {v6, p0, v8, v10}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v2, 0x0

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v9, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v9, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "SAVED CARS ("

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ")"

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, p3, Lg/a;->v:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v6, "sans-serif-medium"

    invoke-static {v6, v2}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v5, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v0, :cond_0

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "No saved cars yet."

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, p3, Lg/a;->v:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    const/4 v5, 0x0

    :goto_0
    if-ge v5, v0, :cond_1

    invoke-virtual {p4, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v10, v6, v2

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v10, 0x1

    aget-object v6, v6, v10

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, ")"

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p2, p3, v6, v2}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v9, v2, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v6, "X"

    const v9, -0x23d9da

    const/4 v10, -0x1

    invoke-static {p2, v6, v9, v10, v7}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v9, 0x42300000    # 44.0f

    invoke-static {p2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v9, Lcom/d4trainer/spawner/AddOnCarAction;

    const/4 v10, 0x3

    invoke-direct {v9, v10, p0, v2, v5}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v6, v9}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v8, v6, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p1, v8, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method public static deleteCar(Lc/v;I)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    if-ltz p1, :cond_1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge p1, v2, :cond_1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    const/4 v0, 0x0

    aget-object v0, v2, v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Removed: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->show(Lc/v;)V

    :cond_1
    return-void
.end method

.method public static focusInput(Lc/v;Landroid/widget/EditText;)V
    .locals 4

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lc/v;->u(Z)V

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_1

    invoke-virtual {v1, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_1
    return-void
.end method

.method public static hide(Lc/v;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_3

    iget-object v2, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    const-string v3, "input_method"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-virtual {v2, v3, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_1
    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v0}, Landroid/view/ViewGroup;->removeAllViews()V

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    invoke-virtual {p0, v1}, Lc/v;->u(Z)V

    :cond_3
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_4

    iget-boolean v2, p0, Lc/v;->v:Z

    if-nez v2, :cond_4

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x1

    const-string v2, "veh_addons"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v1

    :cond_1
    const-string v2, "veh_manage_cars"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return v1

    :cond_2
    const-string v2, "veh_categories"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v1

    :cond_3
    invoke-static {p0}, Lcom/d4trainer/spawner/VehicleCatalog;->parseCategoryIndex(Ljava/lang/String;)I

    move-result v2

    if-ltz v2, :cond_4

    return v1

    :cond_4
    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    return v1

    :cond_5
    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    return v1

    :cond_6
    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    return v1

    :cond_7
    return v0
.end method

.method public static load(Lf/a;)Ljava/util/ArrayList;
    .locals 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "addon_cars_v1"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    :cond_1
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v1, v3

    if-eqz v4, :cond_2

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_2

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_2

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const/4 v7, 0x0

    aput-object v6, v5, v7

    const/4 v7, 0x1

    aput-object v4, v5, v7

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public static makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 5

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v1, p1, Lg/a;->i:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz p3, :cond_0

    const/16 v1, 0x11

    goto :goto_0

    :cond_0
    const v1, 0x800013

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1}, Lg/a;->i()Z

    move-result v2

    if-eqz v2, :cond_1

    const v2, -0x1d1710

    goto :goto_1

    :cond_1
    const v2, -0xdcd4c5

    :goto_1
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v2, 0x4

    iget v3, p1, Lg/a;->w:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget v3, p1, Lg/a;->q:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method public static makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 5

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const v1, 0x80001

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setInputType(I)V

    const v1, 0x12000006

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setImeOptions(I)V

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    iget v1, p1, Lg/a;->i:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget v1, p1, Lg/a;->j:I

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setHintTextColor(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x42200000    # 40.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setMinimumHeight(I)V

    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1}, Lg/a;->i()Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, -0x100c08

    goto :goto_0

    :cond_0
    const v2, -0xe8e2d8

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/4 v2, 0x4

    iget v3, p1, Lg/a;->w:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget v3, p1, Lg/a;->q:I

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    return-object v0
.end method

.method public static onPeek(Lc/v;Z)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/16 v1, 0x8

    if-eqz p1, :cond_2

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_2
    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v2}, Lcom/d4trainer/spawner/AddOnCarPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lc/v;->o:Lc/o;

    if-eqz v2, :cond_3

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_4
    return-void
.end method

.method public static sanitize(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "\t"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\r"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static save(Lf/a;Ljava/util/ArrayList;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    if-lez v2, :cond_1

    const-string v3, "\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aget-object v4, v3, v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\t"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v4, 0x1

    aget-object v3, v3, v4

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "addon_cars_v1"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public static setGlobalSearchEnabled(Lc/v;Z)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-nez v0, :cond_1

    return-void

    :cond_1
    iget-object v1, v0, Lc/C;->c:Landroid/widget/EditText;

    if-eqz v1, :cond_3

    if-nez p1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->clearFocus()V

    :cond_2
    invoke-virtual {v1, p1}, Landroid/view/View;->setEnabled(Z)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    :cond_3
    if-nez p1, :cond_4

    iget-object v1, v0, Lc/C;->b:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_5

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_4
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->styleCategoryChips(Lc/C;)V

    :cond_5
    :goto_0
    return-void
.end method

.method public static show(Lc/v;)V
    .locals 10

    if-eqz p0, :cond_8

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_wpn_skip

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_wpn_skip
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_car_skip

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_car_skip
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_pos_skip

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->show(Lc/v;)V

    return-void

    :cond_pos_skip
    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_anim_skip

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_anim_skip
    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    iget-object v1, p0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_8

    iget-object v2, p0, Lc/v;->p:Lc/l;

    if-eqz v2, :cond_8

    iget-object v3, p0, Lc/v;->t:Lc/w;

    if-nez v3, :cond_0

    return-void

    :cond_0
    iget-object v4, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v4}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v3, Lc/w;->a:Lg/a;

    iget v6, v3, Lc/w;->d:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v7

    const/4 v3, 0x1

    iget-object v8, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-nez v8, :cond_1

    new-instance v8, Landroid/widget/ScrollView;

    invoke-direct {v8, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    iput-object v8, p0, Lc/v;->B:Landroid/widget/ScrollView;

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v8, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    const/16 v0, 0x8

    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    iget-boolean v1, p0, Lc/v;->v:Z

    if-eqz v1, :cond_2

    invoke-virtual {v8, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/view/View;->setVisibility(I)V

    :goto_1
    iget v0, v5, Lg/a;->h:I

    invoke-virtual {v8, v0}, Landroid/view/View;->setBackgroundColor(I)V

    invoke-virtual {v8}, Landroid/view/ViewGroup;->removeAllViews()V

    const/4 v1, 0x0

    invoke-virtual {v8, v1}, Landroid/view/View;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {v4, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    iget-object v9, p0, Lc/v;->h:Ljava/lang/String;

    const-string v7, "veh_manage_cars"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-static {p0, v0, v4, v5, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v3}, Lc/v;->u(Z)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " cars"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v1, "Add or remove custom add-on vehicles."

    goto/16 :goto_2

    :cond_3
    invoke-static {p0, v3}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    const-string v7, "veh_categories"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lc/v;->u(Z)V

    invoke-virtual {v8, v3, v3}, Landroid/view/View;->scrollTo(II)V

    invoke-static {p0, v0, v4, v5}, Lcom/d4trainer/spawner/AddOnCarPanel;->buildCategories(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;)V

    invoke-static {}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryCount()I

    move-result v6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " categories"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v1, "Select a vehicle category."

    goto/16 :goto_2

    :cond_4
    invoke-static {v9}, Lcom/d4trainer/spawner/VehicleCatalog;->parseCategoryIndex(Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_5

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lc/v;->u(Z)V

    invoke-virtual {v8, v3, v3}, Landroid/view/View;->scrollTo(II)V

    invoke-static {p0, v0, v4, v5, v7}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->buildCategoryModelsLazy(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;I)V

    invoke-static {v7}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v1

    array-length v6, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " vehicles"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v1, "Tap a vehicle to spawn using Spawn Settings."

    goto :goto_2

    :cond_5
    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Lc/v;->u(Z)V

    invoke-virtual {v8, v3, v3}, Landroid/view/View;->scrollTo(II)V

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v6

    invoke-static {p0, v0, v4, v5, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->buildAddOns(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " cars"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v1, "Tap a saved car to spawn using Spawn Settings."

    :goto_2
    invoke-virtual {v8, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lc/v;->z()V

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_7

    iget-object v3, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v3}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6

    const-string v3, ""

    :cond_6
    iput-object v3, v0, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v0}, Lc/C;->d()V

    :cond_7
    iput-object v6, v2, Lc/l;->g:Ljava/lang/String;

    iput-object v1, v2, Lc/l;->h:Ljava/lang/String;

    invoke-virtual {v2}, Lc/l;->b()V

    invoke-virtual {v2}, Landroid/view/View;->invalidate()V

    :cond_8
    return-void
.end method

.method public static spawn(Lc/v;Ljava/lang/String;)V
    .locals 9

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    invoke-static {p0, v7}, Lcom/d4trainer/plus/DualVehicleCatalog;->guardSpawnCode(Lc/v;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_guard_ok

    return-void

    :cond_guard_ok
    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v1, "veh_spawn_input"

    invoke-virtual {v0, v1}, Le/i;->e(Ljava/lang/String;)Le/d;

    move-result-object v3

    if-nez v3, :cond_2

    const-string v0, "Vehicle spawner unavailable"

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object v2, p0, Lc/v;->d:La/d;

    const/4 v4, 0x4

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual {p0}, Lc/v;->n()I

    move-result v8

    invoke-virtual/range {v2 .. v8}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    move-result-object v0

    iget-boolean v2, v0, La/c;->a:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v2, v1}, Lf/a;->l(Ljava/lang/String;)V

    :cond_3
    iget-object v0, v0, La/c;->b:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_4
    return-void
.end method
