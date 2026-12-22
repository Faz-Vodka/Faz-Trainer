.class public final Lc/l;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public final c:Landroid/graphics/Paint;

.field public final d:Landroid/text/TextPaint;

.field public final e:Landroid/graphics/RectF;

.field public f:Lc/w;

.field public g:Ljava/lang/String;

.field public h:Ljava/lang/String;

.field public i:Ljava/lang/String;

.field public j:I

.field public k:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Lc/w;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lc/l;->a:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lc/l;->b:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lc/l;->c:Landroid/graphics/Paint;

    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, v0}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v1, p0, Lc/l;->d:Landroid/text/TextPaint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lc/l;->e:Landroid/graphics/RectF;

    const-string v0, "1 / 10"

    iput-object v0, p0, Lc/l;->g:Ljava/lang/String;

    const-string v0, ""

    iput-object v0, p0, Lc/l;->h:Ljava/lang/String;

    iput-object v0, p0, Lc/l;->i:Ljava/lang/String;

    const/4 v0, -0x1

    iput v0, p0, Lc/l;->j:I

    iput v0, p0, Lc/l;->k:I

    sget-object v0, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {p0, p2}, Lc/l;->a(Lc/w;)V

    return-void
.end method


# virtual methods
.method public final a(Lc/w;)V
    .locals 3

    iput-object p1, p0, Lc/l;->f:Lc/w;

    iget-object v0, p1, Lc/w;->a:Lg/a;

    iget v0, v0, Lg/a;->q:I

    iget-object v1, p0, Lc/l;->a:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p1, Lc/w;->w:Landroid/graphics/Typeface;

    iget-object v1, p0, Lc/l;->c:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget v0, p1, Lc/w;->s:F

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p1, Lc/w;->a:Lg/a;

    iget v2, v0, Lg/a;->t:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p1, Lc/w;->v:Landroid/graphics/Typeface;

    iget-object v2, p0, Lc/l;->d:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget p1, p1, Lc/w;->t:F

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget p1, v0, Lg/a;->v:I

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, -0x1

    iput p1, p0, Lc/l;->j:I

    invoke-virtual {p0}, Lc/l;->b()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lc/l;->f:Lc/w;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/l;->c:Landroid/graphics/Paint;

    iget-object v1, p0, Lc/l;->g:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget-object v1, p0, Lc/l;->f:Lc/w;

    iget v2, v1, Lc/w;->k:I

    int-to-float v3, v2

    add-float/2addr v0, v3

    iget v1, v1, Lc/w;->d:I

    int-to-float v1, v1

    int-to-float v2, v2

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    sub-float/2addr v1, v0

    const/high16 v0, 0x42200000    # 40.0f

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lc/l;->h:Ljava/lang/String;

    iget-object v2, p0, Lc/l;->d:Landroid/text/TextPaint;

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v1, v2, v0, v3}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lc/l;->i:Ljava/lang/String;

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->drawModernFooter(Lc/l;Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 1

    iget-object p2, p0, Lc/l;->f:Lc/w;

    if-eqz p2, :cond_0

    iget p1, p2, Lc/w;->d:I

    goto :goto_0

    :cond_0
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    :goto_0
    iget-object p2, p0, Lc/l;->f:Lc/w;

    if-eqz p2, :cond_1

    iget v0, p2, Lc/w;->j:I

    iget p2, p2, Lc/w;->i:I

    add-int/2addr v0, p2

    goto :goto_1

    :cond_1
    const/16 v0, 0x5a

    :goto_1
    invoke-virtual {p0, p1, v0}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->onFooterTouch(Lc/l;Landroid/view/MotionEvent;)Z

    move-result v0

    if-eqz v0, :cond_0

    return v0

    :cond_0
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method
