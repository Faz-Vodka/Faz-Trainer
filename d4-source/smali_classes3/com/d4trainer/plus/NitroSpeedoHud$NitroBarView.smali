.class final Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;
.super Landroid/view/View;
.source "NitroSpeedoHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NitroBarView"
.end annotation


# static fields
.field private static final COLOR_SHADOW:I = -0x18000000

.field private static final COLOR_TRACK_BG:I = 0x6b000000

.field private static final COLOR_TRACK_RIM:I = 0x38ffffff


# instance fields
.field private accentColor:I

.field private final barFill:Landroid/graphics/Paint;

.field private final barSheen:Landroid/graphics/Paint;

.field private boosting:Z

.field private charge:F

.field private final fillRect:Landroid/graphics/RectF;

.field private final fixedH:I

.field private final fixedW:I

.field private intensity:F

.field private final lblPaint:Landroid/graphics/Paint;

.field private final padX:F

.field private final pctPaint:Landroid/graphics/Paint;

.field private final shDx:F

.field private final shDy:F

.field private final shdPaint:Landroid/graphics/Paint;

.field private final textBaseOff:F

.field private final trackFill:Landroid/graphics/Paint;

.field private final trackH:F

.field private final trackLeft:F

.field private final trackRad:F

.field private final trackRect:Landroid/graphics/RectF;

.field private final trackRight:F

.field private final trackRing:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 5

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shdPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackFill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRing:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barFill:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barSheen:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fillRect:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->charge:F

    const/4 v2, 0x0

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    const/4 v2, 0x0

    iput-boolean v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->boosting:Z

    iput p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->accentColor:I

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const-string v0, "sans-serif"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    const-string v2, "sans-serif-condensed"

    invoke-static {v2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, p1

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shDx:F

    const/high16 v3, 0x3fa00000    # 1.25f

    mul-float/2addr v3, p1

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shDy:F

    const/high16 v3, 0x40900000    # 4.5f

    mul-float/2addr v3, p1

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    const/high16 v3, 0x430e0000    # 142.0f

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedW:I

    const/high16 v3, 0x41900000    # 18.0f

    mul-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedH:I

    const v3, 0x4099999a    # 4.8f

    mul-float/2addr v3, p1

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackH:F

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackH:F

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v3, v4

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    const v3, 0x41033333    # 8.2f

    mul-float/2addr v3, p1

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shdPaint:Landroid/graphics/Paint;

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shdPaint:Landroid/graphics/Paint;

    const/high16 v3, -0x18000000

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x41000000    # 8.0f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    const v1, -0x11000001

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v1, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v1, v0

    neg-float v0, v1

    mul-float/2addr v0, v4

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->textBaseOff:F

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    const-string v1, "NOS"

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    const-string v3, "100%"

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    add-float/2addr v3, v0

    const/high16 v0, 0x40a00000    # 5.0f

    mul-float/2addr v0, p1

    add-float/2addr v3, v0

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackLeft:F

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedW:I

    int-to-float v0, v0

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    sub-float/2addr v0, v3

    sub-float/2addr v0, v1

    const v1, 0x408ccccd    # 4.4f

    mul-float/2addr p1, v1

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRight:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackFill:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackFill:Landroid/graphics/Paint;

    const/high16 v0, 0x6b000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRing:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRing:Landroid/graphics/Paint;

    const v0, 0x3f59999a    # 0.85f

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRing:Landroid/graphics/Paint;

    const v0, 0x38ffffff

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barFill:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barFill:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barSheen:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barSheen:Landroid/graphics/Paint;

    const p2, 0x52ffffff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method getFixedHeight()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedH:I

    return v0
.end method

.method getFixedWidth()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedW:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedH:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->textBaseOff:F

    add-float/2addr v2, v0

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shdPaint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shDx:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shDy:F

    add-float/2addr v4, v2

    iget-object v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shdPaint:Landroid/graphics/Paint;

    const-string v6, "NOS"

    invoke-virtual {p1, v6, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v6, v3, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackH:F

    mul-float/2addr v3, v1

    sub-float/2addr v0, v3

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackH:F

    add-float/2addr v1, v0

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackLeft:F

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRight:F

    invoke-virtual {v3, v4, v0, v5, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRect:Landroid/graphics/RectF;

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget v5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget-object v6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRight:F

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackLeft:F

    sub-float/2addr v3, v4

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->charge:F

    mul-float/2addr v3, v4

    const v4, 0x3f99999a    # 1.2f

    cmpl-float v4, v3, v4

    const v5, 0x3d23d70a    # 0.04f

    const v6, 0xffffff

    if-lez v4, :cond_1

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fillRect:Landroid/graphics/RectF;

    iget v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackLeft:F

    iget v8, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackLeft:F

    add-float/2addr v8, v3

    invoke-virtual {v4, v7, v0, v8, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barFill:Landroid/graphics/Paint;

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->accentColor:I

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fillRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget-object v7, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barFill:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->boosting:Z

    if-nez v1, :cond_0

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    cmpl-float v1, v1, v5

    if-lez v1, :cond_1

    :cond_0
    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    const/high16 v3, 0x42c00000    # 96.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    add-int/lit8 v1, v1, 0x3a

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barSheen:Landroid/graphics/Paint;

    shl-int/lit8 v1, v1, 0x18

    or-int/2addr v1, v6

    invoke-virtual {v3, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fillRect:Landroid/graphics/RectF;

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackH:F

    const v4, 0x3ef5c28f    # 0.48f

    mul-float/2addr v3, v4

    add-float/2addr v0, v3

    iput v0, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fillRect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barSheen:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRing:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->boosting:Z

    if-nez v1, :cond_3

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    cmpl-float v1, v1, v5

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    const v1, 0x38ffffff

    goto :goto_1

    :cond_3
    :goto_0
    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->accentColor:I

    and-int/2addr v1, v6

    const/high16 v3, -0x30000000

    or-int/2addr v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRect:Landroid/graphics/RectF;

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRad:F

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->trackRing:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->charge:F

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x0

    const/16 v3, 0x64

    invoke-static {v0, v1, v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result v0

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetPCT_STRINGS()[Ljava/lang/String;

    move-result-object v1

    aget-object v0, v1, v0

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    const/high16 v3, -0x18000000

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedW:I

    int-to-float v1, v1

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shDx:F

    add-float/2addr v1, v3

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->shDy:F

    add-float/2addr v3, v2

    iget-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    const v3, -0x11000001

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedW:I

    int-to-float v1, v1

    iget v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->padX:F

    sub-float/2addr v1, v3

    iget-object v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->pctPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedW:I

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->fixedH:I

    invoke-virtual {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->setMeasuredDimension(II)V

    return-void
.end method

.method setAccentColor(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->accentColor:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->accentColor:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->lblPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->barFill:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->invalidate()V

    :cond_0
    return-void
.end method

.method updateTelemetry(FFZ)V
    .locals 5

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    const/high16 v2, 0x3f800000    # 1.0f

    if-gez v1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    cmpl-float v1, p1, v2

    if-lez v1, :cond_1

    move p1, v2

    :cond_1
    :goto_0
    cmpg-float v1, p2, v0

    if-gez v1, :cond_2

    move p2, v0

    goto :goto_1

    :cond_2
    cmpl-float v0, p2, v2

    if-lez v0, :cond_3

    move p2, v2

    :cond_3
    :goto_1
    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->charge:F

    invoke-static {v0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud;->chargeChanged(FF)Z

    move-result v0

    if-nez v0, :cond_6

    const v0, 0x3d23d70a    # 0.04f

    cmpl-float v1, p2, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lez v1, :cond_4

    move v1, v2

    goto :goto_2

    :cond_4
    move v1, v3

    :goto_2
    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    cmpl-float v0, v4, v0

    if-lez v0, :cond_5

    goto :goto_3

    :cond_5
    move v2, v3

    :goto_3
    if-ne v1, v2, :cond_6

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    sub-float v0, p2, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3c75c28f    # 0.015f

    cmpl-float v0, v0, v1

    if-gtz v0, :cond_6

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->boosting:Z

    if-eq p3, v0, :cond_7

    :cond_6
    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->charge:F

    iput p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->intensity:F

    iput-boolean p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->boosting:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$NitroBarView;->invalidate()V

    :cond_7
    return-void
.end method
