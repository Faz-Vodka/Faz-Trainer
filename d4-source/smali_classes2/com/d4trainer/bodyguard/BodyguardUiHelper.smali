.class final Lcom/d4trainer/bodyguard/BodyguardUiHelper;
.super Ljava/lang/Object;
.source "BodyguardUiHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;,
        Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;,
        Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;,
        Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;,
        Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;
    }
.end annotation


# static fields
.field static final COLOR_DANGER:I = -0x23d9da

.field static final TF_BOLD:Landroid/graphics/Typeface;

.field static final TF_MED:Landroid/graphics/Typeface;

.field static final TF_REG:Landroid/graphics/Typeface;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 22
    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    sput-object v2, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    .line 23
    const-string v2, "sans-serif-medium"

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_MED:Landroid/graphics/Typeface;

    .line 24
    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 57
    return-void
.end method

.method static addCycleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;[Ljava/lang/String;IZLcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)Landroid/widget/LinearLayout;
    .locals 12

    .line 203
    move-object/from16 v3, p5

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->trArray([Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 204
    const/4 v1, 0x1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 206
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 207
    const/4 v2, 0x0

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    const/16 v4, 0x10

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 209
    const/high16 v4, 0x42180000    # 38.0f

    invoke-static {p2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 211
    move-object/from16 v4, p4

    move/from16 v5, p7

    invoke-static {p2, p3, v4, v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeRowLabel(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 212
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, -0x2

    invoke-direct {v5, v2, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    array-length v4, v3

    sub-int/2addr v4, v1

    move/from16 v5, p6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    filled-new-array {v4}, [I

    move-result-object v4

    .line 216
    const-string v5, "\u2039"

    invoke-static {p2, p3, v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    .line 217
    move-object v5, v4

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 218
    aget v10, v5, v2

    aget-object v10, v3, v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 219
    iget v10, p3, Lg/a;->n:I

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 220
    const/high16 v10, 0x41480000    # 12.5f

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 221
    sget-object v10, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 224
    const/16 v1, 0x11

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 225
    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {p2, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 226
    invoke-virtual {v4, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 228
    const-string v1, "\u203a"

    invoke-static {p2, p3, v1}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    .line 230
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;

    move-object v1, p0

    move-object v2, v5

    move-object/from16 v5, p8

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$3;-><init>(Lc/v;[I[Ljava/lang/String;Landroid/widget/TextView;Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 239
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$4;

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$4;-><init>(Lc/v;[I[Ljava/lang/String;Landroid/widget/TextView;Lcom/d4trainer/bodyguard/BodyguardUiHelper$CycleCallback;)V

    .line 248
    invoke-virtual {v11, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 249
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 251
    const/high16 p0, 0x42000000    # 32.0f

    invoke-static {p2, p0}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    .line 252
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 253
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42d80000    # 108.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v1, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 254
    invoke-virtual {v7, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 255
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, p0, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 257
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p0, v0, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v0, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 259
    invoke-static {p2, v10}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 260
    invoke-virtual {p1, v6, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 261
    return-object v6
.end method

.method static addHintNote(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;)V
    .locals 2

    .line 389
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 390
    invoke-static {p3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 391
    iget p2, p2, Lg/a;->v:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 392
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 393
    sget-object p2, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 394
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    const/4 v1, -0x2

    invoke-direct {p2, p3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 395
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p1, p3}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 396
    invoke-virtual {p0, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    return-void
.end method

.method static addInfoRow(Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 365
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 366
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 367
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 368
    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {p1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 370
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 371
    invoke-static {p3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 372
    iget p3, p2, Lg/a;->i:I

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 373
    const/high16 p3, 0x41500000    # 13.0f

    invoke-virtual {v2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 374
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {p3, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 376
    new-instance p3, Landroid/widget/TextView;

    invoke-direct {p3, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 377
    invoke-static {p4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 378
    iget p2, p2, Lg/a;->o:I

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 379
    const/high16 p2, 0x41400000    # 12.0f

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 380
    sget-object p2, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 381
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 383
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 384
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p1, p3}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    iput p1, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 385
    invoke-virtual {p0, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 386
    return-void
.end method

.method static addIntSliderRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;IIIILjava/lang/String;ZLcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V
    .locals 16

    .line 268
    move-object/from16 v0, p2

    move-object/from16 v1, p3

    move/from16 v4, p5

    move/from16 v11, p6

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 269
    const/4 v2, 0x1

    invoke-virtual {v12, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 271
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 272
    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 273
    const/16 v5, 0x10

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 275
    move-object/from16 v6, p4

    move/from16 v7, p10

    invoke-static {v0, v1, v6, v7}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeRowLabel(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v6

    .line 276
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v7, v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 278
    move/from16 v6, p7

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 279
    sub-int v7, v11, v4

    div-int/2addr v7, v6

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 280
    move/from16 v7, p8

    invoke-static {v11, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    filled-new-array {v7}, [I

    move-result-object v7

    .line 282
    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 283
    aget v9, v7, v13

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    move-object/from16 v10, p9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 284
    iget v9, v1, Lg/a;->n:I

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 285
    const/high16 v9, 0x41480000    # 12.5f

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 286
    sget-object v9, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 287
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 289
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x1

    invoke-direct {v9, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 293
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 295
    move-object v5, v7

    new-instance v7, Landroid/widget/SeekBar;

    invoke-direct {v7, v0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    .line 296
    invoke-virtual {v7, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 297
    aget v9, v5, v13

    sub-int/2addr v9, v4

    div-int/2addr v9, v6

    invoke-static {v2, v9}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v13, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 299
    const-string v2, "\u2212"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 300
    move-object v9, v2

    new-instance v2, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;

    move-object v15, v3

    move-object v13, v9

    move-object v9, v10

    move-object/from16 v3, p0

    move-object/from16 v10, p11

    invoke-direct/range {v2 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$5;-><init>(Lc/v;I[IILandroid/widget/SeekBar;Landroid/widget/TextView;Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    move v4, v6

    move-object v6, v7

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 312
    const-string v2, "+"

    invoke-static {v0, v1, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 313
    move-object v2, v1

    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper$6;

    move-object v3, v5

    move v5, v4

    move-object v4, v3

    move/from16 v7, p5

    move-object/from16 v9, p9

    move v3, v11

    move-object v11, v2

    move-object/from16 v2, p0

    invoke-direct/range {v1 .. v10}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$6;-><init>(Lc/v;I[IILandroid/widget/SeekBar;ILandroid/widget/TextView;Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    move v9, v5

    move-object v5, v4

    move v4, v9

    move-object v9, v6

    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 325
    new-instance v1, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;

    move/from16 v3, p5

    move/from16 v2, p6

    move-object/from16 v7, p9

    move-object v6, v8

    move-object/from16 v8, p11

    invoke-direct/range {v1 .. v8}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$7;-><init>(III[ILandroid/widget/TextView;Ljava/lang/String;Lcom/d4trainer/bodyguard/BodyguardUiHelper$IntSliderCallback;)V

    invoke-virtual {v9, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 346
    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {v0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 347
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 348
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v2, v3, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 349
    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    .line 350
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 351
    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 352
    invoke-virtual {v15, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 355
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 356
    const/high16 v3, 0x40400000    # 3.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 357
    invoke-virtual {v12, v15, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 359
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v2, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 360
    const/high16 v2, 0x40e00000    # 7.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 361
    move-object/from16 v0, p1

    invoke-virtual {v0, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    return-void
.end method

.method static addToggleRow(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/lang/String;ZZLcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)Landroid/widget/LinearLayout;
    .locals 9

    .line 157
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 158
    const/4 v0, 0x0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 159
    const/16 v1, 0x10

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 160
    const/high16 v1, 0x42180000    # 38.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 162
    invoke-static {p2, p3, p4, p6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeRowLabel(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v1

    .line 163
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v8, -0x2

    invoke-direct {v2, v0, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    const/4 v1, 0x1

    new-array v2, v1, [Z

    aput-boolean p5, v2, v0

    .line 166
    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 167
    aget-boolean v0, v2, v0

    invoke-static {p2, p3, v5, v0}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleTogglePill(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 168
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42600000    # 56.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-static {p2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-direct {v0, v1, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;

    move-object v1, p0

    move-object v3, p2

    move-object v4, p3

    move-object/from16 v6, p7

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$2;-><init>(Lc/v;[ZLandroid/content/Context;Lg/a;Landroid/widget/TextView;Lcom/d4trainer/bodyguard/BodyguardUiHelper$ToggleCallback;)V

    .line 181
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 185
    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 186
    invoke-virtual {p1, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 187
    return-object v7
.end method

.method static makeCardContainer(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;
    .locals 4

    .line 77
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 78
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 79
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 80
    invoke-virtual {p1}, Lg/a;->i()Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, -0x100c08

    goto :goto_0

    :cond_0
    const v2, -0xe7e2d8

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 81
    const/4 v2, 0x6

    iget v3, p1, Lg/a;->w:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 82
    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget p1, p1, Lg/a;->q:I

    invoke-virtual {v1, v2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 83
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 84
    const/high16 p1, 0x41200000    # 10.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    .line 85
    invoke-virtual {v0, p0, p0, p0, p0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 86
    return-object v0
.end method

.method static makeChipBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 2

    .line 426
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 427
    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 430
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 431
    const/high16 p2, 0x41380000    # 11.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 432
    const/high16 p2, 0x42080000    # 34.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 433
    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    .line 434
    const/high16 v1, 0x40800000    # 4.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 435
    invoke-virtual {v0, p2, v1, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 436
    invoke-static {p0, p1, v0, p3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V

    .line 437
    return-object v0
.end method

.method static makeCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[Z)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;
    .locals 6

    .line 91
    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    move-result-object p0

    return-object p0
.end method

.method static makeCompactPillBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;II)Landroid/widget/TextView;
    .locals 2

    .line 453
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 454
    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 455
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 456
    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 457
    sget-object p2, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 458
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 460
    const/high16 p2, 0x42000000    # 32.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 461
    const/high16 p2, 0x41100000    # 9.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    .line 462
    const/high16 p4, 0x40800000    # 4.0f

    invoke-static {p0, p4}, La/i;->r(Landroid/content/Context;F)I

    move-result p4

    .line 463
    invoke-virtual {v0, p2, p4, p2, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 464
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 465
    invoke-virtual {p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 466
    iget p4, p1, Lg/a;->w:I

    const/4 v1, 0x4

    sub-int/2addr p4, v1

    invoke-static {v1, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    int-to-float p4, p4

    invoke-static {p0, p4}, La/i;->r(Landroid/content/Context;F)I

    move-result p4

    int-to-float p4, p4

    invoke-virtual {p2, p4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 467
    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p0, p4}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    const p4, -0x23d9da

    if-ne p3, p4, :cond_0

    goto :goto_0

    :cond_0
    iget p4, p1, Lg/a;->q:I

    :goto_0
    invoke-virtual {p2, p0, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 468
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 469
    return-object v0
.end method

.method static makeLazyCollapsibleSection(Lc/v;Landroid/content/Context;Lg/a;Ljava/lang/String;[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;)Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;
    .locals 11

    .line 97
    move-object/from16 v4, p5

    invoke-static/range {p1 .. p2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->makeCardContainer(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 99
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 100
    const/4 v0, 0x0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 101
    const/16 v1, 0x10

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 102
    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {p1, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    .line 103
    invoke-virtual {v8, v0, v1, v0, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    const/high16 v1, 0x42000000    # 32.0f

    invoke-static {p1, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 106
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 107
    invoke-static {p3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v9, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    iget p3, p2, Lg/a;->v:I

    invoke-virtual {v9, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 109
    const/high16 p3, 0x41380000    # 11.5f

    invoke-virtual {v9, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 110
    sget-object p3, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v9, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 113
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v1, v0, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 115
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 116
    aget-boolean v1, p4, v0

    if-eqz v1, :cond_0

    const-string v1, "\u25be"

    goto :goto_0

    :cond_0
    const-string v1, "\u25b8"

    :goto_0
    invoke-virtual {v6, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 117
    iget p2, p2, Lg/a;->n:I

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 118
    const/high16 p2, 0x41680000    # 14.5f

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    sget-object p2, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v6, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 120
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 123
    const/4 p3, 0x1

    invoke-virtual {v5, p3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 124
    aget-boolean p2, p4, v0

    if-eqz p2, :cond_1

    move p2, v0

    goto :goto_1

    :cond_1
    const/16 p2, 0x8

    :goto_1
    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 126
    new-array v3, p3, [Z

    aput-boolean v0, v3, v0

    .line 127
    aget-boolean p2, p4, v0

    if-eqz p2, :cond_2

    if-eqz v4, :cond_2

    .line 128
    aput-boolean p3, v3, v0

    .line 129
    invoke-interface {v4, v5}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;->build(Landroid/widget/LinearLayout;)V

    .line 132
    :cond_2
    new-instance v0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;

    move-object v1, p0

    move-object v2, p4

    invoke-direct/range {v0 .. v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$1;-><init>(Lc/v;[Z[ZLcom/d4trainer/bodyguard/BodyguardUiHelper$ContentBuilder;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p0, p2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p2, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 148
    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p1, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    iput p1, p0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 149
    invoke-virtual {v7, v5, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    new-instance p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;

    invoke-direct {p0, v7, v5, v9, v6}, Lcom/d4trainer/bodyguard/BodyguardUiHelper$CollapsibleSection;-><init>(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    return-object p0
.end method

.method static makeRowLabel(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 2

    .line 400
    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 401
    if-eqz p3, :cond_0

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "[OVR] "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :cond_0
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    if-eqz p3, :cond_1

    iget p0, p1, Lg/a;->n:I

    goto :goto_0

    :cond_1
    iget p0, p1, Lg/a;->i:I

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 403
    const/high16 p0, 0x41500000    # 13.0f

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 404
    if-eqz p3, :cond_2

    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    goto :goto_1

    :cond_2
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    :goto_1
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 407
    return-object v0
.end method

.method static makeStepperBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 411
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 412
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 413
    iget p2, p1, Lg/a;->i:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 414
    const/high16 p2, 0x41800000    # 16.0f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 415
    sget-object p2, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 416
    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 417
    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 418
    invoke-virtual {p1}, Lg/a;->i()Z

    move-result v1

    if-eqz v1, :cond_0

    const v1, -0x1d1710

    goto :goto_0

    :cond_0
    const v1, -0xdcd4c5

    :goto_0
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 419
    iget v1, p1, Lg/a;->w:I

    const/4 v2, 0x4

    sub-int/2addr v1, v2

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float v1, v1

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 420
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    iget p1, p1, Lg/a;->q:I

    invoke-virtual {p2, p0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 421
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 422
    return-object v0
.end method

.method static reuseBg(Landroid/view/View;IFII)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    .line 60
    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 62
    instance-of v1, v0, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v1, :cond_0

    .line 63
    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    .line 65
    :cond_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 66
    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 68
    :goto_0
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 69
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 70
    if-lez p3, :cond_1

    .line 71
    invoke-virtual {v0, p3, p4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 73
    :cond_1
    return-object v0
.end method

.method static styleChipBtn(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V
    .locals 3

    .line 441
    invoke-virtual {p1}, Lg/a;->i()Z

    move-result v0

    .line 442
    if-eqz v0, :cond_0

    const v1, -0x1d1710

    goto :goto_0

    :cond_0
    const v1, -0xdcd4c5

    .line 443
    :goto_0
    iget v2, p1, Lg/a;->n:I

    if-eqz v0, :cond_1

    const/16 v0, 0x30

    goto :goto_1

    :cond_1
    const/16 v0, 0x44

    :goto_1
    invoke-static {v2, v0}, La/i;->N(II)I

    move-result v0

    .line 444
    if-eqz p3, :cond_2

    move v1, v0

    :cond_2
    iget v0, p1, Lg/a;->w:I

    const/4 v2, 0x4

    sub-int/2addr v0, v2

    .line 445
    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    .line 446
    if-eqz p3, :cond_3

    const v2, 0x3fe66666    # 1.8f

    goto :goto_2

    :cond_3
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_2
    invoke-static {p0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    .line 447
    if-eqz p3, :cond_4

    iget v2, p1, Lg/a;->n:I

    goto :goto_3

    :cond_4
    iget v2, p1, Lg/a;->q:I

    .line 444
    :goto_3
    invoke-static {p2, v1, v0, p0, v2}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->reuseBg(Landroid/view/View;IFII)Landroid/graphics/drawable/GradientDrawable;

    .line 448
    if-eqz p3, :cond_5

    iget p0, p1, Lg/a;->n:I

    goto :goto_4

    :cond_5
    iget p0, p1, Lg/a;->i:I

    :goto_4
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 449
    if-eqz p3, :cond_6

    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    goto :goto_5

    :cond_6
    sget-object p0, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_REG:Landroid/graphics/Typeface;

    :goto_5
    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 450
    return-void
.end method

.method static styleTogglePill(Landroid/content/Context;Lg/a;Landroid/widget/TextView;Z)V
    .locals 2

    .line 191
    if-eqz p3, :cond_0

    iget p1, p1, Lg/a;->o:I

    goto :goto_0

    :cond_0
    iget p1, p1, Lg/a;->p:I

    .line 192
    :goto_0
    if-eqz p3, :cond_1

    const-string p3, "ON"

    goto :goto_1

    :cond_1
    const-string p3, "OFF"

    :goto_1
    invoke-static {p3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 193
    const/4 p3, -0x1

    const-wide/high16 v0, 0x4012000000000000L    # 4.5

    invoke-static {p3, p1, v0, v1}, La/i;->L(IID)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 194
    const/high16 p3, 0x41380000    # 11.5f

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 195
    sget-object p3, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->TF_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 196
    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 197
    const/high16 p3, 0x41400000    # 12.0f

    invoke-static {p0, p3}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    int-to-float p0, p0

    const/4 p3, 0x0

    invoke-static {p2, p1, p0, p3, p3}, Lcom/d4trainer/bodyguard/BodyguardUiHelper;->reuseBg(Landroid/view/View;IFII)Landroid/graphics/drawable/GradientDrawable;

    .line 198
    return-void
.end method
