.class final Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;
.super Landroid/view/View;
.source "WeaponAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SearchIconView"
.end annotation


# instance fields
.field private tintColor:I


# direct methods
.method constructor <init>(Landroid/content/Context;I)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->tintColor:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->tintColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v0

    const v3, 0x3fcccccd    # 1.6f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v0

    const v2, 0x3edc28f6    # 0.43f

    mul-float/2addr v2, v0

    nop

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p1, v2, v2, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v3, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v3

    add-float v4, v2, v1

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v6, v0, v1

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v8

    move v5, v4

    move v7, v6

    move-object v3, p1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method setTintColor(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->tintColor:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->tintColor:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;->invalidate()V

    :cond_0
    return-void
.end method
