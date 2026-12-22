.class public final Lcom/d4trainer/perf/PerfCarSpawnerHelper;
.super Ljava/lang/Object;
.source "PerfCarSpawnerHelper.java"


# static fields
.field private static final BATCH_ITEMS:I = 0x18


# direct methods
.method static bridge synthetic -$$Nest$smappendBatch(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[Ljava/lang/String;[III)V
    .locals 0

    invoke-static/range {p0 .. p7}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->appendBatch(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[Ljava/lang/String;[III)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 24
    return-void
.end method

.method private static appendBatch(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[Ljava/lang/String;[III)V
    .locals 16

    .line 98
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p6

    array-length v5, v3

    .line 99
    const/4 v6, 0x0

    aget v7, p5, v6

    add-int v7, v7, p7

    invoke-static {v5, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    .line 100
    aget v8, p5, v6

    .line 101
    :goto_0
    if-ge v8, v7, :cond_1

    .line 102
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 103
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 105
    aget-object v10, v3, v8

    invoke-static {v0, v1, v2, v10}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->buildVehicleBtn(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    .line 106
    add-int/lit8 v11, v8, 0x1

    .line 107
    const/4 v12, -0x1

    const/4 v13, -0x2

    if-ge v11, v5, :cond_0

    .line 108
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v6, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 109
    iput v4, v14, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 110
    invoke-virtual {v9, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    aget-object v10, v3, v11

    invoke-static {v0, v1, v2, v10}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->buildVehicleBtn(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    .line 113
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v6, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 114
    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    goto :goto_1

    .line 116
    :cond_0
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    :goto_1
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 120
    iput v4, v10, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 121
    move-object/from16 v11, p1

    invoke-virtual {v11, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    add-int/lit8 v8, v8, 0x2

    .line 124
    goto :goto_0

    .line 125
    :cond_1
    aput v8, p5, v6

    .line 126
    return-void
.end method

.method public static buildCategoryModelsLazy(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;I)V
    .locals 12

    .line 28
    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    move-object v9, v0

    .line 29
    iget v0, p3, Lg/a;->n:I

    .line 30
    const-wide/high16 v1, 0x4012000000000000L    # 4.5

    invoke-static {v0, v0, v1, v2}, La/i;->L(IID)I

    move-result v1

    .line 31
    const-string v2, "ALL CATEGORIES"

    iget v3, p3, Lg/a;->w:I

    invoke-static {p2, v2, v0, v1, v3}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    .line 32
    new-instance v1, Lcom/d4trainer/spawner/AddOnCarAction;

    const-string v2, "veh_categories"

    const/4 v10, 0x0

    invoke-direct {v1, v10, p0, v2, v10}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 33
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 34
    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {p2, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 35
    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 37
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p2, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    .line 38
    invoke-static/range {p4 .. p4}, Lcom/d4trainer/spawner/VehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v1

    .line 39
    if-eqz v1, :cond_1

    array-length v2, v1

    move v11, v2

    goto :goto_1

    :cond_1
    move v11, v10

    .line 40
    :goto_1
    if-nez v11, :cond_2

    .line 41
    return-void

    .line 44
    :cond_2
    filled-new-array {v10}, [I

    move-result-object v5

    .line 45
    const/16 v7, 0x18

    move-object v2, p2

    move-object v3, p3

    move v6, v0

    move-object v4, v1

    move-object v0, p0

    move-object v1, p1

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/perf/PerfCarSpawnerHelper;->appendBatch(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;[Ljava/lang/String;[III)V

    .line 47
    move-object v1, v5

    aget v0, v1, v10

    if-ge v0, v11, :cond_4

    if-nez v9, :cond_3

    goto :goto_2

    .line 51
    :cond_3
    const/high16 v0, 0x43480000    # 200.0f

    invoke-static {p2, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    .line 52
    new-instance v0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;

    move-object v7, p2

    move-object v8, p3

    move v10, v6

    move-object v3, v9

    move v2, v11

    move-object v6, p0

    move-object v9, v4

    move-object v4, p1

    invoke-direct/range {v0 .. v10}, Lcom/d4trainer/perf/PerfCarSpawnerHelper$1;-><init>([IILandroid/widget/ScrollView;Landroid/widget/LinearLayout;ILc/v;Landroid/content/Context;Lg/a;[Ljava/lang/String;I)V

    .line 72
    move-object v11, v0

    move-object v4, v9

    move v6, v10

    new-instance v0, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;

    move-object v6, p0

    move-object v4, p1

    invoke-direct/range {v0 .. v10}, Lcom/d4trainer/perf/PerfCarSpawnerHelper$2;-><init>([IILandroid/widget/ScrollView;Landroid/widget/LinearLayout;ILc/v;Landroid/content/Context;Lg/a;[Ljava/lang/String;I)V

    invoke-virtual {v3, v0}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    .line 93
    invoke-virtual {v3, v11}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 94
    return-void

    .line 48
    :cond_4
    :goto_2
    return-void
.end method

.method private static buildVehicleBtn(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 129
    nop

    .line 130
    nop

    .line 131
    const/16 v0, 0x3a

    invoke-virtual {p3, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    .line 132
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_0

    .line 133
    invoke-virtual {p3, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 134
    add-int/2addr v0, v2

    invoke-virtual {p3, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    move-object v0, p3

    move-object p3, v3

    goto :goto_0

    .line 132
    :cond_0
    move-object v0, p3

    .line 136
    :goto_0
    invoke-static {p1, p2, p3, v2}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    .line 137
    new-instance p2, Lcom/d4trainer/spawner/AddOnCarAction;

    invoke-direct {p2, v2, p0, v0, v1}, Lcom/d4trainer/spawner/AddOnCarAction;-><init>(ILc/v;Ljava/lang/String;I)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    return-object p1
.end method
