.class final Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;
.super Landroid/view/View;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/LauncherUiTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TrainerToggleSwitchView"
.end annotation


# instance fields
.field private mChecked:Z

.field private final mKnobPaint:Landroid/graphics/Paint;

.field private final mStrokePaint:Landroid/graphics/Paint;

.field private final mStrokePx:F

.field private final mTrackPaint:Landroid/graphics/Paint;

.field private final mTrackRect:Landroid/graphics/RectF;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mKnobPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackRect:Landroid/graphics/RectF;

    iput-boolean v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-static {p1, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePx:F

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePaint:Landroid/graphics/Paint;

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePx:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mKnobPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 9

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->getHeight()I

    move-result v1

    if-lez v0, :cond_5

    if-gtz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    int-to-float v1, v1

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, v1

    int-to-float v0, v0

    const v3, 0x3f0f5c29    # 0.56f

    mul-float/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    mul-float v4, v2, v3

    sub-float v5, v1, v4

    add-float v6, v1, v4

    iget v7, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePx:F

    mul-float/2addr v7, v3

    nop

    iget-object v8, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackRect:Landroid/graphics/RectF;

    sub-float/2addr v0, v7

    invoke-virtual {v8, v7, v5, v0, v6}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v5, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    if-eqz v6, :cond_1

    const v6, -0x33d4478c    # -4.5015504E7f

    goto :goto_0

    :cond_1
    const v6, 0x38ffffff

    :goto_0
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePaint:Landroid/graphics/Paint;

    iget-boolean v6, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    if-eqz v6, :cond_2

    const v6, -0xb41c65

    goto :goto_1

    :cond_2
    const v6, 0x45ffffff    # 8191.9995f

    :goto_1
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackRect:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v5, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mTrackRect:Landroid/graphics/RectF;

    iget-object v6, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mStrokePaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v4, 0x3eb851ec    # 0.36f

    mul-float/2addr v4, v2

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float v6, v4, v5

    sub-float/2addr v2, v6

    mul-float/2addr v2, v3

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-boolean v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    if-eqz v3, :cond_3

    sub-float/2addr v0, v2

    sub-float/2addr v0, v4

    goto :goto_2

    :cond_3
    add-float/2addr v7, v2

    add-float v0, v7, v4

    :goto_2
    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mKnobPaint:Landroid/graphics/Paint;

    iget-boolean v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    if-eqz v3, :cond_4

    const/4 v3, -0x1

    goto :goto_3

    :cond_4
    const v3, -0x30271a

    :goto_3
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mKnobPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v4, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_5
    :goto_4
    return-void
.end method

.method setChecked(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->mChecked:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->invalidate()V

    return-void
.end method
