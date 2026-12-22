.class final Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;
.super Landroid/widget/LinearLayout;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/LauncherUiTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ResponsiveBottomBar"
.end annotation


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setOrientation(I)V

    return-void
.end method

.method private static computePillMinWidth(Landroid/content/Context;Landroid/view/View;)I
    .locals 6

    invoke-virtual {p1}, Landroid/view/View;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p1}, Landroid/view/View;->getPaddingRight()I

    move-result v1

    add-int/2addr v0, v1

    instance-of v1, p1, Landroid/widget/TextView;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    check-cast p1, Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    if-eqz v1, :cond_0

    array-length v3, v1

    if-lez v3, :cond_0

    aget-object v3, v1, v2

    if-eqz v3, :cond_0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p1}, Landroid/widget/TextView;->getCompoundDrawablePadding()I

    move-result p1

    add-int v2, v1, p1

    goto :goto_0

    :cond_0
    nop

    :goto_0
    add-int/2addr v0, v2

    const/high16 p1, 0x41e00000    # 28.0f

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    add-int/2addr v0, p0

    return v0

    :cond_1
    instance-of v1, p1, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_5

    check-cast p1, Landroid/widget/LinearLayout;

    nop

    const/4 v1, 0x1

    :goto_1
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_4

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v4

    const/16 v5, 0x8

    if-eq v4, v5, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    instance-of v5, v3, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_2

    check-cast v3, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v3, v3, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_2

    :cond_2
    move v3, v2

    :goto_2
    add-int/2addr v4, v3

    add-int/2addr v0, v4

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    const/high16 p1, 0x41c00000    # 24.0f

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    add-int/2addr v0, p0

    return v0

    :cond_5
    const/high16 p1, 0x42400000    # 48.0f

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static measurePillsTotalWidth(Ljava/util/List;II)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;II)I"
        }
    .end annotation

    nop

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3, p1, p2}, Landroid/view/View;->measure(II)V

    nop

    nop

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v5, :cond_0

    check-cast v4, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v5, v4, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    iget v4, v4, Landroid/view/ViewGroup$MarginLayoutParams;->rightMargin:I

    goto :goto_1

    :cond_0
    move v4, v0

    move v5, v4

    :goto_1
    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    add-int/2addr v3, v5

    add-int/2addr v3, v4

    add-int/2addr v2, v3

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static setPillLeftMargin(Landroid/view/View;I)V
    .locals 1

    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    instance-of v0, p0, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v0, :cond_0

    check-cast p0, Landroid/view/ViewGroup$MarginLayoutParams;

    iput p1, p0, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    :cond_0
    return-void
.end method

.method private static setPillTextScaleAndCap(Landroid/view/View;FI)V
    .locals 7

    instance-of v0, p0, Landroid/widget/TextView;

    const v1, 0x3ba3d70a    # 0.005f

    if-eqz v0, :cond_2

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getTextScaleX()F

    move-result v0

    sub-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextScaleX(F)V

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p1

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq p1, v0, :cond_1

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    :cond_1
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxWidth()I

    move-result p1

    if-eq p1, p2, :cond_a

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setMaxWidth(I)V

    goto/16 :goto_4

    :cond_2
    instance-of v0, p0, Landroid/widget/LinearLayout;

    if-eqz v0, :cond_a

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingLeft()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingRight()I

    move-result v2

    add-int/2addr v0, v2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_7

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_6

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v5

    const/16 v6, 0x8

    if-ne v5, v6, :cond_3

    goto :goto_2

    :cond_3
    instance-of v5, v4, Landroid/widget/TextView;

    if-eqz v5, :cond_4

    move-object v5, v4

    check-cast v5, Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getTextScaleX()F

    move-result v6

    sub-float/2addr v6, p1

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6

    cmpl-float v6, v6, v1

    if-lez v6, :cond_4

    invoke-virtual {v5, p1}, Landroid/widget/TextView;->setTextScaleX(F)V

    :cond_4
    if-lez v3, :cond_6

    invoke-virtual {v4}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    instance-of v6, v5, Landroid/view/ViewGroup$MarginLayoutParams;

    if-eqz v6, :cond_5

    check-cast v5, Landroid/view/ViewGroup$MarginLayoutParams;

    iget v5, v5, Landroid/view/ViewGroup$MarginLayoutParams;->leftMargin:I

    goto :goto_1

    :cond_5
    move v5, v2

    :goto_1
    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    add-int/2addr v4, v5

    add-int/2addr v0, v4

    :cond_6
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-lez p1, :cond_b

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    instance-of p1, p1, Landroid/widget/TextView;

    if-eqz p1, :cond_b

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    const p1, 0x7fffffff

    if-ne p2, p1, :cond_8

    goto :goto_3

    :cond_8
    sub-int/2addr p2, v0

    const/4 p1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    :goto_3
    invoke-virtual {p0}, Landroid/widget/TextView;->getEllipsize()Landroid/text/TextUtils$TruncateAt;

    move-result-object p2

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    if-eq p2, v0, :cond_9

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    :cond_9
    invoke-virtual {p0}, Landroid/widget/TextView;->getMaxWidth()I

    move-result p2

    if-eq p2, p1, :cond_b

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setMaxWidth(I)V

    goto :goto_5

    :cond_a
    :goto_4
    nop

    :cond_b
    :goto_5
    return-void
.end method


# virtual methods
.method protected onMeasure(II)V
    .locals 16

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static/range {p1 .. p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result v1

    invoke-virtual/range {p0 .. p0}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->getPaddingLeft()I

    move-result v2

    sub-int/2addr v1, v2

    invoke-virtual/range {p0 .. p0}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->getPaddingRight()I

    move-result v2

    sub-int/2addr v1, v2

    if-eqz v0, :cond_13

    if-gtz v1, :cond_0

    move-object/from16 v9, p0

    goto/16 :goto_a

    :cond_0
    invoke-virtual/range {p0 .. p0}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->-$$Nest$smeffectiveWideDp(Landroid/content/Context;)F

    move-result v2

    const/high16 v3, 0x44200000    # 640.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1

    const/high16 v2, 0x40a00000    # 5.0f

    goto :goto_0

    :cond_1
    const/high16 v3, 0x44390000    # 740.0f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_2

    const/high16 v2, 0x40c00000    # 6.0f

    goto :goto_0

    :cond_2
    const/high16 v2, 0x41200000    # 10.0f

    :goto_0
    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40400000    # 3.0f

    invoke-static {v0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual/range {p0 .. p0}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->getChildCount()I

    move-result v5

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v7, 0x0

    move v8, v7

    :goto_1
    if-ge v8, v5, :cond_6

    move-object/from16 v9, p0

    invoke-virtual {v9, v8}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    if-eqz v10, :cond_5

    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v11

    const/16 v12, 0x8

    if-ne v11, v12, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v10}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v11

    instance-of v12, v11, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v12, :cond_4

    check-cast v11, Landroid/widget/LinearLayout$LayoutParams;

    iget v11, v11, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v12, 0x0

    cmpl-float v11, v11, v12

    if-lez v11, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_6
    move-object/from16 v9, p0

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-nez v5, :cond_7

    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    :cond_7
    invoke-static {v7, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v8

    invoke-static {v7, v7}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v10

    move v11, v7

    :goto_3
    const v12, 0x7fffffff

    if-ge v11, v5, :cond_8

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/View;

    invoke-static {v13, v2}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setPillLeftMargin(Landroid/view/View;I)V

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-static {v13, v14, v12}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setPillTextScaleAndCap(Landroid/view/View;FI)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_8
    invoke-static {v6, v8, v10}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->measurePillsTotalWidth(Ljava/util/List;II)I

    move-result v2

    if-gt v2, v1, :cond_9

    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    :cond_9
    move v2, v7

    :goto_4
    if-ge v2, v5, :cond_b

    invoke-virtual {v6, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/view/View;

    if-nez v2, :cond_a

    move v13, v4

    goto :goto_5

    :cond_a
    move v13, v3

    :goto_5
    invoke-static {v11, v13}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setPillLeftMargin(Landroid/view/View;I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_b
    invoke-static {v6, v8, v10}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->measurePillsTotalWidth(Ljava/util/List;II)I

    move-result v2

    if-gt v2, v1, :cond_c

    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    :cond_c
    add-int/lit8 v11, v5, -0x1

    invoke-static {v7, v11}, Ljava/lang/Math;->max(II)I

    move-result v13

    mul-int/2addr v13, v4

    sub-int v13, v1, v13

    const/4 v14, 0x1

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    invoke-static {v7, v11}, Ljava/lang/Math;->max(II)I

    move-result v15

    mul-int/2addr v3, v15

    add-int/2addr v3, v4

    sub-int/2addr v2, v3

    invoke-static {v14, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v3, v13

    int-to-float v2, v2

    div-float/2addr v3, v2

    const v2, 0x3f733333    # 0.95f

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v3, 0x3f51eb85    # 0.82f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    move v3, v7

    :goto_6
    if-ge v3, v5, :cond_e

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Landroid/view/View;

    if-nez v3, :cond_d

    move v14, v7

    goto :goto_7

    :cond_d
    move v14, v4

    :goto_7
    invoke-static {v13, v14}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setPillLeftMargin(Landroid/view/View;I)V

    invoke-static {v13, v2, v12}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setPillTextScaleAndCap(Landroid/view/View;FI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_e
    invoke-static {v6, v8, v10}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->measurePillsTotalWidth(Ljava/util/List;II)I

    move-result v3

    if-gt v3, v1, :cond_f

    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    :cond_f
    nop

    invoke-virtual {v6, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3, v8, v10}, Landroid/view/View;->measure(II)V

    invoke-virtual {v3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v3

    nop

    if-lez v11, :cond_12

    new-array v5, v11, [I

    new-array v12, v11, [I

    move v13, v7

    :goto_8
    if-ge v13, v11, :cond_10

    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/view/View;

    invoke-virtual {v14, v8, v10}, Landroid/view/View;->measure(II)V

    invoke-virtual {v14}, Landroid/view/View;->getMeasuredWidth()I

    move-result v15

    aput v15, v5, v13

    invoke-static {v0, v14}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->computePillMinWidth(Landroid/content/Context;Landroid/view/View;)I

    move-result v14

    aput v14, v12, v13

    add-int/lit8 v13, v13, 0x1

    goto :goto_8

    :cond_10
    invoke-static {v1, v3, v5, v12, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->computeBottomBarPillCaps(II[I[II)[I

    move-result-object v0

    nop

    :goto_9
    if-ge v7, v11, :cond_12

    aget v1, v0, v7

    if-lez v1, :cond_11

    aget v1, v0, v7

    aget v3, v5, v7

    if-ge v1, v3, :cond_11

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    aget v3, v0, v7

    invoke-static {v1, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;->setPillTextScaleAndCap(Landroid/view/View;FI)V

    :cond_11
    add-int/lit8 v7, v7, 0x1

    goto :goto_9

    :cond_12
    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void

    :cond_13
    move-object/from16 v9, p0

    :goto_a
    invoke-super/range {p0 .. p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    return-void
.end method
