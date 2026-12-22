.class final Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;
.super Landroid/view/View;
.source "WeaponAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ActionIconView"
.end annotation


# static fields
.field static final ICON_INFO:I = 0x2

.field static final ICON_MANAGE:I = 0x0

.field static final ICON_REFRESH:I = 0x1


# instance fields
.field private final kind:I

.field private final tint:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->kind:I

    iput p3, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->tint:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->getHeight()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v6, v1

    const/high16 v1, 0x40000000    # 2.0f

    cmpg-float v1, v6, v1

    if-gtz v1, :cond_0

    return-void

    :cond_0
    const/high16 v1, 0x3e000000    # 0.125f

    mul-float/2addr v1, v6

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v2

    iget v3, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->tint:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget v1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->kind:I

    const v7, 0x3e8f5c29    # 0.28f

    if-nez v1, :cond_1

    const v0, 0x3e23d70a    # 0.16f

    mul-float v1, v6, v0

    mul-float v2, v6, v7

    const v0, 0x3f570a3d    # 0.84f

    mul-float v3, v6, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f051eb8    # 0.52f

    mul-float v2, v6, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f428f5c    # 0.76f

    mul-float v2, v6, v0

    const v0, 0x3f1eb852    # 0.62f

    mul-float v3, v6, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto/16 :goto_0

    :cond_1
    iget v1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->kind:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v0

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v1, v6

    const v2, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v6

    invoke-virtual {v0, v1, v1, v2, v2}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const/4 v4, 0x0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    const/high16 v2, -0x3db80000    # -50.0f

    const/high16 v3, 0x43910000    # 290.0f

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    const v0, 0x3f266666    # 0.65f

    mul-float v1, v6, v0

    const v0, 0x3e75c28f    # 0.24f

    mul-float v2, v6, v0

    const v0, 0x3f547ae1    # 0.83f

    mul-float v3, v6, v0

    mul-float v4, v6, v7

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f4a3d71    # 0.79f

    mul-float v1, v6, v0

    const v0, 0x3df5c28f    # 0.12f

    mul-float v2, v6, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_2
    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, v6

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, v6

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v2, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    iget v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;->tint:I

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v0, v6

    const v3, 0x3d851eb8    # 0.065f

    mul-float/2addr v3, v6

    const v4, 0x3f8ccccd    # 1.1f

    invoke-static {v4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v2, v0, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const v0, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, v6

    const v3, 0x3f333333    # 0.7f

    mul-float v4, v6, v3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v3, v2

    move v1, v2

    move v2, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :goto_0
    return-void
.end method
