.class final Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;
.super Landroid/view/View;
.source "NitroSpeedoHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/d4trainer/plus/NitroSpeedoHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SpeedoView"
.end annotation


# static fields
.field private static final COLOR_AMBER:I = -0xa61f5

.field private static final COLOR_DARK_SEG_RIM:I = -0x66000001

.field private static final COLOR_DOT:I = 0x62ffffff

.field private static final COLOR_LIGHT_HALO:I = -0x27000001

.field private static final COLOR_MUTED_LBL:I = -0x61000001

.field private static final COLOR_OK:I = -0xdd1a75

.field private static final COLOR_RED:I = -0xc4a4

.field private static final COLOR_SEG_RIM:I = 0x29ffffff

.field private static final COLOR_SHADOW:I = -0x18000000

.field private static final COLOR_TRACK_BG:I = 0x6b000000

.field private static final COLOR_TRACK_RIM:I = 0x38ffffff

.field private static final RPM_SEG_COUNT:I = 0x10


# instance fields
.field private final barBgPaint:Landroid/graphics/Paint;

.field private final barFillPaint:Landroid/graphics/Paint;

.field private final barRimPaint:Landroid/graphics/Paint;

.field private final barSheenPaint:Landroid/graphics/Paint;

.field private curBoosting:Z

.field private curCharge:F

.field private curEngPct:I

.field private curGear:I

.field private curIntensity:F

.field private curMaxSpeed:I

.field private curNitroColor:I

.field private curNumColor:I

.field private curNumDark:Z

.field private curRpm:F

.field private curSpeed:I

.field private curSprintCenti:I

.field private curSprintStr:Ljava/lang/String;

.field private curUnitColor:I

.field private curUnitDark:Z

.field private final d:F

.field private final digitAdv:F

.field private final digitDimPaint:Landroid/graphics/Paint;

.field private final digitPaint:Landroid/graphics/Paint;

.field private final digitShdPaint:Landroid/graphics/Paint;

.field private final divBotY:F

.field private final divPaint:Landroid/graphics/Paint;

.field private final divTopY:F

.field private final dotPaint:Landroid/graphics/Paint;

.field private final engLblW:F

.field private engineWidth:F

.field private final fixedW:I

.field private final gearLabelWidth:F

.field private final gearLblPaint:Landroid/graphics/Paint;

.field private final gearShdPaint:Landroid/graphics/Paint;

.field private final gearValPaint:Landroid/graphics/Paint;

.field private gearWidth:F

.field private final heightNoNos:I

.field private final heightWithNos:I

.field private final innerW:F

.field private final maxDigits:[C

.field private final maxLblW:F

.field private maxLength:I

.field private maxWidth:F

.field private final metaBaseYNoNos:F

.field private final metaBaseYWithNos:F

.field private final metaLblPaint:Landroid/graphics/Paint;

.field private final metaValPaint:Landroid/graphics/Paint;

.field private final nosFillR:Landroid/graphics/RectF;

.field private final nosLblPaint:Landroid/graphics/Paint;

.field private final nosPctPaint:Landroid/graphics/Paint;

.field private final nosRowH:F

.field private final nosRowTopY:F

.field private final nosShdPaint:Landroid/graphics/Paint;

.field private final nosTextBaseOff:F

.field private final nosTrackH:F

.field private final nosTrackLeft:F

.field private final nosTrackR:Landroid/graphics/RectF;

.field private final nosTrackRad:F

.field private final nosTrackRight:F

.field private final padX:F

.field private final row1BaseY:F

.field private final rpmGap:F

.field private final rpmH:F

.field private final rpmRad:F

.field private final rpmSegW:F

.field private final rpmTopY:F

.field private final segFillPaint:Landroid/graphics/Paint;

.field private final segRect:Landroid/graphics/RectF;

.field private final segRimPaint:Landroid/graphics/Paint;

.field private final shDx:F

.field private final shDy:F

.field private showNosBar:Z

.field private sprintLabelWidth:F

.field private sprintLblText:Ljava/lang/String;

.field private sprintWidth:F

.field private unitMph:Z

.field private final unitPaint:Landroid/graphics/Paint;

.field private final unitShdPaint:Landroid/graphics/Paint;

.field private unitText:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/content/Context;ZIIIZ)V
    .locals 5

    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitDimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitShdPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearShdPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosShdPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barBgPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barRimPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barFillPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barSheenPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->dotPaint:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackR:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosFillR:Landroid/graphics/RectF;

    const/4 v0, 0x3

    new-array v0, v0, [C

    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxDigits:[C

    const/4 v0, 0x0

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    const/4 v2, 0x0

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curRpm:F

    const/4 v3, -0x1

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curGear:I

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curMaxSpeed:I

    iput v3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintCenti:I

    const-string v4, "--.-s"

    iput-object v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    const/16 v4, 0x64

    iput v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    const/high16 v4, 0x3f800000    # 1.0f

    iput v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curCharge:F

    iput v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curBoosting:Z

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v4, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    iput-boolean p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitMph:Z

    if-eqz p2, :cond_0

    const-string p1, "MPH"

    goto :goto_0

    :cond_0
    const-string p1, "KM/H"

    :goto_0
    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitText:Ljava/lang/String;

    if-eqz p2, :cond_1

    const-string p1, "0-60"

    goto :goto_1

    :cond_1
    const-string p1, "0-100"

    :goto_1
    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLblText:Ljava/lang/String;

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumColor:I

    iput p4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitColor:I

    iput p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNitroColor:I

    invoke-static {p3}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->isDarkInk(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumDark:Z

    invoke-static {p4}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->isDarkInk(I)Z

    move-result p1

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitDark:Z

    iput-boolean p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    const-string p1, "sans-serif"

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    const-string p2, "sans-serif-condensed"

    invoke-static {p2, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    const p6, 0x3f59999a    # 0.85f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    const p6, 0x3faccccd    # 1.35f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    const/high16 p6, 0x40900000    # 4.5f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    iput v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    const/high16 p6, 0x430e0000    # 142.0f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p6

    iput p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float p6, p6

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    const/high16 v1, 0x40000000    # 2.0f

    mul-float/2addr v0, v1

    sub-float/2addr p6, v0

    iput p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->innerW:F

    const/high16 p6, 0x42040000    # 33.0f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {p6, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {p6, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitDimPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {p6, v0}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitDimPaint:Landroid/graphics/Paint;

    const v0, 0xffffff

    and-int/2addr p3, v0

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumDark:Z

    if-eqz v0, :cond_2

    const/high16 v0, 0x72000000

    goto :goto_2

    :cond_2
    const/high16 v0, 0x42000000    # 32.0f

    :goto_2
    or-int/2addr p3, v0

    invoke-virtual {p6, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    iget-boolean p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumDark:Z

    const v0, -0x27000001

    const/high16 v1, -0x18000000

    if-eqz p6, :cond_3

    move p6, v0

    goto :goto_3

    :cond_3
    move p6, v1

    :goto_3
    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    const-string p6, "8"

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p3

    const p6, 0x3f75c28f    # 0.96f

    mul-float/2addr p3, p6

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitAdv:F

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    const p6, 0x41033333    # 8.2f

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v2, p6

    invoke-virtual {p3, v2}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitShdPaint:Landroid/graphics/Paint;

    iget-object p4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitShdPaint:Landroid/graphics/Paint;

    iget-boolean p4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitDark:Z

    if-eqz p4, :cond_4

    goto :goto_4

    :cond_4
    move v0, v1

    :goto_4
    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    const p4, 0x40d9999a    # 6.8f

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p6, p4

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    const p4, -0x61000001

    invoke-virtual {p3, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    const/high16 p6, 0x41840000    # 16.5f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    invoke-virtual {p3, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearShdPaint:Landroid/graphics/Paint;

    iget-object p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearShdPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divPaint:Landroid/graphics/Paint;

    const p6, 0x3fb33333    # 1.4f

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v0, p6

    const p6, 0x3f99999a    # 1.2f

    invoke-static {p6, v0}, Ljava/lang/Math;->max(FF)F

    move-result p6

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divPaint:Landroid/graphics/Paint;

    const p6, 0x4cffffff    # 1.3421772E8f

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {p3}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p3

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    const/high16 v0, 0x40400000    # 3.0f

    mul-float/2addr p6, v0

    iget p3, p3, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float p3, p3

    const v2, 0x3f570a3d    # 0.84f

    mul-float/2addr p3, v2

    add-float/2addr p6, p3

    iput p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    const/high16 p6, 0x41680000    # 14.5f

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v2, p6

    sub-float/2addr p3, v2

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divTopY:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr p6, v2

    sub-float/2addr p3, p6

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divBotY:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    const v3, 0x4099999a    # 4.8f

    mul-float/2addr p6, v3

    add-float/2addr p3, p6

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmTopY:F

    const p3, 0x40733333    # 3.8f

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p6, p3

    iput p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmH:F

    const p3, 0x3f8ccccd    # 1.1f

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p6, p3

    invoke-static {v4, p6}, Ljava/lang/Math;->max(FF)F

    move-result p3

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    const p3, 0x3fcccccd    # 1.6f

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p6, p3

    iput p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmGap:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->innerW:F

    iget p6, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmGap:F

    const/high16 v4, 0x41700000    # 15.0f

    mul-float/2addr p6, v4

    sub-float/2addr p3, p6

    const/high16 p6, 0x41800000    # 16.0f

    div-float/2addr p3, p6

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmSegW:F

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    sget-object p6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p3, p6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    const p6, 0x3f19999a    # 0.6f

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v4, p6

    const/high16 p6, 0x3f400000    # 0.75f

    invoke-static {p6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {p3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    const v4, 0x29ffffff

    invoke-virtual {p3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p3, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    const p3, 0x40f9999a    # 7.8f

    iget v4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v4, p3

    invoke-virtual {p1, v4}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosShdPaint:Landroid/graphics/Paint;

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->set(Landroid/graphics/Paint;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosShdPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    const p3, 0x40f33333    # 7.6f

    iget v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v1, p3

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    const p3, -0x14000001

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barBgPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barBgPaint:Landroid/graphics/Paint;

    const/high16 p3, 0x6b000000

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barRimPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barRimPaint:Landroid/graphics/Paint;

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p3, p6

    const p6, 0x3f4ccccd    # 0.8f

    invoke-static {p6, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barRimPaint:Landroid/graphics/Paint;

    const p3, 0x38ffffff

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barFillPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barFillPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barSheenPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barSheenPaint:Landroid/graphics/Paint;

    const p3, 0x55ffffff    # 3.518437E13f

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setColor(I)V

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmTopY:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmH:F

    add-float/2addr p1, p3

    const p3, 0x40933333    # 4.6f

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p5, p3

    add-float/2addr p1, p5

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosRowTopY:F

    const/high16 p1, 0x41180000    # 9.5f

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p3, p1

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosRowH:F

    const p1, 0x408ccccd    # 4.4f

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p3, p1

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackH:F

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackH:F

    mul-float/2addr p1, v2

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    const-string p3, "NOS"

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iget-object p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    const-string p5, "100%"

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p3

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    add-float/2addr p5, p1

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p1, v3

    add-float/2addr p5, p1

    iput p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackLeft:F

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float p1, p1

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    sub-float/2addr p1, p5

    sub-float/2addr p1, p3

    const p3, 0x40866666    # 4.2f

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p5, p3

    sub-float/2addr p1, p5

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRight:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget p3, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    add-float/2addr p3, p1

    neg-float p1, p3

    mul-float/2addr p1, v2

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTextBaseOff:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    const p3, 0x40d33333    # 6.6f

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p5, p3

    invoke-virtual {p1, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    const/high16 p2, 0x40f00000    # 7.5f

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p3, p2

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setTextSize(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    const p2, -0xa000001

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->dotPaint:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->dotPaint:Landroid/graphics/Paint;

    const p2, 0x62ffffff

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    const-string p2, "MAX "

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLblW:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    const-string p2, "ENG "

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->engLblW:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    const-string p2, "G"

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLabelWidth:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curGear:I

    invoke-static {p2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLabel(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearWidth:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLblText:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLabelWidth:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    iget-object p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintWidth:F

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetPCT_STRINGS()[Ljava/lang/String;

    move-result-object p2

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    aget-object p2, p2, p3

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->engineWidth:F

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curMaxSpeed:I

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->updateMaxText(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {p1}, Landroid/graphics/Paint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p1

    iget p2, p1, Landroid/graphics/Paint$FontMetrics;->ascent:F

    neg-float p2, p2

    const p3, 0x3f6147ae    # 0.88f

    mul-float/2addr p2, p3

    iget p1, p1, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    add-float/2addr p1, p3

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p3, v0

    add-float/2addr p1, p3

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosRowTopY:F

    iget p4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosRowH:F

    add-float/2addr p3, p4

    const p4, 0x40666666    # 3.6f

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p5, p4

    add-float/2addr p3, p5

    add-float/2addr p3, p2

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaBaseYWithNos:F

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaBaseYWithNos:F

    add-float/2addr p3, p1

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->heightWithNos:I

    iget p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmTopY:F

    iget p4, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmH:F

    add-float/2addr p3, p4

    const p4, 0x40a66666    # 5.2f

    iget p5, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr p5, p4

    add-float/2addr p3, p5

    add-float/2addr p3, p2

    iput p3, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaBaseYNoNos:F

    iget p2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaBaseYNoNos:F

    add-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->heightNoNos:I

    return-void
.end method

.method private static gearLabel(I)Ljava/lang/String;
    .locals 1

    add-int/lit8 p0, p0, 0x1

    if-gez p0, :cond_0

    const/4 p0, 0x0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetGEAR_STRINGS()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-lt p0, v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetGEAR_STRINGS()[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    add-int/lit8 p0, p0, -0x1

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetGEAR_STRINGS()[Ljava/lang/String;

    move-result-object v0

    aget-object p0, v0, p0

    return-object p0
.end method

.method private static isDarkInk(I)Z
    .locals 2

    ushr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    ushr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    mul-int/lit16 v0, v0, 0x12b

    mul-int/lit16 v1, v1, 0x24b

    add-int/2addr v0, v1

    mul-int/lit8 p0, p0, 0x72

    add-int/2addr v0, p0

    const p0, 0xbb80

    if-ge v0, p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private updateMaxText(I)V
    .locals 3

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curMaxSpeed:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxDigits:[C

    invoke-static {p1, v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->writeMaxDigits(I[C)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLength:I

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxDigits:[C

    const/4 v1, 0x0

    iget v2, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLength:I

    invoke-virtual {p1, v0, v1, v2}, Landroid/graphics/Paint;->measureText([CII)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxWidth:F

    return-void
.end method


# virtual methods
.method getFixedHeight()I
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->heightWithNos:I

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->heightNoNos:I

    :goto_0
    return v0
.end method

.method getFixedWidth()I
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    const/16 v7, 0x64

    div-int/2addr v2, v7

    rem-int/lit8 v2, v2, 0xa

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    div-int/lit8 v3, v3, 0xa

    rem-int/lit8 v3, v3, 0xa

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    rem-int/lit8 v4, v4, 0xa

    const/4 v8, 0x0

    if-nez v2, :cond_0

    const/4 v6, 0x1

    goto :goto_0

    :cond_0
    move v6, v8

    :goto_0
    if-nez v2, :cond_1

    if-nez v3, :cond_1

    const/4 v9, 0x1

    goto :goto_1

    :cond_1
    move v9, v8

    :goto_1
    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitAdv:F

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v11, v12

    add-float/2addr v10, v11

    iget v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitAdv:F

    add-float/2addr v11, v10

    iget v13, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitAdv:F

    add-float/2addr v13, v11

    if-nez v6, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;

    move-result-object v14

    aget-object v14, v14, v2

    iget v15, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    add-float/2addr v15, v10

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    move/from16 v17, v12

    iget v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    add-float/2addr v5, v12

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v15, v5, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    move/from16 v17, v12

    :goto_2
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;

    move-result-object v5

    aget-object v2, v5, v2

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    if-eqz v6, :cond_3

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitDimPaint:Landroid/graphics/Paint;

    goto :goto_3

    :cond_3
    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    :goto_3
    invoke-virtual {v1, v2, v10, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    if-nez v9, :cond_4

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    add-float/2addr v5, v11

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    add-float/2addr v6, v10

    iget-object v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_4
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v3

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    if-eqz v9, :cond_5

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitDimPaint:Landroid/graphics/Paint;

    goto :goto_4

    :cond_5
    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    :goto_4
    invoke-virtual {v1, v2, v11, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    add-float/2addr v3, v13

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    add-float/2addr v5, v6

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetDIGIT_STRINGS()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v4

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitAdv:F

    const v3, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, v3

    add-float/2addr v13, v2

    const/high16 v2, 0x40200000    # 2.5f

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v3, v2

    add-float/2addr v13, v3

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitText:Ljava/lang/String;

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    const v9, 0x3f333333    # 0.7f

    mul-float/2addr v3, v9

    add-float/2addr v3, v13

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    mul-float/2addr v5, v9

    add-float/2addr v4, v5

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitShdPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitText:Ljava/lang/String;

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v13, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curRpm:F

    const v3, 0x3f5eb852    # 0.87f

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_6

    const/16 v16, 0x1

    goto :goto_5

    :cond_6
    move/from16 v16, v8

    :goto_5
    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curGear:I

    invoke-static {v2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLabel(I)Ljava/lang/String;

    move-result-object v10

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float v2, v2

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    sub-float v11, v2, v3

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearWidth:F

    sub-float v2, v11, v2

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    const/high16 v12, 0x40000000    # 2.0f

    mul-float/2addr v3, v12

    sub-float v13, v2, v3

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLabelWidth:F

    sub-float v2, v13, v2

    const/high16 v3, 0x40900000    # 4.5f

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v4, v3

    sub-float/2addr v2, v4

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divPaint:Landroid/graphics/Paint;

    const v14, -0xc4a4

    if-eqz v16, :cond_7

    move v4, v14

    goto :goto_6

    :cond_7
    const v4, 0x52ffffff

    :goto_6
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divTopY:F

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divBotY:F

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->divPaint:Landroid/graphics/Paint;

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    const/high16 v15, -0x18000000

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    const v3, 0x3f19999a    # 0.6f

    mul-float/2addr v2, v3

    add-float/2addr v2, v13

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    iget-object v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    const-string v5, "G"

    invoke-virtual {v1, v5, v2, v4, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    const v3, -0x61000001

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v13, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    if-eqz v16, :cond_8

    move v4, v14

    goto :goto_7

    :cond_8
    const/4 v4, -0x1

    :goto_7
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    const v13, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v13

    add-float/2addr v2, v11

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    mul-float/2addr v5, v13

    add-float/2addr v4, v5

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearShdPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->row1BaseY:F

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v10, v11, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curRpm:F

    const/high16 v4, 0x41800000    # 16.0f

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    if-gez v2, :cond_9

    move v2, v8

    :cond_9
    const/16 v4, 0x10

    if-le v2, v4, :cond_a

    move v2, v4

    :cond_a
    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    move v6, v8

    :goto_8
    const v10, -0xa61f5

    if-ge v6, v4, :cond_f

    iget-object v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRect:Landroid/graphics/RectF;

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmTopY:F

    move/from16 v18, v9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmSegW:F

    add-float/2addr v9, v5

    move/from16 v19, v12

    iget v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmTopY:F

    iget v13, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmH:F

    add-float/2addr v12, v13

    invoke-virtual {v11, v5, v4, v9, v12}, Landroid/graphics/RectF;->set(FFFF)V

    if-ge v6, v2, :cond_d

    const/16 v4, 0xd

    const/16 v9, 0xb

    if-lt v6, v4, :cond_b

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_9

    :cond_b
    if-lt v6, v9, :cond_c

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_9

    :cond_c
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitColor:I

    invoke-virtual {v4, v10}, Landroid/graphics/Paint;->setColor(I)V

    :goto_9
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRect:Landroid/graphics/RectF;

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v10, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-ge v6, v9, :cond_e

    iget-boolean v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitDark:Z

    if-eqz v4, :cond_e

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    const v9, -0x66000001

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRect:Landroid/graphics/RectF;

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget-object v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    const v9, 0x29ffffff

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    goto :goto_a

    :cond_d
    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    const/high16 v9, 0x6b000000

    invoke-virtual {v4, v9}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRect:Landroid/graphics/RectF;

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget-object v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRect:Landroid/graphics/RectF;

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmRad:F

    iget-object v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->segRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v10, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_e
    :goto_a
    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmSegW:F

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->rpmGap:F

    add-float/2addr v4, v9

    add-float/2addr v5, v4

    add-int/lit8 v6, v6, 0x1

    move/from16 v9, v18

    move/from16 v12, v19

    const/16 v4, 0x10

    const v13, 0x3f4ccccd    # 0.8f

    goto/16 :goto_8

    :cond_f
    move/from16 v18, v9

    move/from16 v19, v12

    iget-boolean v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    if-eqz v2, :cond_14

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosRowTopY:F

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosRowH:F

    mul-float v4, v4, v17

    add-float/2addr v2, v4

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTextBaseOff:F

    add-float/2addr v4, v2

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    mul-float v6, v6, v18

    add-float/2addr v5, v6

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    mul-float v6, v6, v18

    add-float/2addr v6, v4

    iget-object v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosShdPaint:Landroid/graphics/Paint;

    const-string v11, "NOS"

    invoke-virtual {v1, v11, v5, v6, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v5, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackH:F

    mul-float v5, v5, v17

    sub-float/2addr v2, v5

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackH:F

    add-float/2addr v5, v2

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackR:Landroid/graphics/RectF;

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackLeft:F

    iget v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRight:F

    invoke-virtual {v6, v9, v2, v11, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackR:Landroid/graphics/RectF;

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget v11, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barBgPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v6, v9, v11, v12}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRight:F

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackLeft:F

    sub-float/2addr v6, v9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curCharge:F

    mul-float/2addr v6, v9

    const v9, 0x3f99999a    # 1.2f

    cmpl-float v9, v6, v9

    const v11, 0x3d4ccccd    # 0.05f

    const v12, 0xffffff

    if-lez v9, :cond_11

    iget-object v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosFillR:Landroid/graphics/RectF;

    iget v13, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackLeft:F

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackLeft:F

    add-float/2addr v10, v6

    invoke-virtual {v9, v13, v2, v10, v5}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barFillPaint:Landroid/graphics/Paint;

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNitroColor:I

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosFillR:Landroid/graphics/RectF;

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget-object v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v6, v9, v10}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-boolean v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curBoosting:Z

    if-nez v5, :cond_10

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    cmpl-float v5, v5, v11

    if-lez v5, :cond_11

    :cond_10
    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    const/high16 v6, 0x42c40000    # 98.0f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    add-int/lit8 v5, v5, 0x3a

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barSheenPaint:Landroid/graphics/Paint;

    shl-int/lit8 v5, v5, 0x18

    or-int/2addr v5, v12

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosFillR:Landroid/graphics/RectF;

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackH:F

    const v9, 0x3ef5c28f    # 0.48f

    mul-float/2addr v6, v9

    add-float/2addr v2, v6

    iput v2, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosFillR:Landroid/graphics/RectF;

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget-object v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barSheenPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_11
    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barRimPaint:Landroid/graphics/Paint;

    iget-boolean v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curBoosting:Z

    if-nez v5, :cond_13

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    cmpl-float v5, v5, v11

    if-lez v5, :cond_12

    goto :goto_b

    :cond_12
    const v5, 0x38ffffff

    goto :goto_c

    :cond_13
    :goto_b
    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNitroColor:I

    and-int/2addr v5, v12

    const/high16 v6, -0x34000000    # -3.3554432E7f

    or-int/2addr v5, v6

    :goto_c
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackR:Landroid/graphics/RectF;

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosTrackRad:F

    iget-object v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barRimPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curCharge:F

    const/high16 v5, 0x42c80000    # 100.0f

    mul-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2, v8, v7}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result v2

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetPCT_STRINGS()[Ljava/lang/String;

    move-result-object v5

    aget-object v2, v5, v2

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    invoke-virtual {v5, v15}, Landroid/graphics/Paint;->setColor(I)V

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float v5, v5

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    sub-float/2addr v5, v6

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    mul-float v6, v6, v18

    add-float/2addr v5, v6

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    mul-float v6, v6, v18

    add-float/2addr v6, v4

    iget-object v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    const v6, -0x14000001

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float v5, v5

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    sub-float/2addr v5, v6

    iget-object v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosPctPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :cond_14
    iget-boolean v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    if-eqz v2, :cond_15

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaBaseYWithNos:F

    goto :goto_d

    :cond_15
    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaBaseYNoNos:F

    :goto_d
    move v8, v2

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDx:F

    const v4, 0x3f266666    # 0.65f

    mul-float v9, v2, v4

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->shDy:F

    mul-float/2addr v2, v4

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v4, v15}, Landroid/graphics/Paint;->setColor(I)V

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    add-float/2addr v4, v9

    add-float v6, v8, v2

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    const-string v5, "MAX "

    invoke-virtual {v1, v5, v4, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v2, v8, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    iget-boolean v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitDark:Z

    if-eqz v4, :cond_16

    const v4, -0x27000001

    goto :goto_e

    :cond_16
    move v4, v15

    :goto_e
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxDigits:[C

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLength:I

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLblW:F

    add-float/2addr v5, v7

    add-float/2addr v5, v9

    iget-object v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    move v10, v3

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    move v11, v6

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitColor:I

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxDigits:[C

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLength:I

    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLblW:F

    add-float v5, v1, v3

    iget-object v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    move-object/from16 v1, p1

    move v6, v8

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxLblW:F

    add-float/2addr v2, v3

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->maxWidth:F

    add-float/2addr v2, v3

    iget v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLabelWidth:F

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintWidth:F

    const v5, 0x400ccccd    # 2.2f

    iget v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v7, v5

    iget v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float v5, v5

    mul-float v5, v5, v17

    add-float v8, v3, v7

    add-float/2addr v8, v4

    mul-float v8, v8, v17

    sub-float/2addr v5, v8

    iget v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float v8, v8, v19

    add-float/2addr v5, v8

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v15}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLblText:Ljava/lang/String;

    add-float v12, v5, v9

    iget-object v13, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v12, v11, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLblText:Ljava/lang/String;

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v5, v6, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v8, v15}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    add-float/2addr v3, v5

    add-float/2addr v3, v7

    add-float v7, v3, v9

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v7, v11, v12}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    const v8, -0xa000001

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    iget-object v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v3, v6, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-float/2addr v3, v4

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetPCT_STRINGS()[Ljava/lang/String;

    move-result-object v4

    iget v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    aget-object v4, v4, v7

    iget v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->engineWidth:F

    iget v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    int-to-float v8, v8

    iget v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->padX:F

    sub-float/2addr v8, v12

    sub-float v7, v8, v7

    iget v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->engLblW:F

    sub-float/2addr v7, v12

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v15}, Landroid/graphics/Paint;->setColor(I)V

    add-float v12, v7, v9

    iget-object v13, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    const-string v14, "ENG "

    invoke-virtual {v1, v14, v12, v11, v13}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v12, v10}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v7, v6, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    const/16 v12, 0x46

    if-lt v10, v12, :cond_17

    const v14, -0xdd1a75

    goto :goto_f

    :cond_17
    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    const/16 v12, 0x23

    if-lt v10, v12, :cond_18

    const v14, -0xa61f5

    goto :goto_f

    :cond_18
    const v14, -0xc4a4

    :goto_f
    iget-object v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    sget-object v12, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v10, v12}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-object v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v10, v15}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v9, v8

    iget-object v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v9, v11, v10}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v9, v14}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v8, v6, v9}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v4, 0x40133333    # 2.3f

    iget v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v8, v4

    sub-float v8, v6, v8

    const v4, 0x3f59999a    # 0.85f

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v6, v4

    const v4, 0x3f4ccccd    # 0.8f

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sub-float v6, v5, v2

    const/high16 v9, 0x40800000    # 4.0f

    iget v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v10, v9

    cmpl-float v6, v6, v10

    if-ltz v6, :cond_19

    add-float/2addr v2, v5

    mul-float v2, v2, v17

    iget-object v5, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_19
    sub-float v2, v7, v3

    const/high16 v5, 0x40800000    # 4.0f

    iget v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->d:F

    mul-float/2addr v6, v5

    cmpl-float v2, v2, v6

    if-ltz v2, :cond_1a

    add-float/2addr v3, v7

    mul-float v3, v3, v17

    iget-object v0, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->dotPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v8, v4, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1a
    return-void
.end method

.method protected onMeasure(II)V
    .locals 0

    iget p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->fixedW:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->getFixedHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->setMeasuredDimension(II)V

    return-void
.end method

.method setMaxSpeed(I)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x3e7

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curMaxSpeed:I

    if-eq p1, v0, :cond_0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->updateMaxText(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_0
    return-void
.end method

.method setNitroColor(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNitroColor:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNitroColor:I

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->nosLblPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->barFillPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_0
    return-void
.end method

.method setNumColor(I)V
    .locals 2

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumColor:I

    if-eq p1, v0, :cond_2

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumColor:I

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->isDarkInk(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumDark:Z

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitDimPaint:Landroid/graphics/Paint;

    const v1, 0xffffff

    and-int/2addr p1, v1

    iget-boolean v1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumDark:Z

    if-eqz v1, :cond_0

    const/high16 v1, 0x72000000

    goto :goto_0

    :cond_0
    const/high16 v1, 0x42000000    # 32.0f

    :goto_0
    or-int/2addr p1, v1

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->digitShdPaint:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curNumDark:Z

    if-eqz v0, :cond_1

    const v0, -0x27000001

    goto :goto_1

    :cond_1
    const/high16 v0, -0x18000000

    :goto_1
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_2
    return-void
.end method

.method setShowNosBar(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    if-eq v0, p1, :cond_0

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->requestLayout()V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_0
    return-void
.end method

.method setSpeed(I)V
    .locals 2

    const/4 v0, 0x0

    const/16 v1, 0x3e7

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result p1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    if-eq p1, v0, :cond_0

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_0
    return-void
.end method

.method setUnitColor(I)V
    .locals 1

    iget v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitColor:I

    if-eq p1, v0, :cond_1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitColor:I

    invoke-static {p1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->isDarkInk(I)Z

    move-result v0

    iput-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitDark:Z

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitShdPaint:Landroid/graphics/Paint;

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curUnitDark:Z

    if-eqz v0, :cond_0

    const v0, -0x27000001

    goto :goto_0

    :cond_0
    const/high16 v0, -0x18000000

    :goto_0
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_1
    return-void
.end method

.method setUnitMph(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitMph:Z

    if-eq v0, p1, :cond_2

    iput-boolean p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitMph:Z

    if-eqz p1, :cond_0

    const-string v0, "MPH"

    goto :goto_0

    :cond_0
    const-string v0, "KM/H"

    :goto_0
    iput-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->unitText:Ljava/lang/String;

    if-eqz p1, :cond_1

    const-string p1, "0-60"

    goto :goto_1

    :cond_1
    const-string p1, "0-100"

    :goto_1
    iput-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLblText:Ljava/lang/String;

    iget-object p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaLblPaint:Landroid/graphics/Paint;

    iget-object v0, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLblText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintLabelWidth:F

    invoke-virtual {p0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    :cond_2
    return-void
.end method

.method updateTelemetry(IFIIIIFFZ)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v2, p5

    move/from16 v3, p9

    const/4 v4, 0x0

    const/16 v5, 0x3e7

    move/from16 v6, p1

    invoke-static {v6, v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result v6

    const/4 v7, 0x0

    cmpg-float v8, p2, v7

    const/high16 v9, 0x3f800000    # 1.0f

    if-gez v8, :cond_0

    move v8, v7

    goto :goto_0

    :cond_0
    cmpl-float v8, p2, v9

    if-lez v8, :cond_1

    move v8, v9

    goto :goto_0

    :cond_1
    move/from16 v8, p2

    :goto_0
    const/4 v10, -0x1

    const/16 v11, 0xa

    if-ge v1, v10, :cond_2

    goto :goto_1

    :cond_2
    if-le v1, v11, :cond_3

    move v10, v11

    goto :goto_1

    :cond_3
    move v10, v1

    :goto_1
    move/from16 v1, p4

    invoke-static {v1, v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result v1

    const/16 v5, 0x64

    move/from16 v12, p6

    invoke-static {v12, v4, v5}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$smclampInt(III)I

    move-result v12

    cmpg-float v13, p7, v7

    if-gez v13, :cond_4

    move v13, v7

    goto :goto_2

    :cond_4
    cmpl-float v13, p7, v9

    if-lez v13, :cond_5

    move v13, v9

    goto :goto_2

    :cond_5
    move/from16 v13, p7

    :goto_2
    cmpg-float v14, p8, v7

    if-gez v14, :cond_6

    goto :goto_3

    :cond_6
    cmpl-float v7, p8, v9

    if-lez v7, :cond_7

    move v7, v9

    goto :goto_3

    :cond_7
    move/from16 v7, p8

    :goto_3
    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    const/4 v14, 0x1

    if-ne v6, v9, :cond_9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curRpm:F

    invoke-static {v9, v8}, Lcom/d4trainer/plus/NitroSpeedoHud;->rpmChanged(FF)Z

    move-result v9

    if-nez v9, :cond_9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curGear:I

    if-ne v10, v9, :cond_9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curMaxSpeed:I

    if-ne v1, v9, :cond_9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintCenti:I

    if-ne v2, v9, :cond_9

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    if-eq v12, v9, :cond_8

    goto :goto_4

    :cond_8
    move v9, v4

    goto :goto_5

    :cond_9
    :goto_4
    move v9, v14

    :goto_5
    iget-boolean v15, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->showNosBar:Z

    if-eqz v15, :cond_e

    if-nez v9, :cond_e

    iget v9, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curCharge:F

    invoke-static {v9, v13}, Lcom/d4trainer/plus/NitroSpeedoHud;->chargeChanged(FF)Z

    move-result v9

    if-nez v9, :cond_d

    const v9, 0x3d4ccccd    # 0.05f

    cmpl-float v15, v7, v9

    if-lez v15, :cond_a

    move v15, v14

    goto :goto_6

    :cond_a
    move v15, v4

    :goto_6
    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    cmpl-float v4, v4, v9

    if-lez v4, :cond_b

    move v4, v14

    goto :goto_7

    :cond_b
    const/4 v4, 0x0

    :goto_7
    if-ne v15, v4, :cond_d

    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    sub-float v4, v7, v4

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v9, 0x3ca3d70a    # 0.02f

    cmpl-float v4, v4, v9

    if-gtz v4, :cond_d

    iget-boolean v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curBoosting:Z

    if-eq v3, v4, :cond_c

    goto :goto_8

    :cond_c
    const/4 v4, 0x0

    goto :goto_9

    :cond_d
    :goto_8
    move v4, v14

    :goto_9
    move v9, v4

    :cond_e
    if-nez v9, :cond_f

    return-void

    :cond_f
    iget v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintCenti:I

    if-eq v2, v4, :cond_12

    iput v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintCenti:I

    if-gez v2, :cond_10

    const-string v2, "--.-s"

    iput-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    goto :goto_b

    :cond_10
    div-int/lit8 v4, v2, 0x64

    rem-int/2addr v2, v5

    if-ge v2, v11, :cond_11

    const-string v5, "0"

    goto :goto_a

    :cond_11
    const-string v5, ""

    :goto_a
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v9, "."

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "s"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    :goto_b
    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    iget-object v4, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSprintStr:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->sprintWidth:F

    :cond_12
    iput v6, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curSpeed:I

    iput v8, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curRpm:F

    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curGear:I

    if-eq v2, v10, :cond_13

    iput v10, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curGear:I

    iget-object v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearValPaint:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearLabel(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v2

    iput v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->gearWidth:F

    :cond_13
    iget v2, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curMaxSpeed:I

    if-eq v2, v1, :cond_14

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->updateMaxText(I)V

    :cond_14
    iget v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    if-eq v1, v12, :cond_15

    iput v12, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curEngPct:I

    iget-object v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->metaValPaint:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->-$$Nest$sfgetPCT_STRINGS()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, v12

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v1

    iput v1, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->engineWidth:F

    :cond_15
    iput v13, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curCharge:F

    iput v7, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curIntensity:F

    iput-boolean v3, v0, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->curBoosting:Z

    invoke-virtual {v0}, Lcom/d4trainer/plus/NitroSpeedoHud$SpeedoView;->invalidate()V

    return-void
.end method
