.class final Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;
.super Landroid/view/View;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/LauncherUiTheme;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "TelegramBadgeView"
.end annotation


# instance fields
.field private final mBgPaint:Landroid/graphics/Paint;

.field private mCx:F

.field private mCy:F

.field private final mPathDark:Landroid/graphics/Path;

.field private final mPathMain:Landroid/graphics/Path;

.field private final mPathMid:Landroid/graphics/Path;

.field private final mPlaneDark:Landroid/graphics/Paint;

.field private final mPlaneMain:Landroid/graphics/Paint;

.field private final mPlaneMid:Landroid/graphics/Paint;

.field private mR:F

.field private final mRimPaint:Landroid/graphics/Paint;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mBgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mRimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMain:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMid:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneDark:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mRimPaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mRimPaint:Landroid/graphics/Paint;

    const v1, -0x7f000001

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mRimPaint:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p1, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMain:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMain:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMid:Landroid/graphics/Paint;

    const v0, -0x372516

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMid:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneDark:Landroid/graphics/Paint;

    const v0, -0x563623

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneDark:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 4

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mR:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mCx:F

    iget v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mCy:F

    iget v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mR:F

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mBgPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mCx:F

    iget v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mCy:F

    iget v2, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mR:F

    iget-object v3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mRimPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMain:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneMid:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPlaneDark:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 8

    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p3

    int-to-float v4, p3

    int-to-float p1, p1

    const/high16 p3, 0x3f000000    # 0.5f

    mul-float p4, p1, p3

    iput p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mCx:F

    int-to-float p2, p2

    mul-float p4, p2, p3

    iput p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mCy:F

    mul-float p4, v4, p3

    iget-object v0, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    mul-float/2addr v0, p3

    sub-float/2addr p4, v0

    iput p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mR:F

    iget-object p4, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mBgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/LinearGradient;

    const v6, -0xe16938

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const v5, -0xc8511e

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sub-float/2addr p1, v4

    mul-float/2addr p1, p3

    sub-float/2addr p2, v4

    mul-float/2addr p2, p3

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    const p4, 0x3e570a3d    # 0.21f

    mul-float/2addr p4, v4

    add-float/2addr p4, p1

    const v0, 0x3efd70a4    # 0.495f

    mul-float/2addr v0, v4

    add-float v1, p2, v0

    invoke-virtual {p3, p4, v1}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    const p4, 0x3f451eb8    # 0.77f

    mul-float/2addr p4, v4

    add-float/2addr p4, p1

    const v1, 0x3e8ccccd    # 0.275f

    mul-float/2addr v1, v4

    add-float/2addr v1, p2

    invoke-virtual {p3, p4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    const p4, 0x3f2ccccd    # 0.675f

    mul-float/2addr p4, v4

    add-float/2addr p4, p1

    const v1, 0x3f4147ae    # 0.755f

    mul-float/2addr v1, v4

    add-float/2addr v1, p2

    invoke-virtual {p3, p4, v1}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    add-float/2addr v0, p1

    const p4, 0x3f1eb852    # 0.62f

    mul-float/2addr p4, v4

    add-float/2addr p4, p2

    invoke-virtual {p3, v0, p4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    const v1, 0x3ed47ae1    # 0.415f

    mul-float/2addr v1, v4

    add-float/2addr v1, p1

    const v2, 0x3f31eb85    # 0.695f

    mul-float/2addr v2, v4

    add-float v3, p2, v2

    invoke-virtual {p3, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    const v5, 0x3eca3d71    # 0.395f

    mul-float/2addr v5, v4

    add-float/2addr v5, p1

    const v6, 0x3f0f5c29    # 0.56f

    mul-float/2addr v6, v4

    add-float/2addr v6, p2

    invoke-virtual {p3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMain:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    invoke-virtual {p3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    add-float/2addr v2, p1

    const v5, 0x3eb33333    # 0.35f

    mul-float/2addr v5, v4

    add-float/2addr v5, p2

    invoke-virtual {p3, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    const v2, 0x3ee8f5c3    # 0.455f

    mul-float/2addr v2, v4

    add-float/2addr p1, v2

    const v2, 0x3f170a3d    # 0.59f

    mul-float/2addr v4, v2

    add-float/2addr p2, v4

    invoke-virtual {p3, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    invoke-virtual {p3, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathMid:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->close()V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    invoke-virtual {p3}, Landroid/graphics/Path;->reset()V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    invoke-virtual {p3, v1, v3}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object p3, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    invoke-virtual {p3, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    invoke-virtual {p1, v0, p4}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object p1, p0, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;->mPathDark:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    return-void
.end method
