.class final Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;
.super Landroid/view/View;
.source "WeaponAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/WeaponAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "WeaponThumbView"
.end annotation


# instance fields
.field private final pal:Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

.field private wType:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->wType:I

    iput-object p2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->pal:Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

    return-void
.end method

.method private static drawHeavy(Landroid/graphics/Canvas;FFII)V
    .locals 11

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v0

    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, p1

    const v2, 0x3eb851ec    # 0.36f

    mul-float/2addr v2, p2

    const v3, 0x3f428f5c    # 0.76f

    mul-float/2addr v3, p1

    const v4, 0x3f0f5c29    # 0.56f

    mul-float v7, p2, v4

    invoke-virtual {v0, v1, v2, v3, v7}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p2

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f68f5c3    # 0.91f

    mul-float/2addr v1, p1

    const v2, 0x3eeb851f    # 0.46f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f19999a    # 0.6f

    mul-float v2, p2, v1

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p4

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p4, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    const p4, 0x3db851ec    # 0.09f

    mul-float/2addr p4, p2

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p3, 0x3ed70a3d    # 0.42f

    mul-float v6, p1, p3

    const p3, 0x3ec28f5c    # 0.38f

    mul-float v8, p1, p3

    const p3, 0x3f3ae148    # 0.73f

    mul-float v9, p2, p3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v10

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float v6, p1, v1

    const p0, 0x3f1eb852    # 0.62f

    mul-float v8, p1, p0

    const p0, 0x3f3851ec    # 0.72f

    mul-float v9, p2, p0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v10

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawMelee(Landroid/graphics/Canvas;FFII)V
    .locals 10

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e6147ae    # 0.22f

    mul-float v2, p1, v1

    const v3, 0x3f3d70a4    # 0.74f

    mul-float v8, p2, v3

    invoke-virtual {v0, v2, v8}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    mul-float/2addr v3, p1

    mul-float/2addr v1, p2

    invoke-virtual {v0, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f51eb85    # 0.82f

    mul-float/2addr v1, p1

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v0

    const v1, 0x3dc28f5c    # 0.095f

    mul-float/2addr v1, p2

    const v3, 0x400ccccd    # 2.2f

    invoke-static {v3, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3e75c28f    # 0.24f

    mul-float v5, p1, v0

    const v0, 0x3f0f5c29    # 0.56f

    mul-float v6, p2, v0

    const v0, 0x3ed70a3d    # 0.42f

    mul-float v7, p1, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v9

    move-object v4, p0

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3e3851ec    # 0.18f

    mul-float v3, p1, v0

    const v0, 0x3f47ae14    # 0.78f

    mul-float v4, p2, v0

    const v0, 0x3ea3d70a    # 0.32f

    mul-float v5, p1, v0

    const v0, 0x3f23d70a    # 0.64f

    mul-float v6, p2, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v7

    move-object v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawPistol(Landroid/graphics/Canvas;FFII)V
    .locals 6

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p1

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v3, 0x3f451eb8    # 0.77f

    mul-float/2addr v3, p1

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v2, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v3, 0x3eeb851f    # 0.46f

    mul-float/2addr v3, p1

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, p1

    const v4, 0x3f428f5c    # 0.76f

    mul-float/2addr v4, p2

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const/high16 v3, 0x3e800000    # 0.25f

    mul-float/2addr v3, p1

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, p2

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v3, 0x3e9eb852    # 0.31f

    mul-float/2addr v3, p1

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v2, 0x3ee147ae    # 0.44f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    const p4, 0x3d8f5c29    # 0.07f

    mul-float/2addr p4, p2

    const v0, 0x3fcccccd    # 1.6f

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p3, 0x3ea3d70a    # 0.32f

    mul-float v1, p1, p3

    const p3, 0x3eb851ec    # 0.36f

    mul-float v2, p2, p3

    const p2, 0x3f3851ec    # 0.72f

    mul-float v3, p1, p2

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawRifle(Landroid/graphics/Canvas;FFII)V
    .locals 8

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3de147ae    # 0.11f

    mul-float/2addr v2, p1

    const v3, 0x3ee147ae    # 0.44f

    mul-float/2addr v3, p2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3e8f5c29    # 0.28f

    mul-float/2addr v3, p1

    const v4, 0x3ed1eb85    # 0.41f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f3851ec    # 0.72f

    mul-float v5, p1, v3

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3f028f5c    # 0.51f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, p1

    const v6, 0x3f0a3d71    # 0.54f

    mul-float v7, p2, v6

    invoke-virtual {v1, v4, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3ecccccd    # 0.4f

    mul-float/2addr v4, p1

    mul-float/2addr v3, p2

    invoke-virtual {v1, v4, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3ea3d70a    # 0.32f

    mul-float/2addr v3, p1

    const v4, 0x3f35c28f    # 0.71f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3eb851ec    # 0.36f

    mul-float v7, p1, v3

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v3, p2

    invoke-virtual {v1, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f1eb852    # 0.62f

    mul-float v4, p2, v3

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, p1

    const v4, 0x3f07ae14    # 0.53f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr v2, p1

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    mul-float/2addr v3, p1

    const v2, 0x3f3d70a4    # 0.74f

    mul-float/2addr v2, p2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    mul-float/2addr v6, p1

    const/high16 v2, 0x3f400000    # 0.75f

    mul-float/2addr v2, p2

    invoke-virtual {v1, v6, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v2, p2

    const v3, 0x3fe66666    # 1.8f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3ee66666    # 0.45f

    mul-float v2, p2, v1

    const v1, 0x3f63d70a    # 0.89f

    mul-float v3, p1, v1

    move v1, v5

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3eb33333    # 0.35f

    mul-float v2, p2, v0

    const v0, 0x3f051eb8    # 0.52f

    mul-float v3, p1, v0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p0

    move v1, v7

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawShotgun(Landroid/graphics/Canvas;FFII)V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3dcccccd    # 0.1f

    mul-float/2addr v1, p1

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3ea3d70a    # 0.32f

    mul-float/2addr v1, p1

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, p2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, p2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3de147ae    # 0.11f

    mul-float/2addr v1, p1

    const v2, 0x3f2b851f    # 0.67f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const p4, 0x3f0a3d71    # 0.54f

    mul-float/2addr p4, p1

    const v0, 0x3efae148    # 0.49f

    mul-float/2addr v0, p2

    const v1, 0x3f3d70a4    # 0.74f

    mul-float/2addr p1, v1

    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr p2, v1

    invoke-virtual {p3, p4, v0, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p1

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p0, p1, p2, p2, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawSmg(Landroid/graphics/Canvas;FFII)V
    .locals 11

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v1, p1

    const v2, 0x3eb851ec    # 0.36f

    mul-float v3, p2, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v4, 0x3f3851ec    # 0.72f

    mul-float v6, p1, v4

    invoke-virtual {v0, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v3, 0x3f051eb8    # 0.52f

    mul-float/2addr v3, p2

    invoke-virtual {v0, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v5, 0x3f0f5c29    # 0.56f

    mul-float/2addr v5, p1

    invoke-virtual {v0, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v5, 0x3f147ae1    # 0.58f

    mul-float/2addr v5, p1

    const v7, 0x3f428f5c    # 0.76f

    mul-float/2addr v7, p2

    invoke-virtual {v0, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v8, p1, v5

    invoke-virtual {v0, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v7, 0x3efae148    # 0.49f

    mul-float/2addr v7, p1

    invoke-virtual {v0, v7, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    mul-float/2addr v2, p1

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v2, 0x3e9eb852    # 0.31f

    mul-float/2addr v2, p1

    mul-float/2addr v4, p2

    invoke-virtual {v0, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v2, 0x3e6b851f    # 0.23f

    mul-float/2addr v2, p1

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, p2

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v2, 0x3e851eb8    # 0.26f

    mul-float/2addr v2, p1

    mul-float/2addr v5, p2

    invoke-virtual {v0, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    const p4, 0x3da3d70a    # 0.08f

    mul-float/2addr p4, p2

    const v0, 0x3fe66666    # 1.8f

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p3, 0x3edc28f6    # 0.43f

    mul-float v7, p2, p3

    const p2, 0x3f59999a    # 0.85f

    mul-float v8, p1, p2

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v10

    move v9, v7

    move-object v5, p0

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawSniper(Landroid/graphics/Canvas;FFII)V
    .locals 8

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v3, 0x3db851ec    # 0.09f

    mul-float/2addr v3, p1

    const v4, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v4, p2

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v5, p1

    const v6, 0x3ee147ae    # 0.44f

    mul-float/2addr v6, p2

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v5, 0x3f1eb852    # 0.62f

    mul-float/2addr v5, p1

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v6, 0x3f0a3d71    # 0.54f

    mul-float/2addr v6, p2

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v6, 0x3ed1eb85    # 0.41f

    mul-float/2addr v6, p1

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, p2

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v6, p1

    const v7, 0x3f3851ec    # 0.72f

    mul-float/2addr v7, p2

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v6, 0x3e8f5c29    # 0.28f

    mul-float/2addr v6, p1

    const v7, 0x3f333333    # 0.7f

    mul-float/2addr v7, p2

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v6, 0x3e9eb852    # 0.31f

    mul-float/2addr v6, p1

    const v7, 0x3f0f5c29    # 0.56f

    mul-float/2addr v7, p2

    invoke-virtual {v2, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    const v6, 0x3f23d70a    # 0.64f

    mul-float/2addr v6, p2

    invoke-virtual {v2, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v2

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {v2, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v1

    const v2, 0x3d99999a    # 0.075f

    mul-float/2addr v2, p2

    const v3, 0x3fe66666    # 1.8f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x3f68f5c3    # 0.91f

    mul-float v3, p1, v1

    move v1, v5

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v2, v4

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v2, p1

    const v3, 0x3e947ae1    # 0.29f

    mul-float/2addr v3, p2

    const v4, 0x3f147ae1    # 0.58f

    mul-float/2addr v4, p1

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p0, v1, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v1, 0x3f5eb852    # 0.87f

    mul-float/2addr v1, p1

    const v2, 0x3edc28f6    # 0.43f

    mul-float/2addr v2, p2

    const v3, 0x3f6b851f    # 0.92f

    mul-float/2addr v3, p1

    const v4, 0x3f051eb8    # 0.52f

    mul-float/2addr v4, p2

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawThrowable(Landroid/graphics/Canvas;FFII)V
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const v0, 0x3eae147b    # 0.34f

    mul-float/2addr v0, p1

    const v1, 0x3eb851ec    # 0.36f

    mul-float/2addr v1, p2

    const v2, 0x3f28f5c3    # 0.66f

    mul-float/2addr v2, p1

    const v3, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, p2

    invoke-virtual {p3, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const v0, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, p1

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0, p3, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const v0, 0x3edc28f6    # 0.43f

    mul-float/2addr v0, p1

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p2

    const v2, 0x3f11eb85    # 0.57f

    mul-float/2addr v2, p1

    const v3, 0x3ebd70a4    # 0.37f

    mul-float/2addr v3, p2

    invoke-virtual {p3, v0, v1, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {p0, p3, v0, v0, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    const p4, 0x3d851eb8    # 0.065f

    mul-float/2addr p4, p2

    const/high16 v0, 0x3fc00000    # 1.5f

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p3, 0x3f1eb852    # 0.62f

    mul-float/2addr p1, p3

    const p3, 0x3e8f5c29    # 0.28f

    mul-float/2addr p3, p2

    const p4, 0x3db851ec    # 0.09f

    mul-float/2addr p2, p4

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p0, p1, p3, p2, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method bind(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->wType:I

    if-eq v0, p1, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->wType:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->invalidate()V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 5

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    cmpg-float v3, v0, v2

    if-lez v3, :cond_1

    cmpg-float v2, v1, v2

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    const v2, 0x3e75c28f    # 0.24f

    mul-float/2addr v2, v1

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    iget-object v4, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->pal:Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->stageBg:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->pal:Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

    iget v2, v2, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->textPrimary:I

    iget-object v3, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->pal:Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    const v4, 0x3e99999a    # 0.3f

    invoke-static {v2, v3, v4}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$smblendColor(IIF)I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->pal:Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

    iget v3, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    const/16 v4, 0xe1

    invoke-static {v3, v4}, Lcom/d4trainer/plus/WeaponAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v3

    iget v4, p0, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->wType:I

    packed-switch v4, :pswitch_data_0

    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawRifle(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_0
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawThrowable(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_1
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawMelee(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_2
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawHeavy(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_3
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawSniper(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_4
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawShotgun(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_5
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawSmg(Landroid/graphics/Canvas;FFII)V

    goto :goto_0

    :pswitch_6
    invoke-static {p1, v0, v1, v2, v3}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;->drawPistol(Landroid/graphics/Canvas;FFII)V

    nop

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
