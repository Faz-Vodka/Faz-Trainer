.class final Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;
.super Landroid/view/View;
.source "CarAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/CarAddOnPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VehicleThumbView"
.end annotation


# instance fields
.field private muted:Z

.field private final pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

.field private vType:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    iput-boolean p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->muted:Z

    iput-object p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    return-void
.end method

.method private static drawBike(Landroid/graphics/Canvas;FFIIII)V
    .locals 9

    const v0, 0x3e851eb8    # 0.26f

    mul-float v2, p1, v0

    const v0, 0x3f2e147b    # 0.68f

    mul-float v3, p2, v0

    const v0, 0x3e28f5c3    # 0.165f

    mul-float v4, p2, v0

    move-object v1, p0

    move v5, p4

    move v6, p5

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    const p0, 0x3f3d70a4    # 0.74f

    mul-float/2addr p0, p1

    move v7, v5

    move v8, v6

    move v5, v3

    move v6, v4

    move v4, p0

    move-object v3, v1

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    move v3, v5

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p4

    const p5, 0x3dae147b    # 0.085f

    mul-float/2addr p5, p2

    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {v0, p5}, Ljava/lang/Math;->max(FF)F

    move-result p5

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p4, 0x3eeb851f    # 0.46f

    mul-float v4, p1, p4

    const p5, 0x3f051eb8    # 0.52f

    mul-float v5, p2, p5

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v6

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const p5, 0x3f2147ae    # 0.63f

    mul-float v4, p1, p5

    const p5, 0x3eae147b    # 0.34f

    mul-float v5, p2, p5

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v8

    move v6, p0

    move v7, v3

    move-object v3, v1

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    const p5, 0x3e6b851f    # 0.23f

    mul-float/2addr p5, p1

    const v0, 0x3ef5c28f    # 0.48f

    mul-float/2addr v0, p2

    invoke-virtual {p0, p5, v0}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    const p5, 0x3edc28f6    # 0.43f

    mul-float v0, p1, p5

    mul-float/2addr p4, p2

    invoke-virtual {p0, v0, p4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    const p4, 0x3f147ae1    # 0.58f

    mul-float/2addr p4, p1

    const v0, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v0, p2

    invoke-virtual {p0, p4, v0}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    const p4, 0x3f3ae148    # 0.73f

    mul-float/2addr p4, p1

    mul-float/2addr p5, p2

    invoke-virtual {p0, p4, p5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    const p4, 0x3f23d70a    # 0.64f

    mul-float/2addr p4, p1

    const p5, 0x3f0f5c29    # 0.56f

    mul-float/2addr p5, p2

    invoke-virtual {p0, p4, p5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    const p4, 0x3ee66666    # 0.45f

    mul-float/2addr p4, p1

    const p5, 0x3f170a3d    # 0.59f

    mul-float/2addr p5, p2

    invoke-virtual {p0, p4, p5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    invoke-virtual {p0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {v1, p0, p3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p0

    invoke-virtual {p0, p6}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3f3851ec    # 0.72f

    mul-float/2addr p1, p0

    const p0, 0x3ed70a3d    # 0.42f

    mul-float/2addr p0, p2

    const p3, 0x3d6147ae    # 0.055f

    mul-float/2addr p2, p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {v1, p1, p0, p2, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawBoat(Landroid/graphics/Canvas;FFIII)V
    .locals 6

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e0f5c29    # 0.14f

    mul-float/2addr v1, p1

    const v2, 0x3f07ae14    # 0.53f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v1, p1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const/high16 v1, 0x3f400000    # 0.75f

    mul-float/2addr v1, p1

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3e8f5c29    # 0.28f

    mul-float/2addr v0, p1

    const v1, 0x3f051eb8    # 0.52f

    mul-float/2addr v1, p2

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, p1

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p2

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3f0f5c29    # 0.56f

    mul-float/2addr v0, p1

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3f28f5c3    # 0.66f

    mul-float/2addr v0, p1

    const v1, 0x3f028f5c    # 0.51f

    mul-float/2addr v1, p2

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p0, p3, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object p3

    const p4, 0x3d75c28f    # 0.06f

    mul-float/2addr p4, p2

    const/high16 p5, 0x3fc00000    # 1.5f

    invoke-static {p5, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p3, 0x3e19999a    # 0.15f

    mul-float v1, p1, p3

    const p3, 0x3f451eb8    # 0.77f

    mul-float v2, p2, p3

    const p2, 0x3f51eb85    # 0.82f

    mul-float v3, p1, p2

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private static drawHeli(Landroid/graphics/Canvas;FFIII)V
    .locals 11

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v0

    move/from16 v1, p5

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v0

    const v1, 0x3d851eb8    # 0.065f

    mul-float/2addr v1, p2

    const/high16 v2, 0x3fc00000    # 1.5f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v0, 0x3e4ccccd    # 0.2f

    mul-float v1, p1, v0

    const v0, 0x3e75c28f    # 0.24f

    mul-float v2, p2, v0

    const v0, 0x3f5c28f6    # 0.86f

    mul-float v3, p1, v0

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v4, v2

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3f0a3d71    # 0.54f

    mul-float v1, p1, v0

    const v0, 0x3ebd70a4    # 0.37f

    mul-float v4, p2, v0

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v3, v1

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v6, v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3eb851ec    # 0.36f

    mul-float v1, p1, v0

    const v0, 0x3f428f5c    # 0.76f

    mul-float v4, p2, v0

    mul-float v3, p1, v0

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v2, v4

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v7, v1

    const v8, 0x3ee147ae    # 0.44f

    mul-float v1, p1, v8

    const v0, 0x3f23d70a    # 0.64f

    mul-float/2addr v0, p2

    const v9, 0x3ed70a3d    # 0.42f

    mul-float v3, p1, v9

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v2, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v0, v2

    move v10, v3

    move v2, v4

    const v1, 0x3f28f5c3    # 0.66f

    mul-float/2addr v1, p1

    const v3, 0x3f2e147b    # 0.68f

    mul-float/2addr v3, p1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;

    move-result-object v5

    move v2, v0

    move-object v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3e0f5c29    # 0.14f

    mul-float/2addr v3, p1

    const v4, 0x3eeb851f    # 0.46f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3e23d70a    # 0.16f

    mul-float/2addr v4, p1

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3e6147ae    # 0.22f

    mul-float/2addr v4, p1

    mul-float/2addr v8, p2

    invoke-virtual {v1, v4, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    mul-float/2addr v9, p2

    invoke-virtual {v1, v10, v9}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3f3851ec    # 0.72f

    mul-float/2addr v4, p1

    const v5, 0x3ec28f5c    # 0.38f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3f51eb85    # 0.82f

    mul-float/2addr v4, p1

    const v5, 0x3f0ccccd    # 0.55f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v4, 0x3f3d70a4    # 0.74f

    mul-float/2addr v4, p1

    const v5, 0x3f266666    # 0.65f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v10, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v2, p2

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v2, p2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3f147ae1    # 0.58f

    mul-float/2addr v2, p1

    const v3, 0x3ecccccd    # 0.4f

    mul-float/2addr v3, p2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f333333    # 0.7f

    mul-float/2addr v3, p1

    const v4, 0x3ed1eb85    # 0.41f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f451eb8    # 0.77f

    mul-float/2addr v3, p1

    const v4, 0x3f07ae14    # 0.53f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    move v2, p4

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v2

    invoke-virtual {p0, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawPlane(Landroid/graphics/Canvas;FFIII)V
    .locals 6

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, p1

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e3851ec    # 0.18f

    mul-float/2addr v1, p1

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, p1

    const v2, 0x3ef5c28f    # 0.48f

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f28f5c3    # 0.66f

    mul-float/2addr v1, p1

    const v2, 0x3eeb851f    # 0.46f

    mul-float v3, p2, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f63d70a    # 0.89f

    mul-float/2addr v1, p1

    const v3, 0x3f0a3d71    # 0.54f

    mul-float/2addr v3, p2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f3d70a4    # 0.74f

    mul-float v3, p1, v1

    const v4, 0x3f1c28f6    # 0.61f

    mul-float/2addr v4, p2

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v5, 0x3e0f5c29    # 0.14f

    mul-float/2addr v5, p1

    invoke-virtual {v0, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3ed70a3d    # 0.42f

    mul-float/2addr v0, p1

    const v4, 0x3f0f5c29    # 0.56f

    mul-float v5, p2, v4

    invoke-virtual {p3, v0, v5}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3f147ae1    # 0.58f

    mul-float/2addr v0, p1

    invoke-virtual {p3, v0, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    mul-float/2addr v2, p1

    mul-float/2addr v1, p2

    invoke-virtual {p3, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3eb33333    # 0.35f

    mul-float/2addr v0, p1

    invoke-virtual {p3, v0, v1}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p5

    invoke-virtual {p0, p3, p5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    mul-float/2addr v4, p1

    const p5, 0x3ef0a3d7    # 0.47f

    mul-float/2addr p5, p2

    invoke-virtual {p3, v4, p5}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3f2b851f    # 0.67f

    mul-float/2addr p1, v0

    invoke-virtual {p3, p1, p5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p1

    const p3, 0x3f051eb8    # 0.52f

    mul-float/2addr p2, p3

    invoke-virtual {p1, v3, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {p1, v4, p2}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p1

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private static drawSedan(Landroid/graphics/Canvas;FFIIIII)V
    .locals 8

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3de147ae    # 0.11f

    mul-float/2addr v1, p1

    const v2, 0x3f2e147b    # 0.68f

    mul-float v3, p2, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v1, p1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, p2

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3e75c28f    # 0.24f

    mul-float/2addr v1, p1

    const v4, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v4, p2

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3eae147b    # 0.34f

    mul-float/2addr v1, p1

    const v5, 0x3e9eb852    # 0.31f

    mul-float/2addr v5, p2

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v1, 0x3f3ae148    # 0.73f

    mul-float/2addr v1, p1

    invoke-virtual {v0, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, p1

    const v6, 0x3f028f5c    # 0.51f

    mul-float/2addr v6, p2

    invoke-virtual {v0, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    const v6, 0x3f63d70a    # 0.89f

    mul-float/2addr v6, p1

    invoke-virtual {v0, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {p0, p3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3e947ae1    # 0.29f

    mul-float/2addr v0, p1

    invoke-virtual {p3, v0, v4}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3ebd70a4    # 0.37f

    mul-float/2addr v0, p1

    const v3, 0x3eb33333    # 0.35f

    mul-float/2addr v3, p2

    invoke-virtual {p3, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    const v0, 0x3f19999a    # 0.6f

    mul-float/2addr v0, p1

    invoke-virtual {p3, v0, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    mul-float/2addr v2, p1

    invoke-virtual {p3, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object p3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p0, p3, p4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p3

    invoke-virtual {p3, p7}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const p4, 0x3f547ae1    # 0.83f

    mul-float/2addr p4, p1

    const p7, 0x3f07ae14    # 0.53f

    mul-float/2addr p7, p2

    const v0, 0x3f170a3d    # 0.59f

    mul-float/2addr v0, p2

    invoke-virtual {p3, p4, p7, v5, v0}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object p3

    const/high16 p4, 0x40000000    # 2.0f

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p7

    invoke-virtual {p0, p3, p4, p4, p7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const p3, 0x3e8f5c29    # 0.28f

    mul-float v3, p1, p3

    const p1, 0x3f30a3d7    # 0.69f

    mul-float v4, p2, p1

    const p1, 0x3e0f5c29    # 0.14f

    mul-float p3, p2, p1

    move-object v2, p0

    move v5, p3

    move v6, p5

    move v7, p6

    invoke-static/range {v2 .. v7}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    move p2, v4

    move p4, v6

    move p5, v7

    move p1, v1

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    return-void
.end method

.method private static drawSportCar(Landroid/graphics/Canvas;FFIIIII)V
    .locals 10

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3dcccccd    # 0.1f

    mul-float/2addr v2, p1

    const v3, 0x3f2b851f    # 0.67f

    mul-float/2addr v3, p2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, p1

    const v4, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3e23d70a    # 0.16f

    mul-float/2addr v2, p1

    const v4, 0x3ec7ae14    # 0.39f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3e6b851f    # 0.23f

    mul-float/2addr v2, p1

    const v4, 0x3ee147ae    # 0.44f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, p1

    const v4, 0x3e9eb852    # 0.31f

    mul-float v5, p2, v4

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3f170a3d    # 0.59f

    mul-float v6, p1, v2

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v5, 0x3f3d70a4    # 0.74f

    mul-float v6, p1, v5

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v6, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v7, 0x3f63d70a    # 0.89f

    mul-float/2addr v7, p1

    const v8, 0x3f07ae14    # 0.53f

    mul-float/2addr v8, p2

    invoke-virtual {v1, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v9, 0x3f68f5c3    # 0.91f

    mul-float/2addr v9, p1

    invoke-virtual {v1, v9, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    mul-float/2addr v4, p1

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3ed1eb85    # 0.41f

    mul-float/2addr v3, p1

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v4, p2

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f11eb85    # 0.57f

    mul-float/2addr v3, p1

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f2e147b    # 0.68f

    mul-float v4, p1, v3

    const v5, 0x3eeb851f    # 0.46f

    mul-float/2addr v5, p2

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p0, v1, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    move/from16 v4, p7

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const v4, 0x3f547ae1    # 0.83f

    mul-float/2addr v4, p1

    mul-float/2addr v2, p2

    invoke-virtual {v1, v4, v8, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p0, v1, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v1, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, p1

    mul-float v2, p2, v3

    const v3, 0x3e147ae1    # 0.145f

    mul-float/2addr v3, p2

    move-object v0, p0

    move v4, p5

    move/from16 v5, p6

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    move v1, v6

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    return-void
.end method

.method private static drawSuv(Landroid/graphics/Canvas;FFIIIII)V
    .locals 10

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, p1

    const v3, 0x3f2e147b    # 0.68f

    mul-float/2addr v3, p2

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v2, p1

    const v4, 0x3e8f5c29    # 0.28f

    mul-float v5, p2, v4

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3f19999a    # 0.6f

    mul-float/2addr v2, p1

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v2, 0x3f333333    # 0.7f

    mul-float v5, p1, v2

    const v6, 0x3ee147ae    # 0.44f

    mul-float v7, p2, v6

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v5, 0x3f6147ae    # 0.88f

    mul-float/2addr v5, p1

    const v7, 0x3ef0a3d7    # 0.47f

    mul-float/2addr v7, p2

    invoke-virtual {v1, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v8, 0x3f63d70a    # 0.89f

    mul-float/2addr v8, p1

    invoke-virtual {v1, v8, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    invoke-virtual {v1, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const v3, 0x3e428f5c    # 0.19f

    mul-float/2addr v3, p1

    const v8, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v8, p2

    const v9, 0x3ecccccd    # 0.4f

    mul-float/2addr v9, p1

    invoke-virtual {v1, v3, v8, v9, v7}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    const/high16 v9, 0x40000000    # 2.0f

    invoke-virtual {p0, v1, v9, v9, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    mul-float/2addr v6, p1

    invoke-virtual {v1, v6, v8}, Landroid/graphics/Path;->moveTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f147ae1    # 0.58f

    mul-float/2addr v3, p1

    invoke-virtual {v1, v3, v8}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    const v3, 0x3f28f5c3    # 0.66f

    mul-float/2addr v3, p1

    invoke-virtual {v1, v3, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1, v6, v7}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p0, v1, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    move/from16 v3, p7

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const v3, 0x3f547ae1    # 0.83f

    mul-float/2addr v3, p1

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr v6, p2

    const v7, 0x3f11eb85    # 0.57f

    mul-float/2addr v7, p2

    invoke-virtual {v1, v3, v6, v5, v7}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v3

    invoke-virtual {p0, v1, v9, v9, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float v1, p1, v4

    mul-float/2addr v2, p2

    const v3, 0x3e1eb852    # 0.155f

    mul-float/2addr v3, p2

    move-object v0, p0

    move v4, p5

    move/from16 v5, p6

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    const v0, 0x3f3d70a4    # 0.74f

    mul-float v1, p1, v0

    move-object v0, p0

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawWheel(Landroid/graphics/Canvas;FFFII)V

    return-void
.end method

.method private static drawWheel(Landroid/graphics/Canvas;FFFII)V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v0

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setColor(I)V

    const p4, 0x3eeb851f    # 0.46f

    mul-float/2addr p3, p4

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object p4

    invoke-virtual {p0, p1, p2, p3, p4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method


# virtual methods
.method bind(IZ)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    if-ne v0, p1, :cond_0

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->muted:Z

    if-eq v0, p2, :cond_1

    :cond_0
    iput p1, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    iput-boolean p2, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->muted:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->invalidate()V

    :cond_1
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-virtual {p0}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->getWidth()I

    move-result v0

    int-to-float v2, v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->getHeight()I

    move-result v0

    int-to-float v3, v0

    const/high16 v0, 0x40000000    # 2.0f

    cmpg-float v1, v2, v0

    if-lez v1, :cond_8

    cmpg-float v0, v3, v0

    if-gtz v0, :cond_0

    goto/16 :goto_8

    :cond_0
    const v0, 0x3e75c28f    # 0.24f

    mul-float/2addr v0, v3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v2, v3}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v1

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->stageBg:I

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;

    move-result-object v4

    invoke-virtual {p1, v1, v0, v0, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-boolean v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->muted:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    const/16 v1, 0xaa

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    move v4, v0

    goto :goto_2

    :cond_1
    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_3

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_3

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    goto :goto_0

    :cond_2
    const v0, 0x3e6147ae    # 0.22f

    goto :goto_1

    :cond_3
    :goto_0
    const v0, 0x3ed70a3d    # 0.42f

    :goto_1
    iget-object v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v1, v1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    iget-object v4, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v4, v4, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    invoke-static {v1, v4, v0}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smblendColor(IIF)I

    move-result v0

    move v4, v0

    :goto_2
    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget-boolean v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    const/16 v1, 0x78

    if-eqz v0, :cond_4

    const v0, 0xf172a

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    goto :goto_3

    :cond_4
    const v0, 0x70b12

    const/16 v5, 0xb9

    invoke-static {v0, v5}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v0

    :goto_3
    move v5, v0

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget-boolean v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v0, :cond_5

    const v0, -0xe1d6c5

    goto :goto_4

    :cond_5
    const v0, -0xf5f0e8

    :goto_4
    move v6, v0

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-boolean v7, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->muted:Z

    if-eqz v7, :cond_6

    goto :goto_5

    :cond_6
    const/16 v1, 0xd2

    :goto_5
    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v7

    iget-object v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->pal:Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    iget v0, v0, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget-boolean v1, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->muted:Z

    if-eqz v1, :cond_7

    const/16 v1, 0x5f

    goto :goto_6

    :cond_7
    const/16 v1, 0xe1

    :goto_6
    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->-$$Nest$smwithAlpha(II)I

    move-result v8

    iget v0, p0, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->vType:I

    packed-switch v0, :pswitch_data_0

    move-object v1, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawSedan(Landroid/graphics/Canvas;FFIIIII)V

    goto :goto_7

    :pswitch_0
    move-object v1, p1

    move v6, v8

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawBoat(Landroid/graphics/Canvas;FFIII)V

    goto :goto_7

    :pswitch_1
    move-object v1, p1

    move v6, v8

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawPlane(Landroid/graphics/Canvas;FFIII)V

    goto :goto_7

    :pswitch_2
    move-object v1, p1

    move v6, v8

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawHeli(Landroid/graphics/Canvas;FFIII)V

    goto :goto_7

    :pswitch_3
    move-object v1, p1

    move v5, v6

    move v6, v7

    move v7, v8

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawBike(Landroid/graphics/Canvas;FFIIII)V

    goto :goto_7

    :pswitch_4
    move-object v1, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawSuv(Landroid/graphics/Canvas;FFIIIII)V

    goto :goto_7

    :pswitch_5
    move-object v1, p1

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;->drawSportCar(Landroid/graphics/Canvas;FFIIIII)V

    nop

    :goto_7
    return-void

    :cond_8
    :goto_8
    return-void

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
