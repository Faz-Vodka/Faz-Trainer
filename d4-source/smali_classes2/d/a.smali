.class public final Ld/a;
.super Landroid/view/View;
.source "SourceFile"


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public final c:Landroid/graphics/Paint;

.field public final d:Landroid/graphics/RectF;

.field public final e:Landroid/os/Handler;

.field public final f:I

.field public g:Lc/t;

.field public h:I

.field public i:I

.field public j:I

.field public k:I

.field public l:Z

.field public m:Z

.field public n:F

.field public o:F

.field public p:I

.field public q:I

.field public r:I

.field public s:I

.field public t:Z

.field public final u:La/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLg/a;)V
    .locals 6

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Ld/a;->a:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Ld/a;->b:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Ld/a;->c:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/RectF;

    invoke-direct {v4}, Landroid/graphics/RectF;-><init>()V

    iput-object v4, p0, Ld/a;->d:Landroid/graphics/RectF;

    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v4, p0, Ld/a;->e:Landroid/os/Handler;

    iput v1, p0, Ld/a;->h:I

    const/16 v4, 0xe6

    iput v4, p0, Ld/a;->k:I

    new-instance v4, La/a;

    const/4 v5, 0x2

    invoke-direct {v4, p0, v5}, La/a;-><init>(Ljava/lang/Object;I)V

    iput-object v4, p0, Ld/a;->u:La/a;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    iput p1, p0, Ld/a;->f:I

    iput-boolean p2, p0, Ld/a;->l:Z

    sget-object p1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object p1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const-string p1, "sans-serif-medium"

    invoke-static {p1, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const p1, 0x3d75c28f    # 0.06f

    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    const-string p1, "D4 TRAINER Toggle"

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0, p3, p2}, Ld/a;->a(Lg/a;Z)V

    return-void
.end method


# virtual methods
.method public final a(Lg/a;Z)V
    .locals 2

    if-nez p1, :cond_0

    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object p1

    :cond_0
    iput-boolean p2, p0, Ld/a;->l:Z

    iget p2, p1, Lg/a;->H:I

    iput p2, p0, Ld/a;->h:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    iget v0, p1, Lg/a;->A:I

    int-to-float v0, v0

    invoke-static {p2, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Ld/a;->i:I

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    iget v0, p1, Lg/a;->F:I

    int-to-float v0, v0

    invoke-static {p2, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    iput p2, p0, Ld/a;->j:I

    iget-object p2, p0, Ld/a;->a:Landroid/graphics/Paint;

    iget v0, p1, Lg/a;->B:I

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget p2, p1, Lg/a;->B:I

    ushr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    iput p2, p0, Ld/a;->k:I

    iget p2, p1, Lg/a;->D:I

    iget-object v0, p0, Ld/a;->b:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget p2, p0, Ld/a;->j:I

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget p1, p1, Lg/a;->C:I

    iget-object p2, p0, Ld/a;->c:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p1, v0}, La/i;->J(Landroid/content/Context;F)F

    move-result p1

    iget v0, p0, Ld/a;->i:I

    int-to-float v0, v0

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v0, v1

    invoke-static {p1, v0}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    invoke-virtual {p0}, Ld/a;->c()V

    invoke-virtual {p0}, Landroid/view/View;->requestLayout()V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public final b()I
    .locals 2

    iget v0, p0, Ld/a;->h:I

    const/4 v1, 0x3

    iget p0, p0, Ld/a;->i:I

    if-ne v0, v1, :cond_0

    int-to-float p0, p0

    const/high16 v0, 0x3fa00000    # 1.25f

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    :cond_0
    return p0
.end method

.method public final c()V
    .locals 4

    iget-object v0, p0, Ld/a;->e:Landroid/os/Handler;

    iget-object v1, p0, Ld/a;->u:La/a;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-boolean v2, p0, Ld/a;->l:Z

    if-eqz v2, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result p0

    if-eqz p0, :cond_0

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public final onAttachedToWindow()V
    .locals 3

    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    iget-boolean v0, p0, Ld/a;->l:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Ld/a;->e:Landroid/os/Handler;

    iget-object p0, p0, Ld/a;->u:La/a;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const-wide/16 v1, 0xfa0

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method public final onDetachedFromWindow()V
    .locals 2

    iget-object v0, p0, Ld/a;->e:Landroid/os/Handler;

    iget-object v1, p0, Ld/a;->u:La/a;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Ld/a;->g:Lc/t;

    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    return-void
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->drawModernFloatingOrb(Ld/a;Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final onMeasure(II)V
    .locals 0

    invoke-virtual {p0}, Ld/a;->b()I

    move-result p1

    iget p2, p0, Ld/a;->i:I

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 11

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_f

    const/4 v4, 0x2

    if-eq v0, v2, :cond_4

    if-eq v0, v4, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0

    :cond_0
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->onToggleDragEnd()V

    iput-boolean v3, p0, Ld/a;->m:Z

    iput-boolean v3, p0, Ld/a;->t:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    invoke-virtual {p0}, Ld/a;->c()V

    return v2

    :cond_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v3, p0, Ld/a;->n:F

    sub-float/2addr v0, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v3, p0, Ld/a;->o:F

    sub-float/2addr p1, v3

    iget-boolean v3, p0, Ld/a;->t:Z

    if-nez v3, :cond_2

    iget v3, p0, Ld/a;->f:I

    int-to-float v3, v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(FF)F

    move-result v1

    mul-float v3, v0, v0

    mul-float v4, p1, p1

    add-float/2addr v4, v3

    mul-float/2addr v1, v1

    cmpl-float v1, v4, v1

    if-lez v1, :cond_2

    iput-boolean v2, p0, Ld/a;->t:Z

    :cond_2
    iget-boolean v1, p0, Ld/a;->t:Z

    if-eqz v1, :cond_3

    iget-object v1, p0, Ld/a;->g:Lc/t;

    if-eqz v1, :cond_3

    iget v1, p0, Ld/a;->p:I

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-int/2addr v0, v1

    iput v0, p0, Ld/a;->r:I

    iget v0, p0, Ld/a;->q:I

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    add-int/2addr p1, v0

    iput p1, p0, Ld/a;->s:I

    iget-object v0, p0, Ld/a;->g:Lc/t;

    iget p0, p0, Ld/a;->r:I

    iget-object v0, v0, Lc/t;->a:Ljava/lang/Object;

    check-cast v0, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0, p0, p1}, Lcom/d4trainer/perf/PerfRuntime;->onToggleDragMove(Lcom/d4trainer/overlay/TrainerOverlayService;II)V

    :cond_3
    return v2

    :cond_4
    iput-boolean v3, p0, Ld/a;->m:Z

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    iget-boolean p1, p0, Ld/a;->t:Z

    if-nez p1, :cond_7

    invoke-super {p0}, Landroid/view/View;->performClick()Z

    iget-object p1, p0, Ld/a;->g:Lc/t;

    if-eqz p1, :cond_e

    iget-object p1, p1, Lc/t;->a:Ljava/lang/Object;

    check-cast p1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p1}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->m(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    goto/16 :goto_5

    :cond_5
    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;

    move-result-object v0

    check-cast v0, Lc/v;

    iget-boolean v0, v0, Lc/v;->u:Z

    if-eqz v0, :cond_6

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->j(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    goto/16 :goto_5

    :cond_6
    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->k(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    goto/16 :goto_5

    :cond_7
    iget-object p1, p0, Ld/a;->g:Lc/t;

    if-eqz p1, :cond_e

    iget v0, p0, Ld/a;->r:I

    iget v1, p0, Ld/a;->s:I

    iget-object p1, p1, Lc/t;->a:Ljava/lang/Object;

    check-cast p1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->h(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/a;

    move-result-object v5

    if-eqz v5, :cond_e

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->g(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v5

    if-nez v5, :cond_8

    goto/16 :goto_5

    :cond_8
    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->i(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager;

    move-result-object v5

    invoke-static {p1, v5}, La/i;->O(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object v5

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->h(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/a;

    move-result-object v6

    invoke-virtual {v6}, Ld/a;->b()I

    move-result v6

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->h(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/a;

    move-result-object v7

    iget v7, v7, Ld/a;->i:I

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->f(Lcom/d4trainer/overlay/TrainerOverlayService;)Lf/a;

    move-result-object v8

    const-string v9, "edge_snap_v2"

    invoke-virtual {v8, v9, v3}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v8

    iget v9, v5, Ld/h;->a:I

    if-eqz v8, :cond_9

    invoke-static {v0, v1, v5, v6, v7}, La/i;->P(IILd/h;II)Ld/f;

    move-result-object v4

    goto :goto_0

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    nop

    :cond_9
    invoke-static {v0, v1, v5, v6, v7}, La/i;->l(IILd/h;II)Ld/f;

    move-result-object v4

    :goto_0
    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->g(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v1, v4, Ld/f;->a:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->g(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    iget v4, v4, Ld/f;->b:I

    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->h(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/a;

    move-result-object v0

    iput v1, v0, Ld/a;->r:I

    iput v4, v0, Ld/a;->s:I

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->l(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    invoke-static {v1, v4, v5, v6, v7}, La/i;->l(IILd/h;II)Ld/f;

    move-result-object v0

    invoke-virtual {v5}, Ld/h;->b()I

    move-result v1

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    sub-int/2addr v1, v4

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v5}, Ld/h;->a()I

    move-result v4

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    sub-int/2addr v4, v6

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const/4 v6, 0x0

    if-nez v1, :cond_a

    move v7, v6

    goto :goto_1

    :cond_a
    iget v7, v0, Ld/f;->a:I

    sub-int/2addr v7, v9

    int-to-float v7, v7

    int-to-float v1, v1

    div-float/2addr v7, v1

    :goto_1
    if-nez v4, :cond_b

    goto :goto_2

    :cond_b
    iget v0, v0, Ld/f;->b:I

    iget v1, v5, Ld/h;->b:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    int-to-float v1, v4

    div-float v6, v0, v1

    :goto_2
    invoke-static {v7}, La/i;->j(F)F

    move-result v0

    invoke-static {v6}, La/i;->j(F)F

    move-result v1

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->f(Lcom/d4trainer/overlay/TrainerOverlayService;)Lf/a;

    move-result-object v4

    invoke-virtual {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {p1}, Lcom/d4trainer/overlay/TrainerOverlayService;->i(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager;

    move-result-object p1

    invoke-static {v5, p1}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result p1

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz p1, :cond_c

    const-string v5, "toggle_land_x"

    goto :goto_3

    :cond_c
    const-string v5, "toggle_port_x"

    :goto_3
    if-eqz p1, :cond_d

    const-string p1, "toggle_land_y"

    goto :goto_4

    :cond_d
    const-string p1, "toggle_port_y"

    :goto_4
    iget-object v4, v4, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-static {v0}, La/i;->j(F)F

    move-result v0

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {v1}, La/i;->j(F)F

    move-result v1

    invoke-interface {v0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_e
    :goto_5
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->onToggleDragEnd()V

    iput-boolean v3, p0, Ld/a;->t:Z

    invoke-virtual {p0}, Ld/a;->c()V

    return v2

    :cond_f
    invoke-static {p0}, Lcom/d4trainer/perf/PerfRuntime;->onToggleDragStart(Ld/a;)V

    iput-boolean v2, p0, Ld/a;->m:Z

    iput-boolean v3, p0, Ld/a;->t:Z

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Ld/a;->n:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Ld/a;->o:F

    iget p1, p0, Ld/a;->r:I

    iput p1, p0, Ld/a;->p:I

    iget p1, p0, Ld/a;->s:I

    iput p1, p0, Ld/a;->q:I

    iget-object p1, p0, Ld/a;->e:Landroid/os/Handler;

    iget-object v0, p0, Ld/a;->u:La/a;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return v2
.end method

.method public final onWindowVisibilityChanged(I)V
    .locals 0

    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    if-eqz p1, :cond_0

    iget-object p1, p0, Ld/a;->g:Lc/t;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Ld/e;->a(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    iget-object p0, p0, Ld/a;->g:Lc/t;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string p1, "Overlay window hidden due to permission revocation; stopping service cleanly"

    invoke-static {p1}, La/i;->M(Ljava/lang/String;)V

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->m(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    :cond_0
    return-void
.end method
