.class final Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;
.super Landroid/view/View;
.source "AnimAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/AnimAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AnimThumbView"
.end annotation


# instance fields
.field private mounted:Z

.field private final pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->mounted:Z

    iput-object p2, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->getHeight()I

    move-result v1

    if-lez v0, :cond_2

    if-gtz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    int-to-float v2, v0

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, v2

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v4

    int-to-float v5, v1

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v6, v2, v5}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v4

    iget-object v6, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v6, v6, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->stageBg:I

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v4

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual {p1, v4, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-boolean v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->mounted:Z

    if-eqz v3, :cond_1

    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accent:I

    goto :goto_0

    :cond_1
    iget-object v3, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->pal:Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->warnColor:I

    :goto_0
    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41c00000    # 24.0f

    div-float/2addr v0, v1

    mul-float/2addr v1, v0

    sub-float/2addr v2, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    sub-float/2addr v5, v1

    mul-float/2addr v5, v4

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    const v1, 0x41433333    # 12.2f

    mul-float/2addr v1, v0

    add-float/2addr v1, v2

    const v4, 0x40b33333    # 5.6f

    mul-float/2addr v4, v0

    add-float/2addr v4, v5

    const/high16 v6, 0x40000000    # 2.0f

    mul-float/2addr v6, v0

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v7

    invoke-virtual {p1, v1, v4, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    const v3, 0x3ff33333    # 1.9f

    mul-float/2addr v3, v0

    const/high16 v4, 0x3fc00000    # 1.5f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, v0

    add-float/2addr v3, v2

    const v4, 0x41066666    # 8.4f

    mul-float/2addr v4, v0

    add-float/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x41333333    # 11.2f

    mul-float/2addr v3, v0

    add-float/2addr v3, v2

    const/high16 v4, 0x41600000    # 14.0f

    mul-float/2addr v4, v0

    add-float/2addr v4, v5

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v6, 0x40cccccd    # 6.4f

    mul-float/2addr v6, v0

    add-float/2addr v6, v2

    const v7, 0x4139999a    # 11.6f

    mul-float/2addr v7, v0

    add-float/2addr v7, v5

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v6, 0x413ccccd    # 11.8f

    mul-float/2addr v6, v0

    add-float/2addr v6, v2

    const v7, 0x41166666    # 9.4f

    mul-float/2addr v7, v0

    add-float/2addr v7, v5

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v6, 0x418ccccd    # 17.6f

    mul-float/2addr v6, v0

    add-float/2addr v6, v2

    const v7, 0x40e66666    # 7.2f

    mul-float/2addr v7, v0

    add-float/2addr v7, v5

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v6, 0x40eccccd    # 7.4f

    mul-float/2addr v6, v0

    add-float/2addr v6, v2

    const v7, 0x4199999a    # 19.2f

    mul-float/2addr v7, v0

    add-float/2addr v7, v5

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x417ccccd    # 15.8f

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    const v3, 0x41966666    # 18.8f

    mul-float/2addr v0, v3

    add-float/2addr v5, v0

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method setMounted(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->mounted:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->mounted:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;->invalidate()V

    :cond_0
    return-void
.end method
