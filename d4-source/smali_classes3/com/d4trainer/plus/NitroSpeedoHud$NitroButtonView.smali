.class final Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;
.super Landroid/view/View;
.source "NitroSpeedoHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NitroButtonView"
.end annotation


# instance fields
.field private accentColor:I

.field private activeLit:Z

.field private activePointerId:I

.field private final bgFill:Landroid/graphics/Paint;

.field private boostIntensity:F

.field private final bottlePath:Landroid/graphics/Path;

.field private charge:F

.field private final chargeArc:Landroid/graphics/Paint;

.field private fixedSize:I

.field private final flashFill:Landroid/graphics/Paint;

.field private final iconFill:Landroid/graphics/Paint;

.field private final iconShadow:Landroid/graphics/Paint;

.field private final listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

.field private radius:F

.field private final ringRect:Landroid/graphics/RectF;

.field private shDx:F

.field private shDy:F

.field private final tmpR:Landroid/graphics/RectF;

.field private touchDown:Z

.field private final trackRing:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;FILcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;)V
    .locals 1

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bgFill:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->flashFill:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->trackRing:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->chargeArc:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconShadow:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconFill:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->ringRect:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activeLit:Z

    const/4 p1, 0x0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->boostIntensity:F

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->charge:F

    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    iput-object p4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bgFill:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bgFill:Landroid/graphics/Paint;

    const p3, 0x52060a12

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->flashFill:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->trackRing:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->trackRing:Landroid/graphics/Paint;

    const p3, 0x38ffffff

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->chargeArc:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->chargeArc:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconShadow:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconShadow:Landroid/graphics/Paint;

    const/high16 p3, -0x56000000

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconFill:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconFill:Landroid/graphics/Paint;

    const p3, -0xa000001

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->updateScale(F)V

    return-void
.end method


# virtual methods
.method getFixedSize()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 13

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    iget-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activeLit:Z

    const/4 v3, 0x0

    const v4, 0x3d23d70a    # 0.04f

    const/4 v5, 0x1

    if-nez v1, :cond_1

    iget-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    if-nez v1, :cond_1

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->boostIntensity:F

    cmpl-float v1, v1, v4

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v3

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v5

    :goto_1
    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->charge:F

    const v7, 0x3ca3d70a    # 0.02f

    cmpg-float v6, v6, v7

    if-gtz v6, :cond_2

    move v3, v5

    :cond_2
    iget-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    const/high16 v6, 0x3f800000    # 1.0f

    if-eqz v5, :cond_3

    const v5, 0x3f6e147b    # 0.93f

    goto :goto_2

    :cond_3
    move v5, v6

    :goto_2
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    cmpl-float v6, v5, v6

    if-eqz v6, :cond_4

    invoke-virtual {p1, v5, v5, v0, v2}, Landroid/graphics/Canvas;->scale(FFFF)V

    :cond_4
    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bgFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-boolean v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activeLit:Z

    const v6, 0xffffff

    if-nez v5, :cond_5

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->boostIntensity:F

    cmpl-float v4, v5, v4

    if-lez v4, :cond_6

    :cond_5
    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->boostIntensity:F

    const/high16 v5, 0x42980000    # 76.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/lit8 v4, v4, 0x2a

    const/16 v5, 0x87

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    iget-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->flashFill:Landroid/graphics/Paint;

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    and-int/2addr v7, v6

    shl-int/lit8 v4, v4, 0x18

    or-int/2addr v4, v7

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    iget-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->flashFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_6
    iget-boolean v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    if-eqz v4, :cond_7

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->flashFill:Landroid/graphics/Paint;

    const v5, 0x38ffffff

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    iget-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->flashFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_7
    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->ringRect:Landroid/graphics/RectF;

    iget-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->trackRing:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->charge:F

    const v5, 0x3ba3d70a    # 0.005f

    cmpl-float v4, v4, v5

    const/high16 v5, -0x1000000

    if-lez v4, :cond_9

    if-eqz v1, :cond_8

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    or-int/2addr v4, v5

    goto :goto_3

    :cond_8
    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    and-int/2addr v4, v6

    const/high16 v6, -0x2e000000

    or-int/2addr v4, v6

    :goto_3
    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->chargeArc:Landroid/graphics/Paint;

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->ringRect:Landroid/graphics/RectF;

    const/high16 v4, 0x43b40000    # 360.0f

    iget v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->charge:F

    mul-float v10, v6, v4

    const/4 v11, 0x0

    iget-object v12, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->chargeArc:Landroid/graphics/Paint;

    const/high16 v9, -0x3d4c0000    # -90.0f

    move-object v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_4

    :cond_9
    move-object v7, p1

    :goto_4
    invoke-virtual {v7}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {v7, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    if-eqz v1, :cond_a

    if-nez v3, :cond_a

    const p1, 0x3f88f5c3    # 1.07f

    invoke-virtual {v7, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    :cond_a
    const/high16 p1, 0x41e00000    # 28.0f

    invoke-virtual {v7, p1}, Landroid/graphics/Canvas;->rotate(F)V

    invoke-virtual {v7}, Landroid/graphics/Canvas;->save()I

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->shDx:F

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->shDy:F

    invoke-virtual {v7, p1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconShadow:Landroid/graphics/Paint;

    invoke-virtual {v7, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v7}, Landroid/graphics/Canvas;->restore()V

    if-eqz v3, :cond_b

    const p1, 0x7affffff

    goto :goto_5

    :cond_b
    if-eqz v1, :cond_c

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    or-int/2addr p1, v5

    goto :goto_5

    :cond_c
    const p1, -0xa000001

    :goto_5
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconFill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->iconFill:Landroid/graphics/Paint;

    invoke-virtual {v7, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {v7}, Landroid/graphics/Canvas;->restore()V

    invoke-virtual {v7}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    invoke-virtual {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, -0x1

    const/4 v3, 0x1

    packed-switch v1, :pswitch_data_0

    :pswitch_0
    return v3

    :pswitch_1
    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    if-ne p1, v2, :cond_1

    iget-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    if-eqz p1, :cond_2

    :cond_1
    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    if-eqz p1, :cond_2

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    invoke-interface {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;->onUp()V

    :cond_2
    return v3

    :pswitch_2
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    if-ne p1, v1, :cond_3

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    if-eqz p1, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    invoke-interface {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;->onUp()V

    :cond_3
    return v3

    :pswitch_3
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    if-ne v0, v2, :cond_4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activePointerId:I

    iput-boolean v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->listener:Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;

    invoke-interface {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonListener;->onDown()V

    :cond_4
    return v3

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_3
        :pswitch_2
    .end packed-switch
.end method

.method setAccentColor(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->accentColor:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    :cond_0
    return-void
.end method

.method setActiveVisual(ZFF)V
    .locals 3

    const/4 v0, 0x0

    cmpg-float v1, p2, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    move p2, v0

    goto :goto_0

    :cond_0
    cmpl-float v1, p2, v2

    if-lez v1, :cond_1

    move p2, v2

    :cond_1
    :goto_0
    cmpg-float v1, p3, v0

    if-gez v1, :cond_2

    move p3, v0

    goto :goto_1

    :cond_2
    cmpl-float v0, p3, v2

    if-lez v0, :cond_3

    move p3, v2

    :cond_3
    :goto_1
    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activeLit:Z

    if-ne p1, v0, :cond_4

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->boostIntensity:F

    sub-float v0, p2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3cf5c28f    # 0.03f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_4

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->charge:F

    sub-float v0, p3, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3ba3d70a    # 0.005f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_5

    :cond_4
    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->activeLit:Z

    iput p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->boostIntensity:F

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->charge:F

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    :cond_5
    return-void
.end method

.method setPressedVisual(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->touchDown:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    :cond_0
    return-void
.end method

.method updateScale(F)V
    .locals 8

    const/high16 v0, 0x42080000    # 34.0f

    mul-float/2addr v0, p1

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    const v2, 0x3d9374bc    # 0.072f

    mul-float/2addr v0, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    const v4, 0x3db43958    # 0.088f

    mul-float/2addr v3, v4

    const v4, 0x4019999a    # 2.4f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->trackRing:Landroid/graphics/Paint;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->chargeArc:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    const v4, 0x3d03126f    # 0.032f

    mul-float/2addr v0, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->shDx:F

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    const v4, 0x3d449ba6    # 0.048f

    mul-float/2addr v0, v4

    const v4, 0x3fa66666    # 1.3f

    invoke-static {v4, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->shDy:F

    const/high16 v0, 0x40900000    # 4.5f

    mul-float/2addr p1, v0

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    add-float/2addr v5, p1

    mul-float/2addr v5, v2

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    int-to-float p1, p1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p1, v2

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->fixedSize:I

    int-to-float v5, v5

    mul-float/2addr v5, v2

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v3, v6

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->ringRect:Landroid/graphics/RectF;

    sub-float v6, p1, v2

    sub-float v7, v5, v2

    add-float/2addr p1, v2

    add-float/2addr v5, v2

    invoke-virtual {v3, v6, v7, p1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->radius:F

    const v2, 0x3f8f5c29    # 1.12f

    mul-float/2addr p1, v2

    div-float/2addr p1, v1

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v1, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    const/high16 v2, -0x3fe00000    # -2.5f

    mul-float/2addr v2, p1

    const v3, -0x3ee33333    # -9.8f

    mul-float/2addr v3, p1

    const/high16 v5, 0x40200000    # 2.5f

    mul-float/2addr v5, p1

    const v6, -0x3f09999a    # -7.7f

    mul-float/2addr v6, p1

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v3, p1

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    const v2, -0x4059999a    # -1.3f

    mul-float/2addr v2, p1

    const v3, -0x3f0ccccd    # -7.6f

    mul-float/2addr v3, p1

    mul-float/2addr v4, p1

    const v6, -0x3f4ccccd    # -5.6f

    mul-float/2addr v6, p1

    invoke-virtual {v1, v2, v3, v4, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    const/high16 v2, -0x3f800000    # -4.0f

    mul-float/2addr v2, p1

    mul-float/2addr v0, p1

    const v3, 0x410ccccd    # 8.8f

    mul-float/2addr v3, p1

    invoke-virtual {v1, v2, v6, v0, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->tmpR:Landroid/graphics/RectF;

    const v2, 0x40266666    # 2.6f

    mul-float/2addr v2, p1

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, v2, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const v1, 0x3f4ccccd    # 0.8f

    mul-float/2addr v1, p1

    const/high16 v2, -0x40400000    # -1.5f

    mul-float/2addr v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const v1, -0x4019999a    # -1.8f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const v1, -0x40e66666    # -0.6f

    mul-float/2addr v1, p1

    const v2, 0x40b66666    # 5.7f

    mul-float/2addr v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const v1, 0x40066666    # 2.1f

    mul-float/2addr v1, p1

    const v2, 0x3fcccccd    # 1.6f

    mul-float/2addr v2, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr p1, v1

    invoke-virtual {v0, p1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->bottlePath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->requestLayout()V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroButtonView;->invalidate()V

    return-void
.end method
