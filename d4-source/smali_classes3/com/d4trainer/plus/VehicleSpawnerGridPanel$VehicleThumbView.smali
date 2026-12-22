.class final Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;
.super Landroid/view/View;
.source "VehicleSpawnerGridPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/VehicleSpawnerGridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "VehicleThumbView"
.end annotation


# static fields
.field private static final THUMB_BG:Landroid/graphics/Paint;

.field private static final THUMB_RF:Landroid/graphics/RectF;


# instance fields
.field private final accent:I

.field private final bgCol:I

.field private final muted:I

.field private vehClass:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->THUMB_BG:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->THUMB_RF:Landroid/graphics/RectF;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;IIILg/a;)V
    .locals 0

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput p2, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->vehClass:I

    iput p3, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->accent:I

    iput p4, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->muted:I

    invoke-static {p5}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->bgCol:I

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 12

    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->getHeight()I

    move-result v1

    if-lez v0, :cond_1

    if-gtz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v11, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41000000    # 8.0f

    mul-float/2addr v2, v11

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->THUMB_RF:Landroid/graphics/RectF;

    int-to-float v0, v0

    int-to-float v1, v1

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4, v0, v1}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->THUMB_BG:Landroid/graphics/Paint;

    iget v4, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->bgCol:I

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->THUMB_RF:Landroid/graphics/RectF;

    sget-object v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->THUMB_BG:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v4, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->vehClass:I

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v5, v0, v2

    const v2, 0x3f051eb8    # 0.52f

    mul-float v6, v1, v2

    const v2, 0x3f666666    # 0.9f

    mul-float v7, v0, v2

    const v0, 0x3f5c28f6    # 0.86f

    mul-float v8, v1, v0

    iget v9, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->accent:I

    iget v10, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->muted:I

    move-object v3, p1

    invoke-static/range {v3 .. v11}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawVehicleSilhouette(Landroid/graphics/Canvas;IFFFFIIF)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method setVehClass(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->vehClass:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->vehClass:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->invalidate()V

    :cond_0
    return-void
.end method
