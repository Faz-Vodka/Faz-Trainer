.class public final Lcom/d4trainer/plus/TrainerHybridMenuView;
.super Ljava/lang/Object;
.source "TrainerHybridMenuView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;,
        Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;
    }
.end annotation


# static fields
.field private static final CHAR_BUF:[C

.field private static final EMPTY_LINES:[Ljava/lang/String;

.field private static final HEX_BUF:[C

.field private static final HEX_DIGITS:[C

.field private static final KIND_ACTION:I = 0x4

.field private static final KIND_COLOR:I = 0x6

.field private static final KIND_INFO:I = 0x8

.field private static final KIND_NAV:I = 0x1

.field private static final KIND_OPTION:I = 0x5

.field private static final KIND_ROOT_CAT:I = 0x0

.field private static final KIND_SEARCH_ROW:I = 0xa

.field private static final KIND_SECTION:I = 0x9

.field private static final KIND_SLIDER:I = 0x3

.field private static final KIND_TEXT:I = 0x7

.field private static final KIND_TOGGLE:I = 0x2

.field private static final P_BG:Landroid/graphics/Paint;

.field private static final P_FILL:Landroid/graphics/Paint;

.field private static final P_STROKE:Landroid/graphics/Paint;

.field private static final TMP:Landroid/graphics/RectF;

.field private static final TMP2:Landroid/graphics/RectF;

.field private static final TOUCH_IDLE:I = 0x0

.field private static final TOUCH_SCROLL_V:I = 0x1

.field private static final TOUCH_SLIDER_DRAG:I = 0x2

.field private static final TP_BADGE:Landroid/text/TextPaint;

.field private static final TP_SUB:Landroid/text/TextPaint;

.field private static final TP_TITLE:Landroid/text/TextPaint;

.field private static final W_BUF:[F

.field private static final ZONE_BODY:I = 0x0

.field private static final ZONE_OPT_CENTER:I = 0x5

.field private static final ZONE_OPT_LEFT:I = 0x3

.field private static final ZONE_OPT_RIGHT:I = 0x4

.field private static final ZONE_SLIDER_TRACK:I = 0x1

.field private static final ZONE_SLIDER_VAL:I = 0x2

.field private static sActiveDirty:Z

.field private static final sActiveSubmenus:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sAllSubmenus:[Le/l;

.field private static sB:[F

.field private static sBoldTf:Landroid/graphics/Typeface;

.field private static sCachedLanguage:I

.field private static sCachedList:Ljava/util/List;

.field private static sCachedListSize:I

.field private static sCachedScale:F

.field private static sCachedSearch:Z

.field private static sCachedSubId:Ljava/lang/String;

.field private static sCachedWidth:I

.field private static sCardTextWidth:[F

.field private static sClassAPending:Le/d;

.field private static sCols:I

.field private static sContentH:F

.field private static sCount:I

.field private static sDownIdx:I

.field private static sDownX:F

.field private static sDownY:F

.field private static sDownZone:I

.field private static sHasAnyActive:Z

.field private static sIconId:[I

.field private static sKind:[I

.field private static sL:[F

.field private static sLastActiveScanMs:J

.field private static sLastBgActive:Z

.field private static sLastClassAMs:J

.field private static sLastFooterIdx:I

.field private static sLastSliderIpcMs:J

.field private static sLastSliderIpcVal:D

.field private static sLastY:F

.field private static sLongPressFired:Z

.field private static sLongPressRunnable:Ljava/lang/Runnable;

.field private static sMedTf:Landroid/graphics/Typeface;

.field private static sOwner:Lc/o;

.field private static final sPaintMeasurer:Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;

.field private static sR:[F

.field private static sRegTf:Landroid/graphics/Typeface;

.field private static sSpan:[I

.field private static sSubLineH:F

.field private static sSubLines:[[Ljava/lang/String;

.field private static sSubmenuCacheCount:I

.field private static sSubmenuCacheReg:Le/i;

.field private static sT:[F

.field private static sTextBlockH:[F

.field private static sTitleLineH:F

.field private static sTitleLines:[[Ljava/lang/String;

.field private static sTopBlockH:[F

.field private static sTouchMode:I

.field private static sVelocity:Landroid/view/VelocityTracker;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsDownIdx()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsTouchMode()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsLongPressFired(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressFired:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smtoggleFavourite(Lc/o;Le/d;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->toggleFavourite(Lc/o;Le/d;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 6

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_BG:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    new-instance v0, Landroid/text/TextPaint;

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    const/16 v0, 0xa0

    new-array v0, v0, [C

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    new-array v0, v1, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    const/4 v0, 0x2

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    const/16 v2, 0x40

    new-array v3, v2, [F

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    new-array v3, v2, [F

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    new-array v3, v2, [F

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    new-array v3, v2, [F

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    new-array v3, v2, [I

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    new-array v3, v2, [I

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    new-array v3, v2, [[Ljava/lang/String;

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    new-array v3, v2, [[Ljava/lang/String;

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    new-array v3, v2, [I

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sIconId:[I

    const/16 v3, 0x9

    new-array v3, v3, [C

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->HEX_BUF:[C

    const-string v3, "0123456789ABCDEF"

    invoke-virtual {v3}, Ljava/lang/String;->toCharArray()[C

    move-result-object v3

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->HEX_DIGITS:[C

    new-array v3, v2, [F

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTextBlockH:[F

    new-array v3, v2, [F

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCardTextWidth:[F

    new-array v2, v2, [F

    sput-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    const/4 v2, 0x0

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLineH:F

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    new-array v2, v0, [Ljava/lang/String;

    sput-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    new-instance v2, Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;

    const/4 v3, 0x0

    invoke-direct {v2, v3}, Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;-><init>(Lcom/d4trainer/plus/TrainerHybridMenuView-IA;)V

    sput-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sPaintMeasurer:Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;

    const/4 v2, -0x1

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedListSize:I

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedWidth:I

    const/high16 v4, -0x40800000    # -1.0f

    sput v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedScale:F

    const-string v4, ""

    sput-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedSubId:Ljava/lang/String;

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedSearch:Z

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedLanguage:I

    new-instance v4, Ljava/util/HashSet;

    const/16 v5, 0x20

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    sput-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveSubmenus:Ljava/util/HashSet;

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheReg:Le/i;

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheCount:I

    new-array v4, v0, [Le/l;

    sput-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sAllSubmenus:[Le/l;

    sput-boolean v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveDirty:Z

    const-wide/16 v4, 0x0

    sput-wide v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastActiveScanMs:J

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sHasAnyActive:Z

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastBgActive:Z

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownZone:I

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressFired:Z

    sput-wide v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastClassAMs:J

    sput-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sClassAPending:Le/d;

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastFooterIdx:I

    sput-wide v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcMs:J

    const-wide/high16 v0, 0x7ff8000000000000L    # Double.NaN

    sput-wide v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcVal:D

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_BG:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static appendBrokenToken(Ljava/lang/String;FILcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "FI",
            "Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/StringBuilder;",
            ")V"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v2, p2, :cond_2

    add-int/lit8 v2, v1, 0x1

    :goto_1
    if-ge v2, v0, :cond_0

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-interface {p3, v4}, Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;->measure(Ljava/lang/String;)F

    move-result v4

    cmpg-float v4, v4, p1

    if-gtz v4, :cond_0

    move v2, v3

    goto :goto_1

    :cond_0
    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    nop

    if-ge v2, v0, :cond_1

    invoke-virtual {p4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    invoke-virtual {p5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2
    move v1, v2

    goto :goto_0

    :cond_2
    return-void
.end method

.method private static applySliderFromTouch(Lc/o;ILe/h;FFZ)V
    .locals 9

    if-eqz p0, :cond_10

    if-eqz p2, :cond_10

    iget-object v0, p2, Le/h;->a:Le/d;

    if-eqz v0, :cond_10

    if-ltz p1, :cond_10

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-lt p1, v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v2, p2, Le/h;->a:Le/d;

    const/high16 v0, 0x41280000    # 10.5f

    mul-float/2addr v0, p4

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    aget v1, v1, p1

    add-float/2addr v1, v0

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, p4

    add-float/2addr v1, v3

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    aget v3, v3, p1

    sub-float/2addr v3, v0

    const/high16 v4, 0x42380000    # 46.0f

    mul-float/2addr v4, p4

    sub-float/2addr v3, v4

    const/high16 v4, 0x41400000    # 12.0f

    mul-float/2addr p4, v4

    add-float/2addr p4, v1

    cmpg-float p4, v3, p4

    if-gtz p4, :cond_1

    sget-object p4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    aget p4, p4, p1

    sub-float v3, p4, v0

    :cond_1
    sub-float/2addr p3, v1

    sub-float/2addr v3, v1

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-static {p4, v3}, Ljava/lang/Math;->max(FF)F

    move-result v0

    div-float/2addr p3, v0

    const/4 v0, 0x0

    invoke-static {p4, p3}, Ljava/lang/Math;->min(FF)F

    move-result p3

    invoke-static {v0, p3}, Ljava/lang/Math;->max(FF)F

    move-result p3

    iget p4, v2, Le/d;->f:I

    const/4 v0, 0x6

    if-ne p4, v0, :cond_2

    iget-object p4, p0, Lc/o;->E:Lc/t;

    if-eqz p4, :cond_2

    iget-object p0, p0, Lc/o;->E:Lc/t;

    invoke-virtual {p0, p1, p2, p3}, Lc/t;->c(ILe/h;F)V

    return-void

    :cond_2
    iget-wide v0, v2, Le/d;->l:D

    iget-wide v3, v2, Le/d;->m:D

    iget-wide v5, v2, Le/d;->n:D

    sub-double v7, v3, v0

    float-to-double p3, p3

    mul-double/2addr v7, p3

    add-double/2addr v7, v0

    const-wide/16 p3, 0x0

    cmpl-double p3, v5, p3

    if-lez p3, :cond_3

    sub-double/2addr v7, v0

    div-double/2addr v7, v5

    invoke-static {v7, v8}, Ljava/lang/Math;->round(D)J

    move-result-wide p3

    long-to-double p3, p3

    mul-double/2addr p3, v5

    add-double v7, v0, p3

    :cond_3
    invoke-static {v3, v4, v7, v8}, Ljava/lang/Math;->min(DD)D

    move-result-wide p3

    invoke-static {v0, v1, p3, p4}, Ljava/lang/Math;->max(DD)D

    move-result-wide p3

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object p0

    if-nez p0, :cond_4

    return-void

    :cond_4
    iget-object v0, v2, Le/d;->g:Le/j;

    sget-object v1, Le/j;->b:Le/j;

    const-wide v3, 0x3e7ad7f29abcaf48L    # 1.0E-7

    const/4 v5, 0x0

    if-ne v0, v1, :cond_b

    iget-wide v0, v2, Le/d;->s:D

    sub-double v0, p3, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(D)D

    move-result-wide v0

    cmpl-double v0, v0, v3

    const/4 v1, 0x1

    if-lez v0, :cond_5

    move v0, v1

    goto :goto_0

    :cond_5
    move v0, v5

    :goto_0
    if-eqz v0, :cond_6

    invoke-virtual {v2, p3, p4, v5}, Le/d;->e(DZ)V

    sget v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastFooterIdx:I

    if-eq v6, p1, :cond_6

    sput p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastFooterIdx:I

    invoke-virtual {p0, p1, p2}, Lc/v;->y(ILe/h;)V

    :cond_6
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    if-eqz p5, :cond_8

    sget-wide v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcVal:D

    invoke-static {v6, v7}, Ljava/lang/Double;->isNaN(D)Z

    move-result p5

    if-nez p5, :cond_7

    sget-wide v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcVal:D

    sub-double v6, p3, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpl-double p5, v6, v3

    if-lez p5, :cond_9

    :cond_7
    move v5, v1

    goto :goto_1

    :cond_8
    if-eqz v0, :cond_9

    sget-wide v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcMs:J

    sub-long v3, p1, v3

    const-wide/16 v6, 0x2d

    cmp-long p5, v3, v6

    if-ltz p5, :cond_9

    move v5, v1

    :cond_9
    :goto_1
    if-eqz v5, :cond_a

    iget-object p5, p0, Lc/v;->d:La/d;

    if-eqz p5, :cond_a

    sput-wide p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcMs:J

    sput-wide p3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcVal:D

    nop

    invoke-virtual {p0}, Lc/v;->n()I

    move-result v7

    iget-object v1, p0, Lc/v;->d:La/d;

    invoke-static {p3, p4}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    long-to-int v4, p0

    double-to-float v5, p3

    const-string v6, ""

    const/4 v3, 0x2

    invoke-virtual/range {v1 .. v7}, La/d;->c(Le/d;IIFLjava/lang/String;I)La/c;

    :cond_a
    goto :goto_2

    :cond_b
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v6, v2, Le/d;->s:D

    sub-double v6, p3, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->abs(D)D

    move-result-wide v6

    cmpl-double v3, v6, v3

    if-lez v3, :cond_d

    invoke-virtual {v2, p3, p4, v5}, Le/d;->e(DZ)V

    sget p3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastFooterIdx:I

    if-eq p3, p1, :cond_c

    sput p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastFooterIdx:I

    invoke-virtual {p0, p1, p2}, Lc/v;->y(ILe/h;)V

    :cond_c
    sput-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sClassAPending:Le/d;

    :cond_d
    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sClassAPending:Le/d;

    if-ne p0, v2, :cond_f

    if-nez p5, :cond_e

    sget-wide p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastClassAMs:J

    sub-long p0, v0, p0

    const-wide/16 p2, 0x20

    cmp-long p0, p0, p2

    if-ltz p0, :cond_f

    :cond_e
    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sClassAPending:Le/d;

    sput-wide v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastClassAMs:J

    iget-object p0, v2, Le/d;->z:Le/c;

    if-eqz p0, :cond_f

    iget-object p0, v2, Le/d;->z:Le/c;

    invoke-interface {p0, v2}, Le/c;->b(Le/d;)V

    :cond_f
    :goto_2
    return-void

    :cond_10
    :goto_3
    return-void
.end method

.method public static balanceAdaptiveSpans([I[III)V
    .locals 4

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    if-lez p2, :cond_6

    const/4 v0, 0x1

    if-gt p3, v0, :cond_0

    goto :goto_3

    :cond_0
    const/4 p3, 0x0

    :goto_0
    if-ge p3, p2, :cond_5

    aget v1, p0, p3

    if-ne v1, v0, :cond_4

    aget v1, p1, p3

    const/16 v2, 0x9

    if-eq v1, v2, :cond_4

    move v1, p3

    :goto_1
    if-ge v1, p2, :cond_1

    aget v3, p0, v1

    if-ne v3, v0, :cond_1

    aget v3, p1, v1

    if-eq v3, v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    sub-int v2, v1, p3

    const/4 v3, 0x2

    if-ne v2, v0, :cond_2

    aput v3, p0, p3

    goto :goto_2

    :cond_2
    and-int/lit8 p3, v2, 0x1

    if-ne p3, v0, :cond_3

    add-int/lit8 p3, v1, -0x1

    aput v3, p0, p3

    :cond_3
    :goto_2
    move p3, v1

    goto :goto_0

    :cond_4
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    :cond_5
    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method private static boldFont()Landroid/graphics/Typeface;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sBoldTf:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sBoldTf:Landroid/graphics/Typeface;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sBoldTf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method private static cancelLongPress(Landroid/view/View;)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_0
    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressRunnable:Ljava/lang/Runnable;

    const/4 p0, 0x0

    sput-boolean p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressFired:Z

    return-void
.end method

.method public static clampScroll(Lc/o;)V
    .locals 3

    if-eqz p0, :cond_5

    iget-object v0, p0, Lc/o;->D:Lc/w;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/o;->D:Lc/w;

    iget v0, v0, Lc/w;->d:I

    :goto_0
    invoke-static {p0, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureLayout(Lc/o;I)V

    invoke-virtual {p0}, Lc/o;->getHeight()I

    move-result v0

    if-lez v0, :cond_2

    invoke-virtual {p0}, Lc/o;->getHeight()I

    move-result v0

    goto :goto_1

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeViewportHeight(Lc/o;)I

    move-result v0

    :goto_1
    sget v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    sub-int/2addr v1, v0

    const/4 v0, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lc/o;->L:I

    if-gez v2, :cond_3

    iput v0, p0, Lc/o;->L:I

    :cond_3
    iget v0, p0, Lc/o;->L:I

    if-le v0, v1, :cond_4

    iput v1, p0, Lc/o;->L:I

    :cond_4
    return-void

    :cond_5
    :goto_2
    return-void
.end method

.method private static classifyKind(Le/d;ZZ)I
    .locals 3

    const/16 v0, 0x8

    if-nez p0, :cond_0

    return v0

    :cond_0
    iget v1, p0, Le/d;->f:I

    const/16 v2, 0xb

    if-ne v1, v2, :cond_1

    const/16 p0, 0x9

    return p0

    :cond_1
    if-eqz p2, :cond_2

    const/16 p0, 0xa

    return p0

    :cond_2
    const/4 p2, 0x1

    if-eqz p1, :cond_3

    iget p1, p0, Le/d;->f:I

    if-ne p1, p2, :cond_3

    iget-object p1, p0, Le/d;->a:Ljava/lang/String;

    invoke-static {p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isRootCategoryId(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p0, 0x0

    return p0

    :cond_3
    iget p0, p0, Le/d;->f:I

    packed-switch p0, :pswitch_data_0

    return v0

    :pswitch_0
    const/4 p0, 0x6

    return p0

    :pswitch_1
    const/4 p0, 0x7

    return p0

    :pswitch_2
    const/4 p0, 0x5

    return p0

    :pswitch_3
    const/4 p0, 0x3

    return p0

    :pswitch_4
    const/4 p0, 0x4

    return p0

    :pswitch_5
    const/4 p0, 0x2

    return p0

    :pswitch_6
    return p2

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_1
        :pswitch_0
        :pswitch_4
    .end packed-switch
.end method

.method static collectActiveSubmenus(Le/i;[Le/l;ZLjava/util/HashSet;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/i;",
            "[",
            "Le/l;",
            "Z",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-virtual {p3}, Ljava/util/HashSet;->clear()V

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    iget-object v1, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    if-nez v1, :cond_0

    goto/16 :goto_6

    :cond_0
    nop

    const/4 v1, 0x1

    if-eqz p1, :cond_a

    move v2, v0

    move v3, v2

    :goto_0
    array-length v4, p1

    if-ge v2, v4, :cond_9

    aget-object v4, p1, v2

    if-eqz v4, :cond_8

    iget-object v5, v4, Le/l;->a:Ljava/lang/String;

    if-eqz v5, :cond_8

    iget-object v5, v4, Le/l;->d:Ljava/util/ArrayList;

    if-nez v5, :cond_1

    goto :goto_4

    :cond_1
    iget-object v5, v4, Le/l;->a:Ljava/lang/String;

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isPreferenceSubmenuForBubble(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_4

    :cond_2
    iget-object v5, v4, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v6

    move v7, v0

    :goto_1
    if-ge v7, v6, :cond_8

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Le/d;

    if-eqz v8, :cond_7

    iget-object v9, v8, Le/d;->a:Ljava/lang/String;

    invoke-static {v9}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isPreferenceItemForBubble(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    goto :goto_3

    :cond_3
    iget v9, v8, Le/d;->f:I

    const/4 v10, 0x2

    if-ne v9, v10, :cond_4

    iget-boolean v9, v8, Le/d;->r:Z

    if-nez v9, :cond_5

    :cond_4
    invoke-static {v8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isActiveModeOption(Le/d;)Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_5
    move v8, v1

    goto :goto_2

    :cond_6
    move v8, v0

    :goto_2
    if-eqz v8, :cond_7

    iget-object v3, v4, Le/l;->a:Ljava/lang/String;

    invoke-static {p0, v3, p3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->markSubmenuAndAncestors(Le/i;Ljava/lang/String;Ljava/util/HashSet;)V

    nop

    move v3, v1

    goto :goto_4

    :cond_7
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_8
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_9
    move v0, v3

    :cond_a
    if-eqz p2, :cond_b

    const-string p1, "player_bodyguard"

    invoke-static {p0, p1, p3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->markSubmenuAndAncestors(Le/i;Ljava/lang/String;Ljava/util/HashSet;)V

    goto :goto_5

    :cond_b
    move v1, v0

    :goto_5
    return v1

    :cond_c
    :goto_6
    return v0
.end method

.method private static computeCardHeight(IIF)F
    .locals 4

    const/4 v0, 0x2

    const/high16 v1, 0x42880000    # 68.0f

    const/high16 v2, 0x42840000    # 66.0f

    const/high16 v3, 0x42680000    # 58.0f

    packed-switch p0, :pswitch_data_0

    const/high16 p0, 0x42800000    # 64.0f

    mul-float/2addr p2, p0

    return p2

    :pswitch_0
    const/high16 p0, 0x42780000    # 62.0f

    mul-float/2addr p2, p0

    return p2

    :pswitch_1
    const/high16 p0, 0x41e00000    # 28.0f

    mul-float/2addr p2, p0

    return p2

    :pswitch_2
    const/high16 p0, 0x42500000    # 52.0f

    mul-float/2addr p2, p0

    return p2

    :pswitch_3
    mul-float/2addr p2, v3

    return p2

    :pswitch_4
    mul-float/2addr p2, v3

    return p2

    :pswitch_5
    if-ne p1, v0, :cond_0

    const/high16 p0, 0x42700000    # 60.0f

    goto :goto_0

    :cond_0
    const/high16 p0, 0x42a00000    # 80.0f

    :goto_0
    mul-float/2addr p2, p0

    return p2

    :pswitch_6
    if-ne p1, v0, :cond_1

    mul-float/2addr p2, v3

    goto :goto_1

    :cond_1
    mul-float/2addr p2, v1

    :goto_1
    return p2

    :pswitch_7
    const/high16 p0, 0x429c0000    # 78.0f

    mul-float/2addr p2, p0

    return p2

    :pswitch_8
    mul-float/2addr p2, v1

    return p2

    :pswitch_9
    mul-float/2addr p2, v2

    return p2

    :pswitch_a
    mul-float/2addr p2, v2

    return p2

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static computeScroll(Lc/o;)V
    .locals 2

    if-eqz p0, :cond_2

    iget-object v0, p0, Lc/o;->z:Landroid/widget/OverScroller;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/o;->z:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v0

    iput v0, p0, Lc/o;->L:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->clampScroll(Lc/o;)V

    invoke-virtual {p0}, Lc/o;->postInvalidateOnAnimation()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private static computeSpan(Le/d;IIZ)I
    .locals 2

    const/4 v0, 0x1

    if-le p2, v0, :cond_9

    if-nez p0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p3, :cond_1

    if-nez p1, :cond_1

    return v0

    :cond_1
    const/16 p2, 0x9

    const/4 p3, 0x2

    if-eq p1, p2, :cond_8

    const/16 p2, 0x8

    if-eq p1, p2, :cond_8

    const/4 p2, 0x6

    if-eq p1, p2, :cond_8

    const/4 p2, 0x7

    if-eq p1, p2, :cond_8

    const/16 p2, 0xa

    if-ne p1, p2, :cond_2

    goto :goto_2

    :cond_2
    const-string p2, "__active_disable_all__"

    iget-object v1, p0, Le/d;->a:Ljava/lang/String;

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_7

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isExitGameItem(Le/d;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_1

    :cond_3
    const/4 p2, 0x5

    if-ne p1, p2, :cond_6

    iget-object p1, p0, Le/d;->q:Ljava/util/List;

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    :goto_0
    iget-object p2, p0, Le/d;->q:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_5

    iget-object p2, p0, Le/d;->q:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v1, 0xe

    if-le p2, v1, :cond_4

    return p3

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_5
    iget-object p1, p0, Le/d;->b:Ljava/lang/String;

    if-eqz p1, :cond_6

    iget-object p0, p0, Le/d;->b:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    const/16 p1, 0x16

    if-le p0, p1, :cond_6

    return p3

    :cond_6
    return v0

    :cond_7
    :goto_1
    return p3

    :cond_8
    :goto_2
    return p3

    :cond_9
    :goto_3
    return v0
.end method

.method private static computeTextWidthForCard(IIFFLe/d;ZZ)F
    .locals 17

    move-object/from16 v0, p4

    const/high16 v1, 0x41200000    # 10.0f

    mul-float v1, v1, p3

    const/high16 v2, 0x41900000    # 18.0f

    const/high16 v3, 0x42840000    # 66.0f

    const/4 v4, 0x0

    const/4 v5, 0x2

    const/high16 v6, 0x40c00000    # 6.0f

    const/high16 v7, 0x41e00000    # 28.0f

    const/high16 v8, 0x42000000    # 32.0f

    const/high16 v9, 0x41600000    # 14.0f

    const/high16 v10, 0x41000000    # 8.0f

    const v11, 0x41333333    # 11.2f

    const/high16 v12, 0x41d00000    # 26.0f

    const/high16 v13, 0x41c00000    # 24.0f

    const/high16 v14, 0x42100000    # 36.0f

    const/high16 v15, 0x40800000    # 4.0f

    const/high16 v16, 0x40000000    # 2.0f

    packed-switch p0, :pswitch_data_0

    mul-float v0, p3, v14

    mul-float v1, v1, v16

    sub-float v1, p2, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_0
    if-nez p5, :cond_0

    mul-float v4, p3, v13

    goto/16 :goto_1

    :cond_0
    if-eqz v0, :cond_1

    iget v3, v0, Le/d;->f:I

    if-ne v3, v5, :cond_1

    const/high16 v0, 0x42480000    # 50.0f

    mul-float v4, p3, v0

    goto/16 :goto_1

    :cond_1
    if-eqz v0, :cond_2

    iget v3, v0, Le/d;->f:I

    const/4 v5, 0x1

    if-ne v3, v5, :cond_2

    mul-float v4, p3, v2

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_4

    iget v2, v0, Le/d;->f:I

    const/4 v3, 0x3

    if-eq v2, v3, :cond_3

    iget v2, v0, Le/d;->f:I

    const/16 v3, 0x9

    if-ne v2, v3, :cond_4

    :cond_3
    const/high16 v0, 0x42780000    # 62.0f

    mul-float v4, p3, v0

    goto :goto_1

    :cond_4
    if-eqz v0, :cond_7

    iget v2, v0, Le/d;->f:I

    const/4 v3, 0x4

    const/4 v5, 0x5

    if-eq v2, v3, :cond_5

    iget v2, v0, Le/d;->f:I

    if-eq v2, v5, :cond_5

    iget v2, v0, Le/d;->f:I

    const/4 v3, 0x6

    if-ne v2, v3, :cond_7

    :cond_5
    iget v2, v0, Le/d;->f:I

    if-ne v2, v5, :cond_6

    move/from16 v2, p6

    invoke-static {v0, v2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->currentOptionLabel(Le/d;Z)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_6
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->formatNumericValue(Le/d;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v11, v11, p3

    invoke-virtual {v2, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    const v2, 0x3eae147b    # 0.34f

    mul-float v2, v2, p2

    const/high16 v3, 0x42300000    # 44.0f

    mul-float v3, v3, p3

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v4, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v4, 0x41800000    # 16.0f

    mul-float v4, v4, p3

    add-float/2addr v0, v4

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v10, v10, p3

    add-float v4, v0, v10

    goto :goto_1

    :cond_7
    nop

    :goto_1
    mul-float v14, v14, p3

    mul-float v1, v1, v16

    sub-float v0, p2, v1

    mul-float v12, v12, p3

    sub-float/2addr v0, v12

    mul-float v1, p3, v15

    sub-float/2addr v0, v1

    sub-float/2addr v0, v4

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_1
    const/high16 v0, 0x42200000    # 40.0f

    mul-float v0, v0, p3

    mul-float v1, p3, v9

    sub-float v1, p2, v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_2
    nop

    if-eqz v0, :cond_8

    iget-object v2, v0, Le/d;->w:Ljava/lang/String;

    if-eqz v2, :cond_8

    iget-object v0, v0, Le/d;->w:Ljava/lang/String;

    goto :goto_2

    :cond_8
    const-string v0, ""

    :goto_2
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_9

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v11, v11, p3

    invoke-virtual {v2, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    const v2, 0x3ee147ae    # 0.44f

    mul-float v2, v2, p2

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    add-float v4, v0, v1

    :cond_9
    mul-float v14, v14, p3

    mul-float v1, v1, v16

    sub-float v0, p2, v1

    mul-float v13, v13, p3

    sub-float/2addr v0, v13

    mul-float v1, p3, v15

    sub-float/2addr v0, v1

    sub-float/2addr v0, v4

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_3
    if-eqz v0, :cond_a

    iget-object v4, v0, Le/d;->u:Ljava/lang/String;

    if-eqz v4, :cond_a

    iget-object v4, v0, Le/d;->u:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_a

    iget-object v0, v0, Le/d;->u:Ljava/lang/String;

    goto :goto_3

    :cond_a
    const-string v0, "Tap to edit"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v11, v11, p3

    invoke-virtual {v4, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    const v4, 0x3ed70a3d    # 0.42f

    mul-float v4, v4, p2

    mul-float v3, v3, p3

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v5, v0}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    mul-float v2, v2, p3

    add-float/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v14, v14, p3

    mul-float v1, v1, v16

    sub-float v1, p2, v1

    mul-float v12, v12, p3

    sub-float/2addr v1, v12

    mul-float v15, v15, p3

    sub-float/2addr v1, v15

    sub-float/2addr v1, v0

    mul-float v0, p3, v10

    sub-float/2addr v1, v0

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_4
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v11, v11, p3

    invoke-virtual {v0, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const-string v2, "#FFFFFFFF"

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    mul-float v10, v10, p3

    add-float/2addr v0, v10

    mul-float v14, v14, p3

    mul-float v16, v16, v1

    sub-float v2, p2, v16

    mul-float v3, p3, v13

    sub-float/2addr v2, v3

    sub-float/2addr v2, v1

    sub-float/2addr v2, v0

    invoke-static {v14, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_5
    move/from16 v0, p1

    if-ne v0, v5, :cond_b

    const v0, 0x3eeb851f    # 0.46f

    mul-float v0, v0, p2

    const/high16 v2, 0x43240000    # 164.0f

    mul-float v2, v2, p3

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v14, v14, p3

    mul-float v1, v1, v16

    sub-float v1, p2, v1

    mul-float v12, v12, p3

    sub-float/2addr v1, v12

    mul-float v15, v15, p3

    sub-float/2addr v1, v15

    sub-float/2addr v1, v0

    mul-float v0, p3, v10

    sub-float/2addr v1, v0

    invoke-static {v14, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_b
    mul-float v14, v14, p3

    mul-float v1, v1, v16

    sub-float v0, p2, v1

    const/high16 v1, 0x41b00000    # 22.0f

    mul-float v1, v1, p3

    sub-float/2addr v0, v1

    mul-float v1, p3, v15

    sub-float/2addr v0, v1

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_6
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isExitGameItem(Le/d;)Z

    move-result v0

    if-eqz v0, :cond_c

    mul-float v3, v3, p3

    const/high16 v0, 0x42600000    # 56.0f

    mul-float v0, v0, p3

    const v2, 0x3e8f5c29    # 0.28f

    mul-float v2, v2, p2

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_4

    :cond_c
    const/high16 v0, 0x42580000    # 54.0f

    mul-float v0, v0, p3

    const/high16 v2, 0x42400000    # 48.0f

    mul-float v2, v2, p3

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, p2

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    :goto_4
    mul-float v7, v7, p3

    mul-float v1, v1, v16

    sub-float v1, p2, v1

    mul-float v13, v13, p3

    sub-float/2addr v1, v13

    mul-float v15, v15, p3

    sub-float/2addr v1, v15

    sub-float/2addr v1, v0

    mul-float v0, p3, v6

    sub-float/2addr v1, v0

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_7
    mul-float v14, v14, p3

    mul-float v1, v1, v16

    sub-float v0, p2, v1

    mul-float v13, v13, p3

    sub-float/2addr v0, v13

    mul-float v1, p3, v15

    sub-float/2addr v0, v1

    invoke-static {v14, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_8
    const/high16 v0, 0x42280000    # 42.0f

    mul-float v0, v0, p3

    const v2, 0x3e8a3d71    # 0.27f

    mul-float v2, v2, p2

    invoke-static {v0, v2}, Ljava/lang/Math;->min(FF)F

    move-result v0

    mul-float v7, v7, p3

    mul-float v1, v1, v16

    sub-float v1, p2, v1

    mul-float v13, v13, p3

    sub-float/2addr v1, v13

    mul-float v15, v15, p3

    sub-float/2addr v1, v15

    sub-float/2addr v1, v0

    mul-float v0, p3, v6

    sub-float/2addr v1, v0

    invoke-static {v7, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_9
    mul-float v8, v8, p3

    mul-float v1, v1, v16

    sub-float v0, p2, v1

    mul-float v12, v12, p3

    sub-float/2addr v0, v12

    mul-float v15, v15, p3

    sub-float/2addr v0, v15

    mul-float v1, p3, v9

    sub-float/2addr v0, v1

    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_a
    mul-float v8, v8, p3

    mul-float v1, v1, v16

    sub-float v0, p2, v1

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float v1, v1, p3

    sub-float/2addr v0, v1

    mul-float v15, v15, p3

    sub-float/2addr v0, v15

    mul-float v1, p3, v9

    sub-float/2addr v0, v1

    invoke-static {v8, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static computeViewportHeight(Lc/o;)I
    .locals 2

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/o;->D:Lc/w;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lc/o;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object v1

    iget-object p0, p0, Lc/o;->D:Lc/w;

    invoke-static {v0, v1, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeConsistentBodyHeightPx(Landroid/content/Context;Lc/v;Lc/w;)I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static currentOptionLabel(Le/d;Z)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-eqz p0, :cond_6

    iget-object v1, p0, Le/d;->q:Ljava/util/List;

    if-eqz v1, :cond_6

    iget-object v1, p0, Le/d;->q:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "ext_nos_pos"

    iget-object v2, p0, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-static {v2}, Lcom/d4trainer/plus/NitroSpeedoHud;->isCustom(Z)Z

    move-result v1

    if-nez v1, :cond_2

    :cond_1
    iget-object v1, p0, Le/d;->a:Ljava/lang/String;

    const-string v3, "veh_speedo_pos"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_3

    invoke-static {v3}, Lcom/d4trainer/plus/NitroSpeedoHud;->isCustom(Z)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const-string p0, "Custom Position"

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    iget v1, p0, Le/d;->t:I

    iget-object v4, p0, Le/d;->q:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v2

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object p0, p0, Le/d;->q:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    if-eqz p1, :cond_5

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_5
    return-object p0

    :cond_6
    :goto_0
    return-object v0
.end method

.method private static currentSubmenuId(Lc/v;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/v;->h:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string p0, "main"

    :goto_0
    return-object p0
.end method

.method private static displayTitle(Le/d;Z)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    iget-object v0, p0, Le/d;->b:Ljava/lang/String;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Le/d;->b:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0

    :cond_2
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static dpScale(Lc/w;Landroid/view/View;)F
    .locals 3

    if-eqz p0, :cond_0

    iget v0, p0, Lc/w;->n:I

    if-lez v0, :cond_0

    iget p1, p0, Lc/w;->n:I

    int-to-float p1, p1

    const/high16 v0, 0x42400000    # 48.0f

    div-float/2addr p1, v0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_1
    const/high16 p1, 0x40200000    # 2.5f

    :goto_0
    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz p0, :cond_2

    iget v1, p0, Lc/w;->b:F

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_2

    iget p0, p0, Lc/w;->b:F

    goto :goto_1

    :cond_2
    move p0, v0

    :goto_1
    mul-float/2addr p1, p0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private static drawActionCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZZLg/a;IIIZF)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v7, p11

    move/from16 v8, p13

    move-object/from16 v9, p14

    move/from16 v10, p17

    sub-float v1, p6, p4

    invoke-static/range {p2 .. p2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isExitGameItem(Le/d;)Z

    move-result v11

    if-eqz v9, :cond_0

    invoke-virtual {v9}, Lg/a;->i()Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, -0x2cd0d1

    goto :goto_0

    :cond_0
    const v2, -0x10acb0

    :goto_0
    move v12, v2

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float v2, v2, p19

    if-eqz v11, :cond_1

    const/high16 v3, 0x42840000    # 66.0f

    mul-float v3, v3, p19

    const/high16 v4, 0x42600000    # 56.0f

    mul-float v4, v4, p19

    const v5, 0x3e8f5c29    # 0.28f

    mul-float/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    goto :goto_1

    :cond_1
    const/high16 v3, 0x42580000    # 54.0f

    mul-float v3, v3, p19

    const/high16 v4, 0x42400000    # 48.0f

    mul-float v4, v4, p19

    const v5, 0x3e99999a    # 0.3f

    mul-float/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    :goto_1
    sub-float v3, p6, p8

    sub-float v1, v3, v1

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v2

    sub-float v4, p9, v4

    const/high16 v5, 0x41000000    # 8.0f

    mul-float v5, v5, p19

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    add-float/2addr v2, v4

    invoke-virtual {v6, v1, v4, v3, v2}, Landroid/graphics/RectF;->set(FFFF)V

    const v2, 0x3f8ccccd    # 1.1f

    const/high16 v3, 0x3f800000    # 1.0f

    const v13, 0x41333333    # 11.2f

    const/4 v14, 0x1

    const/4 v15, -0x1

    const/16 v16, 0x0

    if-eqz v11, :cond_4

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    if-eqz v7, :cond_2

    const/16 v4, 0x46

    goto :goto_2

    :cond_2
    const/16 v4, 0x22

    :goto_2
    invoke-static {v12, v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5, v5, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    mul-float v2, v2, p19

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    if-eqz v7, :cond_3

    const/16 v2, 0xeb

    goto :goto_3

    :cond_3
    const/16 v2, 0x7a

    :goto_3
    invoke-static {v12, v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v13, v13, p19

    invoke-virtual {v1, v13}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v1, v12}, Landroid/text/TextPaint;->setColor(I)V

    const-string v1, "EXIT"

    const-string v2, "KELUAR"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v3

    sub-float v3, p9, v3

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v0, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v3, p9

    goto/16 :goto_9

    :cond_4
    if-eqz p12, :cond_6

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    move/from16 v4, p15

    invoke-virtual {v1, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v5, v5, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result v1

    const/16 v2, 0x91

    if-le v1, v2, :cond_5

    const v1, -0xf5ede4

    goto :goto_4

    :cond_5
    move v1, v15

    :goto_4
    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v13, v13, p19

    invoke-virtual {v2, v13}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setColor(I)V

    const-string v1, "ON"

    const-string v2, "AKTIF"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v3

    sub-float v3, p9, v3

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    move/from16 v3, p9

    goto/16 :goto_9

    :cond_6
    move/from16 v4, p15

    if-eqz v9, :cond_7

    invoke-virtual {v9}, Lg/a;->i()Z

    move-result v6

    if-eqz v6, :cond_7

    move v6, v14

    goto :goto_5

    :cond_7
    move/from16 v6, v16

    :goto_5
    move/from16 p5, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    if-eqz v8, :cond_8

    invoke-static {v9, v7}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillFill(Lg/a;Z)I

    move-result v6

    goto :goto_6

    :cond_8
    if-eqz v6, :cond_9

    const v6, 0x180f172a

    goto :goto_6

    :cond_9
    const v6, 0x22ffffff

    :goto_6
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    mul-float v6, p19, p5

    invoke-static {v3, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    if-eqz v8, :cond_a

    invoke-static {v9, v7}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillStroke(Lg/a;Z)I

    move-result v3

    goto :goto_7

    :cond_a
    const/16 v3, 0x60

    invoke-static {v10, v3}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v3

    :goto_7
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v5, v5, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v8, :cond_b

    invoke-static {v9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillText(Lg/a;)I

    move-result v2

    move v5, v2

    goto :goto_8

    :cond_b
    move v5, v10

    :goto_8
    const/high16 v2, 0x41080000    # 8.5f

    mul-float v2, v2, p19

    const/high16 v3, 0x41380000    # 11.5f

    mul-float v3, v3, p19

    add-float/2addr v1, v3

    move v4, v2

    move v2, v1

    const/16 v1, 0xf

    move/from16 v3, p9

    move/from16 v6, p19

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v4, p19, v13

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v1, v5}, Landroid/text/TextPaint;->setColor(I)V

    const-string v1, "RUN"

    invoke-static {v1, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float v4, v4, p19

    add-float/2addr v2, v4

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v4}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v4

    sub-float v4, v3, v4

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_9
    const/high16 v1, 0x41c00000    # 24.0f

    mul-float v13, p19, v1

    add-float v17, p4, p8

    const v1, 0x3ed70a3d    # 0.42f

    mul-float/2addr v1, v13

    add-float v2, v17, v1

    invoke-static/range {p2 .. p2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->themeSwatchColorFor(Le/d;)I

    move-result v1

    if-eqz v1, :cond_10

    if-eqz v9, :cond_c

    invoke-virtual {v9}, Lg/a;->i()Z

    move-result v4

    if-eqz v4, :cond_c

    goto :goto_a

    :cond_c
    move/from16 v14, v16

    :goto_a
    const/high16 v4, 0x41180000    # 9.5f

    mul-float v4, v4, p19

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v5, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    const v5, 0x3f99999a    # 1.2f

    mul-float v6, p19, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz v14, :cond_e

    if-eqz p12, :cond_d

    const v15, -0xf0e8d6

    goto :goto_b

    :cond_d
    const v15, 0x660f172a

    goto :goto_b

    :cond_e
    if-eqz p12, :cond_f

    goto :goto_b

    :cond_f
    const/16 v1, 0x66

    invoke-static {v15, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v15

    :goto_b
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v15}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v2, v3, v4, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move/from16 v7, p16

    goto :goto_e

    :cond_10
    if-eqz v11, :cond_11

    goto :goto_c

    :cond_11
    move/from16 v12, p15

    :goto_c
    if-nez p12, :cond_13

    if-nez p10, :cond_13

    if-eqz v7, :cond_12

    goto :goto_d

    :cond_12
    move/from16 v14, v16

    :cond_13
    :goto_d
    move/from16 v7, p16

    invoke-static {v8, v14, v12, v7, v10}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v5

    const/high16 v1, 0x41980000    # 19.0f

    mul-float v4, p19, v1

    move/from16 v1, p3

    move/from16 v6, p19

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    :goto_e
    add-float v17, v17, v13

    const/high16 v0, 0x40800000    # 4.0f

    mul-float v0, v0, p19

    add-float v17, v17, v0

    move-object/from16 p2, p0

    move/from16 p3, p1

    move/from16 p5, p9

    move/from16 p8, p19

    move/from16 p6, v7

    move/from16 p7, v10

    move/from16 p4, v17

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawCard(Landroid/graphics/Canvas;Lc/o;Lc/v;Ljava/lang/String;Le/h;IIIFFFFFFZZZZLg/a;ZF)V
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p4

    move/from16 v8, p6

    move/from16 v9, p8

    move/from16 v10, p9

    move/from16 v11, p10

    move/from16 v12, p11

    move/from16 v3, p12

    move/from16 v4, p13

    move-object/from16 v13, p18

    iget-object v14, v2, Le/h;->a:Le/d;

    iget-boolean v15, v2, Le/h;->b:Z

    const/4 v2, 0x0

    if-eqz v13, :cond_0

    iget v5, v13, Lg/a;->n:I

    if-eqz v5, :cond_0

    iget v5, v13, Lg/a;->n:I

    goto :goto_0

    :cond_0
    sget-object v5, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v5, v5, v2

    iget v5, v5, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    if-eqz v15, :cond_2

    if-eqz v13, :cond_1

    iget v6, v13, Lg/a;->i:I

    if-eqz v6, :cond_1

    iget v6, v13, Lg/a;->i:I

    goto :goto_1

    :cond_1
    sget-object v6, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v6, v6, v2

    iget v6, v6, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_1
    move/from16 v16, v6

    goto :goto_3

    :cond_2
    if-eqz v13, :cond_3

    iget v6, v13, Lg/a;->j:I

    if-eqz v6, :cond_3

    iget v6, v13, Lg/a;->j:I

    goto :goto_2

    :cond_3
    sget-object v6, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v6, v6, v2

    iget v6, v6, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_2
    move/from16 v16, v6

    :goto_3
    if-eqz v13, :cond_4

    iget v6, v13, Lg/a;->j:I

    if-eqz v6, :cond_4

    iget v6, v13, Lg/a;->j:I

    goto :goto_4

    :cond_4
    sget-object v6, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v6, v6, v2

    iget v6, v6, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_4
    const/high16 v17, 0x41200000    # 10.0f

    const/high16 v19, 0x3f000000    # 0.5f

    const/16 v2, 0x9

    if-ne v8, v2, :cond_6

    add-float v1, v10, v12

    mul-float v1, v1, v19

    const v2, 0x40333333    # 2.8f

    mul-float v2, v2, p20

    const/high16 v3, 0x40200000    # 2.5f

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    mul-float v3, v3, p20

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    const/high16 v8, 0x40000000    # 2.0f

    mul-float v8, v8, p20

    add-float/2addr v8, v9

    mul-float v3, v3, v19

    sub-float v10, v1, v3

    add-float v11, v8, v2

    add-float/2addr v3, v1

    invoke-virtual {v4, v8, v10, v11, v3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    mul-float v2, v2, v19

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v3, v2, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/high16 v3, 0x41380000    # 11.5f

    mul-float v3, v3, p20

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const v3, 0x3da3d70a    # 0.08f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v2, v6}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aget-object v2, v2, p5

    if-eqz v2, :cond_5

    array-length v3, v2

    if-lez v3, :cond_5

    array-length v3, v2

    int-to-float v3, v3

    sget v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    mul-float/2addr v3, v4

    mul-float v3, v3, v19

    sub-float/2addr v1, v3

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v3

    const/4 v4, 0x0

    :goto_5
    array-length v5, v2

    if-ge v4, v5, :cond_5

    int-to-float v5, v4

    add-float v5, v5, v19

    sget v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    mul-float/2addr v5, v6

    add-float/2addr v5, v1

    aget-object v6, v2, v4

    mul-float v7, p20, v17

    add-float/2addr v7, v9

    sub-float/2addr v5, v3

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v0, v6, v7, v5, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_5
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void

    :cond_6
    invoke-static {v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isExitGameItem(Le/d;)Z

    move-result v2

    if-eqz p19, :cond_7

    const v21, -0x2cd0d1

    goto :goto_6

    :cond_7
    const v21, -0x10acb0

    :goto_6
    move/from16 p4, v2

    move/from16 v2, v21

    move/from16 v21, v6

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v8, v6, :cond_8

    iget-boolean v6, v14, Le/d;->r:Z

    if-eqz v6, :cond_8

    if-eqz v15, :cond_8

    move v6, v7

    goto :goto_7

    :cond_8
    const/4 v6, 0x0

    :goto_7
    invoke-static {v1, v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isActiveThemePreset(Lc/v;Le/d;)Z

    move-result v22

    if-eqz v8, :cond_9

    if-ne v8, v7, :cond_a

    :cond_9
    if-eqz v15, :cond_a

    invoke-static {v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isSubmenuActive(Le/d;)Z

    move-result v23

    if-eqz v23, :cond_a

    move/from16 v23, v7

    goto :goto_8

    :cond_a
    const/16 v23, 0x0

    :goto_8
    const/4 v7, 0x5

    if-ne v8, v7, :cond_b

    if-eqz v15, :cond_b

    invoke-static {v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isActiveModeOption(Le/d;)Z

    move-result v7

    if-eqz v7, :cond_b

    const/4 v7, 0x1

    goto :goto_9

    :cond_b
    const/4 v7, 0x0

    :goto_9
    move/from16 v25, v6

    const/16 v6, 0xa

    if-ne v8, v6, :cond_c

    invoke-static {v1, v14, v15}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isRowFeatureActive(Lc/v;Le/d;Z)Z

    move-result v1

    if-eqz v1, :cond_c

    const/16 v26, 0x1

    goto :goto_a

    :cond_c
    const/16 v26, 0x0

    :goto_a
    if-nez v25, :cond_e

    if-nez v23, :cond_e

    if-nez v7, :cond_e

    if-eqz v26, :cond_d

    goto :goto_b

    :cond_d
    const/16 v24, 0x0

    goto :goto_c

    :cond_e
    :goto_b
    const/16 v24, 0x1

    :goto_c
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v1, v9, v10, v11, v12}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz p4, :cond_11

    if-eqz p15, :cond_f

    nop

    invoke-static {v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardPressedSurface(Lg/a;)I

    move-result v1

    const v6, 0x3e23d70a    # 0.16f

    invoke-static {v1, v2, v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v1

    const/16 v6, 0xf5

    invoke-static {v1, v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_e

    :cond_f
    if-eqz p14, :cond_10

    nop

    invoke-static {v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v6

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v6, v2, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v1

    const/16 v6, 0xf2

    invoke-static {v1, v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_e

    :cond_10
    invoke-static {v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v1

    goto :goto_e

    :cond_11
    if-eqz p15, :cond_12

    invoke-static {v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardPressedSurface(Lg/a;)I

    move-result v1

    goto :goto_e

    :cond_12
    if-nez p14, :cond_14

    if-eqz v22, :cond_13

    goto :goto_d

    :cond_13
    invoke-static {v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v1

    goto :goto_e

    :cond_14
    :goto_d
    nop

    invoke-static {v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v1

    const v6, 0x3da3d70a    # 0.08f

    invoke-static {v1, v5, v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v1

    const/16 v6, 0xf2

    invoke-static {v1, v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    :goto_e
    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v18, 0x0

    cmpl-float v1, v3, v18

    if-lez v1, :cond_15

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    move/from16 p2, v1

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v6, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_f

    :cond_15
    move/from16 p2, v1

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v6}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_f
    if-eqz p4, :cond_18

    if-eqz p15, :cond_16

    const/16 v1, 0xeb

    invoke-static {v2, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_11

    :cond_16
    if-eqz p14, :cond_17

    const/16 v1, 0xb8

    invoke-static {v2, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_11

    :cond_17
    const/16 v1, 0x48

    invoke-static {v2, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_11

    :cond_18
    if-eqz p15, :cond_19

    const/16 v1, 0xe6

    invoke-static {v5, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_11

    :cond_19
    if-nez p14, :cond_1c

    if-eqz v22, :cond_1a

    goto :goto_10

    :cond_1a
    if-eqz v24, :cond_1b

    const/16 v1, 0x62

    invoke-static {v5, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    goto :goto_11

    :cond_1b
    const/4 v1, 0x0

    invoke-static {v13, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v1

    goto :goto_11

    :cond_1c
    :goto_10
    const/16 v1, 0x9e

    invoke-static {v5, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    :goto_11
    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v1, v4, v19

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    add-float v4, v9, v1

    add-float v6, v10, v1

    move/from16 p1, v1

    sub-float v1, v11, p1

    move/from16 v18, v5

    sub-float v5, v12, p1

    invoke-virtual {v2, v4, v6, v1, v5}, Landroid/graphics/RectF;->set(FFFF)V

    if-lez p2, :cond_1d

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_12

    :cond_1d
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :goto_12
    if-eqz p16, :cond_1e

    if-eqz v8, :cond_1e

    const/high16 v1, 0x41080000    # 8.5f

    mul-float v1, v1, p20

    sub-float v2, v11, v1

    add-float v3, v10, v1

    const/high16 v1, 0x41000000    # 8.0f

    mul-float v4, p20, v1

    const/16 v1, 0x16

    move/from16 v6, p20

    move/from16 v5, v18

    move/from16 v18, v21

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    goto :goto_13

    :cond_1e
    move/from16 v5, v18

    move/from16 v18, v21

    :goto_13
    mul-float v0, p20, v17

    add-float v1, v10, v12

    mul-float v1, v1, v19

    sub-float v10, v11, v9

    if-eqz v15, :cond_20

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sIconId:[I

    array-length v2, v2

    move/from16 v3, p5

    if-ge v3, v2, :cond_1f

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sIconId:[I

    aget v2, v2, v3

    goto :goto_14

    :cond_1f
    move-object/from16 v2, p3

    invoke-static {v14, v2}, Lcom/d4trainer/plus/TrainerVectorIcons;->resolveIconForItem(Le/d;Ljava/lang/String;)I

    move-result v2

    goto :goto_14

    :cond_20
    move/from16 v3, p5

    const/16 v2, 0x20

    :goto_14
    packed-switch v8, :pswitch_data_0

    :pswitch_0
    move v8, v0

    move v9, v1

    move v3, v2

    move-object v2, v14

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move v14, v5

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v11, p14

    move/from16 v12, p15

    move/from16 v17, p20

    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawInfoCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFFZZZIIIF)V

    goto/16 :goto_15

    :pswitch_1
    move/from16 v10, p14

    move/from16 v19, p20

    move v8, v0

    move v4, v9

    move v6, v11

    move v7, v12

    move/from16 v17, v18

    move/from16 v12, v26

    move-object/from16 v0, p0

    move/from16 v11, p15

    move/from16 v18, p17

    move v9, v1

    move v1, v3

    move v3, v2

    move-object v2, v14

    move-object v14, v13

    move v13, v15

    move v15, v5

    move/from16 v5, p9

    invoke-static/range {v0 .. v19}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawSearchCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZZLg/a;IIIZF)V

    goto/16 :goto_15

    :pswitch_2
    move v8, v0

    move v9, v1

    move v3, v2

    move-object v2, v14

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move v14, v5

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v10, p14

    move/from16 v11, p15

    move/from16 v17, p20

    move v12, v13

    move-object/from16 v13, p18

    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawTextCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZLg/a;IIIF)V

    goto/16 :goto_15

    :pswitch_3
    move v8, v0

    move v9, v1

    move-object v2, v14

    move/from16 v15, v16

    move/from16 v16, v18

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v3, p8

    move/from16 v4, p9

    move/from16 v5, p10

    move/from16 v6, p11

    move/from16 v11, p20

    move v7, v8

    move v8, v9

    move v9, v15

    move/from16 v10, v16

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawColorCard(Landroid/graphics/Canvas;ILe/d;FFFFFFIIF)V

    goto/16 :goto_15

    :pswitch_4
    move v8, v0

    move v9, v1

    move v3, v2

    move-object v2, v14

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move v14, v5

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v10, p7

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v11, p14

    move/from16 v12, p15

    move/from16 v19, p17

    move/from16 v20, p20

    move/from16 v17, v15

    move-object/from16 v15, p18

    move/from16 v16, v14

    move v14, v13

    move v13, v7

    move/from16 v7, p11

    invoke-static/range {v0 .. v20}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawOptionCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFIZZZZLg/a;IIIZF)V

    goto/16 :goto_15

    :pswitch_5
    move v8, v0

    move v9, v1

    move v3, v2

    move-object v2, v14

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move v14, v5

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v10, p14

    move/from16 v11, p15

    move/from16 v18, p17

    move/from16 v19, p20

    move/from16 v17, v16

    move/from16 v12, v22

    move/from16 v16, v15

    move v15, v14

    move-object/from16 v14, p18

    invoke-static/range {v0 .. v19}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawActionCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZZLg/a;IIIZF)V

    goto/16 :goto_15

    :pswitch_6
    move v8, v0

    move v3, v2

    move-object v2, v14

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move v14, v5

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v9, p14

    move/from16 v10, p15

    move-object/from16 v12, p18

    move v11, v13

    move v13, v14

    move v14, v15

    move/from16 v15, v16

    move/from16 v16, p20

    invoke-static/range {v0 .. v16}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawSliderCard(Landroid/graphics/Canvas;ILe/d;IFFFFFZZZLg/a;IIIF)V

    goto/16 :goto_15

    :pswitch_7
    move v8, v0

    move v9, v1

    move v3, v2

    move-object v2, v14

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move v14, v5

    move-object/from16 v0, p0

    move/from16 v1, p5

    move/from16 v4, p8

    move/from16 v5, p9

    move/from16 v6, p10

    move/from16 v7, p11

    move/from16 v10, p14

    move/from16 v11, p15

    move/from16 v17, p19

    move/from16 v18, p20

    move v12, v13

    move-object/from16 v13, p18

    invoke-static/range {v0 .. v18}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawToggleCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZLg/a;IIIZF)V

    goto/16 :goto_15

    :pswitch_8
    move v8, v0

    move v9, v1

    move v3, v2

    move v14, v5

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move/from16 v4, p9

    move/from16 v5, p10

    move/from16 v6, p11

    move/from16 v11, p14

    move/from16 v12, p15

    move/from16 v17, p20

    move v7, v8

    move v10, v13

    move/from16 v13, v23

    move/from16 v3, p8

    move v8, v1

    move/from16 v1, p5

    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawNavOrRootCard(Landroid/graphics/Canvas;IIFFFFFFZZZZZIIIF)V

    goto :goto_15

    :pswitch_9
    move v8, v0

    move v9, v1

    move v3, v2

    move v14, v5

    move v13, v15

    move/from16 v15, v16

    move/from16 v16, v18

    move/from16 v7, v23

    const/4 v9, 0x1

    move-object/from16 v0, p0

    move/from16 v4, p9

    move/from16 v5, p10

    move/from16 v6, p11

    move/from16 v11, p14

    move/from16 v12, p15

    move/from16 v17, p20

    move v10, v13

    move/from16 v3, p8

    move v13, v7

    move v7, v8

    move v8, v1

    move/from16 v1, p5

    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawNavOrRootCard(Landroid/graphics/Canvas;IIFFFFFFZZZZZIIIF)V

    nop

    :goto_15
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static drawColorCard(Landroid/graphics/Canvas;ILe/d;FFFFFFIIF)V
    .locals 9

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float v2, v2, p11

    add-float v3, p3, p7

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v2

    sub-float v6, p8, v5

    add-float v7, v3, v2

    add-float v5, p8, v5

    invoke-virtual {v4, v3, v6, v7, v5}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    iget v3, p2, Le/d;->v:I

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float v3, v3, p11

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v5, p11, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-static/range {p9 .. p9}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result v4

    const/16 v5, 0x80

    if-ge v4, v5, :cond_0

    const v4, 0x440f172a

    goto :goto_0

    :cond_0
    const v4, 0x55ffffff    # 3.518437E13f

    :goto_0
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->HEX_BUF:[C

    const/16 v3, 0x23

    const/4 v4, 0x0

    aput-char v3, v2, v4

    nop

    :goto_1
    const/16 v2, 0x8

    if-ge v4, v2, :cond_1

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->HEX_BUF:[C

    add-int/lit8 v3, v4, 0x1

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->HEX_DIGITS:[C

    iget v6, p2, Le/d;->v:I

    mul-int/lit8 v4, v4, 0x4

    rsub-int/lit8 v4, v4, 0x1c

    ushr-int v4, v6, v4

    and-int/lit8 v4, v4, 0xf

    aget-char v4, v5, v4

    aput-char v4, v2, v3

    move v4, v3

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const v2, 0x41333333    # 11.2f

    mul-float v2, v2, p11

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    move/from16 v8, p10

    invoke-virtual {v1, v8}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->HEX_BUF:[C

    sub-float v4, p5, p7

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v2}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v2

    sub-float v5, p8, v2

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const/4 v2, 0x0

    const/16 v3, 0x9

    move-object v0, p0

    invoke-virtual/range {v0 .. v6}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    const/high16 v0, 0x41200000    # 10.0f

    mul-float v0, v0, p11

    add-float v2, v7, v0

    move-object v0, p0

    move v1, p1

    move/from16 v3, p8

    move/from16 v4, p9

    move/from16 v6, p11

    move v5, v8

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawEmptyState(Lc/o;Landroid/graphics/Canvas;IILg/a;F)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object v2

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    iget v4, v1, Lg/a;->n:I

    if-eqz v4, :cond_0

    iget v4, v1, Lg/a;->n:I

    goto :goto_0

    :cond_0
    sget-object v4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v4, v4, v3

    iget v4, v4, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    move v10, v4

    if-eqz v1, :cond_1

    iget v4, v1, Lg/a;->i:I

    if-eqz v4, :cond_1

    iget v4, v1, Lg/a;->i:I

    goto :goto_1

    :cond_1
    sget-object v4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v4, v4, v3

    iget v4, v4, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_1
    if-eqz v1, :cond_2

    iget v5, v1, Lg/a;->j:I

    if-eqz v5, :cond_2

    iget v1, v1, Lg/a;->j:I

    goto :goto_2

    :cond_2
    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v1, v1, v3

    iget v1, v1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_2
    move/from16 v3, p2

    int-to-float v3, v3

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float v14, v3, v5

    move/from16 v5, p3

    int-to-float v5, v5

    const v6, 0x3ee147ae    # 0.44f

    mul-float v19, v5, v6

    nop

    invoke-static {v2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isSearchMode(Lc/v;)Z

    move-result v5

    if-eqz v5, :cond_3

    const/16 v5, 0x10

    move v6, v5

    goto :goto_3

    :cond_3
    if-eqz v2, :cond_4

    const-string v5, "__favourites__"

    iget-object v6, v2, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x15

    move v6, v5

    goto :goto_3

    :cond_4
    if-eqz v2, :cond_5

    const-string v5, "__active__"

    iget-object v6, v2, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    const/16 v5, 0x17

    move v6, v5

    goto :goto_3

    :cond_5
    if-eqz v2, :cond_6

    const-string v5, "__recents__"

    iget-object v6, v2, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    const/4 v5, 0x7

    move v6, v5

    goto :goto_3

    :cond_6
    const/16 v5, 0x18

    move v6, v5

    :goto_3
    const/high16 v5, 0x41b00000    # 22.0f

    mul-float v9, p5, v5

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    const/16 v7, 0x1e

    invoke-static {v10, v7}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    mul-float v5, v5, p5

    sub-float v8, v19, v5

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    move-object/from16 v11, p1

    invoke-virtual {v11, v14, v8, v9, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    move-object v5, v11

    move v7, v14

    move/from16 v11, p5

    invoke-static/range {v5 .. v11}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    iget-object v5, v0, Lc/o;->H:Ljava/lang/String;

    if-eqz v5, :cond_7

    iget-object v5, v0, Lc/o;->H:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_7

    iget-object v0, v0, Lc/o;->H:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    goto :goto_4

    :cond_7
    const-string v0, "No options available"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v12, v0

    :goto_4
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    const/high16 v5, 0x41500000    # 13.0f

    mul-float v5, v5, p5

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-virtual {v0, v4}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float v0, v0, p5

    const/high16 v4, 0x42000000    # 32.0f

    mul-float v4, v4, p5

    sub-float/2addr v3, v4

    invoke-static {v0, v3}, Ljava/lang/Math;->max(FF)F

    move-result v16

    sget-object v13, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    add-float v15, v19, v9

    sget-object v17, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    sget-object v18, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v18}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    invoke-static {v2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isSearchMode(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "Try another keyword (e.g. god, nitro, weapon)"

    const-string v2, "Coba kata kunci lain (mis. god, nitro, weapon)"

    invoke-static {v0, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->regFont()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const v2, 0x41333333    # 11.2f

    mul-float v2, v2, p5

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v13, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/high16 v0, 0x42280000    # 42.0f

    mul-float v0, v0, p5

    add-float v15, v19, v0

    sget-object v17, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    sget-object v18, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    move-object/from16 v11, p1

    invoke-static/range {v11 .. v18}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    :cond_8
    return-void
.end method

.method private static drawInfoCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFFZZZIIIF)V
    .locals 16

    move-object/from16 v0, p2

    iget-object v1, v0, Le/d;->w:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v0, v0, Le/d;->w:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    move-object v2, v0

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const v1, 0x41333333    # 11.2f

    mul-float v1, v1, p17

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    move/from16 v9, p14

    invoke-virtual {v0, v9}, Landroid/text/TextPaint;->setColor(I)V

    const v0, 0x3ee147ae    # 0.44f

    mul-float v6, p10, v0

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sub-float v4, p6, p8

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v0

    sub-float v5, p9, v0

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    move-object/from16 v1, p0

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    goto :goto_1

    :cond_1
    move/from16 v9, p14

    :goto_1
    const/high16 v0, 0x41c00000    # 24.0f

    mul-float v0, v0, p17

    if-eqz p13, :cond_3

    if-nez p11, :cond_2

    if-eqz p12, :cond_3

    :cond_2
    move v14, v9

    goto :goto_2

    :cond_3
    move/from16 v14, p16

    :goto_2
    add-float v1, p4, p8

    const v2, 0x3ecccccd    # 0.4f

    mul-float/2addr v2, v0

    add-float v11, v1, v2

    const/high16 v2, 0x41880000    # 17.0f

    mul-float v13, p17, v2

    move-object/from16 v9, p0

    move/from16 v10, p3

    move/from16 v12, p9

    move/from16 v15, p17

    invoke-static/range {v9 .. v15}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    add-float/2addr v1, v0

    const/high16 v0, 0x40800000    # 4.0f

    mul-float v0, v0, p17

    add-float/2addr v1, v0

    move-object/from16 p2, p0

    move/from16 p3, p1

    move/from16 p5, p9

    move/from16 p6, p15

    move/from16 p7, p16

    move/from16 p8, p17

    move/from16 p4, v1

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawNavOrRootCard(Landroid/graphics/Canvas;IIFFFFFFZZZZZIIIF)V
    .locals 23

    move/from16 v0, p10

    if-eqz p9, :cond_0

    const/high16 v1, 0x41f00000    # 30.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41d00000    # 26.0f

    :goto_0
    mul-float v1, v1, p17

    if-eqz p9, :cond_1

    const/high16 v2, 0x41b00000    # 22.0f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x41a00000    # 20.0f

    :goto_1
    mul-float v7, p17, v2

    add-float v2, p3, p7

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v1

    add-float v5, v2, v3

    if-nez p11, :cond_3

    if-nez p12, :cond_3

    if-eqz p13, :cond_2

    goto :goto_2

    :cond_2
    const/4 v3, 0x0

    goto :goto_3

    :cond_3
    :goto_2
    const/4 v3, 0x1

    :goto_3
    move v10, v3

    move/from16 v11, p14

    move/from16 v15, p15

    move/from16 v12, p16

    invoke-static {v0, v10, v11, v15, v12}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v8

    move-object/from16 v3, p0

    move/from16 v4, p2

    move/from16 v6, p8

    move/from16 v9, p17

    invoke-static/range {v3 .. v9}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sub-float v3, p5, p7

    const/high16 v4, 0x40400000    # 3.0f

    mul-float v4, v4, p17

    sub-float v18, v3, v4

    const/high16 v3, 0x41300000    # 11.0f

    mul-float v20, p17, v3

    if-eqz v0, :cond_4

    if-eqz v10, :cond_4

    move/from16 v21, v11

    goto :goto_4

    :cond_4
    move/from16 v21, v12

    :goto_4
    const/16 v17, 0x19

    move-object/from16 v16, p0

    move/from16 v19, p8

    move/from16 v22, p17

    invoke-static/range {v16 .. v22}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    add-float/2addr v2, v1

    const/high16 v0, 0x40800000    # 4.0f

    mul-float v0, v0, p17

    add-float v13, v2, v0

    move-object/from16 v11, p0

    move/from16 v14, p8

    move/from16 v17, p17

    move/from16 v16, v12

    move/from16 v12, p1

    invoke-static/range {v11 .. v17}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawOptionCapsule(Landroid/graphics/Canvas;FFFFLjava/lang/String;ZZZLg/a;IIIF)V
    .locals 9

    const/high16 v3, 0x41000000    # 8.0f

    mul-float v3, v3, p13

    add-float v4, p2, p4

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v4, v7

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v5, p1, p2, p3, p4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-static/range {p9 .. p9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v3, v3, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    const v2, 0x3f666666    # 0.9f

    mul-float v2, v2, p13

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    if-eqz p7, :cond_0

    const/16 v2, 0xcc

    move/from16 v5, p10

    invoke-static {v5, v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v2

    goto :goto_0

    :cond_0
    move/from16 v5, p10

    const/4 v2, 0x0

    move-object/from16 v6, p9

    invoke-static {v6, v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v2

    :goto_0
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v3, v3, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v1, 0x41500000    # 13.0f

    mul-float v8, p13, v1

    if-eqz p8, :cond_1

    if-eqz p6, :cond_1

    goto :goto_1

    :cond_1
    move/from16 v5, p12

    :goto_1
    add-float v2, p1, v8

    const/high16 v1, 0x41180000    # 9.5f

    mul-float v1, v1, p13

    move v3, v4

    move v4, v1

    const/16 v1, 0x1a

    move-object v0, p0

    move/from16 v6, p13

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    const/16 v1, 0x19

    sub-float v2, p3, v8

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const v1, 0x41333333    # 11.2f

    mul-float v1, v1, p13

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    if-eqz p8, :cond_2

    move/from16 v1, p11

    goto :goto_2

    :cond_2
    move/from16 v1, p12

    :goto_2
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v0, 0x41a00000    # 20.0f

    mul-float v0, v0, p13

    sub-float v1, p3, p1

    const v2, 0x4019999a    # 2.4f

    mul-float/2addr v8, v2

    sub-float/2addr v1, v8

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    add-float v2, p1, p3

    mul-float/2addr v2, v7

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v4}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v4

    sub-float v4, v3, v4

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    move-object p6, p0

    move-object/from16 p7, p5

    move/from16 p11, v0

    move-object/from16 p8, v1

    move/from16 p9, v2

    move-object/from16 p12, v3

    move/from16 p10, v4

    move-object/from16 p13, v5

    invoke-static/range {p6 .. p13}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    return-void
.end method

.method private static drawOptionCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFIZZZZLg/a;IIIZF)V
    .locals 23

    move-object/from16 v0, p2

    move/from16 v1, p19

    invoke-static {v0, v1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->currentOptionLabel(Le/d;Z)Ljava/lang/String;

    move-result-object v5

    if-nez p13, :cond_1

    if-nez p11, :cond_1

    if-eqz p12, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    move v6, v0

    move/from16 v8, p14

    move/from16 v10, p16

    move/from16 v11, p17

    move/from16 v12, p18

    invoke-static {v8, v6, v10, v11, v12}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v18

    const/4 v0, 0x2

    const/high16 v20, 0x40800000    # 4.0f

    const v1, 0x3ecccccd    # 0.4f

    const/high16 v2, 0x41d00000    # 26.0f

    move/from16 v3, p10

    if-ne v3, v0, :cond_2

    mul-float v21, p20, v2

    add-float v22, p4, p8

    mul-float v1, v1, v21

    add-float v15, v22, v1

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v17, p20, v0

    move-object/from16 v13, p0

    move/from16 v14, p3

    move/from16 v16, p9

    move/from16 v19, p20

    invoke-static/range {v13 .. v19}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sub-float v0, p6, p4

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr v0, v1

    const/high16 v1, 0x43240000    # 164.0f

    mul-float v1, v1, p20

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x41f00000    # 30.0f

    mul-float v1, v1, p20

    sub-float v3, p6, p8

    sub-float v0, v3, v0

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    sub-float v2, p9, v1

    add-float v4, p9, v1

    move/from16 v7, p12

    move-object/from16 v9, p15

    move/from16 v13, p20

    move v1, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawOptionCapsule(Landroid/graphics/Canvas;FFFFLjava/lang/String;ZZZLg/a;IIIF)V

    add-float v22, v22, v21

    mul-float v0, p20, v20

    add-float v22, v22, v0

    move-object/from16 p2, p0

    move/from16 p3, p1

    move/from16 p5, p9

    move/from16 p6, p17

    move/from16 p7, p18

    move/from16 p8, p20

    move/from16 p4, v22

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    goto :goto_2

    :cond_2
    move/from16 v12, v18

    mul-float v0, p20, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    aget v2, v2, p1

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3f051eb8    # 0.52f

    mul-float/2addr v0, v2

    add-float v10, p5, v0

    const/high16 v0, 0x41b00000    # 22.0f

    mul-float v0, v0, p20

    add-float v2, p4, p8

    mul-float/2addr v1, v0

    add-float v9, v2, v1

    const/high16 v1, 0x41880000    # 17.0f

    mul-float v11, p20, v1

    move-object/from16 v7, p0

    move/from16 v8, p3

    move/from16 v13, p20

    invoke-static/range {v7 .. v13}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    add-float/2addr v0, v2

    mul-float v1, p20, v20

    add-float v9, v0, v1

    move/from16 v8, p1

    move/from16 v11, p17

    move/from16 v12, p18

    invoke-static/range {v7 .. v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    const/high16 v0, 0x41000000    # 8.0f

    mul-float v0, v0, p20

    sub-float v4, p7, v0

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float v0, v0, p20

    sub-float v0, v4, v0

    sub-float v3, p6, p8

    move/from16 v7, p12

    move/from16 v8, p14

    move-object/from16 v9, p15

    move/from16 v10, p16

    move v1, v2

    move v2, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawOptionCapsule(Landroid/graphics/Canvas;FFFFLjava/lang/String;ZZZLg/a;IIIF)V

    :goto_2
    return-void
.end method

.method private static drawSearchCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZZLg/a;IIIZF)V
    .locals 19

    move-object/from16 v7, p2

    move/from16 v8, p11

    move/from16 v9, p13

    move-object/from16 v10, p14

    const/high16 v0, 0x41d00000    # 26.0f

    mul-float v11, p19, v0

    invoke-static {v7}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isExitGameItem(Le/d;)Z

    move-result v12

    if-eqz v10, :cond_0

    invoke-virtual {v10}, Lg/a;->i()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, -0x2cd0d1

    goto :goto_0

    :cond_0
    const v0, -0x10acb0

    :goto_0
    move v13, v0

    const/4 v14, 0x0

    const/4 v15, 0x1

    if-nez p12, :cond_2

    if-nez p10, :cond_2

    if-eqz v8, :cond_1

    goto :goto_1

    :cond_1
    move v0, v14

    goto :goto_2

    :cond_2
    :goto_1
    move v0, v15

    :goto_2
    if-eqz v12, :cond_3

    move v1, v13

    goto :goto_3

    :cond_3
    move/from16 v1, p15

    :goto_3
    move/from16 v2, p16

    move/from16 v3, p17

    invoke-static {v9, v0, v1, v2, v3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v5

    add-float v16, p4, p8

    const v1, 0x3ecccccd    # 0.4f

    mul-float/2addr v1, v11

    add-float v1, v16, v1

    const/high16 v4, 0x41980000    # 19.0f

    mul-float v4, v4, p19

    move/from16 v3, p9

    move/from16 v6, p19

    move/from16 v17, v0

    move v2, v1

    move-object/from16 v0, p0

    move/from16 v1, p3

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sub-float v0, p6, p8

    const/high16 v18, 0x40800000    # 4.0f

    const/high16 v1, 0x41000000    # 8.0f

    if-nez v9, :cond_4

    mul-float v1, v1, p19

    sub-float/2addr v0, v1

    const/high16 v1, 0x41700000    # 15.0f

    mul-float v1, v1, p19

    const/16 v2, 0x20

    move-object/from16 p2, p0

    move/from16 p5, p9

    move/from16 p7, p17

    move/from16 p8, p19

    move/from16 p4, v0

    move/from16 p6, v1

    move/from16 p3, v2

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    move-object/from16 v2, p2

    goto/16 :goto_f

    :cond_4
    move-object/from16 v2, p0

    iget v3, v7, Le/d;->f:I

    const/4 v4, 0x2

    const/high16 v5, 0x41c00000    # 24.0f

    const/high16 v6, 0x3f000000    # 0.5f

    const v9, 0x41333333    # 11.2f

    if-ne v3, v4, :cond_b

    iget-boolean v1, v7, Le/d;->r:Z

    if-eqz v1, :cond_5

    const-string v3, "ON"

    goto :goto_4

    :cond_5
    const-string v3, "OFF"

    :goto_4
    const/high16 v4, 0x42280000    # 42.0f

    mul-float v4, v4, p19

    mul-float v5, v5, p19

    sub-float v4, v0, v4

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    mul-float/2addr v5, v6

    sub-float v6, p9, v5

    add-float v8, p9, v5

    invoke-virtual {v7, v4, v6, v0, v8}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v1, :cond_7

    if-eqz v10, :cond_6

    iget v0, v10, Lg/a;->o:I

    if-eqz v0, :cond_6

    iget v0, v10, Lg/a;->o:I

    goto :goto_5

    :cond_6
    move/from16 v0, p15

    goto :goto_5

    :cond_7
    if-eqz v10, :cond_8

    iget v0, v10, Lg/a;->p:I

    if-eqz v0, :cond_8

    iget v0, v10, Lg/a;->p:I

    goto :goto_5

    :cond_8
    sget-object v0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v0, v0, v14

    iget v0, v0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOff:I

    :goto_5
    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v4, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v4, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz v1, :cond_a

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result v0

    const/16 v1, 0x9b

    if-le v0, v1, :cond_9

    const v0, -0xf5ede4

    goto :goto_6

    :cond_9
    const/4 v0, -0x1

    goto :goto_6

    :cond_a
    move/from16 v0, p17

    :goto_6
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v4, p19, v9

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v1}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v1

    sub-float v1, p9, v1

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v2, v3, v0, v1, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_f

    :cond_b
    iget v3, v7, Le/d;->f:I

    if-ne v3, v15, :cond_d

    mul-float v1, p19, v18

    sub-float/2addr v0, v1

    const/high16 v1, 0x41300000    # 11.0f

    mul-float v1, v1, p19

    if-eqz v17, :cond_c

    move/from16 v3, p15

    goto :goto_7

    :cond_c
    move/from16 v3, p17

    :goto_7
    const/16 v4, 0x19

    move/from16 p5, p9

    move/from16 p8, p19

    move/from16 p4, v0

    move/from16 p6, v1

    move-object/from16 p2, v2

    move/from16 p7, v3

    move/from16 p3, v4

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    goto/16 :goto_f

    :cond_d
    iget v3, v7, Le/d;->f:I

    const/4 v4, 0x3

    const/high16 v14, 0x40e00000    # 7.0f

    if-eq v3, v4, :cond_12

    iget v3, v7, Le/d;->f:I

    const/16 v4, 0x9

    if-ne v3, v4, :cond_e

    goto/16 :goto_b

    :cond_e
    iget v3, v7, Le/d;->f:I

    const/4 v4, 0x4

    const/4 v8, 0x5

    if-eq v3, v4, :cond_10

    iget v3, v7, Le/d;->f:I

    if-eq v3, v8, :cond_10

    iget v3, v7, Le/d;->f:I

    const/4 v4, 0x6

    if-ne v3, v4, :cond_f

    goto :goto_9

    :cond_f
    :goto_8
    goto/16 :goto_f

    :cond_10
    :goto_9
    iget v3, v7, Le/d;->f:I

    if-ne v3, v8, :cond_11

    move/from16 v3, p18

    invoke-static {v7, v3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->currentOptionLabel(Le/d;Z)Ljava/lang/String;

    move-result-object v3

    goto :goto_a

    :cond_11
    invoke-static {v7}, Lcom/d4trainer/plus/TrainerHybridMenuView;->formatNumericValue(Le/d;)Ljava/lang/String;

    move-result-object v3

    :goto_a
    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v7, p19, v9

    invoke-virtual {v4, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    sub-float v4, p6, p4

    const v7, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v7

    const/high16 v7, 0x42300000    # 44.0f

    mul-float v7, v7, p19

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v8, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v8

    const/high16 v9, 0x41800000    # 16.0f

    mul-float v9, v9, p19

    add-float/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float v5, v5, p19

    sub-float v7, v0, v4

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    mul-float/2addr v5, v6

    sub-float v6, p9, v5

    add-float v5, p9, v5

    invoke-virtual {v8, v7, v6, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-static {v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    mul-float v5, p19, v14

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v5, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    move/from16 v5, p15

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v5}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v5

    sub-float v5, p9, v5

    mul-float v1, v1, p19

    sub-float/2addr v4, v1

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    move v1, v5

    move v5, v4

    move v4, v1

    move-object v1, v3

    move v3, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    move-object v2, v0

    goto/16 :goto_f

    :cond_12
    :goto_b
    if-eqz v12, :cond_13

    const/high16 v1, 0x42700000    # 60.0f

    goto :goto_c

    :cond_13
    const/high16 v1, 0x42580000    # 54.0f

    :goto_c
    mul-float v1, v1, p19

    nop

    sub-float v1, v0, v1

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    mul-float/2addr v6, v11

    sub-float v4, p9, v6

    add-float v5, p9, v6

    invoke-virtual {v3, v1, v4, v0, v5}, Landroid/graphics/RectF;->set(FFFF)V

    const/high16 v0, 0x3f800000    # 1.0f

    if-eqz v12, :cond_16

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    if-eqz v8, :cond_14

    const/16 v3, 0x46

    goto :goto_d

    :cond_14
    const/16 v3, 0x22

    :goto_d
    invoke-static {v13, v3}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    mul-float v3, p19, v14

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v1, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    mul-float v4, p19, v0

    invoke-static {v0, v4}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    if-eqz v8, :cond_15

    const/16 v1, 0xeb

    goto :goto_e

    :cond_15
    const/16 v1, 0x7a

    :goto_e
    invoke-static {v13, v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v3, v3, v1}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v1, p19, v9

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v0, v13}, Landroid/text/TextPaint;->setColor(I)V

    const-string v0, "EXIT"

    const-string v1, "KELUAR"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v3

    sub-float v3, p9, v3

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v2, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_8

    :cond_16
    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-static {v10, v8}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillFill(Lg/a;Z)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    mul-float v4, p19, v14

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    mul-float v5, p19, v0

    invoke-static {v0, v5}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-static {v10, v8}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillStroke(Lg/a;Z)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v2, v0, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    invoke-static {v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillText(Lg/a;)I

    move-result v0

    const/high16 v3, 0x41380000    # 11.5f

    mul-float v3, v3, p19

    add-float/2addr v3, v1

    const/high16 v4, 0x41080000    # 8.5f

    mul-float v4, v4, p19

    const/16 v5, 0xf

    move/from16 p5, p9

    move/from16 p8, p19

    move/from16 p7, v0

    move-object/from16 p2, v2

    move/from16 p4, v3

    move/from16 p6, v4

    move/from16 p3, v5

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    mul-float v4, p19, v9

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setColor(I)V

    const-string v0, "RUN"

    invoke-static {v0, v0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x418c0000    # 17.5f

    mul-float v3, v3, p19

    add-float/2addr v1, v3

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v3

    sub-float v3, p9, v3

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v2, v0, v1, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto/16 :goto_8

    :goto_f
    add-float v16, v16, v11

    mul-float v0, p19, v18

    add-float v16, v16, v0

    move/from16 p3, p1

    move/from16 p5, p9

    move/from16 p6, p16

    move/from16 p7, p17

    move/from16 p8, p19

    move-object/from16 p2, v2

    move/from16 p4, v16

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawSliderCard(Landroid/graphics/Canvas;ILe/d;IFFFFFZZZLg/a;IIIF)V
    .locals 16

    move/from16 v7, p11

    move-object/from16 v8, p12

    move/from16 v9, p13

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float v0, v0, p16

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    aget v1, v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v1, 0x3f051eb8    # 0.52f

    mul-float/2addr v0, v1

    add-float v3, p5, v0

    const/high16 v0, 0x41c00000    # 24.0f

    mul-float v10, p16, v0

    add-float v11, p4, p8

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v10

    add-float v2, v11, v0

    const/4 v12, 0x0

    if-nez p9, :cond_1

    if-eqz p10, :cond_0

    goto :goto_0

    :cond_0
    move v0, v12

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    move/from16 v13, p14

    move/from16 v14, p15

    invoke-static {v7, v0, v9, v13, v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v5

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v4, p16, v0

    move-object/from16 v0, p0

    move/from16 v1, p3

    move/from16 v6, p16

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    add-float v0, v11, v10

    const/high16 v1, 0x40800000    # 4.0f

    mul-float v15, p16, v1

    add-float v2, v0, v15

    move-object/from16 v0, p0

    move/from16 v1, p1

    move v4, v13

    move v5, v14

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    const/high16 v1, 0x41840000    # 16.5f

    mul-float v1, v1, p16

    sub-float v1, p7, v1

    invoke-static/range {p2 .. p2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->formatNumericValue(Le/d;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const v4, 0x41333333    # 11.2f

    mul-float v4, v4, p16

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    if-eqz v7, :cond_2

    move/from16 v4, p14

    goto :goto_2

    :cond_2
    move/from16 v4, p15

    :goto_2
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v3, 0x42400000    # 48.0f

    mul-float v3, v3, p16

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v4, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    add-float/2addr v4, v15

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    sub-float v4, p6, p8

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v5}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v5

    sub-float v5, v1, v5

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v0, v2, v4, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    const/high16 v2, 0x40000000    # 2.0f

    mul-float v2, v2, p16

    add-float/2addr v11, v2

    sub-float/2addr v4, v3

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float v2, v2, p16

    sub-float/2addr v4, v2

    add-float/2addr v10, v11

    cmpl-float v2, v4, v10

    if-lez v2, :cond_6

    const/high16 v2, 0x40600000    # 3.5f

    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-static/range {p2 .. p2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->normalizedSliderValue(Le/d;)F

    move-result v3

    sub-float v5, v4, v11

    mul-float/2addr v3, v5

    add-float/2addr v3, v11

    if-eqz v8, :cond_3

    iget v5, v8, Lg/a;->p:I

    if-eqz v5, :cond_3

    iget v5, v8, Lg/a;->p:I

    goto :goto_3

    :cond_3
    sget-object v5, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v5, v5, v12

    iget v5, v5, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOff:I

    :goto_3
    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sub-float v8, v1, v2

    add-float v10, v1, v2

    invoke-virtual {v6, v11, v8, v4, v10}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v4, v2, v2, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/high16 v4, 0x3f800000    # 1.0f

    add-float v5, v11, v4

    cmpl-float v5, v3, v5

    if-lez v5, :cond_5

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v5, v11, v8, v3, v10}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    if-eqz v7, :cond_4

    move v6, v9

    goto :goto_4

    :cond_4
    move/from16 v6, p15

    :goto_4
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v5, v2, v2, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_5
    const/high16 v2, 0x40e00000    # 7.0f

    mul-float v2, v2, p16

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    const/4 v6, -0x1

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, v3, v1, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    const v6, 0x3f8ccccd    # 1.1f

    mul-float v6, v6, p16

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    const/16 v5, 0xcc

    invoke-static {v9, v5}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_6
    return-void
.end method

.method private static drawTextCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZLg/a;IIIF)V
    .locals 14

    move-object/from16 v7, p2

    const/high16 v0, 0x41d00000    # 26.0f

    mul-float v8, p17, v0

    const/4 v9, 0x0

    if-nez p10, :cond_1

    if-eqz p11, :cond_0

    goto :goto_0

    :cond_0
    move v0, v9

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    move/from16 v1, p12

    move/from16 v2, p14

    move/from16 v10, p15

    move/from16 v11, p16

    invoke-static {v1, v0, v2, v10, v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v5

    add-float v12, p4, p8

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v8

    add-float v2, v12, v0

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v4, p17, v0

    move-object v0, p0

    move/from16 v1, p3

    move/from16 v3, p9

    move/from16 v6, p17

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    iget-object v1, v7, Le/d;->u:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, v7, Le/d;->u:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, v7, Le/d;->u:Ljava/lang/String;

    goto :goto_2

    :cond_2
    const-string v1, "Tap to edit"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_2
    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->medFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    const v3, 0x41333333    # 11.2f

    mul-float v3, v3, p17

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    sub-float v2, p6, p4

    const v3, 0x3ed70a3d    # 0.42f

    mul-float/2addr v2, v3

    const/high16 v3, 0x42840000    # 66.0f

    mul-float v3, v3, p17

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-virtual {v4, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    const/high16 v5, 0x41900000    # 18.0f

    mul-float v5, v5, p17

    add-float/2addr v4, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x41e00000    # 28.0f

    mul-float v3, v3, p17

    sub-float v4, p6, p8

    sub-float v5, v4, v2

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    const/high16 v13, 0x3f000000    # 0.5f

    mul-float/2addr v3, v13

    sub-float v13, p9, v3

    add-float v3, p9, v3

    invoke-virtual {v6, v5, v13, v4, v3}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-static/range {p13 .. p13}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v4, v4, p17

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    const v5, 0x3f666666    # 0.9f

    mul-float v5, v5, p17

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    move-object/from16 v5, p13

    invoke-static {v5, v9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, v3, v4, v4, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    iget-object v4, v7, Le/d;->u:Ljava/lang/String;

    if-eqz v4, :cond_3

    iget-object v4, v7, Le/d;->u:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    move v4, v10

    goto :goto_3

    :cond_3
    move v4, v11

    :goto_3
    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    move v3, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sget-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_BADGE:Landroid/text/TextPaint;

    invoke-static {v5}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v5

    sub-float v5, p9, v5

    const/high16 v6, 0x41200000    # 10.0f

    mul-float v6, v6, p17

    sub-float/2addr v3, v6

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->CHAR_BUF:[C

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->W_BUF:[F

    move v0, v5

    move v5, v3

    move v3, v4

    move v4, v0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    add-float/2addr v12, v8

    const/high16 v0, 0x40800000    # 4.0f

    mul-float v0, v0, p17

    add-float/2addr v12, v0

    move-object/from16 p2, p0

    move/from16 p3, p1

    move/from16 p5, p9

    move/from16 p8, p17

    move/from16 p6, v10

    move/from16 p7, v11

    move/from16 p4, v12

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawToggleCard(Landroid/graphics/Canvas;ILe/d;IFFFFFFZZZLg/a;IIIZF)V
    .locals 13

    move/from16 v3, p9

    move-object/from16 v0, p13

    sub-float v1, p6, p4

    const/high16 v2, 0x42280000    # 42.0f

    mul-float v2, v2, p18

    const v4, 0x3e8a3d71    # 0.27f

    mul-float/2addr v1, v4

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float v2, v2, p18

    const/high16 v4, 0x41c00000    # 24.0f

    mul-float v7, p18, v4

    const v4, 0x3f0f5c29    # 0.56f

    mul-float/2addr v4, v1

    invoke-static {v7, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v4, p6, p8

    sub-float v1, v4, v1

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v2

    sub-float v6, v3, v5

    nop

    iget-boolean v8, p2, Le/d;->r:Z

    if-eqz v0, :cond_0

    iget v9, v0, Lg/a;->o:I

    if-eqz v9, :cond_0

    iget v9, v0, Lg/a;->o:I

    goto :goto_0

    :cond_0
    move/from16 v9, p14

    :goto_0
    const/4 v10, 0x0

    if-eqz v0, :cond_1

    iget v11, v0, Lg/a;->p:I

    if-eqz v11, :cond_1

    iget v0, v0, Lg/a;->p:I

    goto :goto_1

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v0, v0, v10

    iget v0, v0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOff:I

    :goto_1
    sget-object v11, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    add-float v12, v6, v2

    invoke-virtual {v11, v1, v6, v4, v12}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    if-eqz v8, :cond_2

    move v11, v9

    goto :goto_2

    :cond_2
    move v11, v0

    :goto_2
    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP2:Landroid/graphics/RectF;

    sget-object v11, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v6, v5, v5, v11}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v6, 0x400ccccd    # 2.2f

    mul-float v6, v6, p18

    const v11, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v11

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float/2addr v5, v2

    if-eqz v8, :cond_3

    sub-float/2addr v4, v2

    sub-float/2addr v4, v5

    goto :goto_3

    :cond_3
    add-float/2addr v1, v2

    add-float v4, v1, v5

    :goto_3
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    if-eqz v8, :cond_4

    goto :goto_4

    :cond_4
    move v9, v0

    :goto_4
    move/from16 v0, p17

    invoke-static {v9, v8, v0}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveToggleKnobColor(IZZ)I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v4, v3, v5, v0}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    nop

    add-float v9, p4, p8

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr v0, v7

    add-float v2, v9, v0

    if-nez v8, :cond_5

    if-nez p10, :cond_5

    if-eqz p11, :cond_6

    :cond_5
    const/4 v10, 0x1

    :cond_6
    move/from16 v0, p12

    move/from16 v1, p14

    move/from16 v8, p15

    move/from16 v11, p16

    invoke-static {v0, v10, v1, v8, v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resolveCardIconColor(ZZIII)I

    move-result v5

    const/high16 v0, 0x41980000    # 19.0f

    mul-float v4, p18, v0

    move-object v0, p0

    move/from16 v1, p3

    move/from16 v6, p18

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    add-float/2addr v9, v7

    const/high16 v0, 0x40800000    # 4.0f

    mul-float v0, v0, p18

    add-float/2addr v9, v0

    move-object p2, p0

    move/from16 p3, p1

    move/from16 p5, p9

    move/from16 p8, p18

    move/from16 p6, v8

    move/from16 p4, v9

    move/from16 p7, v11

    invoke-static/range {p2 .. p8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V

    return-void
.end method

.method private static drawWrappedTitleAndSub(Landroid/graphics/Canvas;IFFIIF)V
    .locals 12

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aget-object v0, v0, p1

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    aget-object v1, v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    array-length v3, v0

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    if-eqz v1, :cond_1

    array-length v4, v1

    goto :goto_1

    :cond_1
    move v4, v2

    :goto_1
    if-nez v3, :cond_2

    if-nez v4, :cond_2

    return-void

    :cond_2
    const/high16 v5, 0x40400000    # 3.0f

    mul-float v5, v5, p6

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTextBlockH:[F

    aget p1, v6, p1

    const/high16 v6, 0x3f000000    # 0.5f

    mul-float/2addr p1, v6

    sub-float p1, p3, p1

    if-lez v3, :cond_4

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    const/high16 v8, 0x41500000    # 13.0f

    mul-float v8, v8, p6

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    sget-object v8, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    move/from16 v8, p4

    invoke-virtual {v7, v8}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-static {v7}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v7

    move v8, v2

    :goto_2
    if-ge v8, v3, :cond_3

    int-to-float v9, v8

    add-float/2addr v9, v6

    sget v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLineH:F

    mul-float/2addr v9, v10

    add-float/2addr v9, p1

    aget-object v10, v0, v8

    sub-float/2addr v9, v7

    sget-object v11, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-virtual {p0, v10, p2, v9, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_3
    int-to-float v0, v3

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLineH:F

    mul-float/2addr v0, v7

    add-float/2addr p1, v0

    :cond_4
    if-lez v4, :cond_6

    if-lez v3, :cond_5

    add-float/2addr p1, v5

    :cond_5
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->regFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const v3, 0x41333333    # 11.2f

    mul-float v3, v3, p6

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    move/from16 v3, p5

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v0

    nop

    :goto_3
    if-ge v2, v4, :cond_6

    int-to-float v3, v2

    add-float/2addr v3, v6

    sget v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    mul-float/2addr v3, v5

    add-float/2addr v3, p1

    aget-object v5, v1, v2

    sub-float/2addr v3, v0

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {p0, v5, p2, v3, v7}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_6
    return-void
.end method

.method private static ensureCapacity(I)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    array-length v0, v0

    if-lt v0, p0, :cond_0

    return-void

    :cond_0
    add-int/lit8 p0, p0, 0x10

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    array-length v0, v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    new-array v0, p0, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    new-array v0, p0, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    new-array v0, p0, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    new-array v0, p0, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    new-array v0, p0, [I

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    new-array v0, p0, [I

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    new-array v0, p0, [[Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    new-array v0, p0, [[Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    new-array v0, p0, [I

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sIconId:[I

    new-array v0, p0, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTextBlockH:[F

    new-array v0, p0, [F

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCardTextWidth:[F

    new-array p0, p0, [F

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    return-void
.end method

.method private static ensureLayout(Lc/o;I)V
    .locals 32

    move-object/from16 v0, p0

    move/from16 v1, p1

    if-eqz v0, :cond_2e

    iget-object v2, v0, Lc/o;->D:Lc/w;

    if-eqz v2, :cond_2e

    if-gtz v1, :cond_0

    goto/16 :goto_1f

    :cond_0
    iget-object v2, v0, Lc/o;->F:Ljava/util/List;

    if-eqz v2, :cond_1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    goto :goto_0

    :cond_1
    const/4 v4, 0x0

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object v5

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isSearchMode(Lc/v;)Z

    move-result v6

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerHybridMenuView;->currentSubmenuId(Lc/v;)Ljava/lang/String;

    move-result-object v5

    iget-object v7, v0, Lc/o;->D:Lc/w;

    invoke-static {v7, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v11

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v14

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sOwner:Lc/o;

    if-ne v7, v0, :cond_2

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedList:Ljava/util/List;

    if-ne v7, v2, :cond_2

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedListSize:I

    if-ne v7, v4, :cond_2

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedWidth:I

    if-ne v7, v1, :cond_2

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedScale:F

    sub-float/2addr v7, v11

    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    const v8, 0x3c23d70a    # 0.01f

    cmpg-float v7, v7, v8

    if-gez v7, :cond_2

    sget-boolean v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedSearch:Z

    if-ne v7, v6, :cond_2

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedLanguage:I

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v8

    if-ne v7, v8, :cond_2

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedSubId:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    return-void

    :cond_2
    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sOwner:Lc/o;

    sput-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedList:Ljava/util/List;

    sput v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedListSize:I

    sput v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedWidth:I

    sput v11, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedScale:F

    sput-boolean v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedSearch:Z

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedLanguage:I

    sput-object v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedSubId:Ljava/lang/String;

    sput v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    const/4 v0, 0x0

    if-nez v4, :cond_3

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    return-void

    :cond_3
    invoke-static {v4}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureCapacity(I)V

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v4, :cond_5

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Le/h;

    sget-object v9, Lcom/d4trainer/plus/TrainerHybridMenuView;->sIconId:[I

    if-eqz v8, :cond_4

    iget-object v10, v8, Le/h;->a:Le/d;

    if-eqz v10, :cond_4

    iget-object v8, v8, Le/h;->a:Le/d;

    invoke-static {v8, v5}, Lcom/d4trainer/plus/TrainerVectorIcons;->resolveIconForItem(Le/d;Ljava/lang/String;)I

    move-result v8

    goto :goto_2

    :cond_4
    const/16 v8, 0x20

    :goto_2
    aput v8, v9, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_5
    const/high16 v7, 0x41400000    # 12.0f

    mul-float/2addr v7, v11

    const/high16 v8, 0x41000000    # 8.0f

    mul-float v15, v11, v8

    int-to-float v1, v1

    div-float v8, v1, v11

    const/high16 v9, 0x43800000    # 256.0f

    cmpl-float v8, v8, v9

    if-ltz v8, :cond_6

    const/4 v8, 0x1

    goto :goto_3

    :cond_6
    const/4 v8, 0x0

    :goto_3
    const/4 v10, 0x2

    if-eqz v8, :cond_7

    move v8, v10

    goto :goto_4

    :cond_7
    const/4 v8, 0x1

    :goto_4
    sput v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    const/high16 v8, 0x42f00000    # 120.0f

    mul-float/2addr v8, v11

    const/high16 v16, 0x40000000    # 2.0f

    mul-float v12, v7, v16

    sub-float/2addr v1, v12

    invoke-static {v8, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    sget v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    const/high16 v17, 0x3f000000    # 0.5f

    if-ne v8, v10, :cond_8

    sub-float v8, v1, v15

    mul-float v8, v8, v17

    goto :goto_5

    :cond_8
    move v8, v1

    :goto_5
    if-nez v6, :cond_9

    const-string v12, "main"

    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_9

    const/4 v5, 0x1

    goto :goto_6

    :cond_9
    const/4 v5, 0x0

    :goto_6
    const/high16 v12, 0x41500000    # 13.0f

    mul-float/2addr v12, v11

    const v13, 0x41333333    # 11.2f

    mul-float/2addr v13, v11

    const/high16 v18, 0x41380000    # 11.5f

    mul-float v3, v11, v18

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-virtual {v0, v12}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    const v9, 0x3f9eb852    # 1.24f

    mul-float/2addr v9, v12

    invoke-static {v0, v9}, Lcom/d4trainer/plus/TrainerHybridMenuView;->measureLineHeight(Landroid/text/TextPaint;F)F

    move-result v0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLineH:F

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->regFont()Landroid/graphics/Typeface;

    move-result-object v9

    invoke-virtual {v0, v9}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v0, v13}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const v9, 0x3fa147ae    # 1.26f

    mul-float/2addr v9, v13

    invoke-static {v0, v9}, Lcom/d4trainer/plus/TrainerHybridMenuView;->measureLineHeight(Landroid/text/TextPaint;F)F

    move-result v0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    nop

    const/4 v0, 0x0

    const/4 v9, 0x0

    :goto_7
    const/16 v19, 0x0

    if-ge v0, v4, :cond_c

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v20

    move-object/from16 v10, v20

    check-cast v10, Le/h;

    if-eqz v10, :cond_a

    iget-object v10, v10, Le/h;->a:Le/d;

    goto :goto_8

    :cond_a
    move-object/from16 v10, v19

    :goto_8
    invoke-static {v10, v5, v6}, Lcom/d4trainer/plus/TrainerHybridMenuView;->classifyKind(Le/d;ZZ)I

    move-result v10

    sget-object v19, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aput v10, v19, v0

    move/from16 v20, v0

    const/16 v0, 0x9

    if-eq v10, v0, :cond_b

    add-int/lit8 v9, v9, 0x1

    :cond_b
    add-int/lit8 v0, v20, 0x1

    const/4 v10, 0x2

    goto :goto_7

    :cond_c
    const/16 v0, 0x9

    const/4 v10, 0x0

    :goto_9
    if-ge v10, v4, :cond_18

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v0, v23

    check-cast v0, Le/h;

    if-eqz v0, :cond_d

    move/from16 v23, v1

    iget-object v1, v0, Le/h;->a:Le/d;

    goto :goto_a

    :cond_d
    move/from16 v23, v1

    move-object/from16 v1, v19

    :goto_a
    if-eqz v0, :cond_e

    iget-boolean v0, v0, Le/h;->b:Z

    if-eqz v0, :cond_e

    move v0, v13

    const/4 v13, 0x1

    goto :goto_b

    :cond_e
    move v0, v13

    const/4 v13, 0x0

    :goto_b
    sget-object v24, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    move/from16 v25, v0

    aget v0, v24, v10

    move/from16 v24, v7

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    invoke-static {v1, v0, v7, v5}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeSpan(Le/d;IIZ)I

    move-result v7

    sget-object v26, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aput-object v19, v26, v10

    sget-object v26, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    aput-object v19, v26, v10

    move/from16 v26, v0

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    move-object/from16 v27, v1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_17

    const/4 v0, 0x1

    if-ne v7, v0, :cond_17

    if-nez v5, :cond_f

    if-gt v9, v0, :cond_f

    move/from16 v27, v8

    move/from16 v21, v10

    move v0, v12

    const/16 v7, 0x9

    move v10, v1

    move/from16 v1, v25

    move/from16 v25, v9

    goto/16 :goto_f

    :cond_f
    if-eqz v26, :cond_16

    move/from16 v18, v9

    const/4 v9, 0x1

    move/from16 v21, v10

    move v0, v12

    move/from16 v1, v25

    move-object/from16 v12, v27

    move v10, v8

    move/from16 v25, v18

    move/from16 v8, v26

    move/from16 v26, v7

    const/16 v7, 0x9

    invoke-static/range {v8 .. v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeTextWidthForCard(IIFFLe/d;ZZ)F

    move-result v9

    move/from16 v27, v10

    const/4 v10, 0x3

    if-eq v8, v10, :cond_10

    const/4 v10, 0x5

    if-ne v8, v10, :cond_11

    :cond_10
    const/high16 v10, 0x432c0000    # 172.0f

    mul-float/2addr v10, v11

    cmpg-float v10, v27, v10

    if-gez v10, :cond_11

    const/4 v10, 0x2

    goto/16 :goto_f

    :cond_11
    const/high16 v10, 0x42ac0000    # 86.0f

    mul-float/2addr v10, v11

    cmpg-float v10, v9, v10

    if-gez v10, :cond_12

    const/4 v10, 0x2

    goto/16 :goto_f

    :cond_12
    invoke-static {v12, v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->displayTitle(Le/d;Z)Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v8, v5, v6, v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->subtitleForCard(Le/d;IZZZ)Ljava/lang/String;

    move-result-object v8

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-virtual {v12, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    const/4 v13, 0x6

    invoke-static {v10, v12, v9, v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->wrapText(Ljava/lang/String;Landroid/text/TextPaint;FI)[Ljava/lang/String;

    move-result-object v10

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->regFont()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v12, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    if-eqz v8, :cond_13

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_13

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/4 v13, 0x6

    invoke-static {v8, v12, v9, v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->wrapText(Ljava/lang/String;Landroid/text/TextPaint;FI)[Ljava/lang/String;

    move-result-object v8

    goto :goto_c

    :cond_13
    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    :goto_c
    array-length v9, v10

    const/4 v12, 0x2

    if-gt v9, v12, :cond_15

    array-length v9, v8

    if-gt v9, v12, :cond_15

    array-length v9, v10

    array-length v12, v8

    add-int/2addr v9, v12

    const/4 v12, 0x3

    if-le v9, v12, :cond_14

    goto :goto_d

    :cond_14
    sget-object v9, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aput-object v10, v9, v21

    sget-object v9, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    aput-object v8, v9, v21

    goto :goto_e

    :cond_15
    :goto_d
    const/4 v10, 0x2

    goto :goto_f

    :cond_16
    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v21, v10

    move v0, v12

    move/from16 v1, v25

    const/16 v7, 0x9

    move/from16 v25, v9

    goto :goto_e

    :cond_17
    move/from16 v26, v7

    move/from16 v27, v8

    move/from16 v21, v10

    move v0, v12

    move/from16 v1, v25

    const/16 v7, 0x9

    move/from16 v25, v9

    :goto_e
    move/from16 v10, v26

    :goto_f
    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    aput v10, v8, v21

    add-int/lit8 v10, v21, 0x1

    move v12, v0

    move v13, v1

    move v0, v7

    move/from16 v1, v23

    move/from16 v7, v24

    move/from16 v9, v25

    move/from16 v8, v27

    goto/16 :goto_9

    :cond_18
    move/from16 v23, v1

    move/from16 v24, v7

    move/from16 v27, v8

    move v0, v12

    move v1, v13

    const/16 v7, 0x9

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    sget-object v9, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    sget v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    invoke-static {v8, v9, v4, v10}, Lcom/d4trainer/plus/TrainerHybridMenuView;->balanceAdaptiveSpans([I[III)V

    const/high16 v8, 0x40400000    # 3.0f

    mul-float v21, v11, v8

    const/high16 v8, 0x41200000    # 10.0f

    mul-float v25, v11, v8

    nop

    nop

    nop

    move/from16 v26, v24

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/16 v28, 0x0

    :goto_10
    if-ge v8, v4, :cond_2c

    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Le/h;

    if-eqz v10, :cond_19

    iget-object v12, v10, Le/h;->a:Le/d;

    goto :goto_11

    :cond_19
    move-object/from16 v12, v19

    :goto_11
    if-eqz v10, :cond_1a

    iget-boolean v10, v10, Le/h;->b:Z

    if-eqz v10, :cond_1a

    const/4 v13, 0x1

    goto :goto_12

    :cond_1a
    const/4 v13, 0x0

    :goto_12
    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget v10, v10, v8

    sget-object v29, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    aget v7, v29, v8

    move-object/from16 v29, v2

    const/4 v2, 0x2

    if-eq v7, v2, :cond_1c

    sget v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    move/from16 v30, v4

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1b

    goto :goto_13

    :cond_1b
    move v2, v8

    move v8, v10

    move/from16 v10, v27

    goto :goto_14

    :cond_1c
    move/from16 v30, v4

    :goto_13
    move v2, v8

    move v8, v10

    move/from16 v10, v23

    :goto_14
    move v4, v2

    move v2, v9

    move v9, v7

    invoke-static/range {v8 .. v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeTextWidthForCard(IIFFLe/d;ZZ)F

    move-result v7

    const/4 v10, 0x1

    if-ne v9, v10, :cond_1d

    sget v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    const/4 v13, 0x2

    if-ne v10, v13, :cond_1d

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aget-object v10, v10, v4

    if-eqz v10, :cond_1d

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    aget-object v10, v10, v4

    if-eqz v10, :cond_1d

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aget-object v10, v10, v4

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    aget-object v12, v12, v4

    move/from16 v31, v3

    const/4 v13, 0x6

    goto/16 :goto_17

    :cond_1d
    invoke-static {v12, v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->displayTitle(Le/d;Z)Ljava/lang/String;

    move-result-object v10

    invoke-static {v12, v8, v5, v6, v14}, Lcom/d4trainer/plus/TrainerHybridMenuView;->subtitleForCard(Le/d;IZZZ)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x9

    if-ne v8, v13, :cond_1e

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v12, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const v13, 0x3da3d70a    # 0.08f

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/4 v13, 0x3

    invoke-static {v10, v12, v7, v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->wrapText(Ljava/lang/String;Landroid/text/TextPaint;FI)[Ljava/lang/String;

    move-result-object v10

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->regFont()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v12, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    move/from16 v31, v3

    const/4 v13, 0x6

    goto :goto_16

    :cond_1e
    sget-object v13, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    move/from16 v31, v3

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->boldFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    invoke-virtual {v3, v0}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_TITLE:Landroid/text/TextPaint;

    const/4 v13, 0x6

    invoke-static {v10, v3, v7, v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->wrapText(Ljava/lang/String;Landroid/text/TextPaint;FI)[Ljava/lang/String;

    move-result-object v3

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->regFont()Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    invoke-virtual {v10, v1}, Landroid/text/TextPaint;->setTextSize(F)V

    if-eqz v12, :cond_1f

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1f

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->TP_SUB:Landroid/text/TextPaint;

    const/4 v13, 0x6

    invoke-static {v12, v10, v7, v13}, Lcom/d4trainer/plus/TrainerHybridMenuView;->wrapText(Ljava/lang/String;Landroid/text/TextPaint;FI)[Ljava/lang/String;

    move-result-object v10

    goto :goto_15

    :cond_1f
    const/4 v13, 0x6

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    :goto_15
    move-object v12, v10

    move-object v10, v3

    :goto_16
    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLines:[[Ljava/lang/String;

    aput-object v10, v3, v4

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLines:[[Ljava/lang/String;

    aput-object v12, v3, v4

    :goto_17
    const/16 v3, 0x9

    if-ne v8, v3, :cond_20

    array-length v3, v10

    const/4 v10, 0x1

    invoke-static {v10, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    int-to-float v3, v3

    sget v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    mul-float/2addr v3, v12

    goto :goto_19

    :cond_20
    const/4 v3, 0x1

    array-length v10, v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    int-to-float v3, v10

    sget v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTitleLineH:F

    mul-float/2addr v3, v10

    array-length v10, v12

    if-lez v10, :cond_21

    array-length v10, v12

    int-to-float v10, v10

    sget v12, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubLineH:F

    mul-float/2addr v10, v12

    add-float v10, v21, v10

    goto :goto_18

    :cond_21
    const/4 v10, 0x0

    :goto_18
    add-float/2addr v3, v10

    :goto_19
    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTextBlockH:[F

    aput v3, v10, v4

    sget-object v10, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCardTextWidth:[F

    aput v7, v10, v4

    invoke-static {v8, v9, v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeCardHeight(IIF)F

    move-result v7

    const/16 v10, 0x9

    if-ne v8, v10, :cond_22

    add-float v3, v3, v25

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    aput v3, v7, v4

    goto :goto_1a

    :cond_22
    const/high16 v12, 0x40c00000    # 6.0f

    const/4 v10, 0x3

    if-ne v8, v10, :cond_23

    const/high16 v8, 0x41f00000    # 30.0f

    mul-float/2addr v8, v11

    const/high16 v22, 0x41c00000    # 24.0f

    mul-float v10, v11, v22

    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float v3, v25, v3

    mul-float v10, v11, v12

    add-float/2addr v3, v10

    add-float/2addr v3, v8

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    sub-float v8, v3, v8

    aput v8, v7, v4

    goto :goto_1a

    :cond_23
    const/4 v10, 0x5

    if-ne v8, v10, :cond_24

    const/4 v8, 0x1

    if-ne v9, v8, :cond_24

    const/high16 v8, 0x42180000    # 38.0f

    mul-float/2addr v8, v11

    const/high16 v20, 0x41b00000    # 22.0f

    mul-float v10, v11, v20

    invoke-static {v10, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    add-float v3, v25, v3

    mul-float v10, v11, v12

    add-float/2addr v3, v10

    add-float/2addr v3, v8

    invoke-static {v7, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    sub-float v8, v3, v8

    aput v8, v7, v4

    goto :goto_1a

    :cond_24
    mul-float v8, v25, v16

    add-float/2addr v8, v3

    invoke-static {v7, v8}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    aput v3, v7, v4

    :goto_1a
    const/4 v12, 0x2

    if-ne v9, v12, :cond_25

    if-eqz v2, :cond_25

    add-float v28, v28, v15

    add-float v26, v26, v28

    nop

    const/4 v2, 0x0

    const/16 v28, 0x0

    :cond_25
    const/4 v12, 0x2

    if-eq v9, v12, :cond_2b

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    const/4 v10, 0x1

    if-ne v7, v10, :cond_26

    goto :goto_1d

    :cond_26
    if-ne v2, v10, :cond_27

    add-float v7, v27, v15

    goto :goto_1b

    :cond_27
    const/4 v7, 0x0

    :goto_1b
    add-float v7, v24, v7

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    aput v7, v8, v4

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    add-float v7, v7, v27

    aput v7, v8, v4

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aput v26, v7, v4

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    add-float v8, v26, v3

    aput v8, v7, v4

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    const/4 v10, 0x1

    aput v10, v7, v4

    cmpl-float v7, v3, v28

    if-lez v7, :cond_28

    goto :goto_1c

    :cond_28
    move/from16 v3, v28

    :goto_1c
    if-ne v2, v10, :cond_2a

    if-lez v4, :cond_29

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    add-int/lit8 v8, v4, -0x1

    aget v2, v2, v8

    if-ne v2, v10, :cond_29

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aget v2, v2, v8

    sub-float v2, v2, v26

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpg-float v2, v2, v17

    if-gez v2, :cond_29

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    add-float v7, v26, v3

    aput v7, v2, v8

    invoke-static {v8, v3, v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->syncTopBlockAfterResize(IFF)V

    :cond_29
    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    add-float v7, v26, v3

    aput v7, v2, v4

    invoke-static {v4, v3, v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->syncTopBlockAfterResize(IFF)V

    add-float/2addr v3, v15

    add-float v26, v26, v3

    nop

    const/4 v9, 0x0

    const/16 v28, 0x0

    goto :goto_1e

    :cond_2a
    move/from16 v28, v3

    const/4 v9, 0x1

    goto :goto_1e

    :cond_2b
    :goto_1d
    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    aput v24, v2, v4

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    add-float v7, v24, v23

    aput v7, v2, v4

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aput v26, v2, v4

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    add-float v7, v26, v3

    aput v7, v2, v4

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCols:I

    aput v7, v2, v4

    add-float/2addr v3, v15

    add-float v26, v26, v3

    nop

    const/4 v9, 0x0

    const/16 v28, 0x0

    :goto_1e
    add-int/lit8 v8, v4, 0x1

    move-object/from16 v2, v29

    move/from16 v4, v30

    move/from16 v3, v31

    const/16 v7, 0x9

    goto/16 :goto_10

    :cond_2c
    move v2, v9

    const/4 v10, 0x1

    if-ne v2, v10, :cond_2d

    add-float v28, v28, v15

    add-float v26, v26, v28

    :cond_2d
    sub-float v26, v26, v15

    add-float v0, v26, v24

    const/4 v13, 0x0

    invoke-static {v13, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    return-void

    :cond_2e
    :goto_1f
    return-void
.end method

.method public static ensureSelectedVisible(Lc/o;)V
    .locals 5

    if-eqz p0, :cond_6

    iget-object v0, p0, Lc/o;->D:Lc/w;

    if-eqz v0, :cond_6

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/o;->D:Lc/w;

    iget v0, v0, Lc/w;->d:I

    :goto_0
    invoke-static {p0, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureLayout(Lc/o;I)V

    iget v0, p0, Lc/o;->I:I

    if-ltz v0, :cond_5

    sget v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-lt v0, v1, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeViewportHeight(Lc/o;)I

    move-result v1

    iget-object v2, p0, Lc/o;->D:Lc/w;

    invoke-static {v2, p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v2, v3

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aget v3, v3, v0

    sub-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    aget v0, v4, v0

    add-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iget v2, p0, Lc/o;->L:I

    if-ge v3, v2, :cond_3

    iput v3, p0, Lc/o;->L:I

    goto :goto_1

    :cond_3
    iget v2, p0, Lc/o;->L:I

    add-int/2addr v2, v1

    if-le v0, v2, :cond_4

    sub-int/2addr v0, v1

    iput v0, p0, Lc/o;->L:I

    :cond_4
    :goto_1
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->clampScroll(Lc/o;)V

    return-void

    :cond_5
    :goto_2
    return-void

    :cond_6
    :goto_3
    return-void
.end method

.method private static formatNumericValue(Le/d;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Le/d;->a()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    iget-wide v0, p0, Le/d;->s:D

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static formatOriginBreadcrumb(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    nop

    const-string v0, "Main > "

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const-string v0, " > "

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_2

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    const-string v1, "main"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p0, "Main Menu"

    const-string p1, "Menu Utama"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const-string v1, " \u203a "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    if-eqz p1, :cond_4

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_4
    return-object p0

    :cond_5
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method private static handleCardTap(Lc/o;IIFF)V
    .locals 8

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object v0

    if-eqz v0, :cond_8

    if-ltz p1, :cond_8

    sget v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-lt p1, v1, :cond_0

    goto :goto_2

    :cond_0
    iget-object v1, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    move-object v4, v1

    check-cast v4, Le/h;

    if-eqz v4, :cond_7

    iget-object v1, v4, Le/h;->a:Le/d;

    if-eqz v1, :cond_7

    iget-object v1, v4, Le/h;->a:Le/d;

    iget v1, v1, Le/d;->f:I

    const/16 v2, 0xb

    if-ne v1, v2, :cond_1

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget v1, v1, p1

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_3

    iget-boolean v5, v4, Le/h;->b:Z

    if-eqz v5, :cond_3

    if-ne p2, v2, :cond_2

    const/4 v7, 0x1

    move-object v2, p0

    move v3, p1

    move v5, p3

    move v6, p4

    invoke-static/range {v2 .. v7}, Lcom/d4trainer/plus/TrainerHybridMenuView;->applySliderFromTouch(Lc/o;ILe/h;FFZ)V

    return-void

    :cond_2
    invoke-virtual {v0}, Lc/v;->o()V

    iget-object p0, v4, Le/h;->a:Le/d;

    invoke-virtual {v0, p0}, Lc/v;->m(Le/d;)V

    return-void

    :cond_3
    const/4 p0, 0x5

    if-ne v1, p0, :cond_6

    iget-boolean p0, v4, Le/h;->b:Z

    if-eqz p0, :cond_6

    if-ne p2, v3, :cond_4

    const/4 p0, -0x1

    invoke-virtual {v0, p0, v4}, Lc/v;->c(ILe/h;)V

    goto :goto_0

    :cond_4
    const/4 p0, 0x4

    if-ne p2, p0, :cond_5

    invoke-virtual {v0, v2, v4}, Lc/v;->c(ILe/h;)V

    goto :goto_0

    :cond_5
    invoke-static {v0, v4}, Lc/v;->a(Lc/v;Le/h;)V

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onPostCardAction(Lc/v;)V

    return-void

    :cond_6
    invoke-static {v0, v4}, Lc/v;->a(Lc/v;Le/h;)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onPostCardAction(Lc/v;)V

    return-void

    :cond_7
    :goto_1
    return-void

    :cond_8
    :goto_2
    return-void
.end method

.method public static hasAnyActiveFeature(Lc/v;)Z
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->refreshActiveSubmenusIfNeeded(Lc/v;Z)V

    sget-boolean p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sHasAnyActive:Z

    return p0
.end method

.method private static hitTestCard(FF)I
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aget v1, v1, v0

    cmpl-float v1, p1, v1

    if-ltz v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    aget v1, v1, v0

    cmpg-float v1, p1, v1

    if-gtz v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    aget v1, v1, v0

    cmpl-float v1, p0, v1

    if-ltz v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    aget v1, v1, v0

    cmpg-float v1, p0, v1

    if-gtz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static hitTestCardZone(Lc/o;IFFF)I
    .locals 6

    const/4 p0, 0x0

    if-ltz p1, :cond_b

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-lt p1, v0, :cond_0

    goto/16 :goto_1

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget v0, v0, p1

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    aget v1, v1, p1

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aget v2, v2, p1

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    aget v3, v3, p1

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    aget v4, v4, p1

    const/4 v4, 0x2

    const/4 v5, 0x3

    if-ne v0, v5, :cond_3

    const/high16 v0, 0x41e00000    # 28.0f

    mul-float/2addr v0, p4

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    aget p1, v1, p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    add-float/2addr v2, p1

    cmpl-float p1, p3, v2

    if-ltz p1, :cond_2

    const/high16 p0, 0x42500000    # 52.0f

    mul-float/2addr p4, p0

    sub-float/2addr v3, p4

    cmpl-float p0, p2, v3

    if-ltz p0, :cond_1

    return v4

    :cond_1
    const/4 p0, 0x1

    return p0

    :cond_2
    return p0

    :cond_3
    const/4 p3, 0x5

    if-ne v0, p3, :cond_a

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    aget p1, v0, p1

    const/4 v0, 0x4

    const/high16 v2, 0x3f800000    # 1.0f

    if-ne p1, v4, :cond_7

    sub-float p1, v3, v1

    const v1, 0x3eeb851f    # 0.46f

    mul-float/2addr p1, v1

    const/high16 v1, 0x43240000    # 164.0f

    mul-float/2addr v1, p4

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/high16 v1, 0x41200000    # 10.0f

    mul-float/2addr p4, v1

    sub-float/2addr v3, p4

    sub-float/2addr v3, p1

    cmpl-float p4, p2, v3

    if-ltz p4, :cond_6

    sub-float/2addr p2, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p2, p0

    const p0, 0x3e99999a    # 0.3f

    cmpg-float p0, p2, p0

    if-gez p0, :cond_4

    return v5

    :cond_4
    const p0, 0x3f333333    # 0.7f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_5

    return v0

    :cond_5
    return p3

    :cond_6
    goto :goto_0

    :cond_7
    sub-float/2addr p2, v1

    sub-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr p2, p0

    const p0, 0x3ea3d70a    # 0.32f

    cmpg-float p0, p2, p0

    if-gez p0, :cond_8

    return v5

    :cond_8
    const p0, 0x3f2e147b    # 0.68f

    cmpl-float p0, p2, p0

    if-lez p0, :cond_9

    return v0

    :cond_9
    return p3

    :cond_a
    :goto_0
    return p0

    :cond_b
    :goto_1
    return p0
.end method

.method private static hostOf(Lc/o;)Lc/v;
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/o;->E:Lc/t;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/o;->E:Lc/t;

    iget-object v0, v0, Lc/t;->a:Ljava/lang/Object;

    instance-of v0, v0, Lc/v;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/o;->E:Lc/t;

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method public static invalidateActiveStateCache()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveDirty:Z

    return-void
.end method

.method public static invalidateLayout()V
    .locals 2

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedWidth:I

    const/4 v1, 0x0

    sput-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedList:Ljava/util/List;

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCachedListSize:I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveDirty:Z

    return-void
.end method

.method public static isActiveModeOption(Le/d;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    iget v1, p0, Le/d;->f:I

    const/4 v2, 0x5

    if-ne v1, v2, :cond_3

    iget v1, p0, Le/d;->t:I

    if-lez v1, :cond_3

    iget-object v1, p0, Le/d;->a:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Le/d;->a:Ljava/lang/String;

    const-string v1, "time_clock_mode"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_veh_sig"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_ptfx_loop"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_pl_mood"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_pl_walk"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_pl_tc"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_wpn_bswap"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_wpn_vshoot"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_wpn_pshoot"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_wpn_fxgun"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_wth_cloud"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method private static isActiveThemePreset(Lc/v;Le/d;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    iget-object v1, p0, Lc/v;->c:Lf/a;

    if-eqz v1, :cond_3

    if-eqz p1, :cond_3

    iget-object v1, p1, Le/d;->a:Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p1, Le/d;->a:Ljava/lang/String;

    const-string v2, "theme_preset_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    iget-object p0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {p0}, Lf/a;->g()Lg/a;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-object v1, p0, Lg/a;->a:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lg/a;->a:Ljava/lang/String;

    iget-object p1, p1, Le/d;->b:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method private static isExitGameItem(Le/d;)Z
    .locals 1

    if-eqz p0, :cond_0

    const-string v0, "ext_main_exit_game"

    iget-object p0, p0, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static isPreferenceItemForBubble(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "set_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "theme_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "gp_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ui_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "sp_set_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "spn_set_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_sp_at_player"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_sp_persist"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "classic_nav"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "tap_outside_close"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "centre_title"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "haptics_enabled"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "menu_sounds"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method static isPreferenceSubmenuForBubble(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "settings_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "theme_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "gamepad_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "d4t_settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "veh_spawn_settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "spooner_settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static isRootCategoryId(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "main_player"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_players"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_vehicle"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_teleport"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_weapon"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_weather"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_time"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "ext_main_world"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_spooner"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_misc"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "main_settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static isRowFeatureActive(Lc/v;Le/d;Z)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p2, :cond_6

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    iget p2, p1, Le/d;->f:I

    const/4 v1, 0x2

    if-ne p2, v1, :cond_1

    iget-boolean p0, p1, Le/d;->r:Z

    return p0

    :cond_1
    iget p2, p1, Le/d;->f:I

    const/4 v1, 0x1

    if-ne p2, v1, :cond_2

    invoke-static {p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isSubmenuActive(Le/d;)Z

    move-result p0

    return p0

    :cond_2
    iget p2, p1, Le/d;->f:I

    const/4 v1, 0x5

    if-ne p2, v1, :cond_3

    invoke-static {p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isActiveModeOption(Le/d;)Z

    move-result p0

    return p0

    :cond_3
    iget p2, p1, Le/d;->f:I

    const/4 v1, 0x3

    if-eq p2, v1, :cond_5

    iget p2, p1, Le/d;->f:I

    const/16 v1, 0x9

    if-ne p2, v1, :cond_4

    goto :goto_0

    :cond_4
    return v0

    :cond_5
    :goto_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isActiveThemePreset(Lc/v;Le/d;)Z

    move-result p0

    return p0

    :cond_6
    :goto_1
    return v0
.end method

.method private static isSearchMode(Lc/v;)Z
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isSubmenuActive(Le/d;)Z
    .locals 2

    if-eqz p0, :cond_0

    iget v0, p0, Le/d;->f:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Le/d;->e:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveSubmenus:Ljava/util/HashSet;

    iget-object p0, p0, Le/d;->e:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private static markSubmenuAndAncestors(Le/i;Ljava/lang/String;Ljava/util/HashSet;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Le/i;",
            "Ljava/lang/String;",
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    nop

    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "main"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const/16 v1, 0xa

    if-ge v0, v1, :cond_2

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object p1, p1, Le/l;->c:Ljava/lang/String;

    goto :goto_1

    :cond_1
    const/4 p1, 0x0

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-void
.end method

.method private static measureLineHeight(Landroid/text/TextPaint;F)F
    .locals 1

    if-nez p0, :cond_0

    return p1

    :cond_0
    invoke-virtual {p0}, Landroid/text/TextPaint;->getFontMetrics()Landroid/graphics/Paint$FontMetrics;

    move-result-object p0

    if-eqz p0, :cond_1

    iget v0, p0, Landroid/graphics/Paint$FontMetrics;->descent:F

    iget p0, p0, Landroid/graphics/Paint$FontMetrics;->ascent:F

    sub-float/2addr v0, p0

    const p0, 0x3f8f5c29    # 1.12f

    mul-float/2addr v0, p0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    const/high16 p0, 0x3f800000    # 1.0f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_2

    move p1, v0

    :cond_2
    return p1
.end method

.method private static medFont()Landroid/graphics/Typeface;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sMedTf:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sMedTf:Landroid/graphics/Typeface;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sMedTf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method private static normalizedSliderValue(Le/d;)F
    .locals 7

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    iget-wide v1, p0, Le/d;->m:D

    iget-wide v3, p0, Le/d;->l:D

    sub-double/2addr v1, v3

    const-wide v3, 0x3e112e0be826d695L    # 1.0E-9

    cmpg-double v3, v1, v3

    if-gtz v3, :cond_1

    return v0

    :cond_1
    iget-wide v3, p0, Le/d;->s:D

    iget-wide v5, p0, Le/d;->l:D

    sub-double/2addr v3, v5

    div-double/2addr v3, v1

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    invoke-static {v0, v1, v3, v4}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    const-wide/16 v2, 0x0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-float p0, v0

    return p0
.end method

.method public static onDetached(Lc/o;)V
    .locals 4

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {v0}, Landroid/view/VelocityTracker;->recycle()V

    sput-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    :cond_0
    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    const/4 v2, -0x1

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sOwner:Lc/o;

    if-ne v3, p0, :cond_1

    sput-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sOwner:Lc/o;

    sput-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheReg:Le/i;

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheCount:I

    new-array p0, v0, [Le/l;

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sAllSubmenus:[Le/l;

    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveSubmenus:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->clear()V

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sHasAnyActive:Z

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->invalidateLayout()V

    :cond_1
    return-void
.end method

.method public static onDraw(Lc/o;Landroid/graphics/Canvas;)V
    .locals 28

    move-object/from16 v0, p0

    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    iget-object v1, v0, Lc/o;->D:Lc/w;

    if-nez v1, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-virtual {v0}, Lc/o;->getWidth()I

    move-result v7

    invoke-virtual {v0}, Lc/o;->getHeight()I

    move-result v8

    if-lez v7, :cond_11

    if-gtz v8, :cond_1

    goto/16 :goto_b

    :cond_1
    iget-object v9, v0, Lc/o;->D:Lc/w;

    iget-object v10, v9, Lc/w;->a:Lg/a;

    invoke-static {v9, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v20

    const/16 v21, 0x1

    const/4 v11, 0x0

    if-eqz v10, :cond_2

    invoke-virtual {v10}, Lg/a;->i()Z

    move-result v1

    if-eqz v1, :cond_2

    move/from16 v19, v21

    goto :goto_0

    :cond_2
    move/from16 v19, v11

    :goto_0
    if-eqz v10, :cond_3

    iget v1, v10, Lg/a;->h:I

    if-eqz v1, :cond_3

    iget v1, v10, Lg/a;->h:I

    goto :goto_1

    :cond_3
    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v1, v1, v11

    iget v1, v1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_1
    invoke-static {v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->panelAlpha(Lg/a;)I

    move-result v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v1

    sget-object v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_BG:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v4, v7

    int-to-float v5, v8

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_BG:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v22, v4

    move/from16 v23, v5

    invoke-static {v0, v7}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureLayout(Lc/o;I)V

    sget v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-eqz v1, :cond_10

    iget-object v1, v0, Lc/o;->F:Ljava/util/List;

    if-eqz v1, :cond_10

    iget-object v1, v0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    move-object/from16 v1, p1

    move-object v4, v10

    goto/16 :goto_a

    :cond_4
    iget v1, v0, Lc/o;->L:I

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object v2

    invoke-static {v2, v11}, Lcom/d4trainer/plus/TrainerHybridMenuView;->refreshActiveSubmenusIfNeeded(Lc/v;Z)V

    invoke-static {v2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->currentSubmenuId(Lc/v;)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v17

    iget v4, v9, Lc/w;->l:I

    const/4 v5, 0x0

    if-gtz v4, :cond_5

    move v12, v5

    goto :goto_2

    :cond_5
    const/high16 v4, 0x41400000    # 12.0f

    mul-float v4, v4, v20

    iget v6, v9, Lc/w;->l:I

    int-to-float v6, v6

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move v12, v4

    :goto_2
    const/high16 v4, 0x3f800000    # 1.0f

    mul-float v6, v20, v4

    invoke-static {v4, v6}, Ljava/lang/Math;->max(FF)F

    move-result v13

    move v6, v5

    move v5, v11

    :goto_3
    sget v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    const/high16 v8, 0x40800000    # 4.0f

    if-ge v5, v7, :cond_d

    sget-object v7, Lcom/d4trainer/plus/TrainerHybridMenuView;->sT:[F

    aget v7, v7, v5

    int-to-float v9, v1

    sub-float/2addr v7, v9

    sget-object v14, Lcom/d4trainer/plus/TrainerHybridMenuView;->sB:[F

    aget v14, v14, v5

    sub-float/2addr v14, v9

    const/high16 v9, -0x3f800000    # -4.0f

    cmpg-float v9, v14, v9

    if-gez v9, :cond_6

    move/from16 v27, v1

    move-object v4, v10

    move/from16 v24, v11

    move-object/from16 v1, p1

    goto/16 :goto_7

    :cond_6
    add-float v9, v23, v8

    cmpl-float v9, v7, v9

    if-lez v9, :cond_7

    move/from16 v27, v1

    move-object v4, v10

    move/from16 v24, v11

    move-object/from16 v1, p1

    goto/16 :goto_8

    :cond_7
    iget-object v8, v0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v8, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Le/h;

    if-eqz v8, :cond_c

    iget-object v9, v8, Le/h;->a:Le/d;

    if-nez v9, :cond_8

    move/from16 v27, v1

    move-object v4, v10

    move/from16 v24, v11

    move-object/from16 v1, p1

    goto/16 :goto_7

    :cond_8
    iget v9, v0, Lc/o;->I:I

    if-ne v5, v9, :cond_9

    move v9, v11

    move v11, v14

    move/from16 v14, v21

    goto :goto_4

    :cond_9
    move v9, v11

    move v11, v14

    move v14, v9

    :goto_4
    iget v15, v0, Lc/o;->J:I

    if-ne v5, v15, :cond_a

    move/from16 v15, v21

    goto :goto_5

    :cond_a
    move v15, v9

    :goto_5
    iget-object v4, v0, Lc/o;->G:Ljava/util/HashSet;

    if-eqz v4, :cond_b

    iget-object v4, v8, Le/h;->a:Le/d;

    iget-object v4, v4, Le/d;->a:Ljava/lang/String;

    if-eqz v4, :cond_b

    iget-object v4, v0, Lc/o;->G:Ljava/util/HashSet;

    iget-object v6, v8, Le/h;->a:Le/d;

    iget-object v6, v6, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    move/from16 v16, v21

    goto :goto_6

    :cond_b
    move/from16 v16, v9

    :goto_6
    const/high16 v4, 0x3f800000    # 1.0f

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget v6, v6, v5

    sget-object v24, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    aget v24, v24, v5

    sget-object v25, Lcom/d4trainer/plus/TrainerHybridMenuView;->sL:[F

    aget v25, v25, v5

    sget-object v26, Lcom/d4trainer/plus/TrainerHybridMenuView;->sR:[F

    aget v26, v26, v5

    move v4, v9

    move v9, v7

    move/from16 v7, v24

    move/from16 v24, v4

    move/from16 v27, v1

    move-object v4, v8

    move-object/from16 v18, v10

    move/from16 v8, v25

    move/from16 v10, v26

    move-object v1, v0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v20}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawCard(Landroid/graphics/Canvas;Lc/o;Lc/v;Ljava/lang/String;Le/h;IIIFFFFFFZZZZLg/a;ZF)V

    move-object v1, v0

    move-object/from16 v4, v18

    goto :goto_7

    :cond_c
    move/from16 v27, v1

    move-object v4, v10

    move/from16 v24, v11

    move-object/from16 v1, p1

    :goto_7
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v0, p0

    move-object v10, v4

    move/from16 v11, v24

    move/from16 v1, v27

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    goto/16 :goto_3

    :cond_d
    move/from16 v27, v1

    move-object v4, v10

    move/from16 v24, v11

    move-object/from16 v1, p1

    :goto_8
    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    mul-float v2, v20, v8

    add-float v5, v23, v2

    cmpl-float v0, v0, v5

    if-lez v0, :cond_f

    const/high16 v0, 0x40c00000    # 6.0f

    mul-float v0, v0, v20

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float v2, v2, v20

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v3, v0

    sub-float v5, v23, v3

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    mul-float v3, v3, v20

    sget v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    div-float v5, v23, v5

    mul-float/2addr v5, v2

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    sub-float v5, v5, v23

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    move/from16 v7, v27

    int-to-float v7, v7

    div-float/2addr v7, v5

    invoke-static {v6, v7}, Ljava/lang/Math;->min(FF)F

    move-result v5

    const/4 v6, 0x0

    invoke-static {v6, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    sub-float/2addr v2, v3

    mul-float/2addr v5, v2

    add-float/2addr v0, v5

    const/high16 v2, 0x40200000    # 2.5f

    mul-float v5, v20, v2

    invoke-static {v2, v5}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/high16 v5, 0x40400000    # 3.0f

    mul-float v20, v20, v5

    sub-float v5, v22, v20

    sget-object v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    sub-float v7, v5, v2

    add-float/2addr v3, v0

    invoke-virtual {v6, v7, v0, v5, v3}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v4, :cond_e

    iget v0, v4, Lg/a;->n:I

    if-eqz v0, :cond_e

    iget v0, v4, Lg/a;->n:I

    goto :goto_9

    :cond_e
    sget-object v0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v0, v0, v24

    iget v0, v0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_9
    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    const/16 v4, 0x58

    invoke-static {v0, v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v0

    invoke-virtual {v3, v0}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->TMP:Landroid/graphics/RectF;

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->P_FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v0, v2, v2, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    :cond_f
    return-void

    :cond_10
    move-object/from16 v1, p1

    move-object v4, v10

    :goto_a
    move-object/from16 v0, p0

    move v2, v7

    move v3, v8

    move/from16 v5, v20

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/TrainerHybridMenuView;->drawEmptyState(Lc/o;Landroid/graphics/Canvas;IILg/a;F)V

    return-void

    :cond_11
    :goto_b
    return-void

    :cond_12
    :goto_c
    return-void
.end method

.method private static onPostCardAction(Lc/v;)V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveDirty:Z

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iget-object v0, v0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lc/v;->n:Lc/C;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->styleCategoryChips(Lc/C;)V

    :cond_0
    return-void
.end method

.method public static onRowsChanged(Lc/o;Ljava/util/List;II)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sOwner:Lc/o;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    const/4 p1, 0x0

    sput p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    const/4 p2, -0x1

    sput p2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->invalidateLayout()V

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result p2

    if-lez p2, :cond_0

    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result p1

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lc/o;->D:Lc/w;

    if-eqz p2, :cond_1

    iget-object p1, p0, Lc/o;->D:Lc/w;

    iget p1, p1, Lc/w;->d:I

    :cond_1
    :goto_0
    if-lez p1, :cond_2

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureLayout(Lc/o;I)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->clampScroll(Lc/o;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureSelectedVisible(Lc/o;)V

    :cond_2
    return-void
.end method

.method public static onThemeChanged(Lc/o;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sOwner:Lc/o;

    invoke-static {}, Lcom/d4trainer/plus/TrainerHybridMenuView;->invalidateLayout()V

    return-void
.end method

.method public static onTouchEvent(Lc/o;Landroid/view/MotionEvent;)Z
    .locals 13

    const/4 v0, 0x0

    if-eqz p0, :cond_17

    if-eqz p1, :cond_17

    iget-object v1, p0, Lc/o;->D:Lc/w;

    if-nez v1, :cond_0

    goto/16 :goto_8

    :cond_0
    iget-object v1, p0, Lc/o;->F:Ljava/util/List;

    const/4 v2, 0x1

    if-eqz v1, :cond_16

    iget-object v1, p0, Lc/o;->F:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_7

    :cond_1
    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result v1

    if-lez v1, :cond_2

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lc/o;->D:Lc/w;

    iget v1, v1, Lc/w;->d:I

    :goto_0
    invoke-static {p0, v1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->ensureLayout(Lc/o;I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    if-nez v1, :cond_3

    invoke-static {}, Landroid/view/VelocityTracker;->obtain()Landroid/view/VelocityTracker;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    :cond_3
    sget-object v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {v1, p1}, Landroid/view/VelocityTracker;->addMovement(Landroid/view/MotionEvent;)V

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    iget-object v3, p0, Lc/o;->D:Lc/w;

    invoke-static {v3, p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v7

    const/4 v3, 0x0

    const/4 v4, -0x1

    const/4 v5, 0x2

    packed-switch p1, :pswitch_data_0

    return v2

    :pswitch_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resetTouchState(Lc/o;)V

    invoke-virtual {p0}, Lc/o;->invalidate()V

    return v2

    :pswitch_1
    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownX:F

    sub-float p1, v6, p1

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownY:F

    sub-float v0, v1, v0

    const/high16 v8, 0x40c00000    # 6.0f

    mul-float/2addr v8, v7

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v8, v3}, Ljava/lang/Math;->max(FF)F

    move-result v3

    sget v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    if-nez v8, :cond_8

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v8, v8, v3

    if-lez v8, :cond_4

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v8

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v9

    cmpl-float v8, v8, v9

    if-ltz v8, :cond_4

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    sput v2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    iput v4, p0, Lc/o;->J:I

    goto :goto_3

    :cond_4
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v8, v8, v3

    if-lez v8, :cond_5

    sget v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    if-ltz v8, :cond_5

    sget v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sget v9, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-ge v8, v9, :cond_5

    sget-object v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    sget v9, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    aget v8, v8, v9

    const/4 v9, 0x3

    if-ne v8, v9, :cond_5

    iget-object p1, p0, Lc/o;->F:Ljava/util/List;

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Le/h;

    if-eqz p1, :cond_6

    iget-boolean p1, p1, Le/h;->b:Z

    if-eqz p1, :cond_6

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    sput v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    iput v4, p0, Lc/o;->J:I

    goto :goto_1

    :cond_5
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v3

    if-gtz p1, :cond_7

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, p1, v3

    if-lez p1, :cond_6

    goto :goto_2

    :cond_6
    :goto_1
    goto :goto_3

    :cond_7
    :goto_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    :cond_8
    :goto_3
    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    if-ne p1, v2, :cond_9

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastY:F

    sub-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastY:F

    int-to-float v1, p1

    sub-float/2addr v0, v1

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastY:F

    iget v0, p0, Lc/o;->L:I

    add-int/2addr v0, p1

    iput v0, p0, Lc/o;->L:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->clampScroll(Lc/o;)V

    invoke-virtual {p0}, Lc/o;->invalidate()V

    return v2

    :cond_9
    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    if-ne p1, v5, :cond_b

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    if-ltz p1, :cond_b

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-ge p1, v0, :cond_b

    iget-object p1, p0, Lc/o;->F:Ljava/util/List;

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Le/h;

    if-eqz v5, :cond_a

    iget-boolean p1, v5, Le/h;->b:Z

    if-eqz p1, :cond_a

    sget v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    const/4 v8, 0x0

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->applySliderFromTouch(Lc/o;ILe/h;FFZ)V

    invoke-virtual {p0}, Lc/o;->invalidate()V

    :cond_a
    return v2

    :cond_b
    return v2

    :pswitch_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    if-ne p1, v2, :cond_e

    sget-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    if-eqz p1, :cond_d

    iget-object p1, p0, Lc/o;->z:Landroid/widget/OverScroller;

    if-eqz p1, :cond_d

    sget-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    const/16 v1, 0x3e8

    invoke-virtual {p1, v1, v3}, Landroid/view/VelocityTracker;->computeCurrentVelocity(IF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {p1}, Landroid/view/VelocityTracker;->getYVelocity()F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    invoke-static {p0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    if-ltz v1, :cond_c

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->computeViewportHeight(Lc/o;)I

    move-result v1

    sget v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sContentH:F

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr v3, v1

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget-object v4, p0, Lc/o;->z:Landroid/widget/OverScroller;

    iget v6, p0, Lc/o;->L:I

    neg-int v8, p1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v4 .. v12}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    invoke-virtual {p0}, Lc/o;->postInvalidateOnAnimation()V

    :cond_c
    move-object v3, p0

    goto :goto_5

    :cond_d
    move-object v3, p0

    goto :goto_5

    :cond_e
    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    if-ne p1, v5, :cond_11

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    if-ltz p1, :cond_10

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-ge p1, v0, :cond_10

    iget-object p1, p0, Lc/o;->F:Ljava/util/List;

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    move-object v5, p1

    check-cast v5, Le/h;

    if-eqz v5, :cond_f

    iget-boolean p1, v5, Le/h;->b:Z

    if-eqz p1, :cond_f

    sget v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    const/4 v8, 0x1

    move-object v3, p0

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->applySliderFromTouch(Lc/o;ILe/h;FFZ)V

    goto :goto_4

    :cond_f
    move-object v3, p0

    :goto_4
    goto :goto_5

    :cond_10
    move-object v3, p0

    goto :goto_5

    :cond_11
    move-object v3, p0

    sget-boolean p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressFired:Z

    if-nez p0, :cond_12

    sget p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    if-ltz p0, :cond_12

    sget p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-ge p0, p1, :cond_12

    iget p0, v3, Lc/o;->L:I

    int-to-float p0, p0

    add-float/2addr v1, p0

    invoke-static {v6, v1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hitTestCard(FF)I

    move-result p0

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    if-ne p0, p1, :cond_12

    invoke-virtual {v3}, Lc/o;->performClick()Z

    sget p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownZone:I

    invoke-static {v3, p0, p1, v6, v7}, Lcom/d4trainer/plus/TrainerHybridMenuView;->handleCardTap(Lc/o;IIFF)V

    :cond_12
    :goto_5
    invoke-static {v3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->resetTouchState(Lc/o;)V

    invoke-virtual {v3}, Lc/o;->invalidate()V

    return v2

    :pswitch_3
    move-object v3, p0

    iget-object p0, v3, Lc/o;->z:Landroid/widget/OverScroller;

    if-eqz p0, :cond_13

    iget-object p0, v3, Lc/o;->z:Landroid/widget/OverScroller;

    invoke-virtual {p0, v2}, Landroid/widget/OverScroller;->forceFinished(Z)V

    :cond_13
    sput v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownX:F

    sput v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownY:F

    sput v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastY:F

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressFired:Z

    const-wide/16 p0, 0x0

    sput-wide p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcMs:J

    const-wide/high16 v8, 0x7ff8000000000000L    # Double.NaN

    sput-wide v8, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastSliderIpcVal:D

    sput-wide p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastClassAMs:J

    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sClassAPending:Le/d;

    sput v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastFooterIdx:I

    iget p0, v3, Lc/o;->L:I

    int-to-float p0, p0

    add-float/2addr p0, v1

    invoke-static {v6, p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hitTestCard(FF)I

    move-result v4

    sput v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    iput v4, v3, Lc/o;->J:I

    iget p0, v3, Lc/o;->L:I

    int-to-float p0, p0

    add-float/2addr v1, p0

    invoke-static {v3, v4, v6, v1, v7}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hitTestCardZone(Lc/o;IFFF)I

    move-result p0

    sput p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownZone:I

    sget p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownZone:I

    iput p0, v3, Lc/o;->K:I

    if-ltz v4, :cond_15

    sget p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-ge v4, p0, :cond_15

    iget-object p0, v3, Lc/o;->F:Ljava/util/List;

    invoke-interface {p0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Le/h;

    if-eqz p0, :cond_15

    iget-object p1, p0, Le/h;->a:Le/d;

    if-eqz p1, :cond_15

    iget-object p1, p0, Le/h;->a:Le/d;

    iget p1, p1, Le/d;->f:I

    const/16 v1, 0xb

    if-eq p1, v1, :cond_15

    invoke-virtual {v3, v4, v0}, Lc/o;->r(IZ)V

    sget p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownZone:I

    if-ne p1, v2, :cond_14

    iget-boolean p1, p0, Le/h;->b:Z

    if-eqz p1, :cond_14

    sput v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    const/4 v8, 0x0

    move-object v5, p0

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/TrainerHybridMenuView;->applySliderFromTouch(Lc/o;ILe/h;FFZ)V

    goto :goto_6

    :cond_14
    move-object v5, p0

    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget p0, p0, v4

    if-eqz p0, :cond_15

    iget-object p0, v5, Le/h;->a:Le/d;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->isExitGameItem(Le/d;)Z

    move-result p0

    if-nez p0, :cond_15

    iget-object p0, v5, Le/h;->a:Le/d;

    invoke-static {p0}, Lc/o;->m(Le/d;)Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-static {v3, v4}, Lcom/d4trainer/plus/TrainerHybridMenuView;->scheduleLongPressFavorite(Lc/o;I)V

    :cond_15
    :goto_6
    invoke-virtual {v3}, Lc/o;->invalidate()V

    return v2

    :cond_16
    :goto_7
    return v2

    :cond_17
    :goto_8
    return v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static refreshActiveSubmenusIfNeeded(Lc/v;Z)V
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    iget-object v1, p0, Lc/v;->e:Le/i;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->a:Ljava/util/LinkedHashMap;

    if-nez v1, :cond_0

    goto/16 :goto_7

    :cond_0
    nop

    :try_start_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    const-wide/16 v1, 0x0

    :goto_0
    iget-object p0, p0, Lc/v;->e:Le/i;

    iget-object v3, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->size()I

    move-result v3

    sget-object v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheReg:Le/i;

    const/4 v5, 0x1

    if-ne p0, v4, :cond_2

    sget v4, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheCount:I

    if-eq v3, v4, :cond_1

    goto :goto_1

    :cond_1
    move v4, v0

    goto :goto_2

    :cond_2
    :goto_1
    move v4, v5

    :goto_2
    if-nez p1, :cond_6

    sget-boolean p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveDirty:Z

    if-nez p1, :cond_6

    if-nez v4, :cond_6

    sget-wide v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastActiveScanMs:J

    sub-long v6, v1, v6

    const-wide/16 v8, 0x3e8

    cmp-long p1, v6, v8

    if-gez p1, :cond_3

    return-void

    :cond_3
    nop

    :try_start_1
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardManager;->peekInstance()Lcom/d4trainer/bodyguard/BodyguardManager;

    move-result-object p1

    if-eqz p1, :cond_5

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getAliveCount()I

    move-result v6

    if-gtz v6, :cond_4

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getPendingCount()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-lez p1, :cond_5

    :cond_4
    move p1, v5

    goto :goto_3

    :cond_5
    move p1, v0

    :goto_3
    goto :goto_4

    :catchall_1
    move-exception p1

    move p1, v0

    :goto_4
    sget-boolean v6, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastBgActive:Z

    if-ne p1, v6, :cond_6

    sput-wide v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastActiveScanMs:J

    return-void

    :cond_6
    if-eqz v4, :cond_7

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheReg:Le/i;

    sput v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSubmenuCacheCount:I

    iget-object p1, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    new-array v3, v3, [Le/l;

    invoke-interface {p1, v3}, Ljava/util/Collection;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Le/l;

    sput-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sAllSubmenus:[Le/l;

    :cond_7
    nop

    :try_start_2
    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardManager;->peekInstance()Lcom/d4trainer/bodyguard/BodyguardManager;

    move-result-object p1

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getAliveCount()I

    move-result v3

    if-gtz v3, :cond_8

    invoke-virtual {p1}, Lcom/d4trainer/bodyguard/BodyguardManager;->getPendingCount()I

    move-result p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-lez p1, :cond_9

    :cond_8
    goto :goto_5

    :cond_9
    move v5, v0

    :goto_5
    goto :goto_6

    :catchall_2
    move-exception p1

    move v5, v0

    :goto_6
    sput-boolean v5, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastBgActive:Z

    sget-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sAllSubmenus:[Le/l;

    sget-object v3, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveSubmenus:Ljava/util/HashSet;

    invoke-static {p0, p1, v5, v3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->collectActiveSubmenus(Le/i;[Le/l;ZLjava/util/HashSet;)Z

    move-result p0

    sput-boolean p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sHasAnyActive:Z

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveDirty:Z

    sput-wide v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLastActiveScanMs:J

    return-void

    :cond_a
    :goto_7
    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sActiveSubmenus:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->clear()V

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sHasAnyActive:Z

    return-void
.end method

.method private static regFont()Landroid/graphics/Typeface;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sRegTf:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sRegTf:Landroid/graphics/Typeface;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sRegTf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method private static resetTouchState(Lc/o;)V
    .locals 2

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTouchMode:I

    const/4 v1, -0x1

    sput v1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownIdx:I

    sput v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sDownZone:I

    sput-boolean v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressFired:Z

    if-eqz p0, :cond_0

    iput v1, p0, Lc/o;->J:I

    iput v0, p0, Lc/o;->K:I

    :cond_0
    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    if-eqz p0, :cond_1

    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    invoke-virtual {p0}, Landroid/view/VelocityTracker;->recycle()V

    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sVelocity:Landroid/view/VelocityTracker;

    :cond_1
    return-void
.end method

.method public static resolveCardIconColor(ZZIII)I
    .locals 0

    if-nez p0, :cond_0

    return p4

    :cond_0
    if-eqz p1, :cond_1

    return p2

    :cond_1
    const p0, 0x3e6147ae    # 0.22f

    invoke-static {p3, p4, p0}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method private static scheduleLongPressFavorite(Lc/o;I)V
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->cancelLongPress(Landroid/view/View;)V

    new-instance v0, Lcom/d4trainer/plus/TrainerHybridMenuView$1;

    invoke-direct {v0, p1, p0}, Lcom/d4trainer/plus/TrainerHybridMenuView$1;-><init>(ILc/o;)V

    sput-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressRunnable:Ljava/lang/Runnable;

    sget-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sLongPressRunnable:Ljava/lang/Runnable;

    const-wide/16 v0, 0x208

    invoke-virtual {p0, p1, v0, v1}, Lc/o;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private static shortSubtitleFor(Le/d;ZZZ)Ljava/lang/String;
    .locals 0

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    if-eqz p1, :cond_1

    iget-object p1, p0, Le/d;->a:Ljava/lang/String;

    if-eqz p1, :cond_1

    iget-object p0, p0, Le/d;->a:Ljava/lang/String;

    invoke-static {p0, p3}, Lcom/d4trainer/plus/TrainerUiStyle;->rootCategorySubtitleForId(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    if-eqz p2, :cond_2

    iget-object p0, p0, Le/d;->c:Ljava/lang/String;

    invoke-static {p0, p3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->formatOriginBreadcrumb(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    iget-object p1, p0, Le/d;->a:Ljava/lang/String;

    if-eqz p1, :cond_3

    iget-object p1, p0, Le/d;->a:Ljava/lang/String;

    const-string p2, "theme_preset_"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p0, "Tap to apply theme"

    const-string p1, "Ketuk untuk terapkan tema"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    iget-object p1, p0, Le/d;->h:Ljava/lang/String;

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    goto :goto_0

    :cond_4
    if-eqz p3, :cond_5

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_5
    const/16 p0, 0x2e

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    const/16 p2, 0x8

    if-le p0, p2, :cond_6

    const/16 p2, 0x2a

    if-ge p0, p2, :cond_6

    const/4 p2, 0x0

    invoke-virtual {p1, p2, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    return-object p1

    :cond_7
    :goto_0
    iget-object p0, p0, Le/d;->c:Ljava/lang/String;

    invoke-static {p0, p3}, Lcom/d4trainer/plus/TrainerHybridMenuView;->formatOriginBreadcrumb(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static subtitleForCard(Le/d;IZZZ)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_2

    const/16 v0, 0x9

    if-eq p1, v0, :cond_2

    const/16 v0, 0x8

    if-ne p1, v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p2, :cond_1

    if-nez p1, :cond_1

    const/4 p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-static {p0, p1, p3, p4}, Lcom/d4trainer/plus/TrainerHybridMenuView;->shortSubtitleFor(Le/d;ZZZ)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static syncTopBlockAfterResize(IFF)V
    .locals 3

    if-ltz p0, :cond_3

    sget v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sCount:I

    if-lt p0, v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget v0, v0, p0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    const/high16 v1, 0x41e00000    # 28.0f

    mul-float/2addr v1, p2

    const/high16 v2, 0x41f00000    # 30.0f

    mul-float/2addr p2, v2

    sub-float/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    aput p1, v0, p0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sKind:[I

    aget v0, v0, p0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sSpan:[I

    aget v0, v0, p0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    const/high16 v1, 0x41d00000    # 26.0f

    mul-float/2addr v1, p2

    const/high16 v2, 0x42180000    # 38.0f

    mul-float/2addr p2, v2

    sub-float/2addr p1, p2

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    aput p1, v0, p0

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/d4trainer/plus/TrainerHybridMenuView;->sTopBlockH:[F

    aput p1, p2, p0

    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static themeSwatchColorFor(Le/d;)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    iget-object v1, p0, Le/d;->a:Ljava/lang/String;

    if-eqz v1, :cond_4

    iget-object v1, p0, Le/d;->a:Ljava/lang/String;

    const-string v2, "theme_preset_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    iget-object p0, p0, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_3

    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    array-length v1, v1

    if-ge p0, v1, :cond_3

    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p0, v1, p0

    const-string v1, "Dark"

    iget-object v2, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const p0, -0xe7e4e0

    return p0

    :cond_1
    const-string v1, "Light"

    iget-object v2, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const p0, -0x70504

    return p0

    :cond_2
    iget p0, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    move-exception p0

    :cond_3
    nop

    return v0

    :cond_4
    :goto_0
    return v0
.end method

.method private static toggleFavourite(Lc/o;Le/d;)V
    .locals 8

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hostOf(Lc/o;)Lc/v;

    move-result-object v0

    if-eqz v0, :cond_8

    iget-object v1, v0, Lc/v;->c:Lf/a;

    if-eqz v1, :cond_8

    iget-object v1, v0, Lc/v;->c:Lf/a;

    iget-object v1, v1, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_8

    if-eqz p1, :cond_8

    iget-object v1, p1, Le/d;->a:Ljava/lang/String;

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {v0}, Lc/v;->o()V

    iget-object v1, v0, Lc/v;->c:Lf/a;

    const-string v2, ""

    const-string v3, "favourites_csv"

    invoke-virtual {v1, v3, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lf/a;->k(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    move v5, v4

    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_2

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    instance-of v7, v6, Ljava/lang/String;

    if-eqz v7, :cond_1

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    iget-object v1, p1, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v6, v4

    goto :goto_2

    :cond_3
    iget-object v1, p1, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v2, v4, v1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_1
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v5, 0x32

    const/4 v6, 0x1

    if-le v1, v5, :cond_4

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    sub-int/2addr v1, v6

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_4
    nop

    :goto_2
    iget-object v1, v0, Lc/v;->c:Lf/a;

    iget-object v1, v1, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-static {v2}, Lf/a;->j(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v3, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object v1, p0, Lc/o;->G:Ljava/util/HashSet;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lc/o;->G:Ljava/util/HashSet;

    invoke-virtual {v1}, Ljava/util/HashSet;->clear()V

    iget-object v1, p0, Lc/o;->G:Ljava/util/HashSet;

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    :cond_5
    invoke-virtual {p0}, Lc/o;->invalidate()V

    if-eqz v6, :cond_6

    const-string p0, "Pinned to Favourites"

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v1

    invoke-static {p1, v1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->displayTitle(Le/d;Z)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, ": "

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    const-string p0, "Removed from Favourites"

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_3
    const-string p0, "__favourites__"

    iget-object p1, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {v0, v4}, Lc/v;->q(Z)V

    :cond_7
    return-void

    :cond_8
    :goto_4
    return-void
.end method

.method public static wrapLinesByMeasure(Ljava/lang/String;FILcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;)[Ljava/lang/String;
    .locals 9

    if-eqz p0, :cond_f

    if-nez p3, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    return-object p0

    :cond_1
    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    const/4 p1, 0x1

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/16 p1, 0xa

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-gez p1, :cond_2

    invoke-interface {p3, p0}, Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;->measure(Ljava/lang/String;)F

    move-result p1

    cmpg-float p1, p1, v2

    if-gtz p1, :cond_2

    filled-new-array {p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance v5, Ljava/util/ArrayList;

    const/4 p1, 0x3

    invoke-direct {v5, p1}, Ljava/util/ArrayList;-><init>(I)V

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    move p2, p1

    :goto_0
    array-length v0, p0

    if-ge p2, v0, :cond_d

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v0, v3, :cond_d

    aget-object v0, p0, p2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    move-object v4, p3

    goto/16 :goto_4

    :cond_3
    invoke-interface {p3, v0}, Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;->measure(Ljava/lang/String;)F

    move-result v1

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_4

    invoke-virtual {v5, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v4, p3

    goto/16 :goto_4

    :cond_4
    const-string v1, "\\s+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    move v7, p1

    :goto_1
    array-length v1, v0

    if-ge v7, v1, :cond_b

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, v3, :cond_b

    aget-object v1, v0, v7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    move-object v4, p3

    goto :goto_2

    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-nez v4, :cond_7

    invoke-interface {p3, v1}, Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;->measure(Ljava/lang/String;)F

    move-result v4

    cmpg-float v4, v4, v2

    if-gtz v4, :cond_6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object v4, p3

    goto :goto_2

    :cond_6
    move-object v4, p3

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerHybridMenuView;->appendBrokenToken(Ljava/lang/String;FILcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V

    goto :goto_2

    :cond_7
    move-object v4, p3

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v8, " "

    invoke-virtual {p3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {v4, p3}, Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;->measure(Ljava/lang/String;)F

    move-result p3

    cmpg-float p3, p3, v2

    if-gtz p3, :cond_8

    const/16 p3, 0x20

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_8
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v5, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-lt p3, v3, :cond_9

    goto :goto_3

    :cond_9
    invoke-interface {v4, v1}, Lcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;->measure(Ljava/lang/String;)F

    move-result p3

    cmpg-float p3, p3, v2

    if-gtz p3, :cond_a

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_a
    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerHybridMenuView;->appendBrokenToken(Ljava/lang/String;FILcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;Ljava/util/ArrayList;Ljava/lang/StringBuilder;)V

    :goto_2
    add-int/lit8 v7, v7, 0x1

    move-object p3, v4

    goto :goto_1

    :cond_b
    move-object v4, p3

    :goto_3
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->length()I

    move-result p3

    if-lez p3, :cond_c

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result p3

    if-ge p3, v3, :cond_c

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v5, p3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    :goto_4
    add-int/lit8 p2, p2, 0x1

    move-object p3, v4

    goto/16 :goto_0

    :cond_d
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_e

    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    goto :goto_5

    :cond_e
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result p0

    new-array p0, p0, [Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    :goto_5
    return-object p0

    :cond_f
    :goto_6
    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    return-object p0
.end method

.method private static wrapText(Ljava/lang/String;Landroid/text/TextPaint;FI)[Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerHybridMenuView;->sPaintMeasurer:Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;

    iput-object p1, v0, Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;->paint:Landroid/text/TextPaint;

    sget-object p1, Lcom/d4trainer/plus/TrainerHybridMenuView;->sPaintMeasurer:Lcom/d4trainer/plus/TrainerHybridMenuView$PaintWidthMeasurer;

    invoke-static {p0, p2, p3, p1}, Lcom/d4trainer/plus/TrainerHybridMenuView;->wrapLinesByMeasure(Ljava/lang/String;FILcom/d4trainer/plus/TrainerHybridMenuView$WidthMeasurer;)[Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    sget-object p0, Lcom/d4trainer/plus/TrainerHybridMenuView;->EMPTY_LINES:[Ljava/lang/String;

    return-object p0
.end method
