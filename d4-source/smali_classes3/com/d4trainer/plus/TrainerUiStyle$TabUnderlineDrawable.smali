.class final Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "TrainerUiStyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TrainerUiStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TabUnderlineDrawable"
.end annotation


# instance fields
.field private barHeightPx:I

.field private insetPx:I

.field private final paint:Landroid/graphics/Paint;

.field private final rf:Landroid/graphics/RectF;


# direct methods
.method private constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->paint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->rf:Landroid/graphics/RectF;

    return-void
.end method

.method synthetic constructor <init>(Lcom/d4trainer/plus/TrainerUiStyle-IA;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;-><init>()V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 6

    invoke-virtual {p0}, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget v1, v0, Landroid/graphics/Rect;->left:I

    iget v2, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->insetPx:I

    add-int/2addr v1, v2

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->right:I

    iget v3, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->insetPx:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    cmpg-float v3, v2, v1

    if-gtz v3, :cond_1

    iget v1, v0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, v0, Landroid/graphics/Rect;->right:I

    int-to-float v2, v2

    :cond_1
    iget-object v3, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->rf:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    iget v5, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->barHeightPx:I

    sub-int/2addr v4, v5

    int-to-float v4, v4

    iget v0, v0, Landroid/graphics/Rect;->bottom:I

    int-to-float v0, v0

    invoke-virtual {v3, v1, v4, v2, v0}, Landroid/graphics/RectF;->set(FFFF)V

    iget v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->barHeightPx:I

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    iget-object v1, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->rf:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .locals 1

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    return-void
.end method

.method setStyle(III)V
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 p1, 0x3

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->barHeightPx:I

    const/4 p1, 0x0

    invoke-static {p1, p3}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->insetPx:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->invalidateSelf()V

    return-void
.end method
