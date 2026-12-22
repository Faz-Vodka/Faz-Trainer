.class public final Lc/c;
.super Landroid/widget/LinearLayout;
.source "SourceFile"


# instance fields
.field public final a:Landroid/widget/TextView;

.field public final b:[Landroid/widget/TextView;

.field public final c:I

.field public d:Lc/u;

.field public e:F

.field public f:F

.field public g:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc/w;)V
    .locals 13

    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x6

    new-array v1, v0, [Landroid/widget/TextView;

    iput-object v1, p0, Lc/c;->b:[Landroid/widget/TextView;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lc/c;->c:I

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v2, v2, v2, v2}, Landroid/view/View;->setPadding(IIII)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lc/c;->a:Landroid/widget/TextView;

    const-string v3, "CLASSIC NAV (DRAG)"

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41300000    # 11.0f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v4, "sans-serif-condensed"

    invoke-static {v4, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {p1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v6, v6, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v6, Lc/a;

    invoke-direct {v6, p0}, Lc/a;-><init>(Lc/c;)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v2, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/GridLayout;

    invoke-direct {v2, p1}, Landroid/widget/GridLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x3

    invoke-virtual {v2, v6}, Landroid/widget/GridLayout;->setColumnCount(I)V

    const/4 v6, 0x2

    invoke-virtual {v2, v6}, Landroid/widget/GridLayout;->setRowCount(I)V

    const-string v9, "OK"

    const-string v10, "\u25c0"

    const-string v7, "BACK"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u25b2"

    const-string v11, "\u25bc"

    const-string v12, "\u25b6"

    filled-new-array/range {v7 .. v12}, [Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x42400000    # 48.0f

    invoke-static {p1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    const/4 v8, 0x0

    :goto_0
    if-ge v8, v0, :cond_0

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v10, v6, v8

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v4, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v10, Lc/b;

    invoke-direct {v10, p0, v8}, Lc/b;-><init>(Lc/c;I)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/GridLayout$LayoutParams;

    invoke-direct {v10}, Landroid/widget/GridLayout$LayoutParams;-><init>()V

    iput v7, v10, Landroid/widget/GridLayout$LayoutParams;->width:I

    iput v7, v10, Landroid/widget/GridLayout$LayoutParams;->height:I

    invoke-virtual {v10, v5, v5, v5, v5}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    invoke-virtual {v2, v9, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v10, p0, Lc/c;->b:[Landroid/widget/TextView;

    aput-object v9, v10, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    invoke-virtual {p0, p2}, Lc/c;->a(Lc/w;)V

    return-void
.end method


# virtual methods
.method public final a(Lc/w;)V
    .locals 8

    if-nez p1, :cond_0

    goto/16 :goto_4

    :cond_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-object v1, p1, Lc/w;->a:Lg/a;

    iget v2, v1, Lg/a;->h:I

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    iget v4, v1, Lg/a;->n:I

    invoke-virtual {v0, v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    iget p1, p1, Lc/w;->l:I

    int-to-float v2, p1

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v0, v1, Lg/a;->t:I

    iget-object v2, p0, Lc/c;->a:Landroid/widget/TextView;

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget v0, v1, Lg/a;->b:I

    invoke-virtual {v2, v0}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v0, 0x0

    move v2, v0

    :goto_0
    iget-object v4, p0, Lc/c;->b:[Landroid/widget/TextView;

    array-length v5, v4

    if-ge v2, v5, :cond_4

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/4 v6, 0x2

    if-ne v2, v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    move v6, v0

    :goto_1
    if-eqz v6, :cond_2

    iget v7, v1, Lg/a;->b:I

    goto :goto_2

    :cond_2
    const v7, -0x33e1d6c5    # -4.1460972E7f

    :goto_2
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    if-eqz v6, :cond_3

    iget v6, v1, Lg/a;->n:I

    goto :goto_3

    :cond_3
    const v6, 0x55ffffff    # 3.518437E13f

    :goto_3
    invoke-virtual {v5, v7, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    int-to-float v6, p1

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    aget-object v6, v4, v2

    invoke-virtual {v6, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    aget-object v4, v4, v2

    const/4 v5, -0x1

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    :goto_4
    return-void
.end method
