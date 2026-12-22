.class Lcom/d4trainer/plus/LauncherUiTheme$11;
.super Landroid/graphics/drawable/Drawable;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->makePowerIconDisc(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final arcRect:Landroid/graphics/RectF;

.field private final bgPaint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private final symPaint:Landroid/graphics/Paint;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$sz:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 1

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->val$ctx:Landroid/content/Context;

    iput p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->val$sz:I

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->bgPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->ringPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->arcRect:Landroid/graphics/RectF;

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->bgPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->bgPaint:Landroid/graphics/Paint;

    const p2, 0x30ff6b6b

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->ringPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->ringPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->val$ctx:Landroid/content/Context;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p2

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->ringPaint:Landroid/graphics/Paint;

    const p2, 0x66ff6b6b

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    const p2, -0xa0704

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 14

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$11;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3ec7ae14    # 0.39f

    mul-float/2addr v0, v3

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v1, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v0

    iget-object v4, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    const v5, 0x3e428f5c    # 0.19f

    mul-float/2addr v0, v5

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-static {v5, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->arcRect:Landroid/graphics/RectF;

    sub-float v4, v2, v3

    const v5, 0x3f6b851f    # 0.92f

    mul-float/2addr v5, v3

    sub-float v5, v1, v5

    add-float v6, v2, v3

    const v7, 0x3f8a3d71    # 1.08f

    mul-float/2addr v7, v3

    add-float/2addr v7, v1

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v9, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->arcRect:Landroid/graphics/RectF;

    const/4 v12, 0x0

    iget-object v13, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    const/high16 v10, -0x3da40000    # -55.0f

    const/high16 v11, 0x43910000    # 290.0f

    move-object v8, p1

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const p1, 0x3f970a3d    # 1.18f

    mul-float/2addr p1, v3

    sub-float p1, v1, p1

    const v0, 0x3df5c28f    # 0.12f

    mul-float/2addr v3, v0

    sub-float v5, v1, v3

    iget-object v6, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->symPaint:Landroid/graphics/Paint;

    move v4, v2

    move v3, p1

    move-object v1, v8

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->val$sz:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$11;->val$sz:I

    return v0
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 0

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 0

    return-void
.end method
