.class public final Lc/m;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public final c:Landroid/graphics/Paint;

.field public final d:Landroid/text/TextPaint;

.field public final e:Landroid/graphics/Paint;

.field public final f:Landroid/text/TextPaint;

.field public final g:Landroid/graphics/Paint;

.field public final h:Landroid/graphics/Paint;

.field public final i:Landroid/graphics/RectF;

.field public final j:Landroid/graphics/RectF;

.field public final k:Landroid/graphics/RectF;

.field public final l:Landroid/graphics/RectF;

.field public final m:Landroid/graphics/Path;

.field public final n:Landroid/graphics/Path;

.field public o:Lc/w;

.field public p:Lc/t;

.field public q:Ljava/lang/String;

.field public r:Ljava/lang/String;

.field public s:Ljava/lang/String;

.field public t:Ljava/lang/String;

.field public u:Z

.field public v:Z

.field public w:Z

.field public x:I

.field public y:I

.field public z:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc/w;)V
    .locals 7

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lc/m;->a:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lc/m;->b:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lc/m;->c:Landroid/graphics/Paint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lc/m;->d:Landroid/text/TextPaint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lc/m;->e:Landroid/graphics/Paint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lc/m;->f:Landroid/text/TextPaint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lc/m;->g:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v4, p0, Lc/m;->h:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lc/m;->i:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lc/m;->j:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lc/m;->k:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lc/m;->l:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lc/m;->m:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lc/m;->n:Landroid/graphics/Path;

    const-string v0, "D4 TRAINER"

    iput-object v0, p0, Lc/m;->q:Ljava/lang/String;

    iput-object v0, p0, Lc/m;->r:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lc/m;->s:Ljava/lang/String;

    iput-object v0, p0, Lc/m;->t:Ljava/lang/String;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lc/m;->u:Z

    iput-boolean v0, p0, Lc/m;->v:Z

    iput-boolean v0, p0, Lc/m;->w:Z

    iput v0, p0, Lc/m;->x:I

    const/4 v5, -0x1

    iput v5, p0, Lc/m;->y:I

    iput v5, p0, Lc/m;->z:I

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v6, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    invoke-virtual {p0, p2, v0}, Lc/m;->a(Lc/w;Z)V

    return-void
.end method


# virtual methods
.method public final a(Lc/w;Z)V
    .locals 5

    iput-object p1, p0, Lc/m;->o:Lc/w;

    iput-boolean p2, p0, Lc/m;->w:Z

    iget-object p2, p1, Lc/w;->x:Landroid/graphics/Typeface;

    iget-object v0, p0, Lc/m;->d:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget p2, p1, Lc/w;->o:F

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v1, p1, Lc/w;->a:Lg/a;

    iget v2, v1, Lg/a;->d:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p1, Lc/w;->x:Landroid/graphics/Typeface;

    iget-object v2, p0, Lc/m;->e:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget v0, v1, Lg/a;->e:I

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr p2, v0

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {v2, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p2, p1, Lc/w;->w:Landroid/graphics/Typeface;

    iget-object v0, p0, Lc/m;->f:Landroid/text/TextPaint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget p2, p1, Lc/w;->p:F

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget p2, v1, Lg/a;->n:I

    iget v2, v1, Lg/a;->b:I

    const-wide/high16 v3, 0x4008000000000000L    # 3.0

    invoke-static {p2, v2, v3, v4}, La/i;->L(IID)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lc/m;->b:Landroid/graphics/Paint;

    iget v0, v1, Lg/a;->q:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget p2, v1, Lg/a;->q:I

    iget-object v0, p0, Lc/m;->c:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget p2, p1, Lc/w;->j:I

    int-to-float p2, p2

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget p2, v1, Lg/a;->d:I

    iget-object v0, p0, Lc/m;->g:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, p1, Lc/w;->b:F

    const p2, 0x4019999a    # 2.4f

    mul-float/2addr p1, p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lc/m;->o:Lc/w;

    invoke-static {p0, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->polishHeaderPaint(Lc/m;Lc/w;)V

    const/4 p1, -0x1

    iput p1, p0, Lc/m;->y:I

    invoke-virtual {p0}, Lc/m;->c()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b(FF)I
    .locals 1

    iget-object v0, p0, Lc/m;->l:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x3

    return p0

    :cond_0
    iget-object v0, p0, Lc/m;->k:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 p0, 0x2

    return p0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/TrainerUiStyle;->hitTestHeaderSearch(Lc/m;FF)Z

    move-result v0

    if-eqz v0, :cond_not_hdr_search

    const/4 p0, 0x5

    return p0

    :cond_not_hdr_search
    iget-boolean v0, p0, Lc/m;->u:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/m;->j:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    iget-boolean p0, p0, Lc/m;->v:Z

    if-eqz p0, :cond_3

    const/4 p0, 0x4

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Lc/m;->o:Lc/w;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, v0, Lc/w;->c:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/m;->q:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/m;->q:Ljava/lang/String;

    :goto_0
    iget-boolean v1, p0, Lc/m;->v:Z

    if-eqz v1, :cond_2

    iget-object v0, p0, Lc/m;->q:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 Peek"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_2
    iget-object v1, p0, Lc/m;->o:Lc/w;

    iget v2, v1, Lc/w;->d:I

    int-to-float v2, v2

    iget v1, v1, Lc/w;->n:I

    int-to-float v1, v1

    iget-boolean v3, p0, Lc/m;->u:Z

    if-eqz v3, :cond_3

    const v3, 0x404ccccd    # 3.2f

    goto :goto_1

    :cond_3
    const v3, 0x40133333    # 2.3f

    :goto_1
    mul-float/2addr v1, v3

    sub-float/2addr v2, v1

    const/high16 v1, 0x42700000    # 60.0f

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget-object v2, p0, Lc/m;->d:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v2, v1, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/m;->r:Ljava/lang/String;

    iget-object v0, p0, Lc/m;->s:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    iget-boolean v0, p0, Lc/m;->v:Z

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lc/m;->s:Ljava/lang/String;

    iget-object v2, p0, Lc/m;->f:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->START:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v0, v2, v1, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/m;->t:Ljava/lang/String;

    return-void

    :cond_5
    :goto_2
    iget-boolean v0, p0, Lc/m;->v:Z

    if-eqz v0, :cond_6

    const-string v0, "Tap to expand"

    goto :goto_3

    :cond_6
    const-string v0, ""

    :goto_3
    iput-object v0, p0, Lc/m;->t:Ljava/lang/String;

    return-void
.end method

.method public final d(Ljava/lang/String;Ljava/lang/String;ZZ)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const-string p1, "D4 TRAINER"

    :cond_1
    iput-object p1, p0, Lc/m;->q:Ljava/lang/String;

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    const-string p2, ""

    :goto_0
    iput-object p2, p0, Lc/m;->s:Ljava/lang/String;

    if-eqz p3, :cond_3

    if-nez p4, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    iput-boolean p1, p0, Lc/m;->u:Z

    iput-boolean p4, p0, Lc/m;->v:Z

    const/4 p1, -0x1

    iput p1, p0, Lc/m;->y:I

    invoke-virtual {p0}, Lc/m;->c()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->drawModernHeader(Lc/m;Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    iget-object p2, p0, Lc/m;->o:Lc/w;

    if-eqz p2, :cond_0

    iget p1, p2, Lc/w;->d:I

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    :goto_0
    iget-object p2, p0, Lc/m;->o:Lc/w;

    if-eqz p2, :cond_1

    iget p2, p2, Lc/w;->e:I

    goto :goto_1

    :cond_1
    const/16 p2, 0x78

    :goto_1
    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_8

    const/4 v4, 0x0

    const/4 v5, 0x3

    const/4 v6, 0x2

    if-eq v2, v3, :cond_3

    if-eq v2, v6, :cond_1

    if-eq v2, v5, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    iput v4, p0, Lc/m;->x:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return v3

    :cond_1
    invoke-virtual {p0, v0, v1}, Lc/m;->b(FF)I

    move-result p1

    iget v0, p0, Lc/m;->x:I

    if-eq p1, v0, :cond_2

    iput p1, p0, Lc/m;->x:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2
    return v3

    :cond_3
    invoke-virtual {p0, v0, v1}, Lc/m;->b(FF)I

    move-result p1

    iget v0, p0, Lc/m;->x:I

    iput v4, p0, Lc/m;->x:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    if-eqz p1, :cond_7

    if-ne p1, v0, :cond_7

    iget-object v0, p0, Lc/m;->p:Lc/t;

    if-eqz v0, :cond_7

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    if-ne p1, v3, :cond_4

    iget-boolean v0, p0, Lc/m;->u:Z

    if-eqz v0, :cond_4

    iget-object p0, p0, Lc/m;->p:Lc/t;

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    invoke-virtual {p0}, Lc/v;->o()V

    invoke-static {p0}, Lc/v;->b(Lc/v;)V

    goto :goto_1

    :cond_4
    if-eq p1, v6, :cond_6

    const/4 v0, 0x4

    if-ne p1, v0, :cond_5

    goto :goto_0

    :cond_5
    if-ne p1, v5, :cond_hdr_search_chk

    iget-object p0, p0, Lc/m;->p:Lc/t;

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    invoke-virtual {p0}, Lc/v;->o()V

    invoke-virtual {p0}, Lc/v;->g()V

    goto :goto_1

    :cond_hdr_search_chk
    const/4 v0, 0x5

    if-ne p1, v0, :cond_7

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->onHeaderSearchClick(Lc/m;)V

    goto :goto_1

    :cond_6
    :goto_0
    iget-object p0, p0, Lc/m;->p:Lc/t;

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    invoke-virtual {p0}, Lc/v;->o()V

    iget-boolean p1, p0, Lc/v;->v:Z

    xor-int/2addr p1, v3

    invoke-virtual {p0, p1}, Lc/v;->t(Z)V

    :cond_7
    :goto_1
    return v3

    :cond_8
    invoke-virtual {p0, v0, v1}, Lc/m;->b(FF)I

    move-result p1

    iput p1, p0, Lc/m;->x:I

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return v3
.end method
