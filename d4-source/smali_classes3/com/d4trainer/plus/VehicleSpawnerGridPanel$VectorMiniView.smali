.class final Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;
.super Landroid/view/View;
.source "VehicleSpawnerGridPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VectorMiniView"
.end annotation


# instance fields
.field private final color:I

.field private final iconId:I


# direct methods
.method constructor <init>(Landroid/content/Context;II)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->iconId:I

    iput p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->color:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 10

    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->getHeight()I

    move-result v1

    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v9, v2, Landroid/util/DisplayMetrics;->density:F

    iget v4, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->iconId:I

    int-to-float v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v5, v2, v3

    int-to-float v2, v1

    mul-float v6, v2, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3f5c28f6    # 0.86f

    mul-float v7, v0, v1

    iget v8, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;->color:I

    move-object v3, p1

    invoke-static/range {v3 .. v9}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method
