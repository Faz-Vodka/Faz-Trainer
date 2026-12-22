.class public final Lc/o;
.super Landroid/view/View;
.source "SourceFile"


# static fields
.field public static final i0:[C


# instance fields
.field public final A:I

.field public final B:I

.field public final C:I

.field public D:Lc/w;

.field public E:Lc/t;

.field public F:Ljava/util/List;

.field public final G:Ljava/util/HashSet;

.field public H:Ljava/lang/String;

.field public I:I

.field public J:I

.field public K:I

.field public L:I

.field public M:I

.field public N:I

.field public O:I

.field public final P:I

.field public Q:I

.field public R:I

.field public S:I

.field public T:F

.field public U:F

.field public V:F

.field public W:F

.field public final a:Landroid/graphics/Paint;

.field public a0:Landroid/view/VelocityTracker;

.field public final b:Landroid/graphics/Paint;

.field public b0:F

.field public final c:Landroid/graphics/Paint;

.field public c0:F

.field public final d:Landroid/graphics/Paint;

.field public d0:F

.field public final e:Landroid/graphics/Paint;

.field public e0:F

.field public final f:Landroid/graphics/Paint;

.field public f0:I

.field public final g:Landroid/graphics/Paint;

.field public g0:I

.field public final h:Landroid/text/TextPaint;

.field public h0:I

.field public final i:Landroid/text/TextPaint;

.field public final j:Landroid/graphics/Paint;

.field public final k:Landroid/graphics/Paint;

.field public final l:Landroid/graphics/Paint;

.field public final m:Landroid/graphics/Paint;

.field public final n:Landroid/graphics/Paint;

.field public final o:Landroid/graphics/Paint;

.field public final p:Landroid/graphics/Paint;

.field public final q:Landroid/graphics/Paint;

.field public final r:Landroid/graphics/Paint;

.field public final s:Landroid/graphics/RectF;

.field public final t:Landroid/graphics/RectF;

.field public final u:Landroid/graphics/Path;

.field public final v:Landroid/graphics/Path;

.field public final w:[C

.field public final x:[C

.field public final y:[F

.field public final z:Landroid/widget/OverScroller;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "0123456789ABCDEF"

    invoke-virtual {v0}, Ljava/lang/String;->toCharArray()[C

    move-result-object v0

    sput-object v0, Lc/o;->i0:[C

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lc/w;)V
    .locals 9

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lc/o;->a:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lc/o;->b:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lc/o;->c:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lc/o;->d:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lc/o;->e:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lc/o;->f:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lc/o;->g:Landroid/graphics/Paint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lc/o;->h:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lc/o;->i:Landroid/text/TextPaint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lc/o;->j:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lc/o;->k:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lc/o;->l:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lc/o;->m:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lc/o;->n:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lc/o;->o:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lc/o;->p:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6}, Landroid/graphics/Paint;-><init>()V

    iput-object v6, p0, Lc/o;->q:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lc/o;->r:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, p0, Lc/o;->s:Landroid/graphics/RectF;

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, p0, Lc/o;->t:Landroid/graphics/RectF;

    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iput-object v7, p0, Lc/o;->u:Landroid/graphics/Path;

    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iput-object v7, p0, Lc/o;->v:Landroid/graphics/Path;

    const/16 v7, 0x80

    new-array v7, v7, [C

    iput-object v7, p0, Lc/o;->w:[C

    const/16 v7, 0x40

    new-array v7, v7, [C

    iput-object v7, p0, Lc/o;->x:[C

    new-array v1, v1, [F

    iput-object v1, p0, Lc/o;->y:[F

    sget-object v1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object v1, p0, Lc/o;->F:Ljava/util/List;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    iput-object v1, p0, Lc/o;->G:Ljava/util/HashSet;

    const-string v1, "No options available"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lc/o;->H:Ljava/lang/String;

    const/4 v1, 0x0

    iput v1, p0, Lc/o;->I:I

    const/4 v7, -0x1

    iput v7, p0, Lc/o;->J:I

    iput v1, p0, Lc/o;->K:I

    iput v1, p0, Lc/o;->L:I

    iput v7, p0, Lc/o;->M:I

    iput v7, p0, Lc/o;->N:I

    const v8, -0x1d1710

    iput v8, p0, Lc/o;->O:I

    const v8, -0x2688fa

    iput v8, p0, Lc/o;->P:I

    iput v7, p0, Lc/o;->Q:I

    const v8, -0xe0d8c9

    iput v8, p0, Lc/o;->R:I

    const v8, -0xd1c5b0

    iput v8, p0, Lc/o;->S:I

    iput v1, p0, Lc/o;->f0:I

    iput v7, p0, Lc/o;->g0:I

    iput v1, p0, Lc/o;->h0:I

    new-instance v1, Landroid/widget/OverScroller;

    invoke-direct {v1, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lc/o;->z:Landroid/widget/OverScroller;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v1

    iput v1, p0, Lc/o;->A:I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result v1

    iput v1, p0, Lc/o;->B:I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p1

    iput p1, p0, Lc/o;->C:I

    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p0, p2}, Lc/o;->a(Lc/w;)V

    return-void
.end method

.method public static m(Le/d;)Z
    .locals 2

    iget v0, p0, Le/d;->f:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public final a(Lc/w;)V
    .locals 10

    iput-object p1, p0, Lc/o;->D:Lc/w;

    iget-object v0, p1, Lc/w;->a:Lg/a;

    iget v0, v0, Lg/a;->h:I

    iget-object v1, p0, Lc/o;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p1, Lc/w;->a:Lg/a;

    invoke-virtual {v0}, Lg/a;->i()Z

    move-result v1

    if-eqz v1, :cond_0

    const/high16 v2, 0x1a000000

    goto :goto_0

    :cond_0
    const v2, 0x1effffff

    :goto_0
    iget-object v3, p0, Lc/o;->e:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v1, :cond_1

    const v2, -0x1d1710

    goto :goto_1

    :cond_1
    const v2, -0xe1d9ca

    :goto_1
    iput v2, p0, Lc/o;->R:I

    if-eqz v1, :cond_2

    const v2, -0x342a1f

    goto :goto_2

    :cond_2
    const v2, -0xcec2ac

    :goto_2
    iput v2, p0, Lc/o;->S:I

    iget v2, v0, Lg/a;->q:I

    iget-object v3, p0, Lc/o;->g:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, p1, Lc/w;->j:I

    int-to-float v2, v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v2, p0, Lc/o;->h:Landroid/text/TextPaint;

    iget-object v3, p1, Lc/w;->w:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v4, p1, Lc/w;->q:F

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v5, p0, Lc/o;->i:Landroid/text/TextPaint;

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v3, p1, Lc/w;->r:F

    invoke-virtual {v5, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v3, p0, Lc/o;->j:Landroid/graphics/Paint;

    iget-object v6, p1, Lc/w;->x:Landroid/graphics/Typeface;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v7, 0x3f8f5c29    # 1.12f

    mul-float/2addr v7, v4

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v7, p0, Lc/o;->l:Landroid/graphics/Paint;

    invoke-virtual {v7, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v8, p1, Lc/w;->u:F

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v8, p0, Lc/o;->r:Landroid/graphics/Paint;

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v6, 0x3f866666    # 1.05f

    mul-float/2addr v4, v6

    invoke-virtual {v8, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v4, p0, Lc/o;->d:Landroid/graphics/Paint;

    iget v6, v0, Lg/a;->n:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, p1, Lc/w;->b:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v6, p1, v4

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget-object v6, p0, Lc/o;->c:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v4, v0, Lg/a;->n:I

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    const v4, 0x3fe66666    # 1.8f

    mul-float/2addr p1, v4

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v4, p0, Lc/o;->n:Landroid/graphics/Paint;

    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget p1, v0, Lg/a;->q:I

    if-eqz v1, :cond_3

    const/16 v1, 0xb4

    goto :goto_3

    :cond_3
    const/16 v1, 0x78

    :goto_3
    invoke-static {p1, v1}, La/i;->N(II)I

    move-result p1

    iget-object v1, p0, Lc/o;->q:Landroid/graphics/Paint;

    invoke-virtual {v1, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, v0, Lg/a;->o:I

    const/4 v1, -0x1

    const-wide/high16 v8, 0x4012000000000000L    # 4.5

    invoke-static {v1, p1, v8, v9}, La/i;->L(IID)I

    move-result p1

    iput p1, p0, Lc/o;->N:I

    iget p1, v0, Lg/a;->p:I

    invoke-static {v1, p1, v8, v9}, La/i;->L(IID)I

    move-result p1

    iput p1, p0, Lc/o;->O:I

    iget p1, p0, Lc/o;->P:I

    invoke-static {v1, p1, v8, v9}, La/i;->L(IID)I

    move-result p1

    iput p1, p0, Lc/o;->Q:I

    invoke-virtual {v2}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget v0, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v0, p1

    neg-float p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr p1, v0

    iput p1, p0, Lc/o;->T:F

    invoke-virtual {v5}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget v2, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, p1

    neg-float p1, v2

    mul-float/2addr p1, v0

    iput p1, p0, Lc/o;->U:F

    invoke-virtual {v3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget v2, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, p1

    neg-float p1, v2

    mul-float/2addr p1, v0

    iput p1, p0, Lc/o;->V:F

    invoke-virtual {v7}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget v2, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v2, p1

    neg-float p1, v2

    mul-float/2addr p1, v0

    iput p1, p0, Lc/o;->W:F

    iput v1, p0, Lc/o;->M:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onThemeChanged(Lc/o;)V

    invoke-virtual {p0}, Lc/o;->b()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->clampScroll(Lc/o;)V

    return-void
.end method

.method public final c()V
    .locals 2

    const/4 v0, -0x1

    iput v0, p0, Lc/o;->J:I

    const/4 v1, 0x0

    iput v1, p0, Lc/o;->K:I

    iput v1, p0, Lc/o;->f0:I

    iput v0, p0, Lc/o;->g0:I

    iput v1, p0, Lc/o;->h0:I

    iget-object v0, p0, Lc/o;->a0:Landroid/view/VelocityTracker;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 v0, 0x0

    iput-object v0, p0, Lc/o;->a0:Landroid/view/VelocityTracker;

    :cond_0
    return-void
.end method

.method public final computeScroll()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeScroll(Lc/o;)V

    return-void
.end method

.method public final d(IF)F
    .locals 5

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le/h;

    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lc/o;->D:Lc/w;

    iget v2, v1, Lc/w;->h:I

    iget v1, v1, Lc/w;->k:I

    int-to-float v3, v1

    iget v4, p1, Le/h;->e:I

    mul-int/2addr v4, v1

    int-to-float v1, v4

    const v4, 0x3f866666    # 1.05f

    mul-float/2addr v1, v4

    add-float/2addr v1, v3

    iget-object p1, p1, Le/h;->a:Le/d;

    invoke-static {p1}, Lc/o;->m(Le/d;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lc/o;->D:Lc/w;

    iget p1, p1, Lc/w;->n:I

    int-to-float p1, p1

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr p1, v3

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr p1, v3

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    add-float/2addr v1, p1

    iget-object p1, p0, Lc/o;->D:Lc/w;

    iget v3, p1, Lc/w;->k:I

    int-to-float v3, v3

    sub-float/2addr v0, v3

    int-to-float v2, v2

    const v3, 0x3f1eb852    # 0.62f

    mul-float/2addr v2, v3

    iget p1, p1, Lc/w;->b:F

    const/high16 v3, 0x42080000    # 34.0f

    mul-float/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    add-float/2addr v1, p1

    iget-object p0, p0, Lc/o;->D:Lc/w;

    iget p0, p0, Lc/w;->k:I

    int-to-float p0, p0

    const v2, 0x3f266666    # 0.65f

    mul-float/2addr p0, v2

    add-float/2addr v1, p0

    sub-float/2addr v0, p1

    sub-float/2addr v0, p0

    sub-float/2addr p2, v1

    const/high16 p0, 0x3f800000    # 1.0f

    sub-float/2addr v0, v1

    invoke-static {p0, v0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p2, p0

    return p2
.end method

.method public final e(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF)V
    .locals 8

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    iget-object v6, p0, Lc/o;->w:[C

    iget-object v7, p0, Lc/o;->y:[F

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    return-void
.end method

.method public final f(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF)V
    .locals 8

    move-object v0, p1

    move-object v1, p2

    move-object v2, p3

    move v3, p4

    move v4, p5

    move v5, p6

    iget-object v6, p0, Lc/o;->w:[C

    iget-object v7, p0, Lc/o;->y:[F

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    return-void
.end method

.method public final g(Landroid/graphics/Canvas;Ljava/lang/String;FFFII)F
    .locals 7

    iget-object v0, p0, Lc/o;->l:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget-object v2, p0, Lc/o;->D:Lc/w;

    iget v3, v2, Lc/w;->b:F

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr v3, v4

    add-float/2addr v3, v1

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr p5, v1

    iget v1, v2, Lc/w;->u:F

    const v2, 0x3fbd70a4    # 1.48f

    mul-float/2addr v1, v2

    invoke-static {p5, v1}, Ljava/lang/Math;->max(FF)F

    move-result p5

    sub-float v1, p3, v3

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v4, p5, v2

    sub-float v4, p4, v4

    iget-object v5, p0, Lc/o;->s:Landroid/graphics/RectF;

    add-float v6, v4, p5

    invoke-virtual {v5, v1, v4, p3, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object p3, p0, Lc/o;->k:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p6, 0x3ee66666    # 0.45f

    mul-float/2addr p5, p6

    invoke-virtual {p1, v5, p5, p5, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {v0, p7}, Landroid/graphics/Paint;->setColor(I)V

    mul-float/2addr v2, v3

    add-float/2addr v2, v1

    iget p0, p0, Lc/o;->W:F

    add-float/2addr p4, p0

    invoke-virtual {p1, p2, v2, p4, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return v3
.end method

.method public final h(Landroid/graphics/Canvas;Ljava/lang/String;FFIIZI)V
    .locals 0

    invoke-static/range {p0 .. p8}, Lcom/d4trainer/plus/TrainerUiStyle;->drawModernOptionControl(Lc/o;Landroid/graphics/Canvas;Ljava/lang/String;FFIIZI)V

    return-void
.end method

.method public final i()V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureSelectedVisible(Lc/o;)V

    return-void
.end method

.method public final j()I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeListViewportHeight(Lc/o;)I

    move-result p0

    return p0
.end method

.method public final k()Le/h;
    .locals 2

    iget v0, p0, Lc/o;->I:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    iget p0, p0, Lc/o;->I:I

    invoke-interface {v0, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/h;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public final l(IFF)I
    .locals 10

    if-ltz p1, :cond_b

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_b

    iget-object v0, p0, Lc/o;->D:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/h;

    iget-boolean v1, v0, Le/h;->b:Z

    if-nez v1, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lc/o;->D:Lc/w;

    iget v3, v2, Lc/w;->h:I

    iget v4, p0, Lc/o;->L:I

    int-to-float v4, v4

    add-float/2addr p3, v4

    mul-int/2addr p1, v3

    int-to-float p1, p1

    sub-float/2addr p3, p1

    iget p1, v0, Le/h;->e:I

    int-to-float p1, p1

    iget v2, v2, Lc/w;->k:I

    int-to-float v2, v2

    const v4, 0x3f866666    # 1.05f

    mul-float/2addr v4, v2

    mul-float/2addr v4, p1

    add-float/2addr v4, v2

    sub-float p1, v1, v2

    iget-object v0, v0, Le/h;->a:Le/d;

    invoke-static {v0}, Lc/o;->m(Le/d;)Z

    move-result v2

    const v5, 0x3f59999a    # 0.85f

    if-eqz v2, :cond_3

    iget-object v2, p0, Lc/o;->D:Lc/w;

    iget v2, v2, Lc/w;->n:I

    int-to-float v6, v2

    const v7, 0x3f666666    # 0.9f

    mul-float/2addr v6, v7

    mul-float/2addr v6, v5

    add-float/2addr v6, v4

    cmpg-float v6, p2, v6

    if-gtz v6, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    int-to-float v2, v2

    mul-float/2addr v2, v7

    const v6, 0x3f47ae14    # 0.78f

    mul-float/2addr v2, v6

    add-float/2addr v4, v2

    :cond_3
    const/4 v2, 0x4

    const v6, 0x3f1eb852    # 0.62f

    const v7, 0x3eeb851f    # 0.46f

    const/high16 v8, 0x41000000    # 8.0f

    iget v0, v0, Le/d;->f:I

    if-eq v0, v2, :cond_8

    const/4 v9, 0x5

    if-ne v0, v9, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x6

    if-ne v0, v1, :cond_b

    int-to-float v0, v3

    mul-float/2addr v7, v0

    cmpg-float p3, p3, v7

    if-gez p3, :cond_5

    const p0, 0x3fcccccd    # 1.6f

    mul-float/2addr v0, p0

    sub-float/2addr p1, v0

    cmpl-float p0, p2, p1

    if-ltz p0, :cond_b

    goto :goto_3

    :cond_5
    mul-float/2addr v0, v6

    iget-object p0, p0, Lc/o;->D:Lc/w;

    iget p0, p0, Lc/w;->b:F

    const/high16 p3, 0x42080000    # 34.0f

    mul-float/2addr p0, p3

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    add-float/2addr v4, p0

    add-float/2addr v4, v8

    cmpg-float p3, p2, v4

    if-gtz p3, :cond_6

    goto :goto_1

    :cond_6
    sub-float/2addr p1, p0

    sub-float/2addr p1, v8

    cmpl-float p0, p2, p1

    if-ltz p0, :cond_7

    goto :goto_2

    :cond_7
    return v9

    :cond_8
    :goto_0
    mul-float/2addr v1, v7

    int-to-float p3, v3

    const v0, 0x40433333    # 3.05f

    mul-float/2addr v0, p3

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    sub-float v1, p1, v0

    mul-float/2addr p3, v6

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, v3

    iget-object p0, p0, Lc/o;->D:Lc/w;

    iget p0, p0, Lc/w;->n:I

    int-to-float p0, p0

    mul-float/2addr p0, v5

    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    sub-float p3, v1, v8

    cmpl-float p3, p2, p3

    const/high16 v0, 0x40c00000    # 6.0f

    if-ltz p3, :cond_9

    add-float p3, v1, p0

    add-float/2addr p3, v0

    cmpg-float p3, p2, p3

    if-gtz p3, :cond_9

    :goto_1
    const/4 p0, 0x2

    return p0

    :cond_9
    sub-float/2addr p1, p0

    sub-float/2addr p1, v0

    cmpl-float p3, p2, p1

    if-ltz p3, :cond_a

    :goto_2
    const/4 p0, 0x3

    return p0

    :cond_a
    add-float/2addr v1, p0

    add-float/2addr v1, v0

    cmpl-float p0, p2, v1

    if-lez p0, :cond_b

    cmpg-float p0, p2, p1

    if-gez p0, :cond_b

    :goto_3
    return v2

    :cond_b
    :goto_4
    const/4 p0, 0x0

    return p0
.end method

.method public final n(I)V
    .locals 6

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget v1, p0, Lc/o;->I:I

    add-int/2addr v1, p1

    rem-int/2addr v1, v0

    add-int/2addr v1, v0

    rem-int/2addr v1, v0

    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/h;

    iget-object v3, v3, Le/h;->a:Le/d;

    iget v3, v3, Le/d;->f:I

    const/16 v4, 0xb

    const/4 v5, 0x1

    if-ne v3, v4, :cond_2

    add-int/lit8 v3, v2, 0x1

    if-ge v2, v0, :cond_2

    if-ltz p1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v5, -0x1

    :goto_1
    add-int/2addr v1, v5

    rem-int/2addr v1, v0

    add-int/2addr v1, v0

    rem-int/2addr v1, v0

    move v2, v3

    goto :goto_0

    :cond_2
    invoke-virtual {p0, v1, v5}, Lc/o;->r(IZ)V

    return-void
.end method

.method public final o(F)I
    .locals 2

    iget-object v0, p0, Lc/o;->D:Lc/w;

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget v0, p0, Lc/o;->L:I

    int-to-float v0, v0

    add-float/2addr p1, v0

    iget-object v0, p0, Lc/o;->D:Lc/w;

    iget v0, v0, Lc/w;->h:I

    int-to-float v0, v0

    div-float/2addr p1, v0

    float-to-int p1, p1

    if-ltz p1, :cond_1

    iget-object p0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    if-ge p1, p0, :cond_1

    return p1

    :cond_1
    :goto_0
    return v1
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    invoke-virtual {p0}, Lc/o;->c()V

    iget-object v0, p0, Lc/o;->z:Landroid/widget/OverScroller;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/OverScroller;->forceFinished(Z)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onDetached(Lc/o;)V

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onDraw(Lc/o;Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    iget-object p2, p0, Lc/o;->D:Lc/w;

    if-eqz p2, :cond_0

    iget p1, p2, Lc/w;->d:I

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    :goto_0
    invoke-virtual {p0}, Lc/o;->j()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onTouchEvent(Lc/o;Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public final p(Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "No options available"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    iput-object p1, p0, Lc/o;->H:Ljava/lang/String;

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final q(Ljava/util/List;II)V
    .locals 3

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    :goto_0
    iput-object p1, p0, Lc/o;->F:Ljava/util/List;

    iget-object p1, p0, Lc/o;->z:Landroid/widget/OverScroller;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/OverScroller;->forceFinished(Z)V

    const/4 p1, -0x1

    iput p1, p0, Lc/o;->J:I

    const/4 p1, 0x0

    iput p1, p0, Lc/o;->K:I

    iget-object v1, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    iput p1, p0, Lc/o;->I:I

    iput p1, p0, Lc/o;->L:I

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v0

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    iput p2, p0, Lc/o;->I:I

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lc/o;->L:I

    :goto_1
    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    iget v1, p0, Lc/o;->I:I

    iget v2, p0, Lc/o;->L:I

    invoke-static {p0, v0, v1, v2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onRowsChanged(Lc/o;Ljava/util/List;II)V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final r(IZ)V
    .locals 1

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    iget v0, p0, Lc/o;->I:I

    if-eq p1, v0, :cond_3

    iput p1, p0, Lc/o;->I:I

    if-eqz p2, :cond_1

    invoke-virtual {p0}, Lc/o;->i()V

    :cond_1
    iget-object p1, p0, Lc/o;->E:Lc/t;

    if-eqz p1, :cond_2

    iget p2, p0, Lc/o;->I:I

    iget-object v0, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le/h;

    iget-object p1, p1, Lc/t;->a:Ljava/lang/Object;

    check-cast p1, Lc/v;

    invoke-virtual {p1, p2, v0}, Lc/v;->y(ILe/h;)V

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void

    :cond_3
    if-eqz p2, :cond_4

    invoke-virtual {p0}, Lc/o;->i()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_4
    :goto_0
    return-void
.end method
