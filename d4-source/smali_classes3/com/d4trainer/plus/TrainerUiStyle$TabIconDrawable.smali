.class final Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;
.super Landroid/graphics/drawable/Drawable;
.source "TrainerUiStyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/TrainerUiStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TabIconDrawable"
.end annotation


# instance fields
.field private color:I

.field private final dp:F

.field private final iconId:I

.field private final sizePx:I


# direct methods
.method static bridge synthetic -$$Nest$fgeticonId(Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->iconId:I

    return p0
.end method

.method constructor <init>(IIFI)V
    .locals 0

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    iput p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->iconId:I

    iput p2, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->sizePx:I

    iput p3, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->dp:F

    iput p4, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->color:I

    const/4 p1, 0x0

    invoke-virtual {p0, p1, p1, p2, p2}, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->setBounds(IIII)V

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p0}, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    iget v2, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->iconId:I

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v5, v0

    iget v6, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->color:I

    iget v7, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->dp:F

    move-object v1, p1

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    return-void
.end method

.method public getIntrinsicHeight()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->sizePx:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->sizePx:I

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

.method setIconColor(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->color:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->color:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->invalidateSelf()V

    :cond_0
    return-void
.end method
