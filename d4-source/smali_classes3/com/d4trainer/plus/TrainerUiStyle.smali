.class public final Lcom/d4trainer/plus/TrainerUiStyle;
.super Ljava/lang/Object;
.source "TrainerUiStyle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;,
        Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;
    }
.end annotation


# static fields
.field private static final FALLBACK_CHARS:[C

.field private static final FALLBACK_WIDTH:[F

.field private static final FILL:Landroid/graphics/Paint;

.field private static final FIT_CACHE_MASK:I = 0xf

.field private static final FTR_BG_PAINT:Landroid/graphics/Paint;

.field private static final HDR_BG_PAINT:Landroid/graphics/Paint;

.field private static final ICON_PATH:Landroid/graphics/Path;

.field private static final LINE:Landroid/graphics/Paint;

.field public static final MIGRATION_KEY:Ljava/lang/String; = "d4t_hybrid_grid_v9"

.field private static final ORB_BODY_PAINT:Landroid/graphics/Paint;

.field private static final ORB_RIM_PAINT:Landroid/graphics/Paint;

.field private static final ORB_TINT_PAINT:Landroid/graphics/Paint;

.field private static final OUTSIDE_CLOSE_RUNNABLE:Ljava/lang/Runnable;

.field public static final PREF_MENU_LENGTH_PCT:Ljava/lang/String; = "custom_menu_length_pct"

.field public static final PREF_MENU_WIDTH_PCT:Ljava/lang/String; = "custom_menu_width_pct"

.field private static final ROW_BG_PAINT:Landroid/graphics/Paint;

.field public static final SIZE_MAX_PCT:I = 0x64

.field public static final SIZE_MIN_PCT:I = 0x14

.field private static final STROKE:Landroid/graphics/Paint;

.field private static final TEXT:Landroid/graphics/Paint;

.field private static final TMP:Landroid/graphics/RectF;

.field private static final TMP2:Landroid/graphics/RectF;

.field private static final TMP_MENU_XY:[I

.field private static sAudioManager:Landroid/media/AudioManager;

.field private static volatile sAutoWidthPx:I

.field private static sBoldTf:Landroid/graphics/Typeface;

.field private static sCachedRingerMode:I

.field private static sClassicPadInner:Landroid/widget/LinearLayout;

.field private static sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

.field private static sClassicPadWm:Landroid/view/WindowManager;

.field private static sClassicPadWrap:Landroid/widget/FrameLayout;

.field private static sContrastCacheBg:I

.field private static sContrastCacheOk:Z

.field private static sContrastCacheSel:I

.field private static sContrastCacheValid:Z

.field private static volatile sCustomLengthPct:I

.field private static volatile sCustomWidthPct:I

.field private static final sFitLs:[F

.field private static final sFitMaxW:[F

.field private static final sFitOrig:[F

.field private static final sFitShift:[F

.field private static final sFitSize:[F

.field private static final sFitText:[Ljava/lang/String;

.field private static final sFitTf:[Landroid/graphics/Typeface;

.field private static final sFitWidth:[F

.field private static final sFooterNextRect:Landroid/graphics/RectF;

.field private static sFooterPressedBtn:I

.field private static final sFooterPrevRect:Landroid/graphics/RectF;

.field private static sFtrC1:I

.field private static sFtrC2:I

.field private static sFtrH:I

.field private static sFtrShader:Landroid/graphics/Shader;

.field private static sFtrW:I

.field private static sHdrC1:I

.field private static sHdrC2:I

.field private static sHdrH:I

.field private static sHdrShader:Landroid/graphics/Shader;

.field private static sHdrW:I

.field private static final sHeaderSearchRect:Landroid/graphics/RectF;

.field private static sInlineSearchOpen:Z

.field private static volatile sLastClassicPadTouchMs:J

.field private static sLastFtrDescIn:Ljava/lang/String;

.field private static sLastFtrDescOut:Ljava/lang/String;

.field private static sLastFtrLanguage:I

.field private static sLastHdrCaps:Z

.field private static sLastHdrLanguage:I

.field private static sLastHdrPeek:Z

.field private static sLastHdrSubIn:Ljava/lang/String;

.field private static sLastHdrSubOut:Ljava/lang/String;

.field private static sLastHdrTitleIn:Ljava/lang/String;

.field private static sLastHdrTitleOut:Ljava/lang/String;

.field private static sLastHeaderHideSearch:Z

.field private static sLastRingerCheckMs:J

.field private static sLastSafeB:I

.field private static sLastSafeL:I

.field private static sLastSafeR:I

.field private static sLastSafeT:I

.field private static sLastScreenH:I

.field private static sLastScreenW:I

.field private static sLastSubLanguage:I

.field private static sLastVerFmt:Ljava/lang/String;

.field private static sLastVerRaw:Ljava/lang/String;

.field private static sMediumTf:Landroid/graphics/Typeface;

.field private static sMenuOpenedMs:J

.field private static sMenuOpenedView:Landroid/view/View;

.field private static sModalMenuAnchorActive:Z

.field private static sModalSavedMenuX:I

.field private static sModalSavedMenuY:I

.field private static sOrbAcc:I

.field private static sOrbAlpha:I

.field private static sOrbBodyShader:Landroid/graphics/Shader;

.field private static sOrbFill:I

.field private static sOrbFourCol:I

.field private static sOrbH:I

.field private static sOrbOpen:Z

.field private static sOrbPress:Z

.field private static sOrbRawText:I

.field private static sOrbRimShader:Landroid/graphics/Shader;

.field private static sOrbTintShader:Landroid/graphics/Shader;

.field private static sOrbW:I

.field private static sOutsideTouchListener:Landroid/view/View$OnTouchListener;

.field private static sOutsideTouchView:Landroid/view/View;

.field private static sPageCur:I

.field private static sPageNextCb:Ljava/lang/Runnable;

.field private static sPagePrevCb:Ljava/lang/Runnable;

.field private static sPageTextCur:I

.field private static sPageTextStr:Ljava/lang/String;

.field private static sPageTextTotal:I

.field private static sPageTotal:I

.field private static sPaginatedFooter:Lc/l;

.field private static sPendingOutsideEvTs:J

.field private static sPendingOutsideHost:Lc/v;

.field private static sRegularTf:Landroid/graphics/Typeface;

.field private static sRowC1:I

.field private static sRowC2:I

.field private static sRowL:F

.field private static sRowR:F

.field private static sRowShader:Landroid/graphics/Shader;

.field private static volatile sSizeSafeWPx:I


# direct methods
.method static bridge synthetic -$$Nest$sfgetOUTSIDE_CLOSE_RUNNABLE()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->OUTSIDE_CLOSE_RUNNABLE:Ljava/lang/Runnable;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLastClassicPadTouchMs()J
    .locals 2

    sget-wide v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastClassicPadTouchMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetsMenuOpenedMs()J
    .locals 2

    sget-wide v0, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedMs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingOutsideEvTs()J
    .locals 2

    sget-wide v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideEvTs:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingOutsideHost()Lc/v;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsLastClassicPadTouchMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastClassicPadTouchMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingOutsideEvTs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideEvTs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingOutsideHost(Lc/v;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    return-void
.end method

.method static bridge synthetic -$$Nest$smisModalOpen(Lc/v;)Z
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isModalOpen(Lc/v;)Z

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 9

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->ROW_BG_PAINT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->LINE:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_BODY_PAINT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_TINT_PAINT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP2:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->ICON_PATH:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHeaderHideSearch:Z

    const/4 v2, 0x0

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sPaginatedFooter:Lc/l;

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    const/4 v3, -0x1

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextCur:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextTotal:I

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sPagePrevCb:Ljava/lang/Runnable;

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sPageNextCb:Ljava/lang/Runnable;

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrW:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrH:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrC1:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrC2:I

    const/high16 v4, -0x40800000    # -1.0f

    sput v4, Lcom/d4trainer/plus/TrainerUiStyle;->sRowL:F

    sput v4, Lcom/d4trainer/plus/TrainerUiStyle;->sRowR:F

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sRowC1:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sRowC2:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrW:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrH:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrC1:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrC2:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbW:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbH:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFill:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbAcc:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbAlpha:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbRawText:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFourCol:I

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbOpen:Z

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbPress:Z

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomWidthPct:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomLengthPct:I

    const/4 v4, 0x2

    sput v4, Lcom/d4trainer/plus/TrainerUiStyle;->sCachedRingerMode:I

    const-wide/16 v5, 0x0

    sput-wide v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastRingerCheckMs:J

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheSel:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheBg:I

    sput-boolean v1, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheOk:Z

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheValid:Z

    sput-wide v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastClassicPadTouchMs:J

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrLanguage:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSubLanguage:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrLanguage:I

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrPeek:Z

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrCaps:Z

    const/16 v7, 0x100

    new-array v7, v7, [C

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_CHARS:[C

    new-array v1, v1, [F

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_WIDTH:[F

    const/16 v1, 0x10

    new-array v7, v1, [Ljava/lang/String;

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitText:[Ljava/lang/String;

    new-array v7, v1, [Landroid/graphics/Typeface;

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitTf:[Landroid/graphics/Typeface;

    new-array v7, v1, [F

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitOrig:[F

    new-array v7, v1, [F

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitMaxW:[F

    new-array v7, v1, [F

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitLs:[F

    new-array v7, v1, [F

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitSize:[F

    new-array v7, v1, [F

    sput-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFitWidth:[F

    new-array v1, v1, [F

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sFitShift:[F

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    sget-object v7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    const/16 v7, 0xff

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ROW_BG_PAINT:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ROW_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ROW_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->LINE:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_BODY_PAINT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_TINT_PAINT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    new-array v1, v4, [I

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sModalSavedMenuX:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sModalSavedMenuY:I

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sModalMenuAnchorActive:Z

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedView:Landroid/view/View;

    sput-wide v5, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedMs:J

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchView:Landroid/view/View;

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchListener:Landroid/view/View$OnTouchListener;

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    sput-wide v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideEvTs:J

    new-instance v1, Lcom/d4trainer/plus/TrainerUiStyle$3;

    invoke-direct {v1}, Lcom/d4trainer/plus/TrainerUiStyle$3;-><init>()V

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->OUTSIDE_CLOSE_RUNNABLE:Ljava/lang/Runnable;

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sAutoWidthPx:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sSizeSafeWPx:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyMenuWindowPosition(Lc/v;)V
    .locals 8

    if-eqz p0, :cond_11

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-eqz v0, :cond_11

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, p0, Lc/v;->m:Lc/m;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->c:Lf/a;

    const-string v2, "centre_title"

    invoke-virtual {v0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v2, p0, Lc/v;->m:Lc/m;

    iget-boolean v2, v2, Lc/m;->w:Z

    if-eq v2, v0, :cond_1

    iget-object v2, p0, Lc/v;->m:Lc/m;

    iput-boolean v0, v2, Lc/m;->w:Z

    iget-object v0, p0, Lc/v;->m:Lc/m;

    invoke-virtual {v0}, Lc/m;->invalidate()V

    :cond_1
    invoke-virtual {p0}, Lc/v;->getClassicPad()Landroid/widget/LinearLayout;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v3, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-ne v2, v3, :cond_2

    iget-object v2, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isModalOpen(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->detachClassicNavPad(Lc/v;)V

    return-void

    :cond_3
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedView:Landroid/view/View;

    iget-object v2, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eq v0, v2, :cond_4

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedView:Landroid/view/View;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedMs:J

    :cond_4
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    const/4 v2, 0x1

    invoke-static {p0, v0, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->computeMenuTargetXY(Lc/v;[IZ)Z

    move-result v0

    if-nez v0, :cond_5

    return-void

    :cond_5
    iget-boolean v0, p0, Lc/v;->v:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->c:Lf/a;

    const-string v3, "tap_outside_close"

    invoke-virtual {v0, v3, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    move v0, v2

    goto :goto_0

    :cond_6
    move v0, v1

    :goto_0
    iget-boolean v3, p0, Lc/v;->w:Z

    if-eqz v3, :cond_7

    const/16 v3, 0x120

    goto :goto_1

    :cond_7
    const/16 v3, 0x128

    :goto_1
    if-eqz v0, :cond_8

    const/high16 v4, 0x40000

    goto :goto_2

    :cond_8
    move v4, v1

    :goto_2
    or-int/2addr v3, v4

    if-eqz v0, :cond_b

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchView:Landroid/view/View;

    iget-object v4, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-ne v0, v4, :cond_9

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchListener:Landroid/view/View$OnTouchListener;

    if-nez v0, :cond_a

    :cond_9
    nop

    new-instance v0, Lcom/d4trainer/plus/TrainerUiStyle$4;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/TrainerUiStyle$4;-><init>(Lc/v;)V

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchListener:Landroid/view/View$OnTouchListener;

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchView:Landroid/view/View;

    :cond_a
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    goto :goto_3

    :cond_b
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->OUTSIDE_CLOSE_RUNNABLE:Ljava/lang/Runnable;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    const/4 v4, 0x0

    if-ne v0, p0, :cond_c

    sput-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    :cond_c
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v4}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchView:Landroid/view/View;

    iget-object v5, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-ne v0, v5, :cond_d

    sput-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchView:Landroid/view/View;

    sput-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchListener:Landroid/view/View$OnTouchListener;

    :cond_d
    :goto_3
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    aget v0, v0, v1

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    aget v4, v4, v2

    iget-object v5, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->width:I

    const v6, 0x800033

    const/4 v7, -0x2

    if-ne v5, v7, :cond_e

    iget-object v5, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->height:I

    if-ne v5, v7, :cond_e

    iget-object v5, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->gravity:I

    if-ne v5, v6, :cond_e

    iget-object v5, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v5, v0, :cond_e

    iget-object v5, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne v5, v4, :cond_e

    iget-object v5, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v5, v5, Landroid/view/WindowManager$LayoutParams;->flags:I

    if-eq v5, v3, :cond_f

    :cond_e
    move v1, v2

    :cond_f
    if-eqz v1, :cond_10

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v7, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v6, v1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v4, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v3, v0, Landroid/view/WindowManager$LayoutParams;->flags:I

    :try_start_0
    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    iget-object v1, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, v2}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    :goto_4
    nop

    :cond_10
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->syncClassicNavPad(Lc/v;)V

    return-void

    :cond_11
    :goto_5
    return-void
.end method

.method public static applyObsidianDefaults(Lg/a;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerDesignTokens;->applyDefaultTheme(Lg/a;)V

    return-void
.end method

.method public static augmentThemePresets(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lg/a;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerDesignTokens;->populateOnlyNewPresets(Ljava/util/ArrayList;)V

    return-void
.end method

.method private static blendColor(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method private static boldFont()Landroid/graphics/Typeface;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sBoldTf:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "sans-serif"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sBoldTf:Landroid/graphics/Typeface;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sBoldTf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static buildRootTabChips(Lc/v;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            ")",
            "Ljava/util/ArrayList<",
            "Lc/B;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/ArrayList;

    const/4 v0, 0x4

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    new-instance v0, Lc/B;

    const-string v1, "main"

    const-string v2, "Menu"

    invoke-direct {v0, v1, v2}, Lc/B;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lc/B;

    const-string v1, "Favs"

    const-string v2, "Favorit"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "__favourites__"

    invoke-direct {v0, v2, v1}, Lc/B;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lc/B;

    const-string v1, "Active"

    const-string v2, "Aktif"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "__active__"

    invoke-direct {v0, v2, v1}, Lc/B;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v0, Lc/B;

    const-string v1, "History"

    const-string v2, "Riwayat"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "__recents__"

    invoke-direct {v0, v2, v1}, Lc/B;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object p0
.end method

.method private static chipLabelFor(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto :goto_0

    :sswitch_0
    const-string v0, "__favourites__"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_1
    const-string v0, "__active__"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "__recents__"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "main"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    const-string p0, "History"

    const-string p1, "Riwayat"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    const-string p0, "Active"

    const-string p1, "Aktif"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    const-string p0, "Favs"

    const-string p1, "Favorit"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    const-string p0, "Menu"

    return-object p0

    :cond_1
    :goto_2
    if-eqz p2, :cond_2

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_2
    return-object p1

    :sswitch_data_0
    .sparse-switch
        0x3305b9 -> :sswitch_3
        0x12166378 -> :sswitch_2
        0x49f20d46 -> :sswitch_1
        0x75122a2a -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static clearFooterPagination()V
    .locals 2

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPaginatedFooter:Lc/l;

    const/4 v1, 0x1

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPagePrevCb:Ljava/lang/Runnable;

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPageNextCb:Ljava/lang/Runnable;

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->setEmpty()V

    return-void
.end method

.method public static collapseInlineSearch(Lc/C;)V
    .locals 2

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/C;->b:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/C;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_1
    iget-object v0, p0, Lc/C;->d:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/C;->d:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->styleCategoryChips(Lc/C;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->hostFromBar(Lc/C;)Lc/v;

    move-result-object p0

    if-eqz p0, :cond_5

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->requestLayout()V

    :cond_3
    iget-object v0, p0, Lc/v;->m:Lc/m;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->m:Lc/m;

    invoke-virtual {v0}, Lc/m;->invalidate()V

    :cond_4
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    :cond_5
    return-void
.end method

.method private static colorLuma(I)I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerDesignTokens;->colorLuma(I)I

    move-result p0

    return p0
.end method

.method private static computeClassicPadAnchorX(Lc/v;IIII)I
    .locals 2

    add-int v0, p1, p2

    div-int/lit8 v0, v0, 0x2

    if-eqz p0, :cond_0

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/v;->t:Lc/w;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p0, p0, Lc/v;->t:Lc/w;

    iget p0, p0, Lc/w;->d:I

    div-int/lit8 p0, p0, 0x2

    add-int/2addr v1, p0

    if-le v1, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_1

    add-int/2addr p1, p4

    return p1

    :cond_1
    add-int/2addr p1, p4

    sub-int/2addr p2, p3

    sub-int/2addr p2, p4

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static computeConsistentBodyHeightFormula(IIIII)I
    .locals 0

    sub-int/2addr p0, p1

    sub-int/2addr p0, p2

    sub-int/2addr p0, p3

    invoke-static {p4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static computeConsistentBodyHeightPx(Landroid/content/Context;Lc/v;Lc/w;)I
    .locals 4

    if-eqz p0, :cond_3

    if-nez p2, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {p0, p2}, Lcom/d4trainer/plus/TrainerUiStyle;->computeConsistentTargetTotalHeightPx(Landroid/content/Context;Lc/w;)I

    move-result v0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    iget v1, p2, Lc/w;->b:F

    const/high16 v2, 0x3f000000    # 0.5f

    cmpl-float v1, v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    if-lez v1, :cond_1

    iget v1, p2, Lc/w;->b:F

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    mul-float/2addr p0, v1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    iget v1, p2, Lc/w;->i:I

    if-lez v1, :cond_2

    iget v1, p2, Lc/w;->i:I

    goto :goto_1

    :cond_2
    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    :goto_1
    invoke-static {p1, p2}, Lcom/d4trainer/plus/TrainerUiStyle;->expectedTopBarHeightPx(Lc/v;Lc/w;)I

    move-result p1

    iget v2, p2, Lc/w;->h:I

    const/high16 v3, 0x42dc0000    # 110.0f

    mul-float/2addr p0, v3

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget p2, p2, Lc/w;->e:I

    invoke-static {v0, p2, p1, v1, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeConsistentBodyHeightFormula(IIIII)I

    move-result p0

    return p0

    :cond_3
    :goto_2
    const/4 p0, 0x1

    return p0
.end method

.method public static computeConsistentTargetTotalHeightFormula(IZFIIIII)I
    .locals 0

    add-int/2addr p3, p4

    add-int/2addr p3, p5

    const/high16 p4, 0x42f00000    # 120.0f

    mul-float/2addr p4, p2

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    add-int/2addr p4, p3

    sub-int p5, p0, p6

    invoke-static {p4, p5}, Ljava/lang/Math;->max(II)I

    move-result p4

    const/high16 p5, 0x430c0000    # 140.0f

    mul-float/2addr p5, p2

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    add-int/2addr p3, p5

    invoke-static {p4, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/16 p5, 0x14

    if-lt p7, p5, :cond_0

    const/16 p6, 0x64

    if-gt p7, p6, :cond_0

    sub-int/2addr p7, p5

    int-to-float p0, p7

    const/high16 p1, 0x42a00000    # 80.0f

    div-float/2addr p0, p1

    int-to-float p1, p3

    sub-int/2addr p4, p3

    int-to-float p2, p4

    mul-float/2addr p0, p2

    add-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    const/high16 p1, 0x43fa0000    # 500.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p0, p0

    const p5, 0x3f5c28f6    # 0.86f

    mul-float/2addr p0, p5

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/high16 p1, 0x43a50000    # 330.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_0

    :cond_1
    const/high16 p1, 0x44020000    # 520.0f

    mul-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-float p0, p0

    const p5, 0x3f23d70a    # 0.64f

    mul-float/2addr p0, p5

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/high16 p1, 0x43d20000    # 420.0f

    mul-float/2addr p2, p1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    :goto_0
    invoke-static {p4, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static computeConsistentTargetTotalHeightPx(Landroid/content/Context;Lc/w;)I
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-le v1, v2, :cond_1

    const/4 v1, 0x1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v0

    :goto_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->resolveEffectiveScreenHeightPx(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    iget v4, p1, Lc/w;->b:F

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    if-lez v4, :cond_2

    iget v4, p1, Lc/w;->b:F

    goto :goto_1

    :cond_2
    move v4, v5

    :goto_1
    mul-float/2addr v1, v4

    invoke-static {v5, v1}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v1, p1, Lc/w;->i:I

    if-lez v1, :cond_3

    iget v1, p1, Lc/w;->i:I

    goto :goto_2

    :cond_3
    const/high16 v1, 0x42180000    # 38.0f

    mul-float/2addr v1, v4

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    :goto_2
    move v7, v1

    iget v1, p1, Lc/w;->f:I

    iget v5, p1, Lc/w;->g:I

    invoke-static {v1, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v5, p1, Lc/w;->j:I

    invoke-static {v0, v5}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int v6, v1, v0

    const/high16 v0, 0x41800000    # 16.0f

    invoke-static {p0, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->getCustomLengthPct(Landroid/content/Context;)I

    move-result v9

    iget v5, p1, Lc/w;->e:I

    invoke-static/range {v2 .. v9}, Lcom/d4trainer/plus/TrainerUiStyle;->computeConsistentTargetTotalHeightFormula(IZFIIIII)I

    move-result p0

    return p0

    :cond_4
    :goto_3
    return v0
.end method

.method public static computeCustomPanelHeightPx(Lc/v;)I
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    iget-object v1, p0, Lc/v;->t:Lc/w;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_2

    iget-object v1, p0, Lc/v;->t:Lc/w;

    iget v1, v1, Lc/w;->m:I

    iget-object p0, p0, Lc/v;->t:Lc/w;

    iget p0, p0, Lc/w;->h:I

    mul-int/2addr v1, p0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_2
    iget-object v0, p0, Lc/v;->t:Lc/w;

    invoke-static {v1, p0, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeConsistentBodyHeightPx(Landroid/content/Context;Lc/v;Lc/w;)I

    move-result p0

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method public static computeListViewportHeight(Lc/o;)I
    .locals 2

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/o;->D:Lc/w;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lc/o;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->hostFromList(Lc/o;)Lc/v;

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

.method private static computeMenuTargetXY(Lc/v;[IZ)Z
    .locals 19

    move-object/from16 v0, p0

    if-eqz v0, :cond_f

    iget-object v2, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v2, :cond_f

    iget-object v2, v0, Lc/v;->b:Landroid/view/WindowManager;

    if-eqz v2, :cond_f

    iget-object v2, v0, Lc/v;->t:Lc/w;

    if-nez v2, :cond_0

    const/16 v16, 0x0

    goto/16 :goto_b

    :cond_0
    iget-object v2, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v2}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, v0, Lc/v;->b:Landroid/view/WindowManager;

    move/from16 v5, p2

    invoke-static {v2, v4, v5}, Lcom/d4trainer/plus/TrainerUiStyle;->refreshSafeMetrics(Landroid/content/Context;Landroid/view/WindowManager;Z)V

    sget v4, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sget v7, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sub-int v8, v6, v4

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    sub-int v10, v7, v5

    invoke-static {v9, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iget-object v11, v0, Lc/v;->c:Lf/a;

    const/16 v12, 0xc

    if-eqz v11, :cond_1

    iget-object v11, v0, Lc/v;->c:Lf/a;

    invoke-virtual {v11}, Lf/a;->c()I

    move-result v11

    goto :goto_0

    :cond_1
    move v11, v12

    :goto_0
    iget-object v13, v0, Lc/v;->c:Lf/a;

    if-eqz v13, :cond_2

    iget-object v12, v0, Lc/v;->c:Lf/a;

    invoke-virtual {v12}, Lf/a;->d()I

    move-result v12

    :cond_2
    int-to-float v11, v11

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    int-to-float v12, v12

    invoke-static {v2, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {v2, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    iget-object v14, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v14}, Lcom/d4trainer/overlay/TrainerOverlayService;->g(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager$LayoutParams;

    move-result-object v14

    if-eqz v14, :cond_3

    iget v15, v14, Landroid/view/WindowManager$LayoutParams;->x:I

    goto :goto_1

    :cond_3
    move v15, v4

    :goto_1
    if-eqz v14, :cond_4

    const/16 v16, 0x0

    iget v1, v14, Landroid/view/WindowManager$LayoutParams;->y:I

    goto :goto_2

    :cond_4
    const/16 v16, 0x0

    move v1, v5

    :goto_2
    move/from16 p2, v9

    iget-object v9, v0, Lc/v;->t:Lc/w;

    iget v9, v9, Lc/w;->d:I

    move/from16 v17, v1

    iget-boolean v1, v0, Lc/v;->v:Z

    if-eqz v1, :cond_5

    iget-object v0, v0, Lc/v;->t:Lc/w;

    iget v0, v0, Lc/w;->e:I

    add-int/2addr v0, v3

    goto :goto_5

    :cond_5
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->isCustomPanelVisible(Lc/v;)Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v1

    goto :goto_3

    :cond_6
    iget-object v1, v0, Lc/v;->o:Lc/o;

    if-eqz v1, :cond_7

    iget-object v1, v0, Lc/v;->o:Lc/o;

    invoke-virtual {v1}, Lc/o;->j()I

    move-result v1

    goto :goto_3

    :cond_7
    iget-object v1, v0, Lc/v;->t:Lc/w;

    iget v1, v1, Lc/w;->m:I

    iget-object v3, v0, Lc/v;->t:Lc/w;

    iget v3, v3, Lc/w;->h:I

    mul-int/2addr v1, v3

    :goto_3
    iget-object v3, v0, Lc/v;->t:Lc/w;

    iget v3, v3, Lc/w;->i:I

    if-lez v3, :cond_8

    iget-object v3, v0, Lc/v;->t:Lc/w;

    iget v3, v3, Lc/w;->i:I

    goto :goto_4

    :cond_8
    const/high16 v3, 0x42180000    # 38.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    :goto_4
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->measureVisibleSearchTabHeight(Lc/v;)I

    move-result v18

    iget-object v0, v0, Lc/v;->t:Lc/w;

    iget v0, v0, Lc/w;->e:I

    add-int v0, v0, v18

    add-int/2addr v0, v1

    add-int/2addr v0, v3

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v2, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    add-int/2addr v0, v1

    :goto_5
    nop

    sub-int v1, v6, v9

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    nop

    sub-int/2addr v7, v0

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v0

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    const/high16 v7, 0x42800000    # 64.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    if-eqz v14, :cond_9

    add-int v7, v15, v3

    div-int/lit8 v8, v8, 0x2

    add-int/2addr v8, v4

    if-le v7, v8, :cond_9

    move/from16 v7, p2

    goto :goto_6

    :cond_9
    move/from16 v7, v16

    :goto_6
    if-nez v7, :cond_b

    add-int/2addr v2, v4

    if-gt v15, v2, :cond_a

    add-int/2addr v11, v4

    goto :goto_8

    :cond_a
    sub-int/2addr v11, v13

    add-int/2addr v11, v15

    goto :goto_8

    :cond_b
    mul-int/lit8 v7, v3, 0x2

    add-int/2addr v7, v15

    sub-int/2addr v6, v2

    if-lt v7, v6, :cond_c

    sub-int v2, v1, v11

    move v11, v2

    goto :goto_7

    :cond_c
    invoke-static {v15, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int/2addr v11, v13

    sub-int/2addr v2, v11

    move v11, v2

    :goto_7
    nop

    :goto_8
    invoke-static {v11, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz v14, :cond_d

    add-int v2, v17, v3

    mul-int/lit8 v10, v10, 0x37

    div-int/lit8 v10, v10, 0x64

    add-int/2addr v10, v5

    if-le v2, v10, :cond_d

    move/from16 v2, p2

    goto :goto_9

    :cond_d
    move/from16 v2, v16

    :goto_9
    if-eqz v2, :cond_e

    sub-int v2, v0, v12

    goto :goto_a

    :cond_e
    add-int v2, v5, v12

    :goto_a
    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v5, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v1, p1, v16

    aput v0, p1, p2

    return p2

    :cond_f
    const/16 v16, 0x0

    :goto_b
    return v16
.end method

.method private static deriveGradientEnd(IZ)I
    .locals 5

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    ushr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    ushr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p0, p0, 0xff

    const v3, 0x3f6147ae    # 0.88f

    const/4 v4, 0x0

    if-eqz p1, :cond_0

    int-to-float p1, v1

    mul-float/2addr p1, v3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float v1, v2

    const v2, 0x3f666666    # 0.9f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float p0, p0

    const v2, 0x3f70a3d7    # 0.94f

    mul-float/2addr p0, v2

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    goto :goto_0

    :cond_0
    int-to-float p1, v1

    const v1, 0x3f51eb85    # 0.82f

    mul-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v4, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float v1, v2

    const v2, 0x3f570a3d    # 0.84f

    mul-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    int-to-float p0, p0

    mul-float/2addr p0, v3

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    :goto_0
    shl-int/lit8 v0, v0, 0x18

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p1, v0

    shl-int/lit8 v0, v1, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static detachClassicNavPad(Lc/v;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    nop

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0}, Lc/v;->getClassicPad()Landroid/widget/LinearLayout;

    move-result-object p0

    if-eqz p0, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2
    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadInner:Landroid/widget/LinearLayout;

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    return-void
.end method

.method public static dismissModalDialog(Lc/v;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p0, Lc/v;->w:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_2

    :try_start_0
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_1

    iget-object v2, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    :cond_2
    iput-boolean v1, p0, Lc/v;->w:Z

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_3
    sget-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sModalMenuAnchorActive:Z

    if-eqz v0, :cond_4

    sput-boolean v1, Lcom/d4trainer/plus/TrainerUiStyle;->sModalMenuAnchorActive:Z

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    :cond_4
    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_5

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->applyMenuWindowPosition(Lc/v;)V

    :cond_5
    return-void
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

.method public static drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    if-eqz v0, :cond_b

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_b

    if-eqz v2, :cond_b

    const/high16 v5, 0x40800000    # 4.0f

    cmpg-float v6, p5, v5

    if-gtz v6, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v8

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v2}, Landroid/text/TextPaint;->getLetterSpacing()F

    move-result v7

    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v9

    invoke-static/range {p5 .. p5}, Ljava/lang/Float;->floatToRawIntBits(F)I

    move-result v10

    xor-int/2addr v9, v10

    and-int/lit8 v9, v9, 0xf

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sFitText:[Ljava/lang/String;

    aget-object v10, v10, v9

    const/high16 v11, 0x3f000000    # 0.5f

    if-ne v10, v1, :cond_3

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sFitTf:[Landroid/graphics/Typeface;

    aget-object v10, v10, v9

    if-ne v10, v6, :cond_3

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sFitOrig:[F

    aget v10, v10, v9

    cmpl-float v10, v10, v8

    if-nez v10, :cond_3

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sFitLs:[F

    aget v10, v10, v9

    cmpl-float v10, v10, v7

    if-nez v10, :cond_3

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sFitMaxW:[F

    aget v10, v10, v9

    sub-float v10, v10, p5

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v10

    cmpg-float v10, v10, v11

    if-gez v10, :cond_3

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitSize:[F

    aget v5, v5, v9

    cmpl-float v6, v5, v8

    if-ltz v6, :cond_1

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_1
    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitShift:[F

    aget v5, v5, v9

    add-float/2addr v4, v5

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitWidth:[F

    aget v5, v5, v9

    cmpg-float v5, v5, p5

    if-gtz v5, :cond_2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_0

    :cond_2
    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawEllipsizedText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    :goto_0
    invoke-virtual {v2, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    return-void

    :cond_3
    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v10

    cmpg-float v12, v10, p5

    if-gtz v12, :cond_4

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitText:[Ljava/lang/String;

    aput-object v1, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitTf:[Landroid/graphics/Typeface;

    aput-object v6, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitOrig:[F

    aput v8, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitMaxW:[F

    aput p5, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitLs:[F

    aput v7, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitSize:[F

    aput v8, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitWidth:[F

    aput v10, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitShift:[F

    const/4 v6, 0x0

    aput v6, v5, v9

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void

    :cond_4
    invoke-virtual {v2}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v13

    add-float/2addr v12, v13

    mul-float/2addr v12, v11

    const/high16 v13, 0x3fc00000    # 1.5f

    sub-float v13, p5, v13

    invoke-static {v5, v13}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const v13, 0x3f051eb8    # 0.52f

    mul-float/2addr v13, v8

    const/high16 v14, 0x41080000    # 8.5f

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v13

    nop

    nop

    nop

    nop

    div-float v10, v5, v10

    mul-float/2addr v10, v8

    const v14, 0x3f7c28f6    # 0.985f

    mul-float/2addr v10, v14

    invoke-static {v8, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    invoke-static {v13, v10}, Ljava/lang/Math;->max(FF)F

    move-result v10

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v14

    cmpg-float v15, v14, v5

    const/16 v16, 0x0

    if-gtz v15, :cond_5

    nop

    nop

    move/from16 v18, v11

    move v11, v8

    goto :goto_2

    :cond_5
    nop

    div-float v14, v5, v14

    mul-float/2addr v14, v10

    const v15, 0x3f70a3d7    # 0.94f

    mul-float/2addr v14, v15

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v17

    move/from16 v18, v14

    move v14, v10

    move/from16 v10, v18

    move/from16 v18, v11

    move/from16 v11, v16

    :goto_1
    cmpl-float v19, v17, v5

    if-lez v19, :cond_6

    cmpl-float v19, v10, v13

    if-lez v19, :cond_6

    move/from16 v19, v15

    const/4 v15, 0x3

    if-ge v11, v15, :cond_6

    nop

    div-float v14, v5, v17

    mul-float v14, v14, v19

    const v15, 0x3f666666    # 0.9f

    invoke-static {v15, v14}, Ljava/lang/Math;->min(FF)F

    move-result v14

    mul-float/2addr v14, v10

    invoke-static {v13, v14}, Ljava/lang/Math;->max(FF)F

    move-result v14

    invoke-virtual {v2, v14}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v17

    add-int/lit8 v11, v11, 0x1

    move v15, v14

    move v14, v10

    move v10, v15

    move/from16 v15, v19

    goto :goto_1

    :cond_6
    nop

    nop

    move v11, v14

    move/from16 v14, v17

    :goto_2
    cmpg-float v13, v14, v5

    if-gtz v13, :cond_9

    sub-float v13, v11, v10

    const v15, 0x3eb33333    # 0.35f

    cmpl-float v13, v13, v15

    if-lez v13, :cond_9

    move/from16 v13, v16

    move/from16 v16, v15

    move v15, v13

    move v13, v11

    move v11, v10

    :goto_3
    const/4 v4, 0x4

    if-ge v15, v4, :cond_8

    sub-float v4, v13, v10

    cmpl-float v4, v4, v16

    if-lez v4, :cond_8

    add-float v4, v10, v13

    mul-float v4, v4, v18

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v17

    cmpg-float v19, v17, v5

    if-gtz v19, :cond_7

    nop

    nop

    move v10, v4

    move v11, v10

    move/from16 v14, v17

    goto :goto_4

    :cond_7
    move v13, v4

    :goto_4
    add-int/lit8 v15, v15, 0x1

    move/from16 v4, p4

    goto :goto_3

    :cond_8
    move v10, v11

    :cond_9
    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-virtual {v2}, Landroid/text/TextPaint;->ascent()F

    move-result v4

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v5

    add-float/2addr v4, v5

    mul-float v4, v4, v18

    sub-float/2addr v12, v4

    add-float v4, p4, v12

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitText:[Ljava/lang/String;

    aput-object v1, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitTf:[Landroid/graphics/Typeface;

    aput-object v6, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitOrig:[F

    aput v8, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitMaxW:[F

    aput p5, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitLs:[F

    aput v7, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitSize:[F

    aput v10, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitWidth:[F

    aput v14, v5, v9

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFitShift:[F

    aput v12, v5, v9

    cmpg-float v5, v14, p5

    if-gtz v5, :cond_a

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_a
    move/from16 v5, p5

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawEllipsizedText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    :goto_5
    invoke-virtual {v2, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    return-void

    :cond_b
    :goto_6
    return-void
.end method

.method private static drawEllipsizedText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V
    .locals 17

    move-object/from16 v0, p6

    move-object/from16 v1, p7

    if-eqz v0, :cond_0

    array-length v2, v0

    const/4 v3, 0x2

    if-lt v2, v3, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_CHARS:[C

    :goto_0
    move-object v2, v0

    const/4 v0, 0x1

    if-eqz v1, :cond_1

    array-length v3, v1

    if-lt v3, v0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_WIDTH:[F

    :goto_1
    move-object v9, v1

    invoke-virtual/range {p1 .. p1}, Ljava/lang/String;->length()I

    move-result v13

    const/4 v5, 0x0

    const/4 v7, 0x1

    move-object/from16 v4, p1

    move-object/from16 v3, p2

    move/from16 v8, p5

    move v6, v13

    invoke-virtual/range {v3 .. v9}, Landroid/text/TextPaint;->breakText(Ljava/lang/CharSequence;IIZF[F)I

    move-result v1

    if-lt v1, v13, :cond_2

    const/4 v12, 0x0

    move-object/from16 v10, p0

    move-object/from16 v11, p1

    move-object/from16 v16, p2

    move/from16 v14, p3

    move/from16 v15, p4

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;IIFFLandroid/graphics/Paint;)V

    goto :goto_2

    :cond_2
    sub-int/2addr v1, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    array-length v3, v2

    sub-int/2addr v3, v0

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v3, 0x0

    move-object/from16 v11, p1

    invoke-virtual {v11, v3, v1, v2, v3}, Ljava/lang/String;->getChars(II[CI)V

    const/16 v3, 0x2026

    aput-char v3, v2, v1

    const/4 v3, 0x0

    add-int/lit8 v4, v1, 0x1

    move-object/from16 v1, p0

    move-object/from16 v7, p2

    move/from16 v5, p3

    move/from16 v6, p4

    invoke-virtual/range {v1 .. v7}, Landroid/graphics/Canvas;->drawText([CIIFFLandroid/graphics/Paint;)V

    :goto_2
    return-void
.end method

.method private static drawHeaderSquareButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFII)V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p4, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p2, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object p4, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p4, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p3, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p3, p5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p3, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2, p2, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static drawModernActionPill(Landroid/graphics/Canvas;Lc/o;ZZFFF)V
    .locals 7

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    iget-object p3, p1, Lc/o;->D:Lc/w;

    if-nez p3, :cond_0

    goto/16 :goto_0

    :cond_0
    iget-object p3, p1, Lc/o;->D:Lc/w;

    invoke-static {p3, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v6

    const/high16 p1, 0x41f00000    # 30.0f

    mul-float/2addr p1, v6

    const/high16 p6, 0x42600000    # 56.0f

    mul-float/2addr p6, v6

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sub-float p6, p4, p6

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p1, v1

    sub-float v1, p5, p1

    add-float/2addr p1, p5

    invoke-virtual {v0, p6, v1, p4, p1}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    iget-object p4, p3, Lc/w;->a:Lg/a;

    invoke-static {p4, p2}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillFill(Lg/a;Z)I

    move-result p4

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    const/high16 p4, 0x41000000    # 8.0f

    mul-float/2addr p4, v6

    sget-object p6, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p4, p4, p6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    const/high16 p6, 0x3f800000    # 1.0f

    mul-float v0, v6, p6

    invoke-static {p6, v0}, Ljava/lang/Math;->max(FF)F

    move-result p6

    invoke-virtual {p1, p6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    iget-object p6, p3, Lc/w;->a:Lg/a;

    invoke-static {p6, p2}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillStroke(Lg/a;Z)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p4, p4, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object p1, p3, Lc/w;->a:Lg/a;

    invoke-static {p1}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillText(Lg/a;)I

    move-result v5

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    const/high16 p2, 0x41400000    # 12.0f

    mul-float/2addr p2, v6

    add-float v2, p1, p2

    const/high16 p1, 0x41100000    # 9.0f

    mul-float v4, v6, p1

    const/16 v1, 0xf

    move-object v0, p0

    move v3, p5

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->boldFont()Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const p1, 0x41333333    # 11.2f

    mul-float/2addr p1, v6

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {p0, v5}, Landroid/graphics/Paint;->setColor(I)V

    const-string p0, "RUN"

    invoke-static {p0, p0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    const/high16 p2, 0x41940000    # 18.5f

    mul-float/2addr v6, p2

    add-float/2addr p1, v6

    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {p2}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result p2

    sub-float p5, v3, p2

    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v0, p0, p1, p5, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static drawModernChevron(Landroid/graphics/Canvas;Lc/o;FFFZ)V
    .locals 7

    if-eqz p0, :cond_4

    if-eqz p1, :cond_4

    iget-object p4, p1, Lc/o;->D:Lc/w;

    if-nez p4, :cond_0

    goto :goto_3

    :cond_0
    iget-object p4, p1, Lc/o;->D:Lc/w;

    invoke-static {p4, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v6

    const/4 p1, 0x0

    if-eqz p5, :cond_2

    iget-object p5, p4, Lc/w;->a:Lg/a;

    if-eqz p5, :cond_1

    iget-object p5, p4, Lc/w;->a:Lg/a;

    iget p5, p5, Lg/a;->n:I

    if-eqz p5, :cond_1

    iget-object p1, p4, Lc/w;->a:Lg/a;

    iget p1, p1, Lg/a;->n:I

    goto :goto_0

    :cond_1
    sget-object p4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p1, p4, p1

    iget p1, p1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    move v5, p1

    goto :goto_2

    :cond_2
    iget-object p5, p4, Lc/w;->a:Lg/a;

    if-eqz p5, :cond_3

    iget-object p5, p4, Lc/w;->a:Lg/a;

    iget p5, p5, Lg/a;->j:I

    if-eqz p5, :cond_3

    iget-object p1, p4, Lc/w;->a:Lg/a;

    iget p1, p1, Lg/a;->j:I

    goto :goto_1

    :cond_3
    sget-object p4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p1, p4, p1

    iget p1, p1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_1
    move v5, p1

    :goto_2
    const/high16 p1, 0x40800000    # 4.0f

    mul-float/2addr p1, v6

    sub-float v2, p2, p1

    const/high16 p1, 0x41300000    # 11.0f

    mul-float v4, v6, p1

    const/16 v1, 0x19

    move-object v0, p0

    move v3, p3

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    return-void

    :cond_4
    :goto_3
    return-void
.end method

.method public static drawModernFloatingOrb(Ld/a;Landroid/graphics/Canvas;)V
    .locals 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v0, :cond_20

    if-nez v1, :cond_0

    goto/16 :goto_1a

    :cond_0
    invoke-virtual {v0}, Ld/a;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Ld/a;->getHeight()I

    move-result v3

    if-lez v2, :cond_1f

    if-gtz v3, :cond_1

    goto/16 :goto_19

    :cond_1
    int-to-float v4, v2

    int-to-float v5, v3

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v7, v0, Ld/a;->j:I

    if-lez v7, :cond_2

    const v7, 0x3d343958    # 0.044f

    mul-float/2addr v7, v6

    iget v8, v0, Ld/a;->j:I

    int-to-float v8, v8

    const v9, 0x3f933333    # 1.15f

    mul-float/2addr v8, v9

    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const v8, 0x3fcccccd    # 1.6f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    goto :goto_0

    :cond_2
    const v7, 0x3d03126f    # 0.032f

    mul-float/2addr v7, v6

    const v8, 0x3fb33333    # 1.4f

    invoke-static {v8, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    :goto_0
    const v8, 0x3f266666    # 0.65f

    mul-float/2addr v8, v7

    const/high16 v9, 0x3fc00000    # 1.5f

    add-float/2addr v8, v9

    const/high16 v9, 0x40000000    # 2.0f

    invoke-static {v9, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    mul-float/2addr v8, v9

    sub-float/2addr v6, v8

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    sub-float v8, v4, v6

    const/high16 v9, 0x3f000000    # 0.5f

    mul-float v11, v8, v9

    sub-float v8, v5, v6

    mul-float v12, v8, v9

    add-float v8, v11, v6

    add-float v14, v12, v6

    mul-float/2addr v4, v9

    mul-float/2addr v5, v9

    iget v10, v0, Ld/a;->h:I

    const/4 v13, 0x2

    const/4 v15, 0x4

    if-ne v10, v13, :cond_3

    const v10, 0x3e947ae1    # 0.29f

    mul-float/2addr v10, v6

    goto :goto_1

    :cond_3
    iget v10, v0, Ld/a;->h:I

    if-ne v10, v15, :cond_4

    const v10, 0x3e23d70a    # 0.16f

    mul-float/2addr v10, v6

    goto :goto_1

    :cond_4
    mul-float v10, v6, v9

    :goto_1
    iget-boolean v13, v0, Ld/a;->m:Z

    move/from16 v22, v9

    iget-boolean v9, v0, Ld/a;->l:Z

    move/from16 v18, v4

    const/16 v4, 0xff

    if-eqz v13, :cond_5

    iget v15, v0, Ld/a;->k:I

    add-int/lit8 v15, v15, 0x10

    invoke-static {v4, v15}, Ljava/lang/Math;->min(II)I

    move-result v15

    goto :goto_2

    :cond_5
    const/16 v15, 0x73

    iget v4, v0, Ld/a;->k:I

    invoke-static {v15, v4}, Ljava/lang/Math;->max(II)I

    move-result v15

    :goto_2
    move v4, v15

    iget-object v15, v0, Ld/a;->a:Landroid/graphics/Paint;

    invoke-virtual {v15}, Landroid/graphics/Paint;->getColor()I

    move-result v15

    move/from16 v23, v5

    iget-object v5, v0, Ld/a;->b:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getColor()I

    move-result v5

    move/from16 v17, v5

    iget-object v5, v0, Ld/a;->c:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->getColor()I

    move-result v5

    move/from16 v24, v6

    const/16 v19, 0x0

    const/high16 v6, -0x1000000

    if-eqz v17, :cond_6

    or-int v17, v17, v6

    move/from16 v25, v6

    move/from16 v6, v17

    goto :goto_3

    :cond_6
    if-eqz v5, :cond_7

    or-int v17, v5, v6

    move/from16 v25, v6

    move/from16 v6, v17

    goto :goto_3

    :cond_7
    sget-object v17, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    move/from16 v25, v6

    aget-object v6, v17, v19

    iget v6, v6, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_3
    if-eqz v15, :cond_8

    or-int v15, v15, v25

    goto :goto_4

    :cond_8
    sget-object v15, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v15, v15, v19

    iget v15, v15, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_4
    move/from16 v26, v8

    invoke-static {v15}, Lcom/d4trainer/plus/TrainerUiStyle;->colorLuma(I)I

    move-result v8

    move/from16 v17, v10

    const/16 v10, 0x9b

    if-le v8, v10, :cond_9

    const/4 v8, 0x1

    goto :goto_5

    :cond_9
    move/from16 v8, v19

    :goto_5
    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbBodyShader:Landroid/graphics/Shader;

    const v27, 0x3e6147ae    # 0.22f

    move/from16 v28, v8

    if-eqz v10, :cond_b

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbTintShader:Landroid/graphics/Shader;

    if-eqz v10, :cond_b

    sget-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbRimShader:Landroid/graphics/Shader;

    if-eqz v10, :cond_b

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbW:I

    if-ne v10, v2, :cond_b

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbH:I

    if-ne v10, v3, :cond_b

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFill:I

    if-ne v10, v15, :cond_b

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbAcc:I

    if-ne v10, v6, :cond_b

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbRawText:I

    if-ne v10, v5, :cond_b

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbAlpha:I

    if-ne v10, v4, :cond_b

    sget-boolean v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbOpen:Z

    if-ne v10, v9, :cond_b

    sget-boolean v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbPress:Z

    if-eq v10, v13, :cond_a

    goto :goto_6

    :cond_a
    move/from16 v20, v6

    move/from16 v3, v17

    move/from16 v13, v26

    goto/16 :goto_13

    :cond_b
    :goto_6
    if-eqz v28, :cond_c

    const/4 v10, -0x1

    goto :goto_7

    :cond_c
    const v10, -0xe0d2be

    :goto_7
    const v8, 0x3eae147b    # 0.34f

    invoke-static {v15, v10, v8}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v10

    nop

    if-eqz v13, :cond_d

    const v8, 0x3e0f5c29    # 0.14f

    goto :goto_8

    :cond_d
    const v20, 0x3d75c28f    # 0.06f

    move/from16 v8, v20

    :goto_8
    const v21, 0x3e0f5c29    # 0.14f

    move/from16 v31, v2

    const/4 v2, -0x1

    invoke-static {v10, v2, v8}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v8

    invoke-static {v8, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v8

    invoke-static {v15, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v10

    nop

    const v30, -0x6b5c48

    if-eqz v28, :cond_e

    move/from16 v2, v30

    goto :goto_9

    :cond_e
    move/from16 v2, v25

    :goto_9
    const v32, 0x3e851eb8    # 0.26f

    move/from16 v33, v3

    if-eqz v28, :cond_f

    move/from16 v3, v27

    goto :goto_a

    :cond_f
    move/from16 v3, v32

    :goto_a
    invoke-static {v15, v2, v3}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v2

    add-int/lit8 v3, v4, 0x8

    move/from16 v34, v5

    const/16 v5, 0xff

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v2

    new-instance v3, Landroid/graphics/LinearGradient;

    filled-new-array {v8, v10, v2}, [I

    move-result-object v2

    const/4 v5, 0x3

    new-array v5, v5, [F

    fill-array-data v5, :array_0

    move/from16 v10, v17

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v8, v13

    move v13, v11

    move/from16 v16, v15

    move-object v15, v2

    move/from16 v2, v16

    move/from16 v16, v10

    move-object v10, v3

    move/from16 v3, v16

    move-object/from16 v16, v5

    const/4 v5, 0x4

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    sput-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbBodyShader:Landroid/graphics/Shader;

    if-eqz v9, :cond_10

    const/16 v10, 0x3a

    goto :goto_b

    :cond_10
    if-eqz v8, :cond_11

    const/16 v10, 0x32

    goto :goto_b

    :cond_11
    const/16 v10, 0x22

    :goto_b
    new-instance v15, Landroid/graphics/RadialGradient;

    mul-float v13, v24, v21

    add-float v17, v12, v13

    const v13, 0x3f3d70a4    # 0.74f

    mul-float v13, v13, v24

    const/high16 v5, 0x40800000    # 4.0f

    invoke-static {v5, v13}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-static {v6, v10}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v10

    move/from16 v13, v19

    invoke-static {v6, v13}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v20

    sget-object v21, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v19, v10

    move/from16 v16, v18

    move/from16 v18, v5

    invoke-direct/range {v15 .. v21}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v18, v16

    sput-object v15, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbTintShader:Landroid/graphics/Shader;

    if-eqz v28, :cond_12

    const v5, -0x9b8b75

    goto :goto_c

    :cond_12
    const/4 v5, -0x1

    :goto_c
    const v10, 0x3e4ccccd    # 0.2f

    if-eqz v28, :cond_13

    move/from16 v13, v32

    goto :goto_d

    :cond_13
    move v13, v10

    :goto_d
    invoke-static {v2, v5, v13}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v5

    move/from16 v13, v25

    invoke-static {v6, v13, v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v10

    new-instance v13, Landroid/graphics/LinearGradient;

    if-eqz v28, :cond_14

    move/from16 v15, v30

    goto :goto_e

    :cond_14
    const/4 v15, -0x1

    :goto_e
    if-eqz v28, :cond_15

    const/16 v16, 0x88

    goto :goto_f

    :cond_15
    const/16 v16, 0x52

    :goto_f
    move/from16 v19, v8

    move/from16 v8, v16

    invoke-static {v15, v8}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v8

    if-eqz v9, :cond_16

    const/16 v15, 0xee

    goto :goto_10

    :cond_16
    const/16 v16, 0xac

    move/from16 v15, v16

    :goto_10
    invoke-static {v6, v15}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v15

    move/from16 v20, v6

    const/16 v6, 0xee

    invoke-static {v5, v6}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v5

    if-eqz v9, :cond_17

    const/16 v6, 0xdd

    goto :goto_11

    :cond_17
    const/16 v6, 0xb8

    :goto_11
    invoke-static {v10, v6}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v6

    filled-new-array {v8, v15, v5, v6}, [I

    move-result-object v15

    const/4 v5, 0x4

    new-array v5, v5, [F

    fill-array-data v5, :array_1

    sget-object v17, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v16, v5

    move-object v10, v13

    move/from16 v13, v26

    invoke-direct/range {v10 .. v17}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    sput-object v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbRimShader:Landroid/graphics/Shader;

    sput v31, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbW:I

    sput v33, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbH:I

    sput v2, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFill:I

    sput v20, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbAcc:I

    sput v34, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbRawText:I

    sput v4, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbAlpha:I

    sput-boolean v9, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbOpen:Z

    sput-boolean v19, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbPress:Z

    if-eqz v34, :cond_18

    const/high16 v25, -0x1000000

    or-int v5, v34, v25

    invoke-static {v5, v2}, La/i;->o(II)D

    move-result-wide v15

    const-wide/high16 v30, 0x4008000000000000L    # 3.0

    cmpl-double v2, v15, v30

    if-ltz v2, :cond_18

    goto :goto_12

    :cond_18
    move/from16 v5, v20

    :goto_12
    sput v5, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFourCol:I

    :goto_13
    const v2, 0x3ce56042    # 0.028f

    mul-float v6, v24, v2

    const v2, 0x3f99999a    # 1.2f

    invoke-static {v2, v6}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    add-float v6, v12, v2

    add-float/2addr v2, v14

    invoke-virtual {v5, v11, v6, v13, v2}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    int-to-float v4, v4

    const v29, 0x3eae147b    # 0.34f

    mul-float v4, v4, v29

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    const/high16 v5, -0x1000000

    invoke-static {v5, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v2, v0, Ld/a;->d:Landroid/graphics/RectF;

    invoke-virtual {v2, v11, v12, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_BODY_PAINT:Landroid/graphics/Paint;

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbBodyShader:Landroid/graphics/Shader;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_BODY_PAINT:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Ld/a;->d:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_BODY_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_TINT_PAINT:Landroid/graphics/Paint;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbTintShader:Landroid/graphics/Shader;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_TINT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    iget-object v2, v0, Ld/a;->d:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_TINT_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbRimShader:Landroid/graphics/Shader;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    mul-float v7, v7, v22

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    add-float v6, v11, v7

    add-float v8, v12, v7

    sub-float v10, v13, v7

    sub-float v7, v14, v7

    invoke-virtual {v2, v6, v8, v10, v7}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->ORB_RIM_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v3, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v2, 0x3d8b4396    # 0.068f

    mul-float v6, v24, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    add-float/2addr v11, v6

    add-float v7, v12, v6

    sub-float v8, v13, v6

    sub-float/2addr v14, v6

    invoke-virtual {v2, v11, v7, v8, v14}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    const v6, 0x3c83126f    # 0.016f

    mul-float v6, v6, v24

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v7, v6}, Ljava/lang/Math;->max(FF)F

    move-result v7

    invoke-virtual {v2, v7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    if-eqz v28, :cond_19

    goto :goto_14

    :cond_19
    const/4 v5, -0x1

    :goto_14
    if-eqz v28, :cond_1a

    const/16 v7, 0x16

    goto :goto_15

    :cond_1a
    const/16 v7, 0x18

    :goto_15
    invoke-static {v5, v7}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    const v5, 0x3f51eb85    # 0.82f

    mul-float v10, v3, v5

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v10, v10, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    iget-object v0, v0, Ld/a;->c:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    const v2, 0x3ebd70a4    # 0.37f

    mul-float v2, v2, v24

    invoke-static {v0, v2}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->boldFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const-string v2, "D"

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v0

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const-string v5, "4"

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    nop

    add-float/2addr v3, v0

    add-float/2addr v3, v6

    mul-float v3, v3, v22

    sub-float v3, v18, v3

    const v7, 0x3cf5c28f    # 0.03f

    mul-float v7, v7, v24

    sub-float v7, v23, v7

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {v8}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v8

    sub-float/2addr v7, v8

    if-eqz v28, :cond_1b

    const v8, -0xf0e8d6

    goto :goto_16

    :cond_1b
    const v8, -0xb0704

    :goto_16
    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFourCol:I

    if-eqz v10, :cond_1c

    sget v10, Lcom/d4trainer/plus/TrainerUiStyle;->sOrbFourCol:I

    goto :goto_17

    :cond_1c
    move/from16 v10, v20

    :goto_17
    sget-object v11, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v11, v8}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3, v7, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v3, v0

    add-float/2addr v3, v6

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v7, v0}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-eqz v9, :cond_1d

    move/from16 v27, v29

    :cond_1d
    mul-float v6, v24, v27

    const v0, 0x3d656042    # 0.056f

    mul-float v0, v0, v24

    const v2, 0x400ccccd    # 2.2f

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    const v2, 0x3f4ccccd    # 0.8f

    mul-float v2, v2, v24

    add-float/2addr v12, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    mul-float v6, v6, v22

    sub-float v3, v18, v6

    add-float v5, v18, v6

    add-float v6, v12, v0

    invoke-virtual {v2, v3, v12, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    if-eqz v9, :cond_1e

    goto :goto_18

    :cond_1e
    const/16 v4, 0xc8

    :goto_18
    invoke-static {v10, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    mul-float v0, v0, v22

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v0, v0, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    return-void

    :cond_1f
    :goto_19
    return-void

    :cond_20
    :goto_1a
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3eb33333    # 0.35f
        0x3f3d70a4    # 0.74f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public static drawModernFooter(Lc/l;Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v0, :cond_1e

    if-eqz v1, :cond_1e

    iget-object v2, v0, Lc/l;->f:Lc/w;

    if-nez v2, :cond_0

    goto/16 :goto_13

    :cond_0
    invoke-virtual {v0}, Lc/l;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lc/l;->getHeight()I

    move-result v3

    if-lez v2, :cond_1d

    if-gtz v3, :cond_1

    goto/16 :goto_12

    :cond_1
    iget-object v4, v0, Lc/l;->f:Lc/w;

    iget-object v7, v4, Lc/w;->a:Lg/a;

    const/4 v9, 0x0

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Lg/a;->i()Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x1

    goto :goto_0

    :cond_2
    move v5, v9

    :goto_0
    invoke-static {v4, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v10

    int-to-float v6, v2

    int-to-float v15, v3

    iget v4, v4, Lc/w;->l:I

    int-to-float v4, v4

    const/4 v11, 0x0

    invoke-static {v11, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    if-eqz v7, :cond_3

    iget v12, v7, Lg/a;->n:I

    if-eqz v12, :cond_3

    iget v12, v7, Lg/a;->n:I

    goto :goto_1

    :cond_3
    sget-object v12, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v12, v12, v9

    iget v12, v12, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_1
    move/from16 v19, v12

    if-eqz v7, :cond_4

    iget v12, v7, Lg/a;->v:I

    if-eqz v12, :cond_4

    iget v12, v7, Lg/a;->v:I

    goto :goto_2

    :cond_4
    sget-object v12, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v12, v12, v9

    iget v12, v12, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_2
    if-eqz v7, :cond_5

    iget v13, v7, Lg/a;->t:I

    if-eqz v13, :cond_5

    iget v13, v7, Lg/a;->t:I

    goto :goto_3

    :cond_5
    sget-object v13, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v13, v13, v9

    iget v13, v13, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_3
    invoke-static {v7}, Lcom/d4trainer/plus/TrainerUiStyle;->panelAlphaFromTheme(Lg/a;)I

    move-result v14

    add-int/lit8 v14, v14, 0x4

    const/16 v8, 0xff

    invoke-static {v8, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    if-eqz v7, :cond_6

    iget v11, v7, Lg/a;->r:I

    if-eqz v11, :cond_6

    iget v11, v7, Lg/a;->r:I

    goto :goto_4

    :cond_6
    sget-object v11, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v11, v11, v9

    iget v11, v11, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_4
    invoke-static {v11, v14}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v11

    if-eqz v7, :cond_7

    iget v9, v7, Lg/a;->s:I

    if-eqz v9, :cond_7

    iget v9, v7, Lg/a;->s:I

    goto :goto_5

    :cond_7
    move v9, v11

    :goto_5
    invoke-static {v9, v14}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v9

    if-eqz v7, :cond_b

    iget-boolean v14, v7, Lg/a;->z:Z

    if-eqz v14, :cond_b

    invoke-static {v11, v9}, Lcom/d4trainer/plus/TrainerUiStyle;->hasDistinctRgb(II)Z

    move-result v14

    if-nez v14, :cond_8

    invoke-static {v11, v5}, Lcom/d4trainer/plus/TrainerUiStyle;->deriveGradientEnd(IZ)I

    move-result v9

    :cond_8
    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrShader:Landroid/graphics/Shader;

    if-eqz v5, :cond_a

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrW:I

    if-ne v5, v2, :cond_a

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrH:I

    if-ne v5, v3, :cond_a

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrC1:I

    if-ne v5, v11, :cond_a

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrC2:I

    if-eq v5, v9, :cond_9

    goto :goto_6

    :cond_9
    move v5, v12

    move v9, v13

    const/4 v2, 0x0

    goto :goto_7

    :cond_a
    :goto_6
    move/from16 v16, v11

    const/4 v5, 0x0

    new-instance v11, Landroid/graphics/LinearGradient;

    const/4 v14, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v17, v12

    const/4 v12, 0x0

    move/from16 v20, v13

    const/4 v13, 0x0

    move/from16 v21, v20

    move/from16 v20, v2

    move v2, v5

    move/from16 v5, v17

    move/from16 v17, v9

    move/from16 v9, v21

    invoke-direct/range {v11 .. v18}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v12, v11

    move/from16 v11, v16

    sput-object v12, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrShader:Landroid/graphics/Shader;

    sput v20, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrW:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrH:I

    sput v11, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrC1:I

    sput v17, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrC2:I

    :goto_7
    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    const/4 v11, -0x1

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setAlpha(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->sFtrShader:Landroid/graphics/Shader;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_8

    :cond_b
    move v5, v12

    move v9, v13

    const/4 v2, 0x0

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v3, v11}, Landroid/graphics/Paint;->setColor(I)V

    :goto_8
    cmpl-float v3, v4, v2

    if-lez v3, :cond_c

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    neg-float v8, v4

    invoke-virtual {v3, v2, v8, v6, v15}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v4, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move v8, v2

    move v12, v5

    move v4, v6

    goto :goto_9

    :cond_c
    const/4 v3, 0x0

    move v4, v6

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FTR_BG_PAINT:Landroid/graphics/Paint;

    move/from16 v16, v2

    const/4 v2, 0x0

    move v12, v5

    move v5, v15

    move/from16 v8, v16

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :goto_9
    const/high16 v1, 0x3f800000    # 1.0f

    mul-float v2, v10, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v5

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->LINE:Landroid/graphics/Paint;

    const/4 v11, 0x0

    invoke-static {v7, v11}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->LINE:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v13, v5

    const/high16 v1, 0x41400000    # 12.0f

    mul-float v14, v10, v1

    add-float v1, v15, v13

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v1, v1, v16

    iget-object v2, v0, Lc/l;->g:Ljava/lang/String;

    if-eqz v2, :cond_d

    iget-object v2, v0, Lc/l;->g:Ljava/lang/String;

    goto :goto_a

    :cond_d
    const-string v2, ""

    :goto_a
    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sPaginatedFooter:Lc/l;

    if-ne v0, v3, :cond_e

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    const/4 v5, 0x1

    if-le v3, v5, :cond_e

    const/4 v11, 0x1

    :cond_e
    sub-float v6, v4, v14

    const/high16 v3, 0x41200000    # 10.0f

    const v17, 0x41333333    # 11.2f

    if-eqz v11, :cond_15

    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, v10

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextCur:I

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    if-ne v5, v6, :cond_f

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextTotal:I

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    if-ne v5, v6, :cond_f

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextStr:Ljava/lang/String;

    if-nez v5, :cond_10

    :cond_f
    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    sput v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextCur:I

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    sput v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextTotal:I

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " / "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sput-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextStr:Ljava/lang/String;

    :cond_10
    sget-object v11, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTextStr:Ljava/lang/String;

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->mediumFont()Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    mul-float v6, v10, v17

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const/high16 v5, 0x42100000    # 36.0f

    mul-float/2addr v5, v10

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    mul-float/2addr v3, v10

    add-float/2addr v6, v3

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v3

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v14

    sub-float v6, v4, v5

    sub-float v4, v6, v2

    mul-float v5, v3, v16

    sub-float v5, v4, v5

    sub-float v3, v4, v3

    sub-float v2, v3, v2

    sget-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    invoke-virtual {v7, v2, v8, v3, v15}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    invoke-virtual {v3, v4, v8, v6, v15}, Landroid/graphics/RectF;->set(FFFF)V

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    const/16 v4, 0x55

    const/4 v6, 0x1

    if-le v3, v6, :cond_12

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    if-ne v3, v6, :cond_11

    move/from16 v6, v19

    goto :goto_b

    :cond_11
    move v6, v9

    goto :goto_b

    :cond_12
    invoke-static {v12, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v3

    move v6, v3

    :goto_b
    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    sget v7, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    if-ge v3, v7, :cond_14

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_13

    goto :goto_c

    :cond_13
    move/from16 v19, v9

    goto :goto_c

    :cond_14
    invoke-static {v12, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v19

    :goto_c
    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/high16 v4, 0x41300000    # 11.0f

    mul-float/2addr v4, v10

    move v7, v2

    const/16 v2, 0x1a

    move v8, v10

    move v10, v7

    move v7, v8

    move v8, v5

    move v5, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v2, v9}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {v2}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v2

    sub-float v2, v4, v2

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v1, v11, v8, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/16 v2, 0x19

    move/from16 v6, v19

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v7

    sub-float v6, v10, v2

    move v8, v6

    goto :goto_d

    :cond_15
    move v4, v1

    move v7, v10

    move-object/from16 v1, p1

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->setEmpty()V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->setEmpty()V

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_16

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->mediumFont()Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    mul-float v10, v7, v17

    invoke-virtual {v5, v10}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v8, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v5, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v5

    sub-float v5, v6, v5

    mul-float v10, v7, v3

    sub-float/2addr v5, v10

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v3

    sub-float v3, v4, v3

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v3, v8}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    move v8, v5

    goto :goto_d

    :cond_16
    move v8, v6

    :goto_d
    const/high16 v2, 0x41600000    # 14.0f

    mul-float v5, v7, v2

    mul-float v16, v16, v5

    add-float v3, v14, v16

    const/16 v2, 0x18

    move v6, v12

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    move v10, v5

    move v5, v6

    iget-object v2, v0, Lc/l;->h:Ljava/lang/String;

    if-eqz v2, :cond_17

    iget-object v2, v0, Lc/l;->h:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_17

    iget-object v2, v0, Lc/l;->h:Ljava/lang/String;

    goto :goto_e

    :cond_17
    const-string v2, "D4 Trainer \u2022 GTA V Android"

    :goto_e
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_18

    goto :goto_f

    :cond_18
    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrDescIn:Ljava/lang/String;

    if-ne v2, v3, :cond_19

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v3

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrLanguage:I

    if-ne v3, v6, :cond_19

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrDescOut:Ljava/lang/String;

    goto :goto_10

    :cond_19
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v3

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrLanguage:I

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrDescIn:Ljava/lang/String;

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrDescOut:Ljava/lang/String;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastFtrDescOut:Ljava/lang/String;

    goto :goto_10

    :cond_1a
    :goto_f
    nop

    :goto_10
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1c

    iget-object v3, v0, Lc/l;->d:Landroid/text/TextPaint;

    if-eqz v3, :cond_1c

    iget-object v0, v0, Lc/l;->d:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getTextSize()F

    move-result v9

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->regularFont()Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    mul-float v3, v7, v17

    invoke-virtual {v0, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    invoke-virtual {v0, v5}, Landroid/text/TextPaint;->setColor(I)V

    add-float/2addr v14, v10

    const/high16 v3, 0x40e00000    # 7.0f

    mul-float v10, v7, v3

    add-float v3, v14, v10

    sub-float v5, v8, v3

    const/high16 v6, 0x41900000    # 18.0f

    mul-float v10, v7, v6

    cmpl-float v6, v5, v10

    if-lez v6, :cond_1b

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v6, 0x40000000    # 2.0f

    mul-float v10, v7, v6

    add-float/2addr v8, v10

    invoke-virtual {v1, v3, v13, v8, v15}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v6

    sub-float/2addr v4, v6

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_CHARS:[C

    sget-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_WIDTH:[F

    move-object/from16 v21, v2

    move-object v2, v0

    move-object v0, v1

    move-object/from16 v1, v21

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    goto :goto_11

    :cond_1b
    move-object v2, v0

    :goto_11
    invoke-virtual {v2, v9}, Landroid/text/TextPaint;->setTextSize(F)V

    :cond_1c
    return-void

    :cond_1d
    :goto_12
    return-void

    :cond_1e
    :goto_13
    return-void
.end method

.method public static drawModernHeader(Lc/m;Landroid/graphics/Canvas;)V
    .locals 34

    move-object/from16 v0, p0

    if-eqz v0, :cond_48

    if-eqz p1, :cond_48

    iget-object v2, v0, Lc/m;->o:Lc/w;

    if-nez v2, :cond_0

    goto/16 :goto_33

    :cond_0
    invoke-virtual {v0}, Lc/m;->getWidth()I

    move-result v2

    invoke-virtual {v0}, Lc/m;->getHeight()I

    move-result v3

    if-lez v2, :cond_47

    if-gtz v3, :cond_1

    goto/16 :goto_32

    :cond_1
    iget-object v8, v0, Lc/m;->o:Lc/w;

    iget-object v9, v8, Lc/w;->a:Lg/a;

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->hostFromHeader(Lc/m;)Lc/v;

    move-result-object v10

    iget-boolean v4, v0, Lc/m;->v:Z

    const/4 v12, 0x0

    if-nez v4, :cond_3

    invoke-static {v10}, Lcom/d4trainer/plus/TrainerUiStyle;->isCustomPanelVisible(Lc/v;)Z

    move-result v4

    if-eqz v4, :cond_2

    goto :goto_0

    :cond_2
    move v13, v12

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v13, 0x1

    :goto_1
    if-eqz v9, :cond_4

    invoke-virtual {v9}, Lg/a;->i()Z

    move-result v4

    if-eqz v4, :cond_4

    const/4 v14, 0x1

    goto :goto_2

    :cond_4
    move v14, v12

    :goto_2
    if-eqz v9, :cond_5

    iget v4, v9, Lg/a;->n:I

    if-eqz v4, :cond_5

    iget v4, v9, Lg/a;->n:I

    goto :goto_3

    :cond_5
    sget-object v4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v4, v4, v12

    iget v4, v4, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_3
    move v15, v4

    if-eqz v9, :cond_6

    iget v4, v9, Lg/a;->b:I

    if-eqz v4, :cond_6

    iget v4, v9, Lg/a;->b:I

    goto :goto_4

    :cond_6
    sget-object v4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v4, v4, v12

    iget v4, v4, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_4
    if-eqz v9, :cond_7

    iget v5, v9, Lg/a;->c:I

    if-eqz v5, :cond_7

    iget v5, v9, Lg/a;->c:I

    goto :goto_5

    :cond_7
    move v5, v4

    :goto_5
    invoke-static {v8, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v7

    int-to-float v6, v2

    int-to-float v11, v3

    iget v12, v8, Lc/w;->l:I

    int-to-float v12, v12

    move/from16 v20, v11

    const/4 v11, 0x0

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    const/high16 v16, 0x41400000    # 12.0f

    move/from16 v25, v11

    mul-float v11, v7, v16

    const v16, 0x3f0f5c29    # 0.56f

    move/from16 v26, v7

    mul-float v7, v20, v16

    const/high16 v16, 0x41f00000    # 30.0f

    move-object/from16 v27, v10

    mul-float v10, v26, v16

    invoke-static {v7, v10}, Ljava/lang/Math;->min(FF)F

    move-result v7

    const/high16 v10, 0x40c00000    # 6.0f

    mul-float v10, v10, v26

    const/high16 v16, 0x41080000    # 8.5f

    mul-float v28, v26, v16

    sub-float v16, v20, v7

    const/high16 v29, 0x3f000000    # 0.5f

    move/from16 v17, v7

    mul-float v7, v16, v29

    move/from16 v16, v10

    add-float v10, v7, v17

    move-object/from16 v30, v8

    iget v8, v0, Lc/m;->y:I

    if-ne v2, v8, :cond_9

    iget v8, v0, Lc/m;->z:I

    if-ne v3, v8, :cond_9

    sget-boolean v8, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHeaderHideSearch:Z

    if-eq v13, v8, :cond_8

    goto :goto_6

    :cond_8
    move/from16 v31, v13

    move/from16 v32, v15

    goto :goto_8

    :cond_9
    :goto_6
    iput v2, v0, Lc/m;->y:I

    iput v3, v0, Lc/m;->z:I

    sput-boolean v13, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHeaderHideSearch:Z

    const v8, 0x3f1eb852    # 0.62f

    mul-float v8, v8, v20

    const/high16 v18, 0x42080000    # 34.0f

    move/from16 v31, v13

    mul-float v13, v26, v18

    invoke-static {v8, v13}, Ljava/lang/Math;->min(FF)F

    move-result v8

    iget-object v13, v0, Lc/m;->j:Landroid/graphics/RectF;

    sub-float v18, v20, v8

    move/from16 v19, v8

    mul-float v8, v18, v29

    move/from16 v32, v15

    add-float v15, v11, v19

    add-float v18, v20, v19

    mul-float v1, v18, v29

    invoke-virtual {v13, v11, v8, v15, v1}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, Lc/m;->l:Landroid/graphics/RectF;

    sub-float v8, v6, v11

    sub-float v13, v8, v17

    invoke-virtual {v1, v13, v7, v8, v10}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v1, v0, Lc/m;->k:Landroid/graphics/RectF;

    iget-object v8, v0, Lc/m;->l:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    sub-float v8, v8, v16

    sub-float v8, v8, v17

    iget-object v13, v0, Lc/m;->l:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->left:F

    sub-float v13, v13, v16

    invoke-virtual {v1, v8, v7, v13, v10}, Landroid/graphics/RectF;->set(FFFF)V

    if-eqz v31, :cond_a

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->setEmpty()V

    goto :goto_7

    :cond_a
    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    iget-object v8, v0, Lc/m;->k:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->left:F

    sub-float v8, v8, v16

    sub-float v8, v8, v17

    iget-object v13, v0, Lc/m;->k:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->left:F

    sub-float v13, v13, v16

    invoke-virtual {v1, v8, v7, v13, v10}, Landroid/graphics/RectF;->set(FFFF)V

    :goto_7
    invoke-virtual {v0}, Lc/m;->c()V

    :goto_8
    invoke-static {v9}, Lcom/d4trainer/plus/TrainerUiStyle;->panelAlphaFromTheme(Lg/a;)I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    const/16 v7, 0xff

    invoke-static {v7, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v4, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v4

    invoke-static {v5, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v1

    if-eqz v9, :cond_b

    iget-boolean v5, v9, Lg/a;->z:Z

    if-nez v5, :cond_c

    :cond_b
    invoke-static {v4, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->hasDistinctRgb(II)Z

    move-result v5

    if-eqz v5, :cond_d

    :cond_c
    const/4 v5, 0x1

    goto :goto_9

    :cond_d
    const/4 v5, 0x0

    :goto_9
    const/4 v8, -0x1

    if-eqz v5, :cond_11

    invoke-static {v4, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->hasDistinctRgb(II)Z

    move-result v5

    if-nez v5, :cond_e

    invoke-static {v4, v14}, Lcom/d4trainer/plus/TrainerUiStyle;->deriveGradientEnd(IZ)I

    move-result v1

    :cond_e
    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrShader:Landroid/graphics/Shader;

    if-eqz v5, :cond_f

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrW:I

    if-ne v5, v2, :cond_f

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrH:I

    if-ne v5, v3, :cond_f

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrC1:I

    if-ne v5, v4, :cond_f

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrC2:I

    if-eq v5, v1, :cond_10

    :cond_f
    new-instance v16, Landroid/graphics/LinearGradient;

    const/16 v19, 0x0

    sget-object v23, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v17, 0x0

    const/16 v18, 0x0

    move/from16 v22, v1

    move/from16 v21, v4

    invoke-direct/range {v16 .. v23}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v1, v21

    sput-object v16, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrShader:Landroid/graphics/Shader;

    sput v2, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrW:I

    sput v3, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrH:I

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrC1:I

    sput v22, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrC2:I

    :cond_10
    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setAlpha(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sHdrShader:Landroid/graphics/Shader;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_a

    :cond_11
    move v1, v4

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    :goto_a
    cmpl-float v7, v12, v25

    if-lez v7, :cond_13

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    iget-boolean v2, v0, Lc/m;->v:Z

    if-eqz v2, :cond_12

    move/from16 v2, v20

    goto :goto_b

    :cond_12
    add-float v2, v20, v12

    :goto_b
    move/from16 v3, v25

    invoke-virtual {v1, v3, v3, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v12, v12, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    move-object v1, v3

    move v10, v6

    move/from16 v13, v20

    goto :goto_c

    :cond_13
    move-object/from16 v3, p1

    const/4 v3, 0x0

    move v4, v6

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->HDR_BG_PAINT:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    move/from16 v5, v20

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v10, v4

    move v13, v5

    :goto_c
    iget-boolean v2, v0, Lc/m;->v:Z

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v2, :cond_14

    if-lez v7, :cond_14

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    mul-float v7, v26, v3

    invoke-static {v3, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    const/16 v4, 0x88

    move/from16 v15, v32

    invoke-static {v15, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    mul-float v7, v26, v29

    sub-float v6, v10, v7

    sub-float v4, v13, v7

    invoke-virtual {v2, v7, v7, v6, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v12, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_d

    :cond_14
    move/from16 v15, v32

    :goto_d
    invoke-static {v9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v12

    const/4 v2, 0x0

    invoke-static {v9, v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v7

    if-eqz v9, :cond_15

    iget v2, v9, Lg/a;->d:I

    if-eqz v2, :cond_15

    iget v2, v9, Lg/a;->d:I

    goto :goto_e

    :cond_15
    sget-object v2, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    const/16 v24, 0x0

    aget-object v2, v2, v24

    iget v2, v2, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_e
    move/from16 v16, v2

    if-eqz v9, :cond_16

    iget v2, v9, Lg/a;->j:I

    if-eqz v2, :cond_16

    iget v2, v9, Lg/a;->j:I

    const/16 v24, 0x0

    goto :goto_f

    :cond_16
    sget-object v2, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    const/16 v24, 0x0

    aget-object v2, v2, v24

    iget v2, v2, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_f
    move/from16 v17, v2

    mul-float v2, v26, v3

    invoke-static {v3, v2}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/16 v2, 0xcc

    if-nez v31, :cond_1e

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1e

    iget v3, v0, Lc/m;->x:I

    const/4 v5, 0x5

    if-ne v3, v5, :cond_17

    const/4 v3, 0x1

    goto :goto_10

    :cond_17
    move/from16 v3, v24

    :goto_10
    sget-boolean v18, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    if-nez v3, :cond_19

    if-eqz v18, :cond_18

    goto :goto_11

    :cond_18
    move v6, v12

    goto :goto_12

    :cond_19
    :goto_11
    invoke-static {v9, v3}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillFill(Lg/a;Z)I

    move-result v6

    :goto_12
    if-nez v3, :cond_1b

    if-eqz v18, :cond_1a

    goto :goto_13

    :cond_1a
    move/from16 v19, v7

    goto :goto_14

    :cond_1b
    :goto_13
    invoke-static {v15, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v19

    :goto_14
    move-object v2, v5

    move v5, v6

    move/from16 v6, v19

    move/from16 v19, v3

    move/from16 v3, v28

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerUiStyle;->drawHeaderSquareButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFII)V

    move/from16 v20, v3

    move/from16 v21, v4

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v1, 0x41680000    # 14.5f

    mul-float v5, v26, v1

    if-nez v19, :cond_1d

    if-eqz v18, :cond_1c

    goto :goto_15

    :cond_1c
    move/from16 v6, v16

    goto :goto_16

    :cond_1d
    :goto_15
    move v6, v15

    :goto_16
    const/16 v2, 0x10

    move-object/from16 v1, p1

    move/from16 v33, v7

    move/from16 v7, v26

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    goto :goto_17

    :cond_1e
    move/from16 v21, v4

    move/from16 v33, v7

    move/from16 v7, v26

    move/from16 v20, v28

    :goto_17
    iget v1, v0, Lc/m;->x:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1f

    const/4 v1, 0x1

    goto :goto_18

    :cond_1f
    move/from16 v1, v24

    :goto_18
    iget-object v2, v0, Lc/m;->k:Landroid/graphics/RectF;

    if-eqz v1, :cond_20

    invoke-static {v9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardPressedSurface(Lg/a;)I

    move-result v3

    move v5, v3

    goto :goto_19

    :cond_20
    move v5, v12

    :goto_19
    if-eqz v1, :cond_21

    const/16 v1, 0xbb

    invoke-static {v15, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v1

    move v6, v1

    goto :goto_1a

    :cond_21
    move/from16 v6, v33

    :goto_1a
    move-object/from16 v1, p1

    move/from16 v3, v20

    move/from16 v4, v21

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerUiStyle;->drawHeaderSquareButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFII)V

    nop

    iget-boolean v1, v0, Lc/m;->v:Z

    if-eqz v1, :cond_22

    const/16 v1, 0x13

    goto :goto_1b

    :cond_22
    const/16 v1, 0x12

    :goto_1b
    move v2, v1

    iget-object v1, v0, Lc/m;->k:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v1, v0, Lc/m;->k:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v1, 0x41600000    # 14.0f

    mul-float v5, v7, v1

    move-object/from16 v1, p1

    move/from16 v6, v16

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    iget v1, v0, Lc/m;->x:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_23

    const/16 v18, 0x1

    goto :goto_1c

    :cond_23
    move/from16 v18, v24

    :goto_1c
    iget-object v2, v0, Lc/m;->l:Landroid/graphics/RectF;

    if-eqz v18, :cond_25

    if-eqz v14, :cond_24

    const v1, 0x26dc2626

    goto :goto_1d

    :cond_24
    const v1, 0x44ef4444

    :goto_1d
    move v5, v1

    goto :goto_1e

    :cond_25
    move v5, v12

    :goto_1e
    if-eqz v18, :cond_27

    if-eqz v14, :cond_26

    const v1, -0x3323d9da

    goto :goto_1f

    :cond_26
    const v1, -0x33078e8f

    :goto_1f
    move v6, v1

    goto :goto_20

    :cond_27
    move/from16 v6, v33

    :goto_20
    move-object/from16 v1, p1

    move/from16 v3, v20

    move/from16 v4, v21

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerUiStyle;->drawHeaderSquareButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFII)V

    iget-object v1, v0, Lc/m;->l:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v1, v0, Lc/m;->l:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v1, 0x41580000    # 13.5f

    mul-float v5, v7, v1

    if-eqz v18, :cond_29

    if-eqz v14, :cond_28

    const v1, -0x23d9da

    goto :goto_21

    :cond_28
    const v1, -0x35a5b

    :goto_21
    move v6, v1

    goto :goto_22

    :cond_29
    move/from16 v6, v16

    :goto_22
    const/16 v2, 0x14

    move-object/from16 v1, p1

    move/from16 v14, v16

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    if-nez v31, :cond_2a

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2a

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    goto :goto_23

    :cond_2a
    iget-object v2, v0, Lc/m;->k:Landroid/graphics/RectF;

    :goto_23
    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41000000    # 8.0f

    mul-float/2addr v3, v7

    sub-float/2addr v2, v3

    iget-boolean v3, v0, Lc/m;->u:Z

    const/high16 v16, 0x41200000    # 10.0f

    if-nez v3, :cond_2b

    const v3, 0x3f23d70a    # 0.64f

    mul-float/2addr v3, v13

    const/high16 v4, 0x420c0000    # 35.0f

    mul-float/2addr v4, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const v4, 0x3e947ae1    # 0.29f

    mul-float/2addr v4, v3

    sub-float v5, v13, v3

    mul-float v5, v5, v29

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    add-float v12, v11, v3

    add-float v8, v5, v3

    invoke-virtual {v6, v11, v5, v12, v8}, Landroid/graphics/RectF;->set(FFFF)V

    nop

    invoke-static {v9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v5

    const v6, 0x3d4ccccd    # 0.05f

    const/4 v8, -0x1

    invoke-static {v5, v8, v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result v5

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    const/16 v8, 0xf2

    invoke-static {v5, v8}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v5

    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    const/16 v6, 0x1e

    invoke-static {v15, v6}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    const/high16 v6, 0x3fa00000    # 1.25f

    mul-float/2addr v6, v7

    const v8, 0x3f99999a    # 1.2f

    invoke-static {v8, v6}, Ljava/lang/Math;->max(FF)F

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    const/16 v6, 0xcc

    invoke-static {v15, v6}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->STROKE:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->boldFont()Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const v5, 0x3ec7ae14    # 0.39f

    mul-float/2addr v5, v3

    invoke-static {v11, v5}, Ljava/lang/Math;->max(FF)F

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const-string v5, "D"

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const-string v8, "4"

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v6

    const v9, 0x3ca3d70a    # 0.02f

    mul-float/2addr v9, v3

    sget-object v11, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    add-float/2addr v6, v4

    add-float/2addr v6, v9

    mul-float v6, v6, v29

    sub-float/2addr v11, v6

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerY()F

    move-result v6

    const v18, 0x3cf5c28f    # 0.03f

    mul-float v18, v18, v3

    sub-float v6, v6, v18

    sget-object v18, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static/range {v18 .. v18}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v18

    sub-float v6, v6, v18

    move/from16 v18, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v11, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr v11, v4

    add-float/2addr v11, v9

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v11, v6, v2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    const v2, 0x3e99999a    # 0.3f

    mul-float/2addr v2, v3

    const v4, 0x3d851eb8    # 0.065f

    mul-float/2addr v4, v3

    const/high16 v5, 0x40000000    # 2.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TMP2:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    mul-float v2, v2, v29

    sub-float/2addr v6, v2

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    const v9, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v9

    add-float/2addr v8, v3

    sget-object v9, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v9

    add-float/2addr v9, v2

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v3

    add-float/2addr v2, v4

    invoke-virtual {v5, v6, v8, v9, v2}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v2, v15}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP2:Landroid/graphics/RectF;

    mul-float v4, v4, v29

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v4, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    mul-float v2, v7, v16

    add-float/2addr v12, v2

    move/from16 v26, v7

    move/from16 v8, v18

    goto :goto_25

    :cond_2b
    move/from16 v18, v2

    const/16 v6, 0xcc

    iget v2, v0, Lc/m;->x:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_2c

    const/16 v24, 0x1

    :cond_2c
    iget-object v2, v0, Lc/m;->j:Landroid/graphics/RectF;

    const/high16 v3, 0x41100000    # 9.0f

    mul-float/2addr v3, v7

    if-eqz v24, :cond_2d

    const/4 v4, 0x1

    invoke-static {v9, v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveRunPillFill(Lg/a;Z)I

    move-result v12

    :cond_2d
    move v5, v12

    if-eqz v24, :cond_2e

    invoke-static {v15, v6}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v4

    move v6, v4

    goto :goto_24

    :cond_2e
    move/from16 v6, v33

    :goto_24
    move/from16 v8, v18

    move/from16 v4, v21

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/TrainerUiStyle;->drawHeaderSquareButton(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFII)V

    iget-object v1, v0, Lc/m;->j:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v1, v0, Lc/m;->j:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    const/high16 v1, 0x41800000    # 16.0f

    mul-float v5, v7, v1

    const/16 v2, 0x11

    move-object/from16 v1, p1

    move v6, v15

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    move/from16 v26, v7

    iget-object v2, v0, Lc/m;->j:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    mul-float v7, v26, v16

    add-float v12, v2, v7

    :goto_25
    iget-object v2, v0, Lc/m;->q:Ljava/lang/String;

    const-string v3, "D4 Trainer"

    if-eqz v2, :cond_2f

    iget-object v2, v0, Lc/m;->q:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2f

    iget-object v2, v0, Lc/m;->q:Ljava/lang/String;

    goto :goto_26

    :cond_2f
    move-object v2, v3

    :goto_26
    iget-boolean v4, v0, Lc/m;->u:Z

    if-nez v4, :cond_30

    const-string v4, "D4 TRAINER"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_30

    move-object/from16 v4, v30

    iget-boolean v5, v4, Lc/w;->c:Z

    if-nez v5, :cond_31

    goto :goto_27

    :cond_30
    move-object/from16 v4, v30

    :cond_31
    move-object v3, v2

    :goto_27
    iget-boolean v2, v0, Lc/m;->v:Z

    if-eqz v2, :cond_32

    const-string v2, "Tap to expand"

    goto :goto_29

    :cond_32
    iget-boolean v2, v0, Lc/m;->u:Z

    if-nez v2, :cond_36

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getHeaderBadgeCached()Ljava/lang/String;

    move-result-object v2

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastVerRaw:Ljava/lang/String;

    if-eq v2, v5, :cond_35

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastVerRaw:Ljava/lang/String;

    if-eqz v2, :cond_34

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_34

    const-string v5, "v"

    invoke-virtual {v2, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_33

    goto :goto_28

    :cond_33
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_28

    :cond_34
    const-string v2, "v2.6"

    :goto_28
    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastVerFmt:Ljava/lang/String;

    :cond_35
    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastVerFmt:Ljava/lang/String;

    goto :goto_29

    :cond_36
    iget-object v2, v0, Lc/m;->s:Ljava/lang/String;

    move-object/from16 v5, v27

    invoke-static {v5, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->resolveSubmenuHeaderSubtitle(Lc/v;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_29
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v5

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrTitleIn:Ljava/lang/String;

    if-ne v3, v6, :cond_37

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v6

    sget v7, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrLanguage:I

    if-ne v6, v7, :cond_37

    iget-boolean v6, v0, Lc/m;->v:Z

    sget-boolean v7, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrPeek:Z

    if-ne v6, v7, :cond_37

    iget-boolean v6, v4, Lc/w;->c:Z

    sget-boolean v7, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrCaps:Z

    if-ne v6, v7, :cond_37

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrTitleOut:Ljava/lang/String;

    goto :goto_2a

    :cond_37
    sput-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrTitleIn:Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v6

    sput v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrLanguage:I

    iget-boolean v6, v0, Lc/m;->v:Z

    sput-boolean v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrPeek:Z

    iget-boolean v6, v4, Lc/w;->c:Z

    sput-boolean v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrCaps:Z

    if-eqz v5, :cond_38

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_38
    iget-boolean v4, v4, Lc/w;->c:Z

    if-eqz v4, :cond_39

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :cond_39
    sput-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrTitleOut:Ljava/lang/String;

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrTitleOut:Ljava/lang/String;

    :goto_2a
    if-eqz v2, :cond_3e

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3a

    goto :goto_2c

    :cond_3a
    if-eqz v5, :cond_3d

    iget-boolean v4, v0, Lc/m;->u:Z

    if-nez v4, :cond_3b

    iget-boolean v4, v0, Lc/m;->v:Z

    if-nez v4, :cond_3b

    goto :goto_2b

    :cond_3b
    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrSubIn:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v4

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSubLanguage:I

    if-ne v4, v5, :cond_3c

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrSubOut:Ljava/lang/String;

    move-object v9, v2

    goto :goto_2d

    :cond_3c
    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrSubIn:Ljava/lang/String;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v4

    sput v4, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSubLanguage:I

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrSubOut:Ljava/lang/String;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastHdrSubOut:Ljava/lang/String;

    move-object v9, v2

    goto :goto_2d

    :cond_3d
    :goto_2b
    move-object v9, v2

    goto :goto_2d

    :cond_3e
    :goto_2c
    const-string v2, ""

    move-object v9, v2

    :goto_2d
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    iget-boolean v2, v0, Lc/m;->w:Z

    sub-float v6, v8, v12

    mul-float v7, v26, v16

    cmpl-float v4, v6, v7

    if-lez v4, :cond_45

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/4 v4, 0x0

    invoke-virtual {v1, v12, v4, v8, v13}, Landroid/graphics/Canvas;->clipRect(FFFF)Z

    if-eqz v2, :cond_3f

    add-float/2addr v12, v8

    mul-float v12, v12, v29

    :cond_3f
    move v4, v12

    move v5, v2

    move-object v2, v3

    iget-object v3, v0, Lc/m;->d:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v12

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->boldFont()Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v7, 0x41780000    # 15.5f

    mul-float v7, v7, v26

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    if-eqz v5, :cond_40

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_2e

    :cond_40
    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_2e
    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-virtual {v3, v14}, Landroid/text/TextPaint;->setColor(I)V

    if-nez v11, :cond_41

    const v7, 0x3eb33333    # 0.35f

    mul-float/2addr v7, v13

    goto :goto_2f

    :cond_41
    mul-float v7, v13, v29

    :goto_2f
    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v8

    sub-float/2addr v7, v8

    move v8, v5

    move v5, v7

    sget-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_CHARS:[C

    move v14, v8

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_WIDTH:[F

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    invoke-virtual {v3, v12}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    if-nez v11, :cond_44

    iget-object v3, v0, Lc/m;->f:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->getTextSize()F

    move-result v11

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->regularFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const/high16 v1, 0x41380000    # 11.5f

    mul-float v7, v26, v1

    invoke-virtual {v3, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    if-eqz v14, :cond_42

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    goto :goto_30

    :cond_42
    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_30
    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    iget-boolean v1, v0, Lc/m;->v:Z

    if-eqz v1, :cond_43

    goto :goto_31

    :cond_43
    move/from16 v15, v17

    :goto_31
    invoke-virtual {v3, v15}, Landroid/text/TextPaint;->setColor(I)V

    const v1, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v13

    invoke-static {v3}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v2

    sub-float v5, v1, v2

    sget-object v7, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_CHARS:[C

    sget-object v8, Lcom/d4trainer/plus/TrainerUiStyle;->FALLBACK_WIDTH:[F

    move-object/from16 v1, p1

    move-object v2, v9

    invoke-static/range {v1 .. v8}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    invoke-virtual {v3, v11}, Landroid/text/TextPaint;->setTextSize(F)V

    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v3, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :cond_44
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Canvas;->restore()V

    :cond_45
    iget-boolean v0, v0, Lc/m;->v:Z

    if-nez v0, :cond_46

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->LINE:Landroid/graphics/Paint;

    move/from16 v1, v33

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v13, v21

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->LINE:Landroid/graphics/Paint;

    const/4 v1, 0x0

    move-object/from16 v0, p1

    move v3, v10

    move v4, v13

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_46
    return-void

    :cond_47
    :goto_32
    return-void

    :cond_48
    :goto_33
    return-void
.end method

.method public static drawModernOptionControl(Lc/o;Landroid/graphics/Canvas;Ljava/lang/String;FFIIZI)V
    .locals 14

    move/from16 v8, p3

    if-eqz p1, :cond_6

    if-eqz p0, :cond_6

    iget-object v2, p0, Lc/o;->D:Lc/w;

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v2, p0, Lc/o;->D:Lc/w;

    invoke-static {v2, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v7

    iget-object v3, v2, Lc/w;->a:Lg/a;

    const/4 v9, 0x0

    if-eqz v3, :cond_1

    iget-object v3, v2, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->n:I

    if-eqz v3, :cond_1

    iget-object v3, v2, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->n:I

    goto :goto_0

    :cond_1
    sget-object v3, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v3, v3, v9

    iget v3, v3, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result v4

    int-to-float v4, v4

    const v5, 0x3ee66666    # 0.45f

    mul-float/2addr v4, v5

    move/from16 v5, p5

    int-to-float v5, v5

    const v6, 0x403ccccd    # 2.95f

    mul-float/2addr v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v10

    sub-float v11, v8, v10

    const/high16 v4, 0x41f00000    # 30.0f

    mul-float/2addr v4, v7

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    const/high16 v12, 0x3f000000    # 0.5f

    mul-float/2addr v4, v12

    sub-float v6, p4, v4

    add-float v4, p4, v4

    invoke-virtual {v5, v11, v6, v8, v4}, Landroid/graphics/RectF;->set(FFFF)V

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    iget-object v5, v2, Lc/w;->a:Lg/a;

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, v7

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v5, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz p7, :cond_2

    :goto_1
    move v6, v3

    goto :goto_2

    :cond_2
    iget-object v3, v2, Lc/w;->a:Lg/a;

    if-eqz v3, :cond_3

    iget-object v3, v2, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->j:I

    if-eqz v3, :cond_3

    iget-object v2, v2, Lc/w;->a:Lg/a;

    iget v3, v2, Lg/a;->j:I

    goto :goto_1

    :cond_3
    sget-object v2, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v2, v2, v9

    iget v3, v2, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    goto :goto_1

    :goto_2
    const/high16 v2, 0x41400000    # 12.0f

    mul-float v13, v7, v2

    add-float v3, v11, v13

    const/high16 v2, 0x41200000    # 10.0f

    mul-float v5, v7, v2

    const/16 v2, 0x1a

    move-object v1, p1

    move/from16 v4, p4

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    const/16 v2, 0x19

    sub-float v3, v8, v13

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/TrainerVectorIcons;->drawIcon(Landroid/graphics/Canvas;IFFFIF)V

    if-eqz p2, :cond_5

    invoke-virtual/range {p2 .. p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lc/o;->i:Landroid/text/TextPaint;

    if-eqz v1, :cond_5

    iget-object v2, p0, Lc/o;->i:Landroid/text/TextPaint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->mediumFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    if-eqz p6, :cond_4

    move/from16 v1, p6

    goto :goto_3

    :cond_4
    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v1, v1, v9

    iget v1, v1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_3
    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setColor(I)V

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    invoke-static/range {p2 .. p2}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    add-float/2addr v11, v8

    mul-float v3, v11, v12

    invoke-static {v2}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result v4

    sub-float v4, p4, v4

    const/high16 v5, 0x41900000    # 18.0f

    mul-float/2addr v5, v7

    const/high16 v6, 0x42300000    # 44.0f

    mul-float/2addr v7, v6

    sub-float/2addr v10, v7

    invoke-static {v5, v10}, Ljava/lang/Math;->max(FF)F

    move-result v5

    iget-object v6, p0, Lc/o;->w:[C

    iget-object v7, p0, Lc/o;->y:[F

    move-object v0, p1

    invoke-static/range {v0 .. v7}, Lcom/d4trainer/plus/TrainerUiStyle;->drawAutoFitText(Landroid/graphics/Canvas;Ljava/lang/String;Landroid/text/TextPaint;FFF[C[F)V

    :cond_5
    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method public static drawModernRowHighlight(Landroid/graphics/Canvas;Lc/o;FFI)V
    .locals 8

    if-eqz p0, :cond_a

    if-eqz p1, :cond_a

    iget-object v0, p1, Lc/o;->D:Lc/w;

    if-eqz v0, :cond_a

    if-nez p4, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {p1}, Lc/o;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_1

    return-void

    :cond_1
    and-int/lit8 v2, p4, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    move v2, v4

    goto :goto_0

    :cond_2
    move v2, v3

    :goto_0
    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_3

    goto :goto_1

    :cond_3
    move v4, v3

    :goto_1
    iget-object p4, p1, Lc/o;->D:Lc/w;

    iget-object v5, p4, Lc/w;->a:Lg/a;

    if-eqz v5, :cond_4

    iget v6, v5, Lg/a;->n:I

    if-eqz v6, :cond_4

    iget v3, v5, Lg/a;->n:I

    goto :goto_2

    :cond_4
    sget-object v5, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v3, v5, v3

    iget v3, v3, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_2
    invoke-static {p4, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result p1

    const/high16 v5, 0x41000000    # 8.0f

    mul-float/2addr v5, p1

    const/high16 v6, 0x40200000    # 2.5f

    mul-float/2addr v6, p1

    iget v7, p4, Lc/w;->l:I

    if-gtz v7, :cond_5

    move p1, v1

    goto :goto_3

    :cond_5
    const/high16 v7, 0x41400000    # 12.0f

    mul-float/2addr p1, v7

    iget p4, p4, Lc/w;->l:I

    int-to-float p4, p4

    invoke-static {p1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_3
    sget-object p4, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    add-float/2addr p2, v6

    sub-float/2addr v0, v5

    sub-float/2addr p3, v6

    invoke-virtual {p4, v5, p2, v0, p3}, Landroid/graphics/RectF;->set(FFFF)V

    if-nez v2, :cond_6

    if-eqz v4, :cond_9

    :cond_6
    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    if-eqz v4, :cond_7

    const/16 p3, 0x28

    goto :goto_4

    :cond_7
    const/16 p3, 0x18

    :goto_4
    invoke-static {v3, p3}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    cmpl-float p2, p1, v1

    if-lez p2, :cond_8

    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object p3, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p2, p1, p1, p3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    goto :goto_5

    :cond_8
    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_9
    :goto_5
    return-void

    :cond_a
    :goto_6
    return-void
.end method

.method public static drawModernToggle(Landroid/graphics/Canvas;Lc/o;ZFFF)V
    .locals 8

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    iget-object p5, p1, Lc/o;->D:Lc/w;

    if-nez p5, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object p5, p1, Lc/o;->D:Lc/w;

    invoke-static {p5, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result p1

    iget-object v0, p5, Lc/w;->a:Lg/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-object v0, p5, Lc/w;->a:Lg/a;

    invoke-virtual {v0}, Lg/a;->i()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    const/high16 v2, 0x41c00000    # 24.0f

    mul-float/2addr v2, p1

    const/high16 v3, 0x42300000    # 44.0f

    mul-float/2addr v3, p1

    sub-float v3, p3, v3

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v4, v2

    sub-float v5, p4, v4

    nop

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    add-float v7, v5, v2

    invoke-virtual {v6, v3, v5, p3, v7}, Landroid/graphics/RectF;->set(FFFF)V

    iget-object v5, p5, Lc/w;->a:Lg/a;

    if-eqz v5, :cond_2

    iget-object v5, p5, Lc/w;->a:Lg/a;

    iget v5, v5, Lg/a;->o:I

    if-eqz v5, :cond_2

    iget-object v5, p5, Lc/w;->a:Lg/a;

    iget v5, v5, Lg/a;->o:I

    goto :goto_1

    :cond_2
    sget-object v5, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v5, v5, v1

    iget v5, v5, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOn:I

    :goto_1
    iget-object v6, p5, Lc/w;->a:Lg/a;

    if-eqz v6, :cond_3

    iget-object v6, p5, Lc/w;->a:Lg/a;

    iget v6, v6, Lg/a;->p:I

    if-eqz v6, :cond_3

    iget-object p5, p5, Lc/w;->a:Lg/a;

    iget p5, p5, Lg/a;->p:I

    goto :goto_2

    :cond_3
    sget-object p5, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p5, p5, v1

    iget p5, p5, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->toggleOff:I

    :goto_2
    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    if-eqz p2, :cond_4

    move v6, v5

    goto :goto_3

    :cond_4
    move v6, p5

    :goto_3
    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP:Landroid/graphics/RectF;

    sget-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, v1, v4, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const v1, 0x400ccccd    # 2.2f

    mul-float/2addr p1, v1

    const v1, 0x3df5c28f    # 0.12f

    mul-float/2addr v2, v1

    invoke-static {p1, v2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    sub-float/2addr v4, p1

    if-eqz p2, :cond_5

    sub-float/2addr p3, p1

    sub-float/2addr p3, v4

    goto :goto_4

    :cond_5
    add-float/2addr v3, p1

    add-float p3, v3, v4

    :goto_4
    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    if-eqz p2, :cond_6

    goto :goto_5

    :cond_6
    move v5, p5

    :goto_5
    invoke-static {v5, p2, v0}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveToggleKnobColor(IZZ)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->FILL:Landroid/graphics/Paint;

    invoke-virtual {p0, p3, p4, v4, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_7
    :goto_6
    return-void
.end method

.method public static drawRootCategoryRow(Lc/o;Landroid/graphics/Canvas;Le/d;Landroid/text/TextPaint;FFF)Z
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public static drawSectionHeader(Landroid/graphics/Canvas;Lc/o;Ljava/lang/String;FFF)V
    .locals 2

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    iget-object p5, p1, Lc/o;->D:Lc/w;

    if-nez p5, :cond_0

    goto :goto_2

    :cond_0
    iget-object p5, p1, Lc/o;->D:Lc/w;

    invoke-static {p5, p1}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result p1

    const/high16 v0, 0x41400000    # 12.0f

    mul-float/2addr v0, p1

    const v1, 0x3f147ae1    # 0.58f

    mul-float/2addr p4, v1

    add-float/2addr p3, p4

    sget-object p4, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->boldFont()Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p4, v1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    sget-object p4, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const/high16 v1, 0x41380000    # 11.5f

    mul-float/2addr p1, v1

    invoke-virtual {p4, p1}, Landroid/graphics/Paint;->setTextSize(F)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object p4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const p4, 0x3dcccccd    # 0.1f

    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    iget-object p4, p5, Lc/w;->a:Lg/a;

    if-eqz p4, :cond_1

    iget-object p4, p5, Lc/w;->a:Lg/a;

    iget p4, p4, Lg/a;->j:I

    if-eqz p4, :cond_1

    iget-object p4, p5, Lc/w;->a:Lg/a;

    iget p4, p4, Lg/a;->j:I

    goto :goto_0

    :cond_1
    sget-object p4, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    const/4 p5, 0x0

    aget-object p4, p4, p5

    iget p4, p4, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_0
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz p2, :cond_2

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    const-string p1, ""

    :goto_1
    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-static {p2}, Lcom/d4trainer/perf/PerfRuntime;->getFontCenterOffset(Landroid/graphics/Paint;)F

    move-result p2

    sub-float/2addr p3, p2

    sget-object p2, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0, p3, p2}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->TEXT:Landroid/graphics/Paint;

    sget-object p1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method public static expectedTopBarHeightPx(Lc/v;Lc/w;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    iget v1, p1, Lc/w;->j:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-nez p0, :cond_2

    sget-boolean p0, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-eqz p0, :cond_1

    iget p0, p1, Lc/w;->f:I

    goto :goto_0

    :cond_1
    iget p0, p1, Lc/w;->g:I

    :goto_0
    add-int/2addr p0, v1

    return p0

    :cond_2
    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    if-eqz v2, :cond_3

    iget-object v2, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_3
    iget-object v2, p0, Lc/v;->n:Lc/C;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lc/v;->n:Lc/C;

    iget-object v2, v2, Lc/C;->c:Landroid/widget/EditText;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lc/v;->n:Lc/C;

    iget-object v2, v2, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lc/v;->n:Lc/C;

    iget-object v2, v2, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    :cond_4
    const/4 v2, 0x1

    goto :goto_1

    :cond_5
    move v2, v0

    :goto_1
    sget-boolean v3, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-nez v3, :cond_8

    if-eqz v2, :cond_6

    goto :goto_2

    :cond_6
    iget-object p0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isRootTabId(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_7

    iget p0, p1, Lc/w;->g:I

    add-int/2addr p0, v1

    return p0

    :cond_7
    return v0

    :cond_8
    :goto_2
    iget p0, p1, Lc/w;->f:I

    add-int/2addr p0, v1

    return p0
.end method

.method public static getCustomLengthPct(Landroid/content/Context;)I
    .locals 2

    sget v0, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomLengthPct:I

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "d4t_settings_v1"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "custom_menu_length_pct"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_2

    const/16 v0, 0x64

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x14

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    :cond_2
    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomLengthPct:I

    return p0
.end method

.method public static getCustomWidthPct(Landroid/content/Context;)I
    .locals 2

    sget v0, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomWidthPct:I

    if-ltz v0, :cond_0

    return v0

    :cond_0
    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v1, "d4t_settings_v1"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "custom_menu_width_pct"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-eqz p0, :cond_2

    const/16 v0, 0x64

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 v0, 0x14

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    :cond_2
    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomWidthPct:I

    return p0
.end method

.method public static getEffectiveLengthPct(Lc/v;)I
    .locals 10

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->getCustomLengthPct(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0x64

    const/16 v3, 0x14

    if-lt v1, v3, :cond_1

    if-gt v1, v2, :cond_1

    return v1

    :cond_1
    if-eqz v0, :cond_5

    if-eqz p0, :cond_5

    iget-object v1, p0, Lc/v;->t:Lc/w;

    if-eqz v1, :cond_5

    iget-object v1, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v1, :cond_2

    goto/16 :goto_3

    :cond_2
    iget-object p0, p0, Lc/v;->t:Lc/w;

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->resolveEffectiveScreenHeightPx(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    iget v5, p0, Lc/w;->b:F

    const/high16 v6, 0x3f000000    # 0.5f

    cmpl-float v5, v5, v6

    const/high16 v6, 0x3f800000    # 1.0f

    if-lez v5, :cond_3

    iget v5, p0, Lc/w;->b:F

    goto :goto_1

    :cond_3
    move v5, v6

    :goto_1
    mul-float/2addr v4, v5

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iget v5, p0, Lc/w;->i:I

    if-lez v5, :cond_4

    iget v5, p0, Lc/w;->i:I

    goto :goto_2

    :cond_4
    const/high16 v5, 0x42180000    # 38.0f

    mul-float/2addr v5, v4

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    :goto_2
    iget v7, p0, Lc/w;->f:I

    iget v8, p0, Lc/w;->g:I

    invoke-static {v7, v8}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v8, 0x0

    iget v9, p0, Lc/w;->j:I

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/2addr v7, v8

    iget v8, p0, Lc/w;->e:I

    add-int/2addr v8, v7

    add-int/2addr v8, v5

    const/high16 v9, 0x42f00000    # 120.0f

    mul-float/2addr v9, v4

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    add-int/2addr v8, v9

    const/high16 v9, 0x41800000    # 16.0f

    invoke-static {v0, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    sub-int/2addr v1, v9

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v8, p0, Lc/w;->e:I

    add-int/2addr v8, v7

    add-int/2addr v8, v5

    const/high16 v5, 0x430c0000    # 140.0f

    mul-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    add-int/2addr v8, v4

    invoke-static {v1, v8}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v0, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeConsistentTargetTotalHeightPx(Landroid/content/Context;Lc/w;)I

    move-result p0

    sub-int/2addr p0, v4

    int-to-float p0, p0

    const/4 v0, 0x1

    sub-int/2addr v1, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p0, v0

    const/4 v0, 0x0

    invoke-static {v6, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x41a00000    # 20.0f

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_5
    :goto_3
    const/16 p0, 0x3c

    return p0
.end method

.method public static getEffectiveWidthPct(Lc/v;)I
    .locals 8

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->getCustomWidthPct(Landroid/content/Context;)I

    move-result v1

    const/16 v2, 0x64

    const/16 v3, 0x14

    if-lt v1, v3, :cond_1

    if-gt v1, v2, :cond_1

    return v1

    :cond_1
    if-eqz v0, :cond_4

    if-eqz p0, :cond_4

    iget-object v1, p0, Lc/v;->t:Lc/w;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v1, :cond_2

    goto :goto_2

    :cond_2
    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sAutoWidthPx:I

    if-lez v1, :cond_3

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sSizeSafeWPx:I

    if-lez v1, :cond_3

    sget p0, Lcom/d4trainer/plus/TrainerUiStyle;->sSizeSafeWPx:I

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sAutoWidthPx:I

    goto :goto_1

    :cond_3
    iget-object v1, p0, Lc/v;->b:Landroid/view/WindowManager;

    invoke-static {v0, v1}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object v1

    const/4 v4, 0x0

    aget v1, v1, v4

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v0, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v1, v4

    const/4 v4, 0x1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object p0, p0, Lc/v;->t:Lc/w;

    iget p0, p0, Lc/w;->d:I

    move v7, v1

    move v1, p0

    move p0, v7

    :goto_1
    const/high16 v4, 0x435c0000    # 220.0f

    invoke-static {v0, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    add-int/lit8 v5, v4, 0x1

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v0, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p0, v0

    invoke-static {v5, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int/2addr v1, v4

    int-to-float v0, v1

    sub-int/2addr p0, v4

    int-to-float p0, p0

    div-float/2addr v0, p0

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/4 v0, 0x0

    invoke-static {v0, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 v0, 0x42a00000    # 80.0f

    mul-float/2addr p0, v0

    const/high16 v0, 0x41a00000    # 20.0f

    add-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {v2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0

    :cond_4
    :goto_2
    const/16 p0, 0x32

    return p0
.end method

.method public static handleBackIfInlineSearchOpen(Lc/v;)Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-eqz v0, :cond_1

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->c()V

    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->b()V

    iget-object p0, p0, Lc/v;->n:Lc/C;

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->collapseInlineSearch(Lc/C;)V

    const/4 p0, 0x1

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static hasDistinctRgb(II)Z
    .locals 1

    if-eqz p1, :cond_0

    const v0, 0xffffff

    and-int/2addr p0, v0

    and-int/2addr p1, v0

    if-eq p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static hitTestHeaderSearch(Lc/m;FF)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    iget-boolean v1, p0, Lc/m;->v:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->hostFromHeader(Lc/m;)Lc/v;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isCustomPanelVisible(Lc/v;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v0

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sHeaderSearchRect:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0
.end method

.method private static hostFromBar(Lc/C;)Lc/v;
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/C;->k:Lc/t;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/C;->k:Lc/t;

    iget-object v0, v0, Lc/t;->a:Ljava/lang/Object;

    instance-of v0, v0, Lc/v;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/C;->k:Lc/t;

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hostFromHeader(Lc/m;)Lc/v;
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/m;->p:Lc/t;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/m;->p:Lc/t;

    iget-object v0, v0, Lc/t;->a:Ljava/lang/Object;

    instance-of v0, v0, Lc/v;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/m;->p:Lc/t;

    iget-object p0, p0, Lc/t;->a:Ljava/lang/Object;

    check-cast p0, Lc/v;

    return-object p0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method

.method private static hostFromList(Lc/o;)Lc/v;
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

.method public static isCustomPanelVisible(Lc/v;)Z
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    iget-object p0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    invoke-virtual {p0}, Landroid/widget/ScrollView;->getVisibility()I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isModalOpen(Lc/v;)Z
    .locals 1

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object p0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p0

    if-lez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static isNonCheatItemId(Ljava/lang/String;)Z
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

    const-string v1, "misc_hud_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "veh_speedo_"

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

.method private static isNonCheatSettingsSubmenu(Ljava/lang/String;)Z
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

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "misc_hud"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "veh_speedos"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static isRootTabId(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "main"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "__favourites__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "__active__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "__recents__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method public static measureRowRightControlWidth(Lc/o;Le/d;FFZ)F
    .locals 4

    if-eqz p4, :cond_6

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    iget-object p4, p0, Lc/o;->D:Lc/w;

    if-nez p4, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object p4, p0, Lc/o;->D:Lc/w;

    invoke-static {p4, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result p4

    const/high16 v0, 0x41200000    # 10.0f

    mul-float/2addr v0, p4

    iget v1, p1, Le/d;->f:I

    const v2, 0x3ed70a3d    # 0.42f

    const/4 v3, 0x0

    packed-switch v1, :pswitch_data_0

    return p3

    :pswitch_0
    iget-object p1, p1, Le/d;->w:Ljava/lang/String;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_2

    iget-object p3, p0, Lc/o;->i:Landroid/text/TextPaint;

    if-nez p3, :cond_1

    goto :goto_0

    :cond_1
    iget-object p3, p0, Lc/o;->i:Landroid/text/TextPaint;

    invoke-virtual {p3, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v2

    const/high16 p3, 0x40300000    # 2.75f

    mul-float/2addr p2, p3

    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    add-float/2addr p0, v0

    return p0

    :cond_2
    :goto_0
    return v3

    :pswitch_1
    return p3

    :pswitch_2
    iget-object p3, p1, Le/d;->u:Ljava/lang/String;

    if-eqz p3, :cond_3

    iget-object p3, p1, Le/d;->u:Ljava/lang/String;

    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_3

    iget-object p1, p1, Le/d;->u:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const-string p1, "Tap to edit"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    if-eqz p1, :cond_5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_5

    iget-object p3, p0, Lc/o;->i:Landroid/text/TextPaint;

    if-nez p3, :cond_4

    goto :goto_2

    :cond_4
    iget-object p3, p0, Lc/o;->i:Landroid/text/TextPaint;

    invoke-virtual {p3, p1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p1

    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v2

    const/high16 p3, 0x40200000    # 2.5f

    mul-float/2addr p2, p3

    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    add-float/2addr p0, v0

    return p0

    :cond_5
    :goto_2
    return v3

    :pswitch_3
    return v3

    :pswitch_4
    invoke-virtual {p0}, Lc/o;->getWidth()I

    move-result p0

    int-to-float p0, p0

    const p1, 0x3ee66666    # 0.45f

    mul-float/2addr p0, p1

    const p1, 0x403ccccd    # 2.95f

    mul-float/2addr p2, p1

    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x41000000    # 8.0f

    mul-float/2addr p4, p1

    add-float/2addr p0, p4

    return p0

    :pswitch_5
    const/high16 p0, 0x42680000    # 58.0f

    mul-float/2addr p4, p0

    add-float/2addr p4, v0

    return p4

    :pswitch_6
    const/high16 p0, 0x42300000    # 44.0f

    mul-float/2addr p4, p0

    add-float/2addr p4, v0

    return p4

    :pswitch_7
    const/high16 p0, 0x41600000    # 14.0f

    mul-float/2addr p4, p0

    add-float/2addr p4, v0

    return p4

    :cond_6
    :goto_3
    return p3

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_5
        :pswitch_0
    .end packed-switch
.end method

.method private static measureVisibleSearchTabHeight(Lc/v;)I
    .locals 1

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/v;->t:Lc/w;

    invoke-static {p0, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->expectedTopBarHeightPx(Lc/v;Lc/w;)I

    move-result p0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method private static mediumFont()Landroid/graphics/Typeface;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sMediumTf:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sMediumTf:Landroid/graphics/Typeface;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sMediumTf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static migrateThemeOnce(Lf/a;)V
    .locals 4

    const-string v0, "d4t_hybrid_grid_v9"

    if-eqz p0, :cond_2

    iget-object v1, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lf/a;->b:Landroid/content/SharedPreferences;

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v1, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/TrainerDesignTokens;->applyDefaultTheme(Lg/a;)V

    invoke-virtual {v1}, Lg/a;->m()V

    iput-object v1, p0, Lf/a;->c:Lg/a;

    iget-object v2, p0, Lf/a;->b:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "theme_json"

    invoke-virtual {v1}, Lg/a;->o()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 v1, 0x1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static moveClassicNavPad(Lc/v;)V
    .locals 7

    if-eqz p0, :cond_6

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_6

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->refreshSafeMetrics(Landroid/content/Context;Landroid/view/WindowManager;Z)V

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v1

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    if-gtz v1, :cond_2

    const/high16 v1, 0x433a0000    # 186.0f

    invoke-static {v0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    :cond_2
    if-gtz v2, :cond_3

    const/high16 v2, 0x43000000    # 128.0f

    invoke-static {v0, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    :cond_3
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    invoke-static {p0, v5, v6, v1, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->computeClassicPadAnchorX(Lc/v;IIII)I

    move-result v4

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sget v6, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sub-int/2addr v6, v2

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v6, v0

    invoke-static {v5, v6}, Ljava/lang/Math;->max(II)I

    move-result v0

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sub-int/2addr v5, v1

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sub-int/2addr v5, v2

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    iget v5, p0, Lc/v;->z:I

    add-int/2addr v5, v4

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    iget v5, p0, Lc/v;->A:I

    add-int/2addr v5, v0

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sub-int v3, v1, v4

    iput v3, p0, Lc/v;->z:I

    sub-int v0, v2, v0

    iput v0, p0, Lc/v;->A:I

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    iget p0, p0, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne p0, v1, :cond_4

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    iget p0, p0, Landroid/view/WindowManager$LayoutParams;->y:I

    if-eq p0, v2, :cond_5

    :cond_4
    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    iput v1, p0, Landroid/view/WindowManager$LayoutParams;->x:I

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    iput v2, p0, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p0, v0, v1}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    :goto_1
    nop

    :cond_5
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method public static notifyAuxiliaryOverlayTouch()V
    .locals 2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastClassicPadTouchMs:J

    return-void
.end method

.method public static onAppHiddenChanged(Z)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    if-eqz p0, :cond_0

    const/16 p0, 0x8

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v1

    if-eq v1, p0, :cond_1

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public static onFooterTouch(Lc/l;Landroid/view/MotionEvent;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    if-eqz p1, :cond_b

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPaginatedFooter:Lc/l;

    if-ne p0, v1, :cond_b

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    const/4 v2, 0x1

    if-gt v1, v2, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v4, 0x2

    if-nez p1, :cond_3

    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_1

    sget p1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    if-le p1, v2, :cond_1

    sput v2, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    invoke-virtual {p0}, Lc/l;->invalidate()V

    return v2

    :cond_1
    sget-object p1, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_2

    sget p1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    if-ge p1, v1, :cond_2

    sput v4, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    invoke-virtual {p0}, Lc/l;->invalidate()V

    return v2

    :cond_2
    return v0

    :cond_3
    if-ne p1, v2, :cond_7

    sget p1, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    invoke-virtual {p0}, Lc/l;->invalidate()V

    if-ne p1, v2, :cond_4

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPrevRect:Landroid/graphics/RectF;

    invoke-virtual {v5, v1, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-eqz v5, :cond_4

    sget-object v5, Lcom/d4trainer/plus/TrainerUiStyle;->sPagePrevCb:Ljava/lang/Runnable;

    if-eqz v5, :cond_4

    invoke-virtual {p0}, Lc/l;->performClick()Z

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sPagePrevCb:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return v2

    :cond_4
    if-ne p1, v4, :cond_5

    sget-object v4, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterNextRect:Landroid/graphics/RectF;

    invoke-virtual {v4, v1, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_5

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageNextCb:Ljava/lang/Runnable;

    if-eqz v1, :cond_5

    invoke-virtual {p0}, Lc/l;->performClick()Z

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sPageNextCb:Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return v2

    :cond_5
    if-eqz p1, :cond_6

    move v0, v2

    :cond_6
    return v0

    :cond_7
    const/4 v1, 0x3

    if-ne p1, v1, :cond_9

    sget p1, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    if-eqz p1, :cond_8

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    invoke-virtual {p0}, Lc/l;->invalidate()V

    :cond_8
    return v2

    :cond_9
    sget p0, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    if-eqz p0, :cond_a

    move v0, v2

    :cond_a
    return v0

    :cond_b
    :goto_0
    return v0
.end method

.method public static onHeaderSearchClick(Lc/m;)V
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->hostFromHeader(Lc/m;)Lc/v;

    move-result-object v0

    if-eqz v0, :cond_4

    iget-object v1, v0, Lc/v;->n:Lc/C;

    if-nez v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->isCustomPanelVisible(Lc/v;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Lc/v;->o()V

    sget-boolean v1, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-nez v1, :cond_3

    iget-object v1, v0, Lc/v;->i:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, v0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->openInlineSearch(Lc/v;)V

    invoke-virtual {p0}, Lc/m;->invalidate()V

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v1, v0, Lc/v;->n:Lc/C;

    invoke-virtual {v1}, Lc/C;->c()V

    iget-object v1, v0, Lc/v;->n:Lc/C;

    invoke-virtual {v1}, Lc/C;->b()V

    iget-object v0, v0, Lc/v;->n:Lc/C;

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->collapseInlineSearch(Lc/C;)V

    invoke-virtual {p0}, Lc/m;->invalidate()V

    :goto_1
    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method public static onMenuDestroyed(Lc/v;)V
    .locals 4

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->clearFooterPagination()V

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->hide(Lc/v;)V

    const/4 v1, 0x0

    if-eqz p0, :cond_0

    iget-object v2, p0, Lc/v;->o:Lc/o;

    goto :goto_0

    :cond_0
    move-object v2, v1

    :goto_0
    invoke-static {v2}, Lcom/d4trainer/plus/TrainerHybridMenuView;->onDetached(Lc/o;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->detachClassicNavPad(Lc/v;)V

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sModalMenuAnchorActive:Z

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    sget-object v2, Lcom/d4trainer/plus/TrainerUiStyle;->OUTSIDE_CLOSE_RUNNABLE:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    if-ne v0, p0, :cond_2

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sPendingOutsideHost:Lc/v;

    :cond_2
    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedView:Landroid/view/View;

    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/d4trainer/plus/TrainerUiStyle;->sMenuOpenedMs:J

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchView:Landroid/view/View;

    sput-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->sOutsideTouchListener:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public static openInlineSearch(Lc/v;)V
    .locals 5

    if-eqz p0, :cond_b

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isCustomPanelVisible(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    iget-boolean v0, p0, Lc/v;->v:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0, v1}, Lc/v;->t(Z)V

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    iget-object v2, p0, Lc/v;->n:Lc/C;

    iget-object v3, v2, Lc/C;->b:Landroid/widget/LinearLayout;

    if-eqz v3, :cond_3

    iget-object v3, v2, Lc/C;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    iget-object v3, v2, Lc/C;->d:Landroid/widget/TextView;

    if-eqz v3, :cond_4

    iget-object v3, v2, Lc/C;->d:Landroid/widget/TextView;

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_4
    iget-object v3, v2, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    if-eqz v3, :cond_5

    iget-object v3, v2, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    :cond_5
    iget-object v3, v2, Lc/C;->g:Landroid/view/View;

    if-eqz v3, :cond_6

    iget-object v3, v2, Lc/C;->g:Landroid/view/View;

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    iget-object v1, v2, Lc/C;->k:Lc/t;

    if-eqz v1, :cond_7

    iget-object v1, v2, Lc/C;->k:Lc/t;

    invoke-virtual {v1, v0}, Lc/t;->a(Z)V

    :cond_7
    iget-object v1, v2, Lc/C;->c:Landroid/widget/EditText;

    if-eqz v1, :cond_8

    iget-object v1, v2, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setEnabled(Z)V

    iget-object v1, v2, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFocusable(Z)V

    iget-object v1, v2, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFocusableInTouchMode(Z)V

    iget-object v0, v2, Lc/C;->c:Landroid/widget/EditText;

    new-instance v1, Lcom/d4trainer/plus/TrainerUiStyle$1;

    invoke-direct {v1, v2}, Lcom/d4trainer/plus/TrainerUiStyle$1;-><init>(Lc/C;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    :cond_8
    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_9

    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->getVisibility()I

    move-result v0

    if-nez v0, :cond_9

    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0}, Lc/o;->requestLayout()V

    :cond_9
    iget-object v0, p0, Lc/v;->m:Lc/m;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/v;->m:Lc/m;

    invoke-virtual {v0}, Lc/m;->invalidate()V

    :cond_a
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_b
    :goto_0
    return-void
.end method

.method private static panelAlphaFromTheme(Lg/a;)I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerDesignTokens;->panelAlpha(Lg/a;)I

    move-result p0

    return p0
.end method

.method public static performMenuFeedback(Lc/v;)V
    .locals 6

    if-eqz p0, :cond_7

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    const-string v1, "haptics_enabled"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2, v2}, Landroid/widget/FrameLayout;->performHapticFeedback(II)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    nop

    :cond_1
    iget-object v0, p0, Lc/v;->c:Lf/a;

    const-string v1, "menu_sounds"

    invoke-virtual {v0, v1, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    :try_start_1
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sAudioManager:Landroid/media/AudioManager;

    if-nez v0, :cond_2

    iget-object p0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/media/AudioManager;

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sAudioManager:Landroid/media/AudioManager;

    :cond_2
    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sAudioManager:Landroid/media/AudioManager;

    if-eqz p0, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastRingerCheckMs:J

    const-wide/16 v4, 0x0

    cmp-long p0, v2, v4

    if-eqz p0, :cond_3

    sget-wide v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastRingerCheckMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x5dc

    cmp-long p0, v2, v4

    if-ltz p0, :cond_4

    :cond_3
    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sAudioManager:Landroid/media/AudioManager;

    invoke-virtual {p0}, Landroid/media/AudioManager;->getRingerMode()I

    move-result p0

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sCachedRingerMode:I

    sput-wide v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastRingerCheckMs:J

    :cond_4
    sget p0, Lcom/d4trainer/plus/TrainerUiStyle;->sCachedRingerMode:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_5

    sget-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sAudioManager:Landroid/media/AudioManager;

    const/4 v0, 0x0

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {p0, v0, v1}, Landroid/media/AudioManager;->playSoundEffect(IF)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_1

    :catch_1
    move-exception p0

    :cond_5
    :goto_1
    nop

    :cond_6
    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method public static polishHeaderPaint(Lc/m;Lc/w;)V
    .locals 1

    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/m;->g:Landroid/graphics/Paint;

    if-eqz v0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p1, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result p1

    iget-object p0, p0, Lc/m;->g:Landroid/graphics/Paint;

    const v0, 0x3fd33333    # 1.65f

    mul-float/2addr p1, v0

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {v0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static populateActiveCheatsView(Lc/v;)V
    .locals 12

    if-eqz p0, :cond_7

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lc/v;->e:Le/i;

    iget-object v1, v1, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/d;

    if-eqz v2, :cond_1

    iget v3, v2, Le/d;->f:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_1

    iget-boolean v3, v2, Le/d;->r:Z

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, v2, Le/d;->d:Ljava/lang/String;

    invoke-static {v3}, Lcom/d4trainer/plus/TrainerUiStyle;->isNonCheatSettingsSubmenu(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, v2, Le/d;->a:Ljava/lang/String;

    invoke-static {v3}, Lcom/d4trainer/plus/TrainerUiStyle;->isNonCheatItemId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const-string v3, "__active__"

    const/4 v4, 0x0

    if-nez v2, :cond_5

    new-instance v2, Le/b;

    const-string v5, "Disable All Active Cheats"

    const/4 v6, 0x3

    const-string v7, "__active_disable_all__"

    invoke-direct {v2, v7, v3, v5, v6}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    const-string v5, "__active__ > Disable All Active Cheats"

    iput-object v5, v2, Le/b;->e:Ljava/lang/String;

    sget-object v5, Le/j;->a:Le/j;

    invoke-virtual {v2, v5}, Le/b;->a(Le/j;)V

    const-string v5, "Turn off every currently active cheat toggle at once."

    iput-object v5, v2, Le/b;->h:Ljava/lang/String;

    new-instance v7, Le/d;

    invoke-direct {v7, v2}, Le/d;-><init>(Le/b;)V

    new-instance v2, Lcom/d4trainer/plus/TrainerUiStyle$2;

    invoke-direct {v2, v0, p0}, Lcom/d4trainer/plus/TrainerUiStyle$2;-><init>(Ljava/util/ArrayList;Lc/v;)V

    iput-object v2, v7, Le/d;->y:Le/a;

    new-instance v6, Le/h;

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x1

    const/4 v9, 0x0

    invoke-direct/range {v6 .. v11}, Le/h;-><init>(Le/d;ZZLjava/lang/String;I)V

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    move v5, v4

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_5

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Le/d;

    invoke-virtual {v2}, Ljava/util/HashSet;->clear()V

    invoke-virtual {p0, v6, v2}, Lc/v;->buildActiveRow(Le/d;Ljava/util/HashSet;)Le/h;

    move-result-object v6

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    iget-object v0, p0, Lc/v;->o:Lc/o;

    const-string v2, "No active cheats right now"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lc/o;->p(Ljava/lang/String;)V

    iget-object v0, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v0, v1, v4, v4}, Lc/o;->q(Ljava/util/List;II)V

    invoke-virtual {p0}, Lc/v;->z()V

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->n:Lc/C;

    iput-object v3, v0, Lc/C;->l:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->d()V

    :cond_6
    iget-object v0, p0, Lc/v;->o:Lc/o;

    iget v0, v0, Lc/o;->I:I

    iget-object v1, p0, Lc/v;->o:Lc/o;

    invoke-virtual {v1}, Lc/o;->k()Le/h;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lc/v;->y(ILe/h;)V

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->reclampMenuWindowIfOverflow(Lc/v;)V

    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method public static reclampMenuWindowIfOverflow(Lc/v;)V
    .locals 3

    if-eqz p0, :cond_4

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isModalOpen(Lc/v;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->computeMenuTargetXY(Lc/v;[IZ)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    aget v0, v0, v1

    sget-object v1, Lcom/d4trainer/plus/TrainerUiStyle;->TMP_MENU_XY:[I

    const/4 v2, 0x1

    aget v1, v1, v2

    iget-object v2, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    if-ne v0, v2, :cond_3

    iget-object v2, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v2, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    if-ne v1, v2, :cond_3

    return-void

    :cond_3
    iget-object v2, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v0, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    iget-object v1, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    iget-object p0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v1, p0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    nop

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private static refreshSafeMetrics(Landroid/content/Context;Landroid/view/WindowManager;Z)V
    .locals 1

    if-nez p2, :cond_0

    sget p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sget v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    if-le p2, v0, :cond_0

    sget p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sget v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    if-le p2, v0, :cond_0

    sget p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    if-lez p2, :cond_0

    sget p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    if-lez p2, :cond_0

    return-void

    :cond_0
    invoke-static {p0, p1}, La/i;->t(Landroid/content/Context;Landroid/view/WindowManager;)[I

    move-result-object p2

    const/4 v0, 0x0

    aget v0, p2, v0

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    const/4 v0, 0x1

    aget p2, p2, v0

    sput p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    invoke-static {p0, p1}, La/i;->u(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object p1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ld/h;->b()I

    move-result p2

    if-lez p2, :cond_1

    invoke-virtual {p1}, Ld/h;->a()I

    move-result p2

    if-lez p2, :cond_1

    iget p0, p1, Ld/h;->a:I

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    iget p0, p1, Ld/h;->b:I

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    iget p0, p1, Ld/h;->c:I

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    iget p0, p1, Ld/h;->d:I

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    goto :goto_0

    :cond_1
    const/high16 p1, 0x40800000    # 4.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    add-int/lit8 p1, p0, 0x1

    sget p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    sub-int/2addr p2, p0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    sput p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sget p2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    sub-int/2addr p2, p0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p0

    sput p0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    :goto_0
    return-void
.end method

.method private static regularFont()Landroid/graphics/Typeface;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sRegularTf:Landroid/graphics/Typeface;

    if-nez v0, :cond_0

    const-string v0, "sans-serif"

    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sRegularTf:Landroid/graphics/Typeface;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sRegularTf:Landroid/graphics/Typeface;

    return-object v0
.end method

.method public static resetCustomSize(Lc/v;)V
    .locals 2

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomWidthPct:I

    sput v0, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomLengthPct:I

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "custom_menu_width_pct"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "custom_menu_length_pct"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    if-eqz p0, :cond_1

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lc/v;->l()V

    :cond_1
    return-void
.end method

.method private static resolveEffectiveScreenHeightPx(Landroid/content/Context;)I
    .locals 5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sget v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-le v1, v2, :cond_2

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    if-lez v1, :cond_2

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    if-lez v1, :cond_2

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    sget v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    if-lt v1, v2, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v4

    :goto_0
    if-lt p0, v0, :cond_1

    move v2, v3

    goto :goto_1

    :cond_1
    move v2, v4

    :goto_1
    if-ne v1, v2, :cond_2

    sget v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sub-int/2addr v0, v1

    invoke-static {p0, v0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_2
    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    if-lez v1, :cond_5

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    if-lez v1, :cond_5

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    sget v2, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenW:I

    if-lt v1, v2, :cond_3

    move v1, v3

    goto :goto_2

    :cond_3
    move v1, v4

    :goto_2
    if-lt p0, v0, :cond_4

    goto :goto_3

    :cond_4
    move v3, v4

    :goto_3
    if-ne v1, v3, :cond_5

    sget v0, Lcom/d4trainer/plus/TrainerUiStyle;->sLastScreenH:I

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    return p0

    :cond_5
    return p0
.end method

.method public static resolveMenuWidthPx(Landroid/content/Context;IIFZ)I
    .locals 1

    if-eqz p0, :cond_2

    if-gtz p2, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p3, 0x435c0000    # 220.0f

    invoke-static {p0, p3}, La/i;->r(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p2, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    const/high16 p4, 0x41000000    # 8.0f

    invoke-static {p0, p4}, La/i;->r(Landroid/content/Context;F)I

    move-result p4

    sub-int p4, p2, p4

    invoke-static {p3, p4}, Ljava/lang/Math;->max(II)I

    move-result p4

    invoke-static {p4, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sAutoWidthPx:I

    sput p2, Lcom/d4trainer/plus/TrainerUiStyle;->sSizeSafeWPx:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->getCustomWidthPct(Landroid/content/Context;)I

    move-result p0

    const/16 p2, 0x14

    if-lt p0, p2, :cond_1

    const/16 v0, 0x64

    if-gt p0, v0, :cond_1

    sub-int/2addr p0, p2

    int-to-float p0, p0

    const/high16 p1, 0x42a00000    # 80.0f

    div-float/2addr p0, p1

    int-to-float p1, p3

    sub-int/2addr p4, p3

    int-to-float p2, p4

    mul-float/2addr p0, p2

    add-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    :cond_1
    return p1

    :cond_2
    :goto_0
    return p1
.end method

.method public static resolveRowTextColor(Lc/o;ZZ)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    iget-object v1, p0, Lc/o;->D:Lc/w;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lc/o;->D:Lc/w;

    iget-object v1, v1, Lc/w;->a:Lg/a;

    if-nez v1, :cond_0

    goto/16 :goto_7

    :cond_0
    iget-object p0, p0, Lc/o;->D:Lc/w;

    iget-object p0, p0, Lc/w;->a:Lg/a;

    if-nez p2, :cond_2

    iget p1, p0, Lg/a;->j:I

    if-eqz p1, :cond_1

    iget p0, p0, Lg/a;->j:I

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p0, p0, v0

    iget p0, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_0
    return p0

    :cond_2
    if-nez p1, :cond_4

    iget p1, p0, Lg/a;->i:I

    if-eqz p1, :cond_3

    iget p0, p0, Lg/a;->i:I

    goto :goto_1

    :cond_3
    sget-object p0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p0, p0, v0

    iget p0, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_1
    return p0

    :cond_4
    iget p1, p0, Lg/a;->m:I

    if-eqz p1, :cond_5

    iget p1, p0, Lg/a;->m:I

    goto :goto_2

    :cond_5
    iget p1, p0, Lg/a;->i:I

    :goto_2
    iget p2, p0, Lg/a;->h:I

    if-eqz p2, :cond_6

    iget p2, p0, Lg/a;->h:I

    goto :goto_3

    :cond_6
    sget-object p2, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p2, p2, v0

    iget p2, p2, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_3
    const/16 v1, 0xff

    invoke-static {p2, v1}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result p2

    sget-boolean v1, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheValid:Z

    if-eqz v1, :cond_7

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheSel:I

    if-ne v1, p1, :cond_7

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheBg:I

    if-ne v1, p2, :cond_7

    sget-boolean p2, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheOk:Z

    goto :goto_5

    :cond_7
    invoke-static {p1, p2}, La/i;->o(II)D

    move-result-wide v1

    const-wide v3, 0x4001333333333333L    # 2.15

    cmpl-double v1, v1, v3

    const/4 v2, 0x1

    if-ltz v1, :cond_8

    move v1, v2

    goto :goto_4

    :cond_8
    move v1, v0

    :goto_4
    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheSel:I

    sput p2, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheBg:I

    sput-boolean v1, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheOk:Z

    sput-boolean v2, Lcom/d4trainer/plus/TrainerUiStyle;->sContrastCacheValid:Z

    move p2, v1

    :goto_5
    if-eqz p2, :cond_9

    goto :goto_6

    :cond_9
    iget p1, p0, Lg/a;->i:I

    if-eqz p1, :cond_a

    iget p1, p0, Lg/a;->i:I

    goto :goto_6

    :cond_a
    sget-object p0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object p0, p0, v0

    iget p1, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_6
    return p1

    :cond_b
    :goto_7
    sget-object p0, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    if-eqz p2, :cond_c

    aget-object p0, p0, v0

    iget p0, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    goto :goto_8

    :cond_c
    aget-object p0, p0, v0

    iget p0, p0, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_8
    return p0
.end method

.method private static resolveSubmenuHeaderSubtitle(Lc/v;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->i:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Results for "

    const-string v0, "Hasil untuk "

    invoke-static {p1, v0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lc/v;->i:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "\""

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-string v0, ""

    if-eqz p0, :cond_1

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object p0, p0, Lc/v;->h:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    const-string v1, "vehicle_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "Spawn, Mods & Handling"

    const-string p1, "Spawn & Mod Kendaraan"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const-string v1, "veh_spawner"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p0, "Spawn & Categories"

    const-string p1, "Spawn & Kategori Mobil"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const-string v1, "veh_categories"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p0, "Browse by category"

    const-string p1, "Pilih kategori kendaraan"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    const-string v1, "veh_cat_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string p0, "Vehicle catalog"

    const-string p1, "Daftar kendaraan"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    const-string v1, "veh_addons"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string p0, "Add-On vehicles"

    const-string p1, "Daftar Add-On"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    const-string v1, "veh_manage_cars"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string p0, "Manage add-on list"

    const-string p1, "Kelola daftar mobil"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    const-string v1, "player_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string p0, "Stats, God Mode & Skins"

    const-string p1, "Statistik, Kebal & Skin"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    const-string v1, "teleport_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_9

    const-string p0, "Waypoint, IPL & Saved"

    const-string p1, "Waypoint, IPL & Posisi"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    const-string v1, "weapon_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_a

    const-string p0, "Weapons, Ammo & Mods"

    const-string p1, "Senjata, Peluru & Mod"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    const-string v1, "weather_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string p0, "Weather, Snow & Gravity"

    const-string p1, "Cuaca, Salju & Gravitasi"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    const-string v1, "time_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_c

    const-string p0, "Clock & Time Scale"

    const-string p1, "Jam & Skala Waktu"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_c
    const-string v1, "spooner_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string p0, "Peds, Vehicles & Props"

    const-string p1, "Ped, Kendaraan & Objek"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    const-string v1, "misc_ops"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_e

    const-string p0, "HUD, Radio & Utilities"

    const-string p1, "HUD, Radio & Utilitas"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    const-string v1, "settings"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string p0, "Themes, Layout & Controls"

    const-string p1, "Tema, Tata Letak & Kontrol"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    const-string v1, "settings_themes"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const-string p0, "8 Modern Themes"

    const-string p1, "8 Tema Modern"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    if-eqz p1, :cond_11

    const-string p0, "Main > "

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_11

    const/4 p0, 0x7

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, " > "

    const-string v0, " \u203a "

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    if-eqz p1, :cond_12

    goto :goto_1

    :cond_12
    move-object p1, v0

    :goto_1
    return-object p1
.end method

.method public static rootCategorySubtitleForId(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 1

    const-string p1, ""

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    :cond_1
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "main_weather"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x5

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "main_vehicle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x2

    goto :goto_1

    :sswitch_2
    const-string v0, "main_teleport"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x3

    goto :goto_1

    :sswitch_3
    const-string v0, "main_players"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x1

    goto :goto_1

    :sswitch_4
    const-string v0, "main_time"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x6

    goto :goto_1

    :sswitch_5
    const-string v0, "main_misc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x9

    goto :goto_1

    :sswitch_6
    const-string v0, "main_settings"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0xa

    goto :goto_1

    :sswitch_7
    const-string v0, "main_weapon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x4

    goto :goto_1

    :sswitch_8
    const-string v0, "ext_main_world"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x7

    goto :goto_1

    :sswitch_9
    const-string v0, "main_player"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    goto :goto_1

    :sswitch_a
    const-string v0, "main_spooner"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/16 p0, 0x8

    goto :goto_1

    :goto_0
    const/4 p0, -0x1

    :goto_1
    packed-switch p0, :pswitch_data_0

    return-object p1

    :pswitch_0
    const-string p0, "Themes, Layout, Gamepad"

    const-string p1, "Tema, Tata Letak, Pad"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_1
    const-string p0, "HUD, Radio, Tools"

    const-string p1, "HUD, Radio, Utilitas"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_2
    const-string p0, "Ped, Vehicle, Object"

    invoke-static {p0, p0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_3
    const-string p0, "Traffic, Peds, Gravity"

    const-string p1, "Lalu Lintas, Gravitasi"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_4
    const-string p0, "Clock, Freeze, Sync"

    const-string p1, "Jam, Bekukan, Sinkron"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_5
    const-string p0, "Weather, Snow, Wind"

    const-string p1, "Cuaca, Salju, Angin"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_6
    const-string p0, "Give Weapon, Ammo"

    const-string p1, "Senjata, Peluru, Aim"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_7
    const-string p0, "Waypoint, IPL, Saved"

    const-string p1, "Waypoint, IPL, Posisi"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_8
    const-string p0, "Spawn, Add-On, Nitro"

    invoke-static {p0, p0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :pswitch_9
    const-string p0, "God Mode, Wanted, Skins"

    const-string p1, "Kebal, Bintang, Skin"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x51c26908 -> :sswitch_a
        -0x314a9fd9 -> :sswitch_9
        -0x285d8d96 -> :sswitch_8
        -0x25bb789e -> :sswitch_7
        -0x23a2b817 -> :sswitch_6
        -0xef97c4e -> :sswitch_5
        -0xef64e6d -> :sswitch_4
        0x7f6a52c -> :sswitch_3
        0x35c782f1 -> :sswitch_2
        0x39c572a6 -> :sswitch_1
        0x6e4e1b6e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_9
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

.method public static setCustomLengthPct(Lc/v;I)V
    .locals 2

    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x14

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomLengthPct:I

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "custom_menu_length_pct"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    if-eqz p0, :cond_1

    iget-boolean p1, p0, Lc/v;->u:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lc/v;->l()V

    :cond_1
    return-void
.end method

.method public static setCustomWidthPct(Lc/v;I)V
    .locals 2

    const/16 v0, 0x64

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x14

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sCustomWidthPct:I

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->c:Lf/a;

    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "custom_menu_width_pct"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    if-eqz p0, :cond_1

    iget-boolean p1, p0, Lc/v;->u:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lc/v;->l()V

    :cond_1
    return-void
.end method

.method public static setFooterPagination(Lc/l;IILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 1

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sPaginatedFooter:Lc/l;

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageCur:I

    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sPageTotal:I

    sput-object p3, Lcom/d4trainer/plus/TrainerUiStyle;->sPagePrevCb:Ljava/lang/Runnable;

    sput-object p4, Lcom/d4trainer/plus/TrainerUiStyle;->sPageNextCb:Ljava/lang/Runnable;

    const/4 p1, 0x0

    sput p1, Lcom/d4trainer/plus/TrainerUiStyle;->sFooterPressedBtn:I

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lc/l;->invalidate()V

    :cond_0
    return-void
.end method

.method public static showModalDialog(Lc/v;Landroid/widget/LinearLayout;Z)V
    .locals 7

    if-eqz p0, :cond_6

    iget-object v0, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-eqz v0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    :goto_0
    sget-boolean v1, Lcom/d4trainer/plus/TrainerUiStyle;->sModalMenuAnchorActive:Z

    const/4 v2, 0x1

    if-nez v1, :cond_2

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->x:I

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sModalSavedMenuX:I

    iget-object v1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iget v1, v1, Landroid/view/WindowManager$LayoutParams;->y:I

    sput v1, Lcom/d4trainer/plus/TrainerUiStyle;->sModalSavedMenuY:I

    sput-boolean v2, Lcom/d4trainer/plus/TrainerUiStyle;->sModalMenuAnchorActive:Z

    iget-object v1, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sModalSavedMenuX:I

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    iget-object v1, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sModalSavedMenuY:I

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->detachClassicNavPad(Lc/v;)V

    iget-object v1, p0, Lc/v;->b:Landroid/view/WindowManager;

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->refreshSafeMetrics(Landroid/content/Context;Landroid/view/WindowManager;Z)V

    sget v1, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sget v3, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sub-int/2addr v1, v3

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x43700000    # 240.0f

    invoke-static {v0, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    sub-int/2addr v1, v3

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v3, 0x43d20000    # 420.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    instance-of v5, v4, Landroid/view/ViewGroup;

    if-eqz v5, :cond_3

    check-cast v4, Landroid/view/ViewGroup;

    invoke-virtual {v4, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_3
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v4, v0}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    const/4 v6, -0x2

    invoke-direct {v2, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    invoke-direct {p1, v1, v6, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v3, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iget-object v1, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    iget-object v1, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v4, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object p1, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    iget-object p1, p0, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->bringToFront()V

    iput-boolean p2, p0, Lc/v;->w:Z

    iget-object p1, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v5, p1, Landroid/view/WindowManager$LayoutParams;->width:I

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v5, p1, Landroid/view/WindowManager$LayoutParams;->height:I

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    iput v1, p1, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz p2, :cond_4

    const/16 v0, 0x120

    goto :goto_1

    :cond_4
    const/16 v0, 0x128

    :goto_1
    iput v0, p1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object p1, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    if-eqz p2, :cond_5

    const/16 p2, 0x14

    goto :goto_2

    :cond_5
    const/16 p2, 0x20

    :goto_2
    iput p2, p1, Landroid/view/WindowManager$LayoutParams;->softInputMode:I

    :try_start_0
    iget-object p1, p0, Lc/v;->b:Landroid/view/WindowManager;

    iget-object p2, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    iget-object p0, p0, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {p1, p2, p0}, Landroid/view/WindowManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception p0

    :goto_3
    nop

    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method public static styleCategoryChips(Lc/C;)V
    .locals 22

    move-object/from16 v0, p0

    if-eqz v0, :cond_28

    iget-object v1, v0, Lc/C;->j:Lc/w;

    if-eqz v1, :cond_28

    iget-object v1, v0, Lc/C;->i:Ljava/util/ArrayList;

    if-eqz v1, :cond_28

    iget-object v1, v0, Lc/C;->h:Ljava/util/ArrayList;

    if-nez v1, :cond_0

    goto/16 :goto_17

    :cond_0
    invoke-virtual {v0}, Lc/C;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, v0, Lc/C;->j:Lc/w;

    iget-object v3, v2, Lc/w;->a:Lg/a;

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    iget-object v3, v2, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->n:I

    if-eqz v3, :cond_1

    iget-object v3, v2, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->n:I

    goto :goto_0

    :cond_1
    sget-object v3, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v3, v3, v4

    iget v3, v3, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->hostFromBar(Lc/C;)Lc/v;

    move-result-object v5

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerUiStyle;->isCustomPanelVisible(Lc/v;)Z

    move-result v6

    iget-object v7, v0, Lc/C;->c:Landroid/widget/EditText;

    if-eqz v7, :cond_2

    iget-object v7, v0, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v7

    if-eqz v7, :cond_2

    iget-object v7, v0, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v7}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    const/4 v7, 0x1

    goto :goto_1

    :cond_2
    move v7, v4

    :goto_1
    if-nez v6, :cond_4

    sget-boolean v9, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-nez v9, :cond_3

    if-eqz v7, :cond_4

    :cond_3
    const/4 v7, 0x1

    goto :goto_2

    :cond_4
    move v7, v4

    :goto_2
    nop

    iget-object v9, v0, Lc/C;->b:Landroid/widget/LinearLayout;

    const/16 v10, 0x8

    if-eqz v9, :cond_6

    if-eqz v7, :cond_5

    move v9, v4

    goto :goto_3

    :cond_5
    move v9, v10

    :goto_3
    iget-object v11, v0, Lc/C;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v11}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v11

    if-eq v11, v9, :cond_6

    iget-object v11, v0, Lc/C;->b:Landroid/widget/LinearLayout;

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v9, 0x1

    goto :goto_4

    :cond_6
    move v9, v4

    :goto_4
    iget-object v11, v0, Lc/C;->d:Landroid/widget/TextView;

    if-eqz v11, :cond_8

    if-eqz v7, :cond_7

    move v11, v4

    goto :goto_5

    :cond_7
    move v11, v10

    :goto_5
    iget-object v12, v0, Lc/C;->d:Landroid/widget/TextView;

    invoke-virtual {v12}, Landroid/widget/TextView;->getVisibility()I

    move-result v12

    if-eq v12, v11, :cond_8

    iget-object v12, v0, Lc/C;->d:Landroid/widget/TextView;

    invoke-virtual {v12, v11}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_8
    if-nez v6, :cond_9

    if-nez v7, :cond_9

    iget-object v6, v0, Lc/C;->l:Ljava/lang/String;

    invoke-static {v6}, Lcom/d4trainer/plus/TrainerUiStyle;->isRootTabId(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_9

    const/4 v6, 0x1

    goto :goto_6

    :cond_9
    move v6, v4

    :goto_6
    iget-object v11, v0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    if-eqz v11, :cond_b

    if-eqz v6, :cond_a

    move v11, v4

    goto :goto_7

    :cond_a
    move v11, v10

    :goto_7
    iget-object v12, v0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v12}, Landroid/widget/HorizontalScrollView;->getVisibility()I

    move-result v12

    if-eq v12, v11, :cond_b

    iget-object v9, v0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v9, v11}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    const/4 v9, 0x1

    :cond_b
    iget-object v11, v0, Lc/C;->g:Landroid/view/View;

    if-eqz v11, :cond_e

    if-nez v7, :cond_c

    if-eqz v6, :cond_d

    :cond_c
    move v10, v4

    :cond_d
    iget-object v7, v0, Lc/C;->g:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-eq v7, v10, :cond_e

    iget-object v7, v0, Lc/C;->g:Landroid/view/View;

    invoke-virtual {v7, v10}, Landroid/view/View;->setVisibility(I)V

    const/4 v9, 0x1

    :cond_e
    if-eqz v9, :cond_f

    if-eqz v5, :cond_f

    iget-object v7, v5, Lc/v;->o:Lc/o;

    if-eqz v7, :cond_f

    iget-object v7, v5, Lc/v;->o:Lc/o;

    invoke-virtual {v7}, Lc/o;->getVisibility()I

    move-result v7

    if-nez v7, :cond_f

    iget-object v7, v5, Lc/v;->o:Lc/o;

    invoke-virtual {v7}, Lc/o;->requestLayout()V

    :cond_f
    if-nez v6, :cond_10

    return-void

    :cond_10
    const/high16 v6, 0x40200000    # 2.5f

    invoke-static {v1, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, 0x3

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v1, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v9, 0x40800000    # 4.0f

    invoke-static {v1, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v9, v2, Lc/w;->a:Lg/a;

    if-eqz v9, :cond_11

    iget-object v9, v2, Lc/w;->a:Lg/a;

    iget v9, v9, Lg/a;->d:I

    if-eqz v9, :cond_11

    iget-object v9, v2, Lc/w;->a:Lg/a;

    iget v9, v9, Lg/a;->d:I

    goto :goto_8

    :cond_11
    sget-object v9, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v9, v9, v4

    iget v9, v9, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_8
    iget-object v10, v2, Lc/w;->a:Lg/a;

    if-eqz v10, :cond_12

    iget-object v10, v2, Lc/w;->a:Lg/a;

    iget v10, v10, Lg/a;->j:I

    if-eqz v10, :cond_12

    iget-object v10, v2, Lc/w;->a:Lg/a;

    iget v10, v10, Lg/a;->j:I

    goto :goto_9

    :cond_12
    sget-object v10, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v10, v10, v4

    iget v10, v10, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_9
    invoke-static {v2, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v2

    const/high16 v11, 0x41580000    # 13.5f

    mul-float/2addr v11, v2

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    const/high16 v12, 0x40900000    # 4.5f

    mul-float/2addr v12, v2

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iget-object v13, v0, Lc/C;->i:Ljava/util/ArrayList;

    invoke-virtual {v13}, Ljava/util/ArrayList;->size()I

    move-result v13

    iget-object v14, v0, Lc/C;->h:Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v14

    invoke-static {v13, v14}, Ljava/lang/Math;->min(II)I

    move-result v13

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v14

    const/high16 v15, 0x41480000    # 12.5f

    mul-float/2addr v15, v2

    move v8, v4

    :goto_a
    if-ge v8, v13, :cond_27

    iget-object v4, v0, Lc/C;->i:Ljava/util/ArrayList;

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    move-object/from16 v17, v5

    iget-object v5, v0, Lc/C;->h:Ljava/util/ArrayList;

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lc/B;

    if-eqz v5, :cond_13

    move/from16 v18, v8

    iget-object v8, v5, Lc/B;->a:Ljava/lang/String;

    if-eqz v8, :cond_14

    iget-object v8, v5, Lc/B;->a:Ljava/lang/String;

    move/from16 v19, v13

    iget-object v13, v0, Lc/C;->l:Ljava/lang/String;

    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_15

    const/4 v8, 0x1

    goto :goto_b

    :cond_13
    move/from16 v18, v8

    :cond_14
    move/from16 v19, v13

    :cond_15
    const/4 v8, 0x0

    :goto_b
    if-eqz v5, :cond_16

    iget-object v13, v5, Lc/B;->a:Ljava/lang/String;

    iget-object v0, v5, Lc/B;->b:Ljava/lang/String;

    invoke-static {v13, v0, v14}, Lcom/d4trainer/plus/TrainerUiStyle;->chipLabelFor(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_16

    invoke-virtual {v4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v13

    invoke-interface {v13}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_16

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_16
    invoke-virtual {v4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v13, v0, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v20, v8

    const/high16 v8, 0x3f800000    # 1.0f

    if-eqz v13, :cond_18

    iget v13, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-nez v13, :cond_18

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    iget v13, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    cmpl-float v13, v13, v8

    if-nez v13, :cond_18

    iget v0, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eqz v0, :cond_17

    goto :goto_c

    :cond_17
    move/from16 v21, v14

    const/4 v14, 0x0

    goto :goto_d

    :cond_18
    :goto_c
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    move/from16 v21, v14

    const/4 v14, 0x0

    invoke-direct {v0, v14, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v14, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_d
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setMinWidth(I)V

    const/16 v0, 0x11

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v4, v1, v14, v1, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz v20, :cond_19

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->boldFont()Landroid/graphics/Typeface;

    move-result-object v0

    goto :goto_e

    :cond_19
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->mediumFont()Landroid/graphics/Typeface;

    move-result-object v0

    :goto_e
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v0, 0x0

    if-eqz v5, :cond_1a

    iget-object v8, v5, Lc/B;->a:Ljava/lang/String;

    goto :goto_f

    :cond_1a
    move-object v8, v0

    :goto_f
    invoke-static {v8}, Lcom/d4trainer/plus/TrainerUiStyle;->tabIconFor(Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_22

    const-string v13, "__active__"

    iget-object v5, v5, Lc/B;->a:Ljava/lang/String;

    invoke-virtual {v13, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1d

    if-nez v20, :cond_1c

    invoke-static/range {v17 .. v17}, Lcom/d4trainer/plus/TrainerHybridMenuView;->hasAnyActiveFeature(Lc/v;)Z

    move-result v5

    if-eqz v5, :cond_1b

    goto :goto_10

    :cond_1b
    move v5, v10

    goto :goto_11

    :cond_1c
    :goto_10
    move v5, v3

    goto :goto_11

    :cond_1d
    if-eqz v20, :cond_1e

    move v5, v3

    goto :goto_11

    :cond_1e
    move v5, v10

    :goto_11
    invoke-virtual {v4}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v13

    if-eqz v13, :cond_1f

    const/16 v16, 0x0

    aget-object v14, v13, v16

    instance-of v14, v14, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;

    if-eqz v14, :cond_1f

    aget-object v14, v13, v16

    check-cast v14, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;

    invoke-static {v14}, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->-$$Nest$fgeticonId(Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;)I

    move-result v14

    if-ne v14, v8, :cond_1f

    aget-object v8, v13, v16

    check-cast v8, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;

    goto :goto_12

    :cond_1f
    new-instance v14, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;

    invoke-direct {v14, v8, v11, v2, v5}, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;-><init>(IIFI)V

    move-object v8, v14

    :goto_12
    invoke-virtual {v8, v5}, Lcom/d4trainer/plus/TrainerUiStyle$TabIconDrawable;->setIconColor(I)V

    if-eqz v13, :cond_20

    const/16 v16, 0x0

    aget-object v5, v13, v16

    if-eq v5, v8, :cond_21

    goto :goto_13

    :cond_20
    const/16 v16, 0x0

    :goto_13
    invoke-virtual {v4, v8, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    :cond_21
    goto :goto_14

    :cond_22
    const/16 v16, 0x0

    invoke-virtual {v4, v0, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    :goto_14
    if-eqz v20, :cond_25

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    instance-of v8, v5, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;

    if-eqz v8, :cond_23

    move-object v0, v5

    check-cast v0, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;

    goto :goto_15

    :cond_23
    new-instance v8, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;-><init>(Lcom/d4trainer/plus/TrainerUiStyle-IA;)V

    move-object v0, v8

    :goto_15
    invoke-virtual {v0, v3, v6, v7}, Lcom/d4trainer/plus/TrainerUiStyle$TabUnderlineDrawable;->setStyle(III)V

    if-eq v5, v0, :cond_24

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_24
    goto :goto_16

    :cond_25
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v4}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    if-eqz v5, :cond_26

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_26
    :goto_16
    add-int/lit8 v8, v18, 0x1

    move-object/from16 v0, p0

    move/from16 v4, v16

    move-object/from16 v5, v17

    move/from16 v13, v19

    move/from16 v14, v21

    goto/16 :goto_a

    :cond_27
    return-void

    :cond_28
    :goto_17
    return-void
.end method

.method public static stylePanelContainer(Landroid/widget/LinearLayout;Lc/w;)V
    .locals 6

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p1, Lc/w;->l:I

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    instance-of v4, v3, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v4, :cond_1

    check-cast v3, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    :cond_1
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    :goto_0
    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v3, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->setClipToOutline(Z)V

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    nop

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    instance-of v5, v2, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v5, :cond_2

    check-cast v2, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_1

    :cond_2
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    :goto_1
    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object v1, p1, Lc/w;->a:Lg/a;

    if-eqz v1, :cond_3

    iget-object v1, p1, Lc/w;->a:Lg/a;

    iget v1, v1, Lg/a;->n:I

    if-eqz v1, :cond_3

    iget-object v1, p1, Lc/w;->a:Lg/a;

    iget v1, v1, Lg/a;->n:I

    goto :goto_2

    :cond_3
    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v1, v1, v4

    iget v1, v1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_2
    iget-object p1, p1, Lc/w;->a:Lg/a;

    invoke-static {p1, v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result p1

    const/16 v4, 0xff

    invoke-static {v1, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v1

    const v4, 0x3e75c28f    # 0.24f

    invoke-static {p1, v1, v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->blendColor(IIF)I

    move-result p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {v2, v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    return-void

    :cond_4
    :goto_3
    return-void
.end method

.method public static styleSearchBox(Lc/C;Lc/w;)V
    .locals 9

    if-eqz p0, :cond_e

    if-eqz p1, :cond_e

    iget-object v0, p0, Lc/C;->b:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {p0}, Lc/C;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p1, Lc/w;->a:Lg/a;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p1, Lc/w;->a:Lg/a;

    iget v1, v1, Lg/a;->n:I

    if-eqz v1, :cond_1

    iget-object v1, p1, Lc/w;->a:Lg/a;

    iget v1, v1, Lg/a;->n:I

    goto :goto_0

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v1, v1, v2

    iget v1, v1, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    iget-object v3, p1, Lc/w;->a:Lg/a;

    if-eqz v3, :cond_2

    iget-object v3, p1, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->h:I

    if-eqz v3, :cond_2

    iget-object v3, p1, Lc/w;->a:Lg/a;

    iget v3, v3, Lg/a;->h:I

    goto :goto_1

    :cond_2
    sget-object v3, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v3, v3, v2

    iget v3, v3, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_1
    iget-object v4, p1, Lc/w;->a:Lg/a;

    invoke-static {v4}, Lcom/d4trainer/plus/TrainerUiStyle;->panelAlphaFromTheme(Lg/a;)I

    move-result v4

    invoke-static {v3, v4}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v3

    invoke-virtual {p0, v3}, Lc/C;->setBackgroundColor(I)V

    iget-object v3, p0, Lc/C;->c:Landroid/widget/EditText;

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    iget-object v3, p0, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    if-eqz v3, :cond_3

    iget-object v3, p0, Lc/C;->c:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    move v3, v4

    goto :goto_2

    :cond_3
    move v3, v2

    :goto_2
    sget-boolean v5, Lcom/d4trainer/plus/TrainerUiStyle;->sInlineSearchOpen:Z

    if-nez v5, :cond_5

    if-eqz v3, :cond_4

    goto :goto_3

    :cond_4
    move v3, v2

    goto :goto_4

    :cond_5
    :goto_3
    move v3, v4

    :goto_4
    iget-object v5, p0, Lc/C;->b:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    if-eqz v3, :cond_6

    move v7, v2

    goto :goto_5

    :cond_6
    move v7, v6

    :goto_5
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v5, p0, Lc/C;->d:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    iget-object v5, p0, Lc/C;->d:Landroid/widget/TextView;

    if-eqz v3, :cond_7

    move v6, v2

    :cond_7
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_8
    iget v3, p1, Lc/w;->l:I

    if-gtz v3, :cond_9

    const/4 v3, 0x0

    goto :goto_6

    :cond_9
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v3

    iget v5, p1, Lc/w;->l:I

    int-to-float v5, v5

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    :goto_6
    iget-object v5, p0, Lc/C;->b:Landroid/widget/LinearLayout;

    iget-object v6, p1, Lc/w;->a:Lg/a;

    invoke-static {v6}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v0, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v4, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/16 v8, 0x66

    invoke-static {v1, v8}, Lcom/d4trainer/plus/TrainerUiStyle;->withAlpha(II)I

    move-result v1

    invoke-static {v5, v6, v3, v7, v1}, Lcom/d4trainer/perf/PerfRuntime;->reuseGradientDrawable(Landroid/view/View;IFII)V

    iget-object v1, p0, Lc/C;->c:Landroid/widget/EditText;

    if-eqz v1, :cond_a

    iget-object v1, p0, Lc/C;->c:Landroid/widget/EditText;

    const-string v3, "Search features..."

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lc/C;->c:Landroid/widget/EditText;

    invoke-static {p1, p0}, Lcom/d4trainer/plus/TrainerUiStyle;->dpScale(Lc/w;Landroid/view/View;)F

    move-result v3

    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v3, v5

    invoke-virtual {v1, v2, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    :cond_a
    iget-object v1, p0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    if-eqz v1, :cond_b

    iget-object v1, p0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v4}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    iget-object v1, p0, Lc/C;->e:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v2, v2, v2, v2}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    :cond_b
    iget-object v1, p0, Lc/C;->f:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_c

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iget-object v1, p0, Lc/C;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v2, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v0, p0, Lc/C;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    if-eqz v0, :cond_c

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    const/4 v3, -0x1

    if-eq v1, v3, :cond_c

    iput v3, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    iget-object v1, p0, Lc/C;->f:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    iget-object v0, p0, Lc/C;->g:Landroid/view/View;

    if-eqz v0, :cond_d

    iget-object p0, p0, Lc/C;->g:Landroid/view/View;

    iget-object p1, p1, Lc/w;->a:Lg/a;

    invoke-static {p1, v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_d
    return-void

    :cond_e
    :goto_7
    return-void
.end method

.method public static syncClassicNavPad(Lc/v;)V
    .locals 12

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Lc/v;->getClassicPad()Landroid/widget/LinearLayout;

    move-result-object v0

    iget-boolean v1, p0, Lc/v;->u:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lc/v;->v:Z

    if-nez v1, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->isModalOpen(Lc/v;)Z

    move-result v1

    if-nez v1, :cond_2

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-boolean v1, v1, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-nez v1, :cond_2

    :cond_1
    if-eqz v0, :cond_2

    iget-object v1, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/v;->c:Lf/a;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/v;->c:Lf/a;

    const-string v3, "classic_nav"

    invoke-virtual {v1, v3, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    if-nez v1, :cond_3

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->detachClassicNavPad(Lc/v;)V

    return-void

    :cond_3
    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v1, :cond_4

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    goto :goto_1

    :cond_4
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v1

    :goto_1
    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_5

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadInner:Landroid/widget/LinearLayout;

    if-ne v3, v0, :cond_5

    sget-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;

    iget-object v4, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-ne v3, v4, :cond_5

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->moveClassicNavPad(Lc/v;)V

    return-void

    :cond_5
    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->detachClassicNavPad(Lc/v;)V

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-eqz v4, :cond_6

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_6
    new-instance v3, Lcom/d4trainer/plus/TrainerUiStyle$5;

    invoke-direct {v3, v1}, Lcom/d4trainer/plus/TrainerUiStyle$5;-><init>(Landroid/content/Context;)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    nop

    new-instance v6, Landroid/view/WindowManager$LayoutParams;

    const/16 v10, 0x128

    const/4 v11, -0x3

    const/4 v7, -0x2

    const/4 v8, -0x2

    const/16 v9, 0x7f6

    invoke-direct/range {v6 .. v11}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    const v4, 0x800033

    iput v4, v6, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v4, p0, Lc/v;->b:Landroid/view/WindowManager;

    invoke-static {v1, v4, v2}, Lcom/d4trainer/plus/TrainerUiStyle;->refreshSafeMetrics(Landroid/content/Context;Landroid/view/WindowManager;Z)V

    const/high16 v2, 0x433a0000    # 186.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x43000000    # 128.0f

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    sget v8, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sget v9, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    invoke-static {p0, v8, v9, v2, v7}, Lcom/d4trainer/plus/TrainerUiStyle;->computeClassicPadAnchorX(Lc/v;IIII)I

    move-result v7

    sget v8, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sget v9, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sub-int/2addr v9, v4

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    sub-int/2addr v9, v1

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v1

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    sget v8, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeR:I

    sub-int/2addr v8, v2

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v2

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    sget v8, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeB:I

    sub-int/2addr v8, v4

    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v4

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeL:I

    iget v8, p0, Lc/v;->z:I

    add-int/2addr v8, v7

    invoke-static {v8, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    sget v5, Lcom/d4trainer/plus/TrainerUiStyle;->sLastSafeT:I

    iget v8, p0, Lc/v;->A:I

    add-int/2addr v8, v1

    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    sub-int v5, v2, v7

    iput v5, p0, Lc/v;->z:I

    sub-int v1, v4, v1

    iput v1, p0, Lc/v;->A:I

    iput v2, v6, Landroid/view/WindowManager$LayoutParams;->x:I

    iput v4, v6, Landroid/view/WindowManager$LayoutParams;->y:I

    :try_start_0
    iget-object v1, p0, Lc/v;->b:Landroid/view/WindowManager;

    invoke-interface {v1, v3, v6}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v3, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWrap:Landroid/widget/FrameLayout;

    sput-object v0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadInner:Landroid/widget/LinearLayout;

    sput-object v6, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadParams:Landroid/view/WindowManager$LayoutParams;

    iget-object p0, p0, Lc/v;->b:Landroid/view/WindowManager;

    sput-object p0, Lcom/d4trainer/plus/TrainerUiStyle;->sClassicPadWm:Landroid/view/WindowManager;
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->removeAllViews()V

    :goto_2
    return-void
.end method

.method private static tabIconFor(Ljava/lang/String;)I
    .locals 1

    const-string v0, "__favourites__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 p0, 0x16

    return p0

    :cond_0
    const-string v0, "__active__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 p0, 0x17

    return p0

    :cond_1
    const-string v0, "__recents__"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    const/4 p0, 0x7

    return p0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method public static uiScaleOf(Lc/v;)F
    .locals 2

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->t:Lc/w;

    iget v0, v0, Lc/w;->b:F

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_0

    iget-object p0, p0, Lc/v;->t:Lc/w;

    iget p0, p0, Lc/w;->b:F

    return p0

    :cond_0
    const/high16 p0, 0x3f800000    # 1.0f

    return p0
.end method

.method private static withAlpha(II)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result p0

    return p0
.end method
