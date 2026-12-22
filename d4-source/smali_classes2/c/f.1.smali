.class public final Lc/f;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public final c:Landroid/graphics/Paint;

.field public final d:Landroid/graphics/Paint;

.field public final e:Landroid/graphics/Paint;

.field public final f:Landroid/graphics/RectF;

.field public g:Ljava/lang/String;

.field public h:Z

.field public i:I

.field public j:I

.field public k:I

.field public final l:I

.field public final m:I

.field public n:F

.field public o:I

.field public p:I

.field public q:I

.field public r:Lg/a;

.field private s:I


# direct methods
.method public constructor <init>(Lcom/d4trainer/overlay/TrainerOverlayService;Lg/a;)V
    .locals 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lc/f;->a:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lc/f;->b:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lc/f;->c:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lc/f;->d:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lc/f;->e:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1}, Landroid/graphics/RectF;-><init>()V

    iput-object v1, p0, Lc/f;->f:Landroid/graphics/RectF;

    const-string v1, ""

    iput-object v1, p0, Lc/f;->g:Ljava/lang/String;

    const/4 v1, -0x1

    iput v1, p0, Lc/f;->p:I

    iput v1, p0, Lc/f;->q:I

    const/high16 v1, 0x41200000    # 10.0f

    invoke-static {p1, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lc/f;->l:I

    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {p1, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, p0, Lc/f;->m:I

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {p1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-static {p1, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-virtual {v4, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v0, 0x41580000    # 13.5f

    invoke-static {p1, v0}, La/i;->J(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0, p2}, Lc/f;->a(Lg/a;)V

    return-void
.end method


# virtual methods
.method public final a(Lg/a;)V
    .locals 2

    iput-object p1, p0, Lc/f;->r:Lg/a;

    iget v0, p1, Lg/a;->h:I

    iget-object v1, p0, Lc/f;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lc/f;->b:Landroid/graphics/Paint;

    iget v1, p1, Lg/a;->q:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lc/f;->c:Landroid/graphics/Paint;

    iget v1, p1, Lg/a;->i:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lc/f;->d:Landroid/graphics/Paint;

    iget v1, p1, Lg/a;->n:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lc/f;->e:Landroid/graphics/Paint;

    iget v1, p1, Lg/a;->i:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x8

    iget p1, p1, Lg/a;->w:I

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    invoke-static {v0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Lc/f;->n:F

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(Landroid/graphics/Canvas;FFFFF)V
    .locals 4

    float-to-double v0, p4

    const-wide v2, 0x4056800000000000L    # 90.0

    sub-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    iget-object p0, p0, Lc/f;->e:Landroid/graphics/Paint;

    invoke-virtual {p0, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {v0, v1}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    float-to-double p4, p5

    mul-double/2addr v2, p4

    double-to-float p6, v2

    add-float/2addr p6, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->sin(D)D

    move-result-wide v0

    mul-double/2addr v0, p4

    double-to-float p4, v0

    add-float/2addr p4, p3

    move-object p5, p0

    move-object p0, p1

    move p1, p2

    move p2, p3

    move p3, p6

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lc/f;->g:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    add-int/lit8 v0, v0, 0x1

    iget-boolean v1, p0, Lc/f;->h:Z

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x40

    :cond_1
    iget v1, p0, Lc/f;->o:I

    if-lez v1, :cond_2

    add-int/lit8 v0, v0, 0x7f

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    add-int/lit8 v0, v0, 0x7f

    :cond_2
    iget v1, p0, Lc/f;->s:I

    if-eq v0, v1, :cond_3

    iput v0, p0, Lc/f;->s:I

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    :cond_3
    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    if-lez v0, :cond_5

    if-gtz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v2, p0, Lc/f;->f:Landroid/graphics/RectF;

    int-to-float v0, v0

    const/high16 v3, 0x3f000000    # 0.5f

    sub-float/2addr v0, v3

    int-to-float v1, v1

    sub-float v4, v1, v3

    invoke-virtual {v2, v3, v3, v0, v4}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Lc/f;->n:F

    iget-object v4, p0, Lc/f;->a:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v0, p0, Lc/f;->n:F

    iget-object v4, p0, Lc/f;->b:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v0, p0, Lc/f;->l:I

    int-to-float v2, v0

    iget-boolean v4, p0, Lc/f;->h:Z

    if-eqz v4, :cond_1

    iget v4, p0, Lc/f;->m:I

    int-to-float v5, v4

    mul-float/2addr v5, v3

    add-float v8, v5, v2

    mul-float v9, v1, v3

    int-to-float v5, v4

    const v6, 0x3ee147ae    # 0.44f

    mul-float/2addr v5, v6

    iget-object v6, p0, Lc/f;->d:Landroid/graphics/Paint;

    invoke-virtual {p1, v8, v9, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v6, p0, Lc/f;->i:I

    rem-int/lit8 v6, v6, 0xc

    int-to-float v6, v6

    iget v7, p0, Lc/f;->j:I

    int-to-float v7, v7

    const/high16 v13, 0x42700000    # 60.0f

    div-float/2addr v7, v13

    add-float/2addr v7, v6

    const/high16 v6, 0x41f00000    # 30.0f

    mul-float v10, v7, v6

    const v6, 0x3f051eb8    # 0.52f

    mul-float v11, v5, v6

    const/high16 v12, 0x40400000    # 3.0f

    move-object v6, p0

    move-object v7, p1

    invoke-virtual/range {v6 .. v12}, Lc/f;->b(Landroid/graphics/Canvas;FFFFF)V

    iget p0, v6, Lc/f;->j:I

    int-to-float p0, p0

    iget p1, v6, Lc/f;->k:I

    int-to-float p1, p1

    div-float/2addr p1, v13

    add-float/2addr p1, p0

    const/high16 p0, 0x40c00000    # 6.0f

    mul-float v10, p1, p0

    const p0, 0x3f47ae14    # 0.78f

    mul-float v11, v5, p0

    const/high16 v12, 0x40000000    # 2.0f

    invoke-virtual/range {v6 .. v12}, Lc/f;->b(Landroid/graphics/Canvas;FFFFF)V

    add-int/2addr v4, v0

    int-to-float p0, v4

    add-float/2addr v2, p0

    goto :goto_0

    :cond_1
    move-object v6, p0

    move-object v7, p1

    :goto_0
    iget v4, v6, Lc/f;->o:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_4

    iget v4, v6, Lc/f;->m:I

    int-to-float v5, v4

    mul-float/2addr v5, v3

    add-float v8, v5, v2

    mul-float v9, v1, v3

    int-to-float v5, v4

    const v10, 0x3ee147ae    # 0.44f

    mul-float/2addr v5, v10

    iget-object v10, v6, Lc/f;->d:Landroid/graphics/Paint;

    invoke-virtual {v7, v8, v9, v5, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v10, v6, Lc/f;->p:I

    if-gez v10, :cond_2

    const/4 v10, 0x0

    :cond_2
    const/16 v11, 0xf0

    if-le v10, v11, :cond_3

    move v10, v11

    :cond_3
    int-to-float v10, v10

    const/high16 v11, 0x43700000    # 240.0f

    div-float/2addr v10, v11

    const/high16 v11, 0x43870000    # 270.0f

    mul-float/2addr v10, v11

    const/high16 v11, 0x43610000    # 225.0f

    add-float/2addr v10, v11

    const v11, 0x3f47ae14    # 0.78f

    mul-float v11, v5, v11

    const/high16 v12, 0x40200000    # 2.5f

    invoke-virtual/range {v6 .. v12}, Lc/f;->b(Landroid/graphics/Canvas;FFFFF)V

    add-int/2addr v4, v0

    int-to-float v4, v4

    add-float/2addr v2, v4

    :cond_4
    iget-object p0, v6, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_5

    iget-object p0, v6, Lc/f;->c:Landroid/graphics/Paint;

    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v0

    mul-float/2addr v1, v3

    sub-float/2addr v1, v0

    iget-object p1, v6, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {v7, p1, v2, v1, p0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_5
    :goto_1
    return-void
.end method

.method public final onMeasure(II)V
    .locals 6

    iget-object p1, p0, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    iget-object p2, p0, Lc/f;->c:Landroid/graphics/Paint;

    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    :goto_0
    invoke-virtual {p2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p2

    iget-object v0, p0, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    move p2, v1

    goto :goto_1

    :cond_1
    iget v0, p2, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p2, p2, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p2

    :goto_1
    iget v0, p0, Lc/f;->l:I

    mul-int/lit8 v2, v0, 0x2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr p1, v2

    iget-boolean v2, p0, Lc/f;->h:Z

    iget v3, p0, Lc/f;->m:I

    if-eqz v2, :cond_3

    iget-object v2, p0, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    move v2, v0

    :goto_2
    add-int/2addr v2, v3

    goto :goto_3

    :cond_3
    move v2, v1

    :goto_3
    add-int/2addr p1, v2

    iget v2, p0, Lc/f;->o:I

    const/4 v4, 0x2

    if-ne v2, v4, :cond_5

    iget-object v2, p0, Lc/f;->g:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    move v2, v1

    goto :goto_4

    :cond_4
    move v2, v0

    :goto_4
    add-int/2addr v2, v3

    add-int/2addr p1, v2

    :cond_5
    iget v4, p0, Lc/f;->o:I

    const/4 v5, 0x1

    if-ne v4, v5, :cond_6

    move v2, v0

    goto :goto_5

    :cond_6
    mul-int/lit8 v2, v0, 0x2

    :goto_5
    iget-boolean v5, p0, Lc/f;->h:Z

    if-nez v5, :cond_7

    const/4 v5, 0x2

    if-ne v4, v5, :cond_8

    :cond_7
    move v1, v3

    :cond_8
    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/2addr p2, v2

    mul-int/lit8 v1, v0, 0x4

    invoke-static {p1, v1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/4 v5, 0x1

    if-ne v4, v5, :cond_9

    mul-int/lit8 v0, v0, 0x3

    goto :goto_6

    :cond_9
    mul-int/lit8 v0, v0, 0x4

    :goto_6
    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method
