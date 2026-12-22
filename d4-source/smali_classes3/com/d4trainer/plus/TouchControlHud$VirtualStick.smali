.class final Lcom/d4trainer/plus/TouchControlHud$VirtualStick;
.super Landroid/view/View;
.source "TouchControlHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TouchControlHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VirtualStick"
.end annotation


# instance fields
.field private activePointerId:I

.field private final activeRingPaint:Landroid/graphics/Paint;

.field private final bgPaint:Landroid/graphics/Paint;

.field private final dotPaint:Landroid/graphics/Paint;

.field private final knobPaint:Landroid/graphics/Paint;

.field private final knobRimPaint:Landroid/graphics/Paint;

.field private label:Ljava/lang/String;

.field private final listener:Lcom/d4trainer/plus/TouchControlHud$StickListener;

.field private nx:F

.field private ny:F

.field private pressed:Z

.field private final ringPaint:Landroid/graphics/Paint;

.field private final textPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;ILcom/d4trainer/plus/TouchControlHud$StickListener;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ringPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activeRingPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->bgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->dotPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobRimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->textPaint:Landroid/graphics/Paint;

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->pressed:Z

    const/4 v0, -0x1

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activePointerId:I

    iput-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->label:Ljava/lang/String;

    iput-object p4, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->listener:Lcom/d4trainer/plus/TouchControlHud$StickListener;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->bgPaint:Landroid/graphics/Paint;

    const p4, 0x780a0e16

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->bgPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ringPaint:Landroid/graphics/Paint;

    const p4, 0x48ffffff

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ringPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ringPaint:Landroid/graphics/Paint;

    const/high16 p4, 0x3fc00000    # 1.5f

    mul-float/2addr p4, p1

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activeRingPaint:Landroid/graphics/Paint;

    const p4, -0x33994d01    # -6.0476412E7f

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activeRingPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activeRingPaint:Landroid/graphics/Paint;

    const p4, 0x400ccccd    # 2.2f

    mul-float/2addr p4, p1

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->dotPaint:Landroid/graphics/Paint;

    const p4, 0x28ffffff

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->dotPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobRimPaint:Landroid/graphics/Paint;

    const p3, -0x77000001

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobRimPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobRimPaint:Landroid/graphics/Paint;

    const p3, 0x3fb33333    # 1.4f

    mul-float/2addr p3, p1

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->textPaint:Landroid/graphics/Paint;

    const p3, -0x55150e05

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->textPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->textPaint:Landroid/graphics/Paint;

    const/high16 p3, 0x41200000    # 10.0f

    mul-float/2addr p1, p3

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->textPaint:Landroid/graphics/Paint;

    const-string p2, "sans-serif-medium"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method

.method private updateFromPoint(FF)V
    .locals 6

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v1, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sub-float/2addr p1, v0

    div-float/2addr p1, v1

    sub-float/2addr p2, v2

    div-float/2addr p2, v1

    float-to-double v0, p1

    float-to-double v4, p2

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    double-to-float v0, v0

    const v1, 0x3da3d70a    # 0.08f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_0

    const/4 p1, 0x0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    goto :goto_0

    :cond_0
    cmpl-float v1, v0, v3

    if-lez v1, :cond_1

    div-float/2addr p1, v0

    div-float/2addr p2, v0

    :cond_1
    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    iput p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    :goto_0
    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->listener:Lcom/d4trainer/plus/TouchControlHud$StickListener;

    iget p2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    invoke-interface {p1, p2, v0}, Lcom/d4trainer/plus/TouchControlHud$StickListener;->onMove(FF)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->invalidate()V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 6

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v1

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activeRingPaint:Landroid/graphics/Paint;

    invoke-virtual {v3}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v3

    sub-float/2addr v1, v3

    const/high16 v3, 0x40000000    # 2.0f

    sub-float/2addr v1, v3

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-boolean v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->pressed:Z

    if-eqz v3, :cond_0

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activeRingPaint:Landroid/graphics/Paint;

    goto :goto_0

    :cond_0
    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ringPaint:Landroid/graphics/Paint;

    :goto_0
    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3da3d70a    # 0.08f

    mul-float/2addr v3, v1

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->label:Ljava/lang/String;

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, v1

    sub-float v4, v2, v4

    iget-object v5, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v0, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v3, v1

    iget v4, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    mul-float/2addr v4, v3

    add-float/2addr v0, v4

    iget v4, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    mul-float/2addr v4, v3

    add-float/2addr v2, v4

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v3

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->knobRimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    return v2

    :pswitch_1
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionIndex()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activePointerId:I

    if-eq p1, v0, :cond_1

    return v1

    :pswitch_2
    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_0

    return v2

    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, v2, p1}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->updateFromPoint(FF)V

    return v1

    :cond_1
    :pswitch_3
    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activePointerId:I

    iput-boolean v2, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->pressed:Z

    const/4 p1, 0x0

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->listener:Lcom/d4trainer/plus/TouchControlHud$StickListener;

    invoke-interface {v0, p1, p1}, Lcom/d4trainer/plus/TouchControlHud$StickListener;->onMove(FF)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->invalidate()V

    return v1

    :pswitch_4
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activePointerId:I

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->pressed:Z

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->updateFromPoint(FF)V

    return v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method resetThumb()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->activePointerId:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->pressed:Z

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->nx:F

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->ny:F

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->invalidate()V

    return-void
.end method

.method setLabel(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->label:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$VirtualStick;->invalidate()V

    return-void
.end method
