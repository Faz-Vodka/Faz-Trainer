.class final Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;
.super Landroid/view/View;
.source "TouchControlHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TouchControlHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RotateSwipePad"
.end annotation


# instance fields
.field private final activeBorderPaint:Landroid/graphics/Paint;

.field private activePointerId:I

.field private final bgPaint:Landroid/graphics/Paint;

.field private final borderPaint:Landroid/graphics/Paint;

.field private final cornerRad:F

.field private final degPerPx:F

.field private final label:Ljava/lang/String;

.field private lastX:F

.field private lastY:F

.field private pressed:Z

.field private final rect:Landroid/graphics/RectF;

.field private final subPaint:Landroid/graphics/Paint;

.field private final textPaint:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/d4trainer/plus/TouchControlHud;


# direct methods
.method constructor <init>(Lcom/d4trainer/plus/TouchControlHud;Landroid/content/Context;Ljava/lang/String;I)V
    .locals 3

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->bgPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->borderPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activeBorderPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->textPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->rect:Landroid/graphics/RectF;

    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activePointerId:I

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->pressed:Z

    iput-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->label:Ljava/lang/String;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-static {p3, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/high16 p3, 0x41900000    # 18.0f

    mul-float/2addr p3, p2

    iput p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->cornerRad:F

    const p3, 0x3f0ccccd    # 0.55f

    div-float/2addr p3, p2

    iput p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->degPerPx:F

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->bgPaint:Landroid/graphics/Paint;

    const v1, -0x61f4eee4

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->bgPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->borderPaint:Landroid/graphics/Paint;

    const v1, 0xffffff

    and-int/2addr v1, p4

    const/high16 v2, 0x66000000

    or-int/2addr v2, v1

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->borderPaint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->borderPaint:Landroid/graphics/Paint;

    const v2, 0x3fb33333    # 1.4f

    mul-float/2addr v2, p2

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activeBorderPaint:Landroid/graphics/Paint;

    const/high16 v2, -0x23000000

    or-int/2addr v1, v2

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activeBorderPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activeBorderPaint:Landroid/graphics/Paint;

    const v1, 0x400ccccd    # 2.2f

    mul-float/2addr v1, p2

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->textPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->textPaint:Landroid/graphics/Paint;

    const/high16 p4, 0x41380000    # 11.5f

    mul-float/2addr p4, p2

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->textPaint:Landroid/graphics/Paint;

    const-string p4, "sans-serif-medium"

    invoke-static {p4, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    const p4, -0x77190f06

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    const/high16 p4, 0x41180000    # 9.5f

    mul-float/2addr p2, p4

    invoke-virtual {p3, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p2, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    const-string p3, "sans-serif"

    invoke-static {p3, p1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->rect:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    sub-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v2

    invoke-virtual {v0, v2, v2, v1, v3}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->cornerRad:F

    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->cornerRad:F

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->rect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->cornerRad:F

    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->cornerRad:F

    iget-boolean v4, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->pressed:Z

    if-eqz v4, :cond_0

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activeBorderPaint:Landroid/graphics/Paint;

    goto :goto_0

    :cond_0
    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->borderPaint:Landroid/graphics/Paint;

    :goto_0
    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v1

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->label:Ljava/lang/String;

    sub-float v2, v3, v2

    iget-object v4, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->textPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    add-float/2addr v3, v1

    const/high16 v1, 0x40800000    # 4.0f

    add-float/2addr v3, v1

    iget-object v1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->subPaint:Landroid/graphics/Paint;

    const-string v2, "\u2190 \u2195 \u2192"

    invoke-virtual {p1, v2, v0, v3, v1}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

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

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activePointerId:I

    if-eq p1, v0, :cond_3

    return v1

    :pswitch_2
    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activePointerId:I

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-gez v0, :cond_0

    return v2

    :cond_0
    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v2

    invoke-virtual {p1, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->lastX:F

    sub-float v0, v2, v0

    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->lastY:F

    sub-float v3, p1, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v5, 0x3ecccccd    # 0.4f

    cmpl-float v4, v4, v5

    if-gez v4, :cond_1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v4

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_2

    :cond_1
    iput v2, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->lastX:F

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->lastY:F

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->this$0:Lcom/d4trainer/plus/TouchControlHud;

    invoke-static {p1}, Lcom/d4trainer/plus/TouchControlHud;->-$$Nest$fgetmode(Lcom/d4trainer/plus/TouchControlHud;)I

    move-result p1

    iget v2, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->degPerPx:F

    mul-float/2addr v0, v2

    neg-float v2, v3

    iget v3, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->degPerPx:F

    mul-float/2addr v2, v3

    invoke-static {p1, v0, v2}, Lcom/d4trainer/plus/D4ExtClient;->sendLookDelta(IFF)V

    :cond_2
    return v1

    :cond_3
    :pswitch_3
    const/4 p1, -0x1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activePointerId:I

    iput-boolean v2, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->pressed:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->invalidate()V

    return v1

    :pswitch_4
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->notifyAuxiliaryOverlayTouch()V

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->activePointerId:I

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getX(I)F

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->lastX:F

    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->lastY:F

    iput-boolean v1, p0, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->pressed:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$RotateSwipePad;->invalidate()V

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
