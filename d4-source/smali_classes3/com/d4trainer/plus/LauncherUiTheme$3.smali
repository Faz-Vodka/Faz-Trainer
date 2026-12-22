.class Lcom/d4trainer/plus/LauncherUiTheme$3;
.super Landroid/graphics/drawable/Drawable;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/d4trainer/plus/LauncherUiTheme;->makeMinimalGlyphDisc(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private final bgPaint:Landroid/graphics/Paint;

.field private final ringPaint:Landroid/graphics/Paint;

.field private final txtPaint:Landroid/graphics/Paint;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$glyph:Ljava/lang/String;

.field final synthetic val$primary:Z

.field final synthetic val$sz:I


# direct methods
.method constructor <init>(ZLandroid/content/Context;Ljava/lang/String;I)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$primary:Z

    iput-object p2, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$ctx:Landroid/content/Context;

    iput-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$glyph:Ljava/lang/String;

    iput p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$sz:I

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->bgPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->ringPaint:Landroid/graphics/Paint;

    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->bgPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->bgPaint:Landroid/graphics/Paint;

    iget-boolean p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$primary:Z

    if-eqz p3, :cond_0

    const p3, 0x525aa8ff

    goto :goto_0

    :cond_0
    const p3, 0x24ffffff

    :goto_0
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->ringPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->ringPaint:Landroid/graphics/Paint;

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$ctx:Landroid/content/Context;

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p3, p4}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p3

    invoke-static {p4, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->ringPaint:Landroid/graphics/Paint;

    iget-boolean p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$primary:Z

    if-eqz p3, :cond_1

    const p3, -0x66a55701

    goto :goto_1

    :cond_1
    const p3, 0x33ffffff

    :goto_1
    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    const p3, -0xa0704

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    invoke-static {p2}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 5

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$3;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v3, 0x3ec7ae14    # 0.39f

    mul-float/2addr v0, v3

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->bgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->ringPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    const v4, 0x3f8f5c29    # 1.12f

    mul-float/2addr v0, v4

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object v0

    iget v3, v0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget v0, v0, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr v3, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v3, v0

    sub-float/2addr v2, v3

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$glyph:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$glyph:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->txtPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$sz:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$3;->val$sz:I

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
