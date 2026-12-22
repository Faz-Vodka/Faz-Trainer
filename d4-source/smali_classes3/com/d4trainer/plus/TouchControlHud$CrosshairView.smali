.class final Lcom/d4trainer/plus/TouchControlHud$CrosshairView;
.super Landroid/view/View;
.source "TouchControlHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TouchControlHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CrosshairView"
.end annotation


# instance fields
.field private final d:F

.field private final linePaint:Landroid/graphics/Paint;

.field private final shadowPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->shadowPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->d:F

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->shadowPaint:Landroid/graphics/Paint;

    const/high16 v0, -0x78000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->shadowPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->shadowPaint:Landroid/graphics/Paint;

    const/high16 v0, 0x40400000    # 3.0f

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->d:F

    mul-float/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->shadowPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    const v0, -0x22994d01

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    const v0, 0x3fcccccd    # 1.6f

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->d:F

    mul-float/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method private static drawArms(Landroid/graphics/Canvas;FFFFLandroid/graphics/Paint;)V
    .locals 11

    sub-float v1, p1, p4

    sub-float v3, p1, p3

    move v4, p2

    move-object v0, p0

    move v2, p2

    move-object/from16 v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v6, p1, p3

    add-float v8, p1, p4

    move v9, p2

    move-object v5, p0

    move v7, p2

    move-object/from16 v10, p5

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v7, p2, p4

    sub-float v9, p2, p3

    move v8, p1

    move v6, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v7, p2, p3

    add-float v9, p2, p4

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float v3, v0, v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->getHeight()I

    move-result v0

    int-to-float v0, v0

    mul-float v4, v0, v1

    const/high16 v0, 0x40600000    # 3.5f

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->d:F

    mul-float v5, v1, v0

    const/high16 v0, 0x41180000    # 9.5f

    iget v1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->d:F

    mul-float v6, v1, v0

    iget-object v7, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->shadowPaint:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-static/range {v2 .. v7}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->drawArms(Landroid/graphics/Canvas;FFFFLandroid/graphics/Paint;)V

    iget-object v7, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    invoke-static/range {v2 .. v7}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->drawArms(Landroid/graphics/Canvas;FFFFLandroid/graphics/Paint;)V

    const/high16 p1, 0x3fc00000    # 1.5f

    iget v0, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->d:F

    mul-float/2addr v0, p1

    iget-object p1, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v4, v0, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method setAccentColor(I)V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->linePaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/TouchControlHud$CrosshairView;->invalidate()V

    return-void
.end method
