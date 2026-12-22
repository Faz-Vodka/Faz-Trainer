.class public final synthetic Lc/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic a:Lc/c;


# direct methods
.method public synthetic constructor <init>(Lc/c;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lc/a;->a:Lc/c;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 5

    iget-object p0, p0, Lc/a;->a:Lc/c;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_5

    if-eq p1, v1, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_4

    return v0

    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v0, p0, Lc/c;->e:F

    sub-float/2addr p1, v0

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v2, p0, Lc/c;->f:F

    sub-float/2addr v0, v2

    iget-boolean v2, p0, Lc/c;->g:Z

    if-nez v2, :cond_1

    iget v2, p0, Lc/c;->c:I

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float v3, p1, p1

    mul-float v4, v0, v0

    add-float/2addr v4, v3

    mul-float/2addr v2, v2

    cmpl-float v2, v4, v2

    if-lez v2, :cond_1

    iput-boolean v1, p0, Lc/c;->g:Z

    :cond_1
    iget-boolean v2, p0, Lc/c;->g:Z

    if-eqz v2, :cond_3

    iget-object v2, p0, Lc/c;->d:Lc/u;

    if-eqz v2, :cond_3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    if-nez p1, :cond_2

    if-eqz v0, :cond_3

    :cond_2
    iget-object v3, v2, Lc/u;->c:Lc/v;

    iget v4, v3, Lc/v;->z:I

    add-int/2addr v4, p1

    iput v4, v3, Lc/v;->z:I

    iget p1, v3, Lc/v;->A:I

    add-int/2addr p1, v0

    iput p1, v3, Lc/v;->A:I

    iget-object p1, v2, Lc/u;->b:Ljava/lang/Object;

    check-cast p1, Ld/h;

    invoke-virtual {v3, p1}, Lc/v;->x(Ld/h;)V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lc/c;->e:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lc/c;->f:F

    :cond_3
    return v1

    :cond_4
    iput-boolean v0, p0, Lc/c;->g:Z

    return v1

    :cond_5
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iput p1, p0, Lc/c;->e:F

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lc/c;->f:F

    iput-boolean v0, p0, Lc/c;->g:Z

    return v1
.end method
