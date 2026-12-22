.class public final Lc/L;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public final a:Lg/a;

.field public final b:I

.field public final c:Z

.field public final d:I

.field public final e:D

.field public final f:Landroid/view/View;

.field public final g:Landroid/widget/TextView;

.field public final h:Landroid/widget/TextView;

.field public final i:Landroid/widget/EditText;

.field public final j:[Landroid/widget/SeekBar;

.field public final k:[Landroid/widget/TextView;

.field public l:I

.field public m:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lg/a;Ljava/lang/String;IZIDLc/u;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    move-object/from16 v0, p2

    move/from16 v2, p4

    move/from16 v7, p5

    move-object/from16 v5, p9

    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x4

    new-array v3, v8, [Landroid/widget/SeekBar;

    iput-object v3, v1, Lc/L;->j:[Landroid/widget/SeekBar;

    new-array v3, v8, [Landroid/widget/TextView;

    iput-object v3, v1, Lc/L;->k:[Landroid/widget/TextView;

    iput-object v0, v1, Lc/L;->a:Lg/a;

    iput v2, v1, Lc/L;->b:I

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    const/high16 v3, -0x1000000

    or-int/2addr v2, v3

    :goto_0
    iput v2, v1, Lc/L;->l:I

    iput-boolean v7, v1, Lc/L;->c:Z

    move/from16 v2, p6

    iput v2, v1, Lc/L;->d:I

    move-wide/from16 v3, p7

    iput-wide v3, v1, Lc/L;->e:D

    const/4 v9, 0x1

    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41900000    # 18.0f

    invoke-static {v6, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v1, v10, v10, v10, v10}, Landroid/view/View;->setPadding(IIII)V

    const/16 v10, 0xc

    iget v11, v0, Lg/a;->w:I

    invoke-static {v10, v11}, Ljava/lang/Math;->max(II)I

    move-result v10

    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v11}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget v12, v0, Lg/a;->h:I

    const/16 v13, 0xf8

    invoke-static {v12, v13}, La/i;->N(II)I

    move-result v12

    invoke-virtual {v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v12, v10

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    iget v14, v0, Lg/a;->q:I

    invoke-virtual {v11, v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v1, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const-string v11, "sans-serif"

    invoke-static {v11, v9}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v11

    const-string v13, "sans-serif-medium"

    const/4 v14, 0x0

    invoke-static {v13, v14}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v13

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "Color Studio \u00b7 "

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v12, p3

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v15, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v8, v0, Lg/a;->i:I

    invoke-virtual {v15, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v8, 0x41880000    # 17.0f

    invoke-virtual {v15, v8}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v15}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v6, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    const/high16 v15, 0x41200000    # 10.0f

    invoke-static {v6, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v8, v14, v12, v14, v9}, Landroid/view/View;->setPadding(IIII)V

    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v6}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v9, v1, Lc/L;->f:Landroid/view/View;

    const/high16 v12, 0x42400000    # 48.0f

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v14}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v9, Landroid/widget/EditText;

    invoke-direct {v9, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v9, v1, Lc/L;->i:Landroid/widget/EditText;

    const/4 v14, 0x1

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    const v14, 0x80001

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setInputType(I)V

    const v14, 0x12000006

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setImeOptions(I)V

    iget v14, v0, Lg/a;->i:I

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setTextColor(I)V

    iget v14, v0, Lg/a;->j:I

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setHintTextColor(I)V

    if-eqz v7, :cond_1

    const-string v14, "#AARRGGBB"

    goto :goto_1

    :cond_1
    const-string v14, "#RRGGBB"

    :goto_1
    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setHint(Ljava/lang/CharSequence;)V

    const/high16 v14, 0x41800000    # 16.0f

    invoke-virtual {v9, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v9, v14}, Landroid/view/View;->setMinimumHeight(I)V

    new-instance v14, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v14}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0}, Lg/a;->i()Z

    move-result v15

    if-eqz v15, :cond_2

    const v15, -0xe0a07

    goto :goto_2

    :cond_2
    const v15, -0xe5ded0

    :goto_2
    invoke-virtual {v14, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    add-int/lit8 v15, v10, -0x2

    const/16 v12, 0xa

    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v12

    int-to-float v12, v12

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v14, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v12, 0x3fc00000    # 1.5f

    invoke-static {v6, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iget v0, v0, Lg/a;->n:I

    invoke-virtual {v14, v12, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v9, v14}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41400000    # 12.0f

    invoke-static {v6, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v9, v12, v12, v12, v12}, Landroid/view/View;->setPadding(IIII)V

    new-instance v0, Lc/y;

    const/4 v12, 0x1

    invoke-direct {v0, v5, v12}, Lc/y;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    new-instance v0, Lc/k;

    const/4 v12, 0x4

    invoke-direct {v0, v5, v12}, Lc/k;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v9, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Lc/J;

    invoke-direct {v0, v1, v7, v5}, Lc/J;-><init>(Lc/L;ZLc/u;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v0, v15, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v6, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iput v12, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v8, v9, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v6, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-static {v6, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v8, v15, v0, v15, v9}, Landroid/view/View;->setPadding(IIII)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lc/L;->g:Landroid/widget/TextView;

    const/high16 v9, 0x41600000    # 14.0f

    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v12, v15, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v0, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "Auto-Fix"

    const v12, -0x2688fa

    const/4 v13, -0x1

    invoke-static {v6, v0, v12, v13, v10}, Lc/L;->a(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v1, Lc/L;->h:Landroid/widget/TextView;

    const/16 v0, 0x8

    invoke-virtual {v12, v0}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Lc/H;

    invoke-direct/range {v0 .. v5}, Lc/H;-><init>(Lc/L;IDLc/u;)V

    invoke-virtual {v12, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v8, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const-string v0, "R"

    const-string v2, "G"

    const-string v3, "B"

    const-string v4, "A"

    filled-new-array {v0, v2, v3, v4}, [Ljava/lang/String;

    move-result-object v0

    if-eqz v7, :cond_3

    const/4 v8, 0x4

    goto :goto_3

    :cond_3
    const/4 v8, 0x3

    :goto_3
    const/4 v2, 0x0

    :goto_4
    if-ge v2, v8, :cond_4

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v4, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x42400000    # 48.0f

    invoke-static {v6, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v4, v15}, Landroid/view/View;->setMinimumHeight(I)V

    new-instance v15, Landroid/widget/TextView;

    invoke-direct {v15, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v12, v0, v2

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v12, v1, Lc/L;->a:Lg/a;

    iget v12, v12, Lg/a;->i:I

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v15, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v15, v12}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-static {v6, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    const/4 v13, -0x2

    invoke-direct {v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v15, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Landroid/widget/SeekBar;

    invoke-direct {v12, v6}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v13, 0xff

    invoke-virtual {v12, v13}, Landroid/widget/ProgressBar;->setMax(I)V

    new-instance v13, Lc/K;

    invoke-direct {v13, v1, v7, v2, v5}, Lc/K;-><init>(Lc/L;ZILc/u;)V

    invoke-virtual {v12, v13}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    iget-object v13, v1, Lc/L;->j:[Landroid/widget/SeekBar;

    aput-object v12, v13, v2

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v13, v15, v3, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v12, v13}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v12, v1, Lc/L;->a:Lg/a;

    iget v12, v12, Lg/a;->v:I

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    const v12, 0x800005

    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v12, v1, Lc/L;->k:[Landroid/widget/TextView;

    aput-object v3, v12, v2

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42200000    # 40.0f

    invoke-static {v6, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    const/4 v15, -0x2

    invoke-direct {v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v12}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v13, -0x1

    goto/16 :goto_4

    :cond_4
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v12, 0x800005

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v6, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v15, v2, v15, v15}, Landroid/view/View;->setPadding(IIII)V

    iget-object v2, v1, Lc/L;->a:Lg/a;

    invoke-virtual {v2}, Lg/a;->i()Z

    move-result v2

    if-eqz v2, :cond_5

    const v2, -0x1d1710

    goto :goto_5

    :cond_5
    const v2, -0xdcd4c5

    :goto_5
    iget-object v3, v1, Lc/L;->a:Lg/a;

    iget v3, v3, Lg/a;->i:I

    const-string v4, "Cancel"

    invoke-static {v6, v4, v2, v3, v10}, Lc/L;->a(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lc/I;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v5, v4}, Lc/I;-><init>(Lc/L;Lc/u;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v6, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, v1, Lc/L;->a:Lg/a;

    iget v2, v2, Lg/a;->n:I

    const-wide/high16 v3, 0x4012000000000000L    # 4.5

    const/4 v7, -0x1

    invoke-static {v7, v2, v3, v4}, La/i;->L(IID)I

    move-result v2

    iget-object v3, v1, Lc/L;->a:Lg/a;

    iget v3, v3, Lg/a;->n:I

    const-string v4, "Apply"

    invoke-static {v6, v4, v3, v2, v10}, Lc/L;->a(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Lc/I;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v5, v4}, Lc/I;-><init>(Lc/L;Lc/u;I)V

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    const/4 v14, 0x1

    iput-boolean v14, v1, Lc/L;->m:Z

    invoke-virtual {v1}, Lc/L;->c()V

    invoke-virtual {v1}, Lc/L;->b()V

    invoke-virtual {v1}, Lc/L;->d()V

    const/4 v15, 0x0

    iput-boolean v15, v1, Lc/L;->m:Z

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 p3, 0x0

    invoke-static {p1, p3}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x42400000    # 48.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x42a80000    # 84.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinWidth(I)V

    const/high16 p1, 0x41800000    # 16.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1, p3, p1, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    add-int/lit8 p4, p4, -0x2

    const/16 p2, 0xa

    invoke-static {p2, p4}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    invoke-virtual {p1, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method


# virtual methods
.method public final b()V
    .locals 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc/L;->m:Z

    iget-boolean v0, p0, Lc/L;->c:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lc/L;->l:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "#%08X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget v0, p0, Lc/L;->l:I

    const v1, 0xffffff

    and-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "#%06X"

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lc/L;->i:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/L;->m:Z

    return-void
.end method

.method public final c()V
    .locals 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lc/L;->m:Z

    iget v0, p0, Lc/L;->l:I

    invoke-static {v0}, La/i;->H(I)I

    move-result v0

    iget v1, p0, Lc/L;->l:I

    invoke-static {v1}, La/i;->v(I)I

    move-result v1

    iget v2, p0, Lc/L;->l:I

    and-int/lit16 v3, v2, 0xff

    ushr-int/lit8 v2, v2, 0x18

    and-int/lit16 v2, v2, 0xff

    filled-new-array {v0, v1, v3, v2}, [I

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    iget-boolean v3, p0, Lc/L;->c:Z

    if-eqz v3, :cond_0

    const/4 v3, 0x4

    goto :goto_1

    :cond_0
    const/4 v3, 0x3

    :goto_1
    if-ge v2, v3, :cond_1

    iget-object v3, p0, Lc/L;->j:[Landroid/widget/SeekBar;

    aget-object v3, v3, v2

    aget v4, v0, v2

    invoke-virtual {v3, v4}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object v3, p0, Lc/L;->k:[Landroid/widget/TextView;

    aget-object v3, v3, v2

    aget v4, v0, v2

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    iput-boolean v1, p0, Lc/L;->m:Z

    return-void
.end method

.method public final d()V
    .locals 7

    iget-object v0, p0, Lc/L;->f:Landroid/view/View;

    iget v1, p0, Lc/L;->l:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    iget-object v2, p0, Lc/L;->a:Lg/a;

    iget v5, v2, Lg/a;->q:I

    invoke-static {v0, v1, v3, v4, v5}, Lcom/d4trainer/perf/PerfRuntime;->reuseGradientDrawable(Landroid/view/View;IFII)V

    iget-wide v0, p0, Lc/L;->e:D

    const-wide/16 v3, 0x0

    cmpl-double v3, v0, v3

    iget-object v4, p0, Lc/L;->h:Landroid/widget/TextView;

    iget-object v5, p0, Lc/L;->g:Landroid/widget/TextView;

    const/16 v6, 0x8

    if-lez v3, :cond_1

    iget v2, p0, Lc/L;->d:I

    invoke-static {v2}, La/i;->n(I)I

    move-result v2

    iget p0, p0, Lc/L;->l:I

    const/high16 v3, -0x1000000

    or-int/2addr p0, v3

    invoke-static {p0, v2}, La/i;->o(II)D

    move-result-wide v2

    cmpl-double p0, v2, v0

    if-ltz p0, :cond_0

    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "WCAG AA OK (%.1f:1)"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0xef467f

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_0
    sget-object p0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    filled-new-array {v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "Low contrast (%.1f:1 < %.1f:1)"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p0, -0xa61f5

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    invoke-virtual {v4, p0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_1
    iget-boolean p0, p0, Lc/L;->c:Z

    if-eqz p0, :cond_2

    const-string p0, "Opacity >= 55% enforced"

    goto :goto_0

    :cond_2
    const-string p0, "Text kept 100% opaque"

    :goto_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p0, v2, Lg/a;->j:I

    invoke-virtual {v5, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
