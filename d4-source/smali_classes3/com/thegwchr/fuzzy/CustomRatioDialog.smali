.class public final Lcom/thegwchr/fuzzy/CustomRatioDialog;
.super Ljava/lang/Object;
.source "CustomRatioDialog.java"


# static fields
.field private static final PRESET_LABELS:[Ljava/lang/String;

.field private static final PRESET_VALUES:[[F


# direct methods
.method static bridge synthetic -$$Nest$sfgetPRESET_VALUES()[[F
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/CustomRatioDialog;->PRESET_VALUES:[[F

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smfmtNum(F)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->fmtNum(F)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smstyleModeChip(Landroid/content/Context;Landroid/widget/TextView;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->styleModeChip(Landroid/content/Context;Landroid/widget/TextView;Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 10

    const-string v7, "5:4"

    const-string v8, "3:2"

    const-string v0, "Auto"

    const-string v1, "16:9"

    const-string v2, "16:10"

    const-string v3, "21:9"

    const-string v4, "20:9"

    const-string v5, "18:9"

    const-string v6, "4:3"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/CustomRatioDialog;->PRESET_LABELS:[Ljava/lang/String;

    const/4 v0, 0x2

    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v3, v0, [F

    fill-array-data v3, :array_2

    new-array v4, v0, [F

    fill-array-data v4, :array_3

    new-array v5, v0, [F

    fill-array-data v5, :array_4

    new-array v6, v0, [F

    fill-array-data v6, :array_5

    new-array v7, v0, [F

    fill-array-data v7, :array_6

    new-array v8, v0, [F

    fill-array-data v8, :array_7

    new-array v9, v0, [F

    fill-array-data v9, :array_8

    filled-new-array/range {v1 .. v9}, [[F

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/CustomRatioDialog;->PRESET_VALUES:[[F

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x0
    .end array-data

    :array_1
    .array-data 4
        0x41800000    # 16.0f
        0x41100000    # 9.0f
    .end array-data

    :array_2
    .array-data 4
        0x41800000    # 16.0f
        0x41200000    # 10.0f
    .end array-data

    :array_3
    .array-data 4
        0x41a80000    # 21.0f
        0x41100000    # 9.0f
    .end array-data

    :array_4
    .array-data 4
        0x41a00000    # 20.0f
        0x41100000    # 9.0f
    .end array-data

    :array_5
    .array-data 4
        0x41900000    # 18.0f
        0x41100000    # 9.0f
    .end array-data

    :array_6
    .array-data 4
        0x40800000    # 4.0f
        0x40400000    # 3.0f
    .end array-data

    :array_7
    .array-data 4
        0x40a00000    # 5.0f
        0x40800000    # 4.0f
    .end array-data

    :array_8
    .array-data 4
        0x40400000    # 3.0f
        0x40000000    # 2.0f
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static fmtNum(F)Ljava/lang/String;
    .locals 4

    float-to-double v0, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v2

    cmpl-double v0, v0, v2

    if-nez v0, :cond_0

    float-to-int p0, p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static makeInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 3

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setGravity(I)V

    const/16 p1, 0x2002

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setInputType(I)V

    const p1, -0xa0806

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    const p1, -0x8d806a

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 p1, 0x41700000    # 15.0f

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextSize(F)V

    const p1, 0x28ffffff

    const/high16 v1, 0x41200000    # 10.0f

    const v2, -0x19e9e3d9

    invoke-static {p0, v2, p1, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static makeModeChip(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p1, 0x42280000    # 42.0f

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setClickable(Z)V

    return-object v0
.end method

.method public static show(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 22

    move-object/from16 v2, p0

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-static {v2}, Lcom/thegwchr/fuzzy/CustomRatio;->load(Landroid/content/Context;)Lcom/thegwchr/fuzzy/CustomRatio;

    move-result-object v0

    new-instance v6, Landroid/app/Dialog;

    invoke-direct {v6, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v6, v7}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-static {v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0x11efebe3

    const v3, 0x28ffffff

    const/high16 v4, 0x41900000    # 18.0f

    invoke-static {v2, v1, v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "CUSTOM RATIO"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xa0806

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v5, "sans-serif-medium"

    invoke-static {v5, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v9, "Choose a preset or enter a custom width:height ratio (e.g. 16:9)."

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v9, -0x5d5343

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v1, v10}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v10, 0x40800000    # 4.0f

    invoke-static {v2, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v11, 0x41600000    # 14.0f

    invoke-static {v2, v11}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, 0x0

    invoke-virtual {v1, v12, v10, v12, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-boolean v1, v0, Lcom/thegwchr/fuzzy/CustomRatio;->enabled:Z

    const/4 v10, 0x0

    if-eqz v1, :cond_1

    iget v1, v0, Lcom/thegwchr/fuzzy/CustomRatio;->ratioW:F

    goto :goto_0

    :cond_1
    move v1, v10

    :goto_0
    iget-boolean v11, v0, Lcom/thegwchr/fuzzy/CustomRatio;->enabled:Z

    if-eqz v11, :cond_2

    iget v10, v0, Lcom/thegwchr/fuzzy/CustomRatio;->ratioH:F

    :cond_2
    const/4 v11, 0x2

    new-array v14, v11, [F

    aput v1, v14, v12

    aput v10, v14, v7

    iget-object v1, v0, Lcom/thegwchr/fuzzy/CustomRatio;->mode:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    sget-object v10, Lcom/thegwchr/fuzzy/CustomRatioDialog;->PRESET_LABELS:[Ljava/lang/String;

    array-length v10, v10

    new-array v10, v10, [Landroid/widget/TextView;

    const-string v13, "16"

    invoke-static {v2, v13}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->makeInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v13

    const-string v15, "9"

    invoke-static {v2, v15}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->makeInput(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v15

    iget-boolean v4, v0, Lcom/thegwchr/fuzzy/CustomRatio;->enabled:Z

    if-eqz v4, :cond_3

    iget v4, v0, Lcom/thegwchr/fuzzy/CustomRatio;->ratioW:F

    invoke-static {v4}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->fmtNum(F)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget v0, v0, Lcom/thegwchr/fuzzy/CustomRatio;->ratioH:F

    invoke-static {v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->fmtNum(F)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v15, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v4, -0x9495

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x8

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v12, v3, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v3, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;

    invoke-direct {v3, v10, v14, v2}, Lcom/thegwchr/fuzzy/CustomRatioDialog$1;-><init>([Landroid/widget/TextView;[FLcom/thegwchr/fuzzy/LauncherActivity;)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    move v4, v12

    :goto_1
    const/4 v7, 0x3

    const/4 v11, -0x2

    if-ge v4, v7, :cond_6

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v18, v0

    const/4 v0, -0x1

    invoke-direct {v12, v0, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/4 v0, 0x0

    :goto_2
    const/4 v11, 0x3

    if-ge v0, v11, :cond_5

    mul-int/lit8 v16, v4, 0x3

    add-int v16, v16, v0

    new-instance v11, Landroid/widget/TextView;

    invoke-direct {v11, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v17, Lcom/thegwchr/fuzzy/CustomRatioDialog;->PRESET_LABELS:[Ljava/lang/String;

    move-object/from16 v20, v1

    aget-object v1, v17, v16

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41580000    # 13.5f

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setTextSize(F)V

    move-object/from16 v19, v3

    const/4 v1, 0x0

    invoke-static {v5, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v11, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v1, 0x11

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/4 v1, 0x1

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setClickable(Z)V

    move-object v1, v13

    new-instance v13, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;

    move-object/from16 v17, v15

    move/from16 v15, v16

    move-object/from16 v16, v1

    invoke-direct/range {v13 .. v19}, Lcom/thegwchr/fuzzy/CustomRatioDialog$2;-><init>([FILandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    move-object v1, v13

    move-object/from16 v13, v16

    move/from16 v16, v15

    move-object/from16 v15, v17

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v17, v4

    move-object/from16 v21, v5

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    const/4 v5, 0x0

    invoke-direct {v1, v5, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v3, 0x2

    if-ge v0, v3, :cond_4

    iput v9, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_4
    invoke-virtual {v7, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    aput-object v11, v10, v16

    add-int/lit8 v0, v0, 0x1

    move/from16 v4, v17

    move-object/from16 v3, v19

    move-object/from16 v1, v20

    move-object/from16 v5, v21

    const/4 v11, -0x2

    goto :goto_2

    :cond_5
    move-object/from16 v20, v1

    move-object/from16 v19, v3

    move/from16 v17, v4

    move-object/from16 v21, v5

    const/4 v3, 0x2

    invoke-virtual {v8, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v17, 0x1

    move v11, v3

    move-object/from16 v0, v18

    move-object/from16 v3, v19

    const/4 v7, 0x1

    const/4 v12, 0x0

    goto/16 :goto_1

    :cond_6
    move-object/from16 v18, v0

    move-object/from16 v20, v1

    move-object/from16 v19, v3

    invoke-interface/range {v19 .. v19}, Ljava/lang/Runnable;->run()V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "Custom W : H"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x5d5343

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v3, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42380000    # 46.0f

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, ":"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41900000    # 18.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    const/4 v4, 0x0

    invoke-virtual {v3, v7, v4, v10, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v15, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "Display Mode"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0x5d5343

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v4, v1, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v0, "Fit (True Ratio)"

    invoke-static {v2, v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->makeModeChip(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const-string v0, "Stretch (Full)"

    invoke-static {v2, v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog;->makeModeChip(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v0, -0x8d806a

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-static {v2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {v5, v1, v0, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v0, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;

    move-object/from16 v10, v18

    move-object/from16 v1, v20

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/CustomRatioDialog$3;-><init>([Ljava/lang/String;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    new-instance v11, Lcom/thegwchr/fuzzy/CustomRatioDialog$4;

    invoke-direct {v11, v1, v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog$4;-><init>([Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Lcom/thegwchr/fuzzy/CustomRatioDialog$5;

    invoke-direct {v11, v1, v0}, Lcom/thegwchr/fuzzy/CustomRatioDialog$5;-><init>([Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v17, v0

    const/4 v0, 0x0

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v11, v0, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v9, v11, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v0, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-interface/range {v17 .. v17}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v0, 0x800005

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    const/4 v4, -0x2

    invoke-direct {v11, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    new-instance v0, Lcom/thegwchr/fuzzy/CustomRatioDialog$6;

    invoke-direct {v0, v2, v6}, Lcom/thegwchr/fuzzy/CustomRatioDialog$6;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/app/Dialog;)V

    const-string v3, "Auto"

    const/4 v4, 0x0

    invoke-static {v2, v3, v4, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/CustomRatioDialog$7;

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/CustomRatioDialog$7;-><init>(Landroid/app/Dialog;)V

    const-string v4, "Cancel"

    const/4 v5, 0x0

    invoke-static {v2, v4, v5, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;

    move-object v4, v1

    move-object v3, v2

    move-object v5, v6

    move-object v6, v10

    move-object v1, v13

    move-object v2, v15

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/CustomRatioDialog$8;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/String;Landroid/app/Dialog;Landroid/widget/TextView;)V

    move-object v2, v3

    const-string v1, "Apply"

    const/4 v3, 0x1

    invoke-static {v2, v1, v3, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v8, v7, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v5, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v5}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_7

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x43d70000    # 430.0f

    invoke-static {v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v4, 0x42000000    # 32.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v3, v2

    const/16 v2, 0x12c

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v4, -0x2

    invoke-virtual {v0, v1, v4}, Landroid/view/Window;->setLayout(II)V

    :cond_7
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    return-void

    :cond_8
    :goto_3
    return-void
.end method

.method private static styleModeChip(Landroid/content/Context;Landroid/widget/TextView;Z)V
    .locals 3

    nop

    if-eqz p2, :cond_0

    const v0, -0x19e3d1b8

    goto :goto_0

    :cond_0
    const v0, -0x19e9e3d9

    :goto_0
    if-eqz p2, :cond_1

    const v1, -0x33a55701    # -5.7320444E7f

    goto :goto_1

    :cond_1
    const v1, 0x28ffffff

    :goto_1
    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p0, v0, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_2

    const p0, -0xa55701

    goto :goto_2

    :cond_2
    const p0, -0xa0806

    :goto_2
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method
