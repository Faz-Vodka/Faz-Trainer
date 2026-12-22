.class public final Lcom/d4trainer/plus/CarAddOnPanel;
.super Ljava/lang/Object;
.source "CarAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;,
        Lcom/d4trainer/plus/CarAddOnPanel$Palette;,
        Lcom/d4trainer/plus/CarAddOnPanel$ActionIconView;,
        Lcom/d4trainer/plus/CarAddOnPanel$SearchIconView;,
        Lcom/d4trainer/plus/CarAddOnPanel$VehicleThumbView;,
        Lcom/d4trainer/plus/CarAddOnPanel$CardSlot;,
        Lcom/d4trainer/plus/CarAddOnPanel$CarEntry;
    }
.end annotation


# static fields
.field private static final DRAW_FILL:Landroid/graphics/Paint;

.field private static final DRAW_PATH:Landroid/graphics/Path;

.field private static final DRAW_RECT:Landroid/graphics/RectF;

.field private static final DRAW_STROKE:Landroid/graphics/Paint;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PAGE_SIZE:I = 0xc

.field private static final SEARCH_DEBOUNCE_MS:J = 0x50L

.field public static final SUBMENU_ADDONS:Ljava/lang/String; = "veh_addons"

.field public static final SUBMENU_MANAGE:Ljava/lang/String; = "veh_manage_cars"

.field private static final VTYPE_BIKE:I = 0x3

.field private static final VTYPE_BOAT:I = 0x6

.field private static final VTYPE_HELI:I = 0x4

.field private static final VTYPE_PLANE:I = 0x5

.field private static final VTYPE_SEDAN:I = 0x0

.field private static final VTYPE_SPORT:I = 0x1

.field private static final VTYPE_SUV:I = 0x2

.field private static sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

.field private static sDraftCode:Ljava/lang/String;

.field private static sDraftTitle:Ljava/lang/String;

.field private static volatile sLastLiveCheckMs:J

.field private static volatile sLastZeroMaskMs:J

.field private static volatile sLiveCheckRunning:Z

.field private static volatile sLiveMask:Ljava/lang/String;

.field private static volatile sLiveMaskHasUnmounted:Z

.field private static volatile sLiveMaskKey:Ljava/lang/String;

.field private static volatile sLiveMaskValidCount:I

.field private static sManageCodeEt:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field private static sManageTitleEt:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_PATH:Landroid/graphics/Path;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_RECT:Landroid/graphics/RectF;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsActiveSession()Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLiveMask()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMask:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLiveMaskKey()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskKey:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsActiveSession(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastLiveCheckMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLastLiveCheckMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastZeroMaskMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLastZeroMaskMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveCheckRunning(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveCheckRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveMask(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMask:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveMaskHasUnmounted(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskHasUnmounted:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveMaskKey(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskKey:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveMaskValidCount(I)V
    .locals 0

    sput p0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskValidCount:I

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddCarManual(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->addCarManual(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smblendColor(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smclassifyVehicleType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->classifyVehicleType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdeleteSavedCar(Lc/v;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->deleteSavedCar(Lc/v;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smderiveCardBg(Lg/a;Z)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->deriveCardBg(Lg/a;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smderiveHairlineBorder(Lg/a;Z)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->deriveHairlineBorder(Lg/a;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smderiveSearchBg(Lg/a;IZ)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->deriveSearchBg(Lg/a;IZ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smformatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->formatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smisManageInputActive()Z
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->isManageInputActive()Z

    move-result v0

    return v0
.end method

.method static bridge synthetic -$$Nest$smmakeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/CarAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->refreshAddOnsLiveOrRebuild(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsaveAllDetectedCars(Lc/v;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->saveAllDetectedCars(Lc/v;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsaveSingleDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->saveSingleDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smspawnDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->spawnDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smtriggerForceScan(Lc/v;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->triggerForceScan(Lc/v;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwithAlpha(II)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskKey:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMask:Ljava/lang/String;

    const/4 v1, 0x0

    sput v1, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskValidCount:I

    const-wide/16 v2, 0x0

    sput-wide v2, Lcom/d4trainer/plus/CarAddOnPanel;->sLastZeroMaskMs:J

    sput-wide v2, Lcom/d4trainer/plus/CarAddOnPanel;->sLastLiveCheckMs:J

    sput-boolean v1, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskHasUnmounted:Z

    sput-boolean v1, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveCheckRunning:Z

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    const-string v1, ""

    sput-object v1, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_PATH:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_RECT:Landroid/graphics/RectF;

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addCarManual(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 2

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1}, Lcom/d4trainer/plus/CarAddOnPanel;->loadSafe(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->clearDraftInputs()V

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0, p2}, La/i;->w(Landroid/content/Context;Landroid/widget/EditText;)V

    const-string p2, "Added"

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "Enter Title and Model Code"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static addCenteredMessage(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)V
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p2, p2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41480000    # 12.5f

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x41400000    # 12.0f

    invoke-static {p1, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    const/4 p2, 0x0

    invoke-virtual {v0, p2, p1, p2, p1}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static addSectionHeader(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;I)V
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p1, p2, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41300000    # 11.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput p4, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {p0, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static applyLiveFilter(Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_c

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    :cond_0
    if-eqz p1, :cond_1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskKey:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    sget-object p1, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMask:Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_2

    goto/16 :goto_5

    :cond_2
    nop

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x31

    if-ge v1, v3, :cond_4

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-ne v3, v4, :cond_3

    add-int/lit8 v2, v2, 0x1

    :cond_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    new-instance v1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    invoke-direct {v1, v3}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v0

    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_a

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v4, :cond_5

    const/4 v6, 0x1

    goto :goto_3

    :cond_5
    move v6, v0

    :goto_3
    if-nez v6, :cond_9

    iget-boolean v6, v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->fromFallback:Z

    if-eqz v6, :cond_7

    if-lez v2, :cond_6

    goto :goto_4

    :cond_6
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_7
    if-eqz p3, :cond_8

    iget-object v6, v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p3, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_8
    if-lez v2, :cond_9

    if-eqz p2, :cond_9

    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_9
    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_a
    return-object v1

    :cond_b
    :goto_5
    return-object p0

    :cond_c
    :goto_6
    return-object p0
.end method

.method private static blendColor(IIF)I
    .locals 5

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr v1, p2

    ushr-int/lit8 v2, p0, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v1

    ushr-int/lit8 v3, p1, 0x10

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v2}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result v2

    ushr-int/lit8 v3, p0, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v1

    ushr-int/lit8 v4, p1, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result v3

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, v1

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result p0

    shl-int/lit8 p1, v0, 0x18

    shl-int/lit8 p2, v2, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v3, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static buildCodesCsv(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0xc

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    if-lez v1, :cond_1

    const/16 v2, 0x2c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v2, v2, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Landroid/widget/LinearLayout;",
            "Landroid/content/Context;",
            "Lg/a;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v9, p4

    new-instance v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;

    move-object/from16 v4, p3

    invoke-direct {v3, v2, v4}, Lcom/d4trainer/plus/CarAddOnPanel$Palette;-><init>(Landroid/content/Context;Lg/a;)V

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    iget v4, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    const-wide/high16 v6, 0x4012000000000000L    # 4.5

    invoke-static {v4, v5, v6, v7}, La/i;->L(IID)I

    move-result v12

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    nop

    const-string v4, "BACK TO MY ADD ON CARS"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentSoftBg:I

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget v7, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget v8, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentFg:I

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    new-instance v2, Lcom/d4trainer/plus/CarAddOnPanel$5;

    invoke-direct {v2, v0}, Lcom/d4trainer/plus/CarAddOnPanel$5;-><init>(Lc/v;)V

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v2, v14, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v13, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string v2, "AUTO SCAN"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget v7, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget v8, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    move-object/from16 v2, p2

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/d4trainer/plus/CarAddOnPanel$6;

    invoke-direct {v5, v0}, Lcom/d4trainer/plus/CarAddOnPanel$6;-><init>(Lc/v;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v4, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "ADD CUSTOM CAR TO LIST"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4, v10}, Lcom/d4trainer/plus/CarAddOnPanel;->addSectionHeader(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;I)V

    const-string v4, "Title (e.g. Lada Vesta)"

    invoke-static {v2, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel;->styleInput(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v13

    sget-object v4, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    if-eqz v4, :cond_0

    sget-object v4, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    sget-object v4, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v13}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    new-instance v4, Lcom/d4trainer/plus/CarAddOnPanel$7;

    invoke-direct {v4, v0, v13}, Lcom/d4trainer/plus/CarAddOnPanel$7;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v13, v4}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v7, "Model code (e.g. vesta)"

    invoke-static {v2, v3, v7}, Lcom/d4trainer/plus/CarAddOnPanel;->styleInput(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v7

    sget-object v8, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    if-eqz v8, :cond_1

    sget-object v8, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1

    sget-object v8, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    sget-object v8, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    new-instance v8, Ljava/lang/ref/WeakReference;

    invoke-direct {v8, v7}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v8, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    new-instance v8, Lcom/d4trainer/plus/CarAddOnPanel$8;

    invoke-direct {v8, v0, v7}, Lcom/d4trainer/plus/CarAddOnPanel$8;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v7, v8}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v14, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string v8, "ADD"

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move/from16 v16, v5

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    const/high16 v15, -0x1000000

    const v14, 0x3e19999a    # 0.15f

    invoke-static {v6, v15, v14}, Lcom/d4trainer/plus/CarAddOnPanel;->blendColor(IIF)I

    move-result v6

    move-object v14, v7

    iget v7, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    move v15, v12

    move-object v12, v4

    move-object v4, v8

    move v8, v15

    const/4 v15, -0x2

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x42800000    # 64.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v5, Lcom/d4trainer/plus/CarAddOnPanel$9;

    invoke-direct {v5, v0, v13, v14}, Lcom/d4trainer/plus/CarAddOnPanel$9;-><init>(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v12, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41400000    # 12.0f

    invoke-static {v2, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Ljava/util/HashSet;

    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x2

    mul-int/2addr v4, v5

    add-int/lit8 v4, v4, 0x4

    invoke-direct {v12, v4}, Ljava/util/HashSet;-><init>(I)V

    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v14, 0x1

    if-eqz v6, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    if-eqz v6, :cond_2

    array-length v7, v6

    if-lt v7, v5, :cond_2

    aget-object v7, v6, v14

    if-eqz v7, :cond_2

    aget-object v6, v6, v14

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v12, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    goto :goto_0

    :cond_3
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "AUTO-DETECTED ADD-ON CARS"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v8, " ("

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v6, "sans-serif-medium"

    move/from16 p3, v14

    const/4 v14, 0x0

    invoke-static {v6, v14}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v6, v14, v15, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    nop

    const-string v5, "+ SAVE ALL"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v6, v4

    move-object v4, v5

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentSoftBg:I

    move-object v13, v6

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    move-object v14, v7

    iget v7, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    move-object/from16 v18, v8

    iget v8, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentFg:I

    move-object/from16 v19, v18

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinimumHeight(I)V

    new-instance v5, Lcom/d4trainer/plus/CarAddOnPanel$10;

    invoke-direct {v5, v0, v9}, Lcom/d4trainer/plus/CarAddOnPanel$10;-><init>(Lc/v;Ljava/util/List;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v13, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_4
    move-object v13, v4

    move-object v14, v7

    move-object/from16 v19, v8

    :goto_1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->hasScannedOnce()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->isScanning()Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "Scanning add-on cars..."

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel;->addCenteredMessage(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)V

    move-object/from16 v13, v19

    goto/16 :goto_4

    :cond_5
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_6

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v5, "No add-on cars detected automatically. Install vehicle mods or add manually below."

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v13, v19

    goto/16 :goto_4

    :cond_6
    const/4 v4, 0x0

    :goto_2
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_8

    invoke-interface {v9, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v6, v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v12, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v8, v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    iget-object v11, v5, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    move-object/from16 v13, v19

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v2, v3, v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makeManageRowLabel(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v11, Lcom/d4trainer/plus/CarAddOnPanel$11;

    move-object/from16 v15, p6

    invoke-direct {v11, v0, v5, v15}, Lcom/d4trainer/plus/CarAddOnPanel$11;-><init>(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v19, v4

    move-object/from16 v20, v5

    const/4 v2, 0x0

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v11, v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v6, :cond_7

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    move v2, v6

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    move-object v4, v7

    iget v7, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget v8, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    move-object v11, v4

    const-string v4, "\u2713"

    move-object v9, v12

    move-object v12, v11

    move-object/from16 v11, v20

    move-object/from16 v20, v9

    move v9, v2

    move-object/from16 v2, p2

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    goto :goto_3

    :cond_7
    move v9, v6

    move-object/from16 v11, v20

    move-object/from16 v20, v12

    move-object v12, v7

    iget v5, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentSoftBg:I

    iget v6, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget v7, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget v8, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentFg:I

    const-string v4, "+"

    move-object/from16 v2, p2

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    :goto_3
    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v5, Lcom/d4trainer/plus/CarAddOnPanel$12;

    invoke-direct {v5, v0, v9, v11}, Lcom/d4trainer/plus/CarAddOnPanel$12;-><init>(Lc/v;ZLcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v12, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v19, 0x1

    move-object/from16 v9, p4

    move-object/from16 v19, v13

    move-object/from16 v12, v20

    const/4 v11, -0x1

    const/4 v15, -0x2

    goto/16 :goto_2

    :cond_8
    move-object/from16 v13, v19

    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x40800000    # 4.0f

    invoke-static {v2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_4
    nop

    const-string v4, "SAVED CARS"

    const-string v5, "MOBIL TERSIMPAN"

    invoke-static {v4, v5}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4, v10}, Lcom/d4trainer/plus/CarAddOnPanel;->addSectionHeader(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;I)V

    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_9

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "No saved cars yet."

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_9
    const/4 v9, 0x0

    :goto_5
    invoke-virtual/range {p5 .. p5}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v9, v4, :cond_b

    nop

    move-object/from16 v11, p5

    invoke-virtual {v11, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v12, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    aget-object v6, v4, v5

    aget-object v4, v4, p3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel;->makeManageRowLabel(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    const/4 v15, 0x0

    invoke-direct {v5, v15, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    iget-boolean v4, v3, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->light:Z

    if-eqz v4, :cond_a

    const v4, -0x46e3e4

    goto :goto_6

    :cond_a
    const v4, -0x35a5b

    :goto_6
    move v8, v4

    const-string v4, "\u2715"

    const v5, 0x28dc2626

    move/from16 v17, v6

    const v6, 0x55dc2626

    const v7, -0x5510bbbc

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/CarAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v6, Lcom/d4trainer/plus/CarAddOnPanel$13;

    invoke-direct {v6, v0, v9}, Lcom/d4trainer/plus/CarAddOnPanel$13;-><init>(Lc/v;I)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/4 v8, -0x1

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v12, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v9, v9, 0x1

    goto/16 :goto_5

    :cond_b
    return-void
.end method

.method private static captureDraftInputs()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    sget-object v1, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    :cond_1
    const-string v2, ""

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    move-object v0, v2

    :goto_1
    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    :cond_3
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_4
    sput-object v2, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    :cond_5
    return-void
.end method

.method private static clamp255(I)I
    .locals 1

    if-gez p0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0xff

    if-le p0, v0, :cond_1

    move p0, v0

    :cond_1
    :goto_0
    return p0
.end method

.method private static classifyVehicleType(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    .locals 80

    const-string v0, ""

    if-eqz p0, :cond_0

    move-object/from16 v1, p0

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_1

    move-object/from16 v2, p1

    goto :goto_1

    :cond_1
    move-object v2, v0

    :goto_1
    if-eqz p2, :cond_2

    move-object/from16 v0, p2

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v21, "volatus"

    const-string v22, "conada"

    const-string v1, "heli"

    const-string v2, "chopper"

    const-string v3, "apache"

    const-string v4, "blackhawk"

    const-string v5, "uh60"

    const-string v6, "mh60"

    const-string v7, "ah64"

    const-string v8, "ec135"

    const-string v9, "as350"

    const-string v10, "aw139"

    const-string v11, "bell4"

    const-string v12, "maverick"

    const-string v13, "buzzard"

    const-string v14, "cargobob"

    const-string v15, "valkyrie"

    const-string v16, "akula"

    const-string v17, "savage"

    const-string v18, "sparrow"

    const-string v19, "frogger"

    const-string v20, "havok"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x4

    return v0

    :cond_3
    const-string v15, "longfin"

    const-string v16, "marquis"

    const-string v1, "boat"

    const-string v2, "yacht"

    const-string v3, "ship"

    const-string v4, "jetski"

    const-string v5, "jetmax"

    const-string v6, "seashark"

    const-string v7, "speedboat"

    const-string v8, "dinghy"

    const-string v9, "submersible"

    const-string v10, "submarine"

    const-string v11, "frigate"

    const-string v12, "destroyer"

    const-string v13, "ferry"

    const-string v14, "tug"

    filled-new-array/range {v1 .. v16}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v0, 0x6

    return v0

    :cond_4
    const-string v28, "avenger"

    const-string v29, "blimp"

    const-string v1, "plane"

    const-string v2, "jet"

    const-string v3, "boeing"

    const-string v4, "airbus"

    const-string v5, "cessna"

    const-string v6, "f16"

    const-string v7, "f18"

    const-string v8, "f22"

    const-string v9, "f35"

    const-string v10, "su27"

    const-string v11, "su35"

    const-string v12, "su57"

    const-string v13, "mig15"

    const-string v14, "mig21"

    const-string v15, "mig29"

    const-string v16, "mig31"

    const-string v17, "c130"

    const-string v18, "hercules"

    const-string v19, "spitfire"

    const-string v20, "lazer"

    const-string v21, "hydra"

    const-string v22, "raiju"

    const-string v23, "titan"

    const-string v24, "shamal"

    const-string v25, "luxor"

    const-string v26, "dodo"

    const-string v27, "besra"

    filled-new-array/range {v1 .. v29}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v0, 0x5

    return v0

    :cond_5
    const-string v50, "rrocket"

    const-string v51, "diablous"

    const-string v1, "bike"

    const-string v2, "moto"

    const-string v3, "scooter"

    const-string v4, "pcx"

    const-string v5, "nmax"

    const-string v6, "aerox"

    const-string v7, "vario"

    const-string v8, "beat"

    const-string v9, "mio"

    const-string v10, "vespa"

    const-string v11, "ninja"

    const-string v12, "zx10"

    const-string v13, "zx6"

    const-string v14, "zx25"

    const-string v15, "h2r"

    const-string v16, "cbr"

    const-string v17, "cb150"

    const-string v18, "crf"

    const-string v19, "klx"

    const-string v20, "r1m"

    const-string v21, "yzf"

    const-string v22, "mt07"

    const-string v23, "mt09"

    const-string v24, "gsxr"

    const-string v25, "gsx"

    const-string v26, "s1000rr"

    const-string v27, "panigale"

    const-string v28, "ducati"

    const-string v29, "kawasaki"

    const-string v30, "yamaha"

    const-string v31, "ktm"

    const-string v32, "harley"

    const-string v33, "aprilia"

    const-string v34, "hayabusa"

    const-string v35, "rxking"

    const-string v36, "satria"

    const-string v37, "vixion"

    const-string v38, "bati"

    const-string v39, "hakuchou"

    const-string v40, "faggio"

    const-string v41, "sanchez"

    const-string v42, "oppressor"

    const-string v43, "akuma"

    const-string v44, "shinobi"

    const-string v45, "reever"

    const-string v46, "manchez"

    const-string v47, "pcj"

    const-string v48, "vader"

    const-string v49, "shotaro"

    filled-new-array/range {v1 .. v51}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v0, 0x3

    return v0

    :cond_6
    const-string v68, "youga"

    const-string v69, "boxville"

    const-string v1, "suv"

    const-string v2, "truck"

    const-string v3, "pickup"

    const-string v4, "van"

    const-string v5, "bus"

    const-string v6, "jeep"

    const-string v7, "hummer"

    const-string v8, "g63"

    const-string v9, "g500"

    const-string v10, "gwagon"

    const-string v11, "urus"

    const-string v12, "escalade"

    const-string v13, "tahoe"

    const-string v14, "suburban"

    const-string v15, "landcruiser"

    const-string v16, "fortuner"

    const-string v17, "pajero"

    const-string v18, "hilux"

    const-string v19, "ranger"

    const-string v20, "raptor"

    const-string v21, "ram1500"

    const-string v22, "ram2500"

    const-string v23, "dodge_ram"

    const-string v24, "trx"

    const-string v25, "f150"

    const-string v26, "f250"

    const-string v27, "f350"

    const-string v28, "silverado"

    const-string v29, "defender"

    const-string v30, "wrangler"

    const-string v31, "bronco"

    const-string v32, "rubicon"

    const-string v33, "sprinter"

    const-string v34, "transit"

    const-string v35, "hiace"

    const-string v36, "innova"

    const-string v37, "avanza"

    const-string v38, "xpander"

    const-string v39, "x5"

    const-string v40, "x6"

    const-string v41, "x7"

    const-string v42, "q7"

    const-string v43, "q8"

    const-string v44, "cayenne"

    const-string v45, "macan"

    const-string v46, "gle"

    const-string v47, "gls"

    const-string v48, "velar"

    const-string v49, "evoque"

    const-string v50, "scania"

    const-string v51, "actros"

    const-string v52, "hino"

    const-string v53, "canter"

    const-string v54, "fuso"

    const-string v55, "ambulance"

    const-string v56, "firetruck"

    const-string v57, "police"

    const-string v58, "sheriff"

    const-string v59, "granger"

    const-string v60, "baller"

    const-string v61, "cavalcade"

    const-string v62, "sandking"

    const-string v63, "insurgent"

    const-string v64, "nightshark"

    const-string v65, "dubsta"

    const-string v66, "patriot"

    const-string v67, "burrito"

    filled-new-array/range {v1 .. v69}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x2

    return v0

    :cond_7
    const-string v78, "jester"

    const-string v79, "banshee"

    const-string v1, "ferrari"

    const-string v2, "lambo"

    const-string v3, "aventador"

    const-string v4, "huracan"

    const-string v5, "revuelto"

    const-string v6, "porsche"

    const-string v7, "911"

    const-string v8, "gt3"

    const-string v9, "gt2"

    const-string v10, "mclaren"

    const-string v11, "bugatti"

    const-string v12, "chiron"

    const-string v13, "veyron"

    const-string v14, "koenigsegg"

    const-string v15, "pagani"

    const-string v16, "supra"

    const-string v17, "gtr"

    const-string v18, "r32"

    const-string v19, "r33"

    const-string v20, "r34"

    const-string v21, "r35"

    const-string v22, "rx7"

    const-string v23, "rx8"

    const-string v24, "nsx"

    const-string v25, "corvette"

    const-string v26, "viper"

    const-string v27, "aston"

    const-string v28, "r8"

    const-string v29, "amg"

    const-string v30, "m2"

    const-string v31, "m3"

    const-string v32, "m4"

    const-string v33, "m5"

    const-string v34, "m8"

    const-string v35, "f8"

    const-string v36, "488"

    const-string v37, "458"

    const-string v38, "812"

    const-string v39, "sf90"

    const-string v40, "720s"

    const-string v41, "765lt"

    const-string v42, "p1"

    const-string v43, "silvia"

    const-string v44, "s13"

    const-string v45, "s14"

    const-string v46, "s15"

    const-string v47, "ae86"

    const-string v48, "350z"

    const-string v49, "370z"

    const-string v50, "mustang"

    const-string v51, "camaro"

    const-string v52, "challenger"

    const-string v53, "charger"

    const-string v54, "hellcat"

    const-string v55, "zl1"

    const-string v56, "z06"

    const-string v57, "zr1"

    const-string v58, "srt"

    const-string v59, "drift"

    const-string v60, "jdm"

    const-string v61, "lbwk"

    const-string v62, "widebody"

    const-string v63, "super"

    const-string v64, "sport"

    const-string v65, "gt"

    const-string v66, "rs"

    const-string v67, "turbo"

    const-string v68, "zentorno"

    const-string v69, "adder"

    const-string v70, "elegy"

    const-string v71, "turismo"

    const-string v72, "infernus"

    const-string v73, "cheetah"

    const-string v74, "krieger"

    const-string v75, "emerus"

    const-string v76, "ignus"

    const-string v77, "sultan"

    filled-new-array/range {v1 .. v79}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method private static clearDraftInputs()V
    .locals 1

    const-string v0, ""

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftTitle:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sDraftCode:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static varargs containsAny(Ljava/lang/String;[Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_1

    aget-object v2, p1, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static deleteSavedCar(Lc/v;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->loadSafe(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    if-ltz p1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    const-string v0, "Removed"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aget-object p1, p1, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    :cond_1
    return-void
.end method

.method private static deriveCardBg(Lg/a;Z)I
    .locals 4

    iget v0, p0, Lg/a;->h:I

    ushr-int/lit8 v1, v0, 0x18

    and-int/lit16 v1, v1, 0xff

    const/16 v2, 0xc

    add-int/2addr v1, v2

    const/16 v3, 0xd8

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/16 v3, 0xf8

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget v3, p0, Lg/a;->f:I

    if-eqz v3, :cond_0

    iget v3, p0, Lg/a;->f:I

    invoke-static {v3, v0}, Lcom/d4trainer/plus/CarAddOnPanel;->rgbDistance(II)I

    move-result v3

    if-lt v3, v2, :cond_0

    iget p0, p0, Lg/a;->f:I

    invoke-static {p0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    const/16 p0, -0xa

    goto :goto_0

    :cond_1
    const/16 p0, 0xe

    :goto_0
    invoke-static {v0, p0}, Lcom/d4trainer/plus/CarAddOnPanel;->shiftRgb(II)I

    move-result p0

    invoke-static {p0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method private static deriveHairlineBorder(Lg/a;Z)I
    .locals 2

    iget p0, p0, Lg/a;->q:I

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    if-eqz p0, :cond_1

    const/16 v1, 0x14

    if-lt v0, v1, :cond_1

    if-eqz p1, :cond_0

    const/16 p1, 0x38

    goto :goto_0

    :cond_0
    const/16 p1, 0x40

    :goto_0
    const/16 v1, 0x1c

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0

    :cond_1
    if-eqz p1, :cond_2

    const p0, 0x260f172a

    goto :goto_1

    :cond_2
    const p0, 0x28ffffff

    :goto_1
    return p0
.end method

.method private static deriveSearchBg(Lg/a;IZ)I
    .locals 1

    iget p0, p0, Lg/a;->h:I

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    const/16 v0, 0xd2

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/16 v0, 0xf5

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    if-eqz p2, :cond_0

    const/4 p2, -0x5

    goto :goto_0

    :cond_0
    const/16 p2, 0x8

    :goto_0
    invoke-static {p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel;->shiftRgb(II)I

    move-result p0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method private static detachActiveSession()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->dispose()V

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    :cond_0
    return-void
.end method

.method private static formatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "mods"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "update.rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "update2.rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    if-eqz p1, :cond_0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Add-On \u2022 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "Vehicle Add-On"

    return-object p0
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "veh_addons"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "veh_manage_cars"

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

.method private static isManageInputActive()Z
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    sget-object v1, Lcom/d4trainer/plus/CarAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    :cond_1
    const/4 v2, 0x1

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/widget/EditText;->hasFocus()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_3

    :cond_2
    return v2

    :cond_3
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Landroid/widget/EditText;->hasFocus()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    if-lez v0, :cond_5

    :cond_4
    return v2

    :cond_5
    const/4 v0, 0x0

    return v0
.end method

.method private static loadSafe(Lf/a;)Ljava/util/ArrayList;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            ")",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {p0}, Lcom/d4trainer/spawner/AddOnCarPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    :goto_0
    return-object p0
.end method

.method private static makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p4

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p5, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance p3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p3, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p3, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p3, p5, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const p1, 0x10100a7

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const p1, 0x101009c

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    new-array p1, p1, [I

    invoke-virtual {p0, p1, p3}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method private static makeManageRowLabel(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 7

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p2, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p2, 0x1

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, p2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string p2, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p2, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 p2, 0x4

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 p2, 0x10

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x42280000    # 42.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p2, p0, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v1, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardBg:I

    iget v2, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->cardPressBg:I

    iget v3, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget v4, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget v5, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    iget v6, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;
    .locals 7

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p6}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, 0x41333333    # 11.2f

    const/4 p6, 0x1

    invoke-virtual {v0, p6, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string p2, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p2, v1}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, p6}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    const/high16 p6, 0x40c00000    # 6.0f

    invoke-static {p0, p6}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p2, p0, p2, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v4, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accent:I

    iget v5, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    iget v6, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    move v1, p3

    move v2, p4

    move v3, p5

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static refreshAddOnsLiveOrRebuild(Lc/v;)V
    .locals 8

    sget-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->isBoundTo(Lc/v;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    const-string v2, "veh_addons"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1}, Lcom/d4trainer/plus/CarAddOnPanel;->loadSafe(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->getCachedCars()Ljava/util/List;

    move-result-object v3

    invoke-static {v3}, Lcom/d4trainer/plus/CarAddOnPanel;->buildCodesCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v3, v4, v6, v5}, Lcom/d4trainer/plus/CarAddOnPanel;->applyLiveFilter(Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    move-result-object v7

    invoke-virtual {v0, v7, v6, v1, v5}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->updateDataInPlace(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V

    invoke-static {p0, v2, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel;->triggerLiveFilterCheckIfNeeded(Lc/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    return-void
.end method

.method public static resetLiveFilter()V
    .locals 3

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskKey:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMask:Ljava/lang/String;

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskValidCount:I

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/CarAddOnPanel;->sLastZeroMaskMs:J

    sput-wide v1, Lcom/d4trainer/plus/CarAddOnPanel;->sLastLiveCheckMs:J

    sput-boolean v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskHasUnmounted:Z

    sput-boolean v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveCheckRunning:Z

    return-void
.end method

.method private static resolveTheme(Lc/v;)Lg/a;
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lc/v;->t:Lc/w;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lc/v;->t:Lc/w;

    iget-object v1, v1, Lc/w;->a:Lg/a;

    if-eqz v1, :cond_1

    iget-object p0, p0, Lc/v;->t:Lc/w;

    iget-object p0, p0, Lc/w;->a:Lg/a;

    return-object p0

    :cond_1
    iget-object v1, p0, Lc/v;->n:Lc/C;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/v;->n:Lc/C;

    iget-object v1, v1, Lc/C;->j:Lc/w;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lc/v;->n:Lc/C;

    iget-object v1, v1, Lc/C;->j:Lc/w;

    iget-object v1, v1, Lc/w;->a:Lg/a;

    if-eqz v1, :cond_2

    iget-object p0, p0, Lc/v;->n:Lc/C;

    iget-object p0, p0, Lc/C;->j:Lc/w;

    iget-object p0, p0, Lc/w;->a:Lg/a;

    return-object p0

    :cond_2
    return-object v0
.end method

.method private static rgbDistance(II)I
    .locals 3

    ushr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    ushr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    ushr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    ushr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    add-int/2addr v0, v1

    add-int/2addr v0, p0

    div-int/lit8 v0, v0, 0x3

    return v0
.end method

.method private static saveAllDetectedCars(Lc/v;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_7

    if-eqz p1, :cond_7

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->loadSafe(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x2

    mul-int/2addr v2, v3

    add-int/lit8 v2, v2, 0x4

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    if-eqz v4, :cond_1

    array-length v5, v4

    if-lt v5, v3, :cond_1

    const/4 v5, 0x1

    aget-object v6, v4, v5

    if-eqz v6, :cond_1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    goto :goto_0

    :cond_2
    nop

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    iget-object v4, v3, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    goto :goto_1

    :cond_3
    iget-object v4, v3, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    invoke-static {v4}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v3, v3, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-static {v3}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    move-object v4, v3

    :cond_4
    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    if-nez v2, :cond_6

    const-string p1, "All detected cars already saved"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_6
    iget-object p1, p0, Lc/v;->c:Lf/a;

    invoke-static {p1, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    const-string p1, "Saved detected cars"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method private static saveSingleDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;)V
    .locals 7

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnPanel;->loadSafe(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const-string v4, ": "

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    if-eqz v3, :cond_1

    array-length v5, v3

    const/4 v6, 0x2

    if-lt v5, v6, :cond_1

    const/4 v5, 0x1

    aget-object v6, v3, v5

    if-eqz v6, :cond_1

    aget-object v3, v3, v5

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v0, "Already in saved list"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    goto :goto_0

    :cond_2
    iget-object v1, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->displayName:Ljava/lang/String;

    invoke-static {v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-static {p1}, Lcom/d4trainer/spawner/AddOnCarPanel;->sanitize(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v1, p1

    :cond_3
    filled-new-array {v1, p1}, [Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lc/v;->c:Lf/a;

    invoke-static {p1, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    const-string p1, "Added"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private static shiftRgb(II)I
    .locals 3

    ushr-int/lit8 v0, p0, 0x18

    and-int/lit16 v0, v0, 0xff

    ushr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    add-int/2addr v1, p1

    invoke-static {v1}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result v1

    ushr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v2, p1

    invoke-static {v2}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result v2

    and-int/lit16 p0, p0, 0xff

    add-int/2addr p0, p1

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result p0

    shl-int/lit8 p1, v0, 0x18

    shl-int/lit8 v0, v1, 0x10

    or-int/2addr p1, v0

    shl-int/lit8 v0, v2, 0x8

    or-int/2addr p1, v0

    or-int/2addr p0, p1

    return p0
.end method

.method public static show(Lc/v;)V
    .locals 15

    if-eqz p0, :cond_6

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnPanel;->resolveTheme(Lc/v;)Lg/a;

    move-result-object v4

    if-nez v4, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lc/v;->t:Lc/w;

    iget v0, v0, Lc/w;->d:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v1

    iget-object v2, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/4 v8, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_2

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    iput-object v2, p0, Lc/v;->B:Landroid/widget/ScrollView;

    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v0, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v8}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v2

    :goto_0
    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    const-string v2, "veh_manage_cars"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->captureDraftInputs()V

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->detachActiveSession()V

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->clearDraftInputs()V

    :goto_1
    iget-object v1, p0, Lc/v;->o:Lc/o;

    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Lc/o;->setVisibility(I)V

    iget-boolean v1, p0, Lc/v;->v:Z

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    move v6, v5

    :goto_2
    invoke-virtual {v0, v6}, Landroid/widget/ScrollView;->setVisibility(I)V

    iget v1, v4, Lg/a;->h:I

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1}, Lcom/d4trainer/plus/CarAddOnPanel;->loadSafe(Lf/a;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->getCachedCars()Ljava/util/List;

    move-result-object v1

    iget-object v7, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v1}, Lcom/d4trainer/plus/CarAddOnPanel;->buildCodesCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object v9

    invoke-static {p0, v7, v1, v9}, Lcom/d4trainer/plus/CarAddOnPanel;->triggerLiveFilterCheckIfNeeded(Lc/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    new-instance v14, Ljava/util/HashSet;

    invoke-direct {v14}, Ljava/util/HashSet;-><init>()V

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, v9, v12, v14}, Lcom/d4trainer/plus/CarAddOnPanel;->applyLiveFilter(Ljava/util/List;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)Ljava/util/List;

    move-result-object v11

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    new-instance v9, Lcom/d4trainer/plus/CarAddOnPanel$1;

    invoke-direct {v9, p0, v7}, Lcom/d4trainer/plus/CarAddOnPanel$1;-><init>(Lc/v;Ljava/lang/String;)V

    invoke-static {v1, v5, v9}, Lcom/d4trainer/plus/CarAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/CarAddOnScanner$ScanCallback;)V

    invoke-static {p0, v5}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    if-eqz v1, :cond_5

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    move v1, v2

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v3, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/2addr v1, v7

    invoke-direct {v5, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v5, v11}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v1, p0

    move-object v7, v14

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/CarAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V

    invoke-virtual {p0, v8}, Lc/v;->u(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lc/v;->z()V

    nop

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/2addr v0, v1

    const-string v1, "cars"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Add or remove custom add-on vehicles."

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/CarAddOnPanel;->updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    move v1, v2

    move-object v7, v14

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->detachActiveSession()V

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    invoke-virtual {p0, v5}, Lc/v;->u(Z)V

    invoke-virtual {v0, v5, v5}, Landroid/widget/ScrollView;->scrollTo(II)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v3, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v3, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v10, v1, v2, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    invoke-direct {v9, p0, v0, v3, v4}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;-><init>(Lc/v;Landroid/widget/ScrollView;Landroid/content/Context;Lg/a;)V

    sput-object v9, Lcom/d4trainer/plus/CarAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;

    move-object v13, v6

    invoke-virtual/range {v9 .. v14}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->buildInto(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;Ljava/util/Set;)V

    new-instance v1, Lcom/d4trainer/plus/CarAddOnPanel$2;

    invoke-direct {v1, v9}, Lcom/d4trainer/plus/CarAddOnPanel$2;-><init>(Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;)V

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v10, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lc/v;->z()V

    invoke-virtual {v9}, Lcom/d4trainer/plus/CarAddOnPanel$AddOnGridSession;->syncFooterChrome()V

    :goto_3
    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method private static spawnDetectedCar(Lc/v;Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    sget v0, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskValidCount:I

    if-lez v0, :cond_2

    if-eqz p2, :cond_2

    iget-object v0, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_veh_is_valid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/CarAddOnPanel$4;

    invoke-direct {v1, p0, p2}, Lcom/d4trainer/plus/CarAddOnPanel$4;-><init>(Lc/v;Ljava/lang/String;)V

    invoke-static {p1, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_1
    const-string p2, "Add-on not mounted in game (check dlclist.xml / mods)"

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ": "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_2
    iget-object p1, p1, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->modelCode:Ljava/lang/String;

    invoke-static {p0, p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->spawnAddOn(Lc/v;Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private static styleInput(Landroid/content/Context;Lcom/d4trainer/plus/CarAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 7

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSingleLine(Z)V

    const v1, 0x80001

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setInputType(I)V

    const v1, 0x10000006

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    invoke-static {p2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget p2, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    iget p2, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 p2, 0x41500000    # 13.0f

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextSize(F)V

    const/high16 p2, 0x42180000    # 38.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setMinimumHeight(I)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p2

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p2, p0, p2, p0}, Landroid/widget/EditText;->setPadding(IIII)V

    iget v1, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->searchBg:I

    iget v2, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->searchBg:I

    iget v3, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->border:I

    iget v4, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->accentBorder:I

    iget v5, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->pillRadiusPx:I

    iget v6, p1, Lcom/d4trainer/plus/CarAddOnPanel$Palette;->strokePx:I

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/CarAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static triggerForceScan(Lc/v;Ljava/lang/String;)V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnPanel;->resetLiveFilter()V

    const-string v0, "Scanning add-on cars..."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    new-instance v1, Lcom/d4trainer/plus/CarAddOnPanel$14;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$14;-><init>(Lc/v;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/CarAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/CarAddOnScanner$ScanCallback;)V

    return-void
.end method

.method private static triggerLiveFilterCheckIfNeeded(Lc/v;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    sget-boolean v2, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveCheckRunning:Z

    if-nez v2, :cond_2

    sget-object v2, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskKey:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget v2, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskValidCount:I

    if-nez v2, :cond_0

    sget-wide v4, Lcom/d4trainer/plus/CarAddOnPanel;->sLastZeroMaskMs:J

    sub-long v4, v0, v4

    const-wide/16 v6, 0x9c4

    cmp-long v2, v4, v6

    if-gez v2, :cond_1

    :cond_0
    sget-boolean v2, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveMaskHasUnmounted:Z

    if-eqz v2, :cond_2

    sget-wide v4, Lcom/d4trainer/plus/CarAddOnPanel;->sLastLiveCheckMs:J

    sub-long/2addr v0, v4

    const-wide/16 v4, 0x1388

    cmp-long v0, v0, v4

    if-ltz v0, :cond_2

    :cond_1
    move v0, v3

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_3

    return-void

    :cond_3
    sput-boolean v3, Lcom/d4trainer/plus/CarAddOnPanel;->sLiveCheckRunning:Z

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_veh_filter_models:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/CarAddOnPanel$3;

    invoke-direct {v1, p2, p3, p0, p1}, Lcom/d4trainer/plus/CarAddOnPanel$3;-><init>(ILjava/lang/String;Lc/v;Ljava/lang/String;)V

    invoke-static {v0, v3, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method private static updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->n:Lc/C;

    const-string v1, ""

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v1

    :goto_0
    iput-object v0, v2, Lc/C;->l:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->d()V

    :cond_2
    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    move-object p1, v1

    :goto_1
    iput-object p1, v0, Lc/l;->g:Ljava/lang/String;

    iget-object p1, p0, Lc/v;->p:Lc/l;

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    move-object p2, v1

    :goto_2
    iput-object p2, p1, Lc/l;->h:Ljava/lang/String;

    iget-object p1, p0, Lc/v;->p:Lc/l;

    invoke-virtual {p1}, Lc/l;->b()V

    iget-object p0, p0, Lc/v;->p:Lc/l;

    invoke-virtual {p0}, Lc/l;->invalidate()V

    :cond_5
    return-void
.end method

.method private static withAlpha(II)I
    .locals 1

    const v0, 0xffffff

    and-int/2addr p0, v0

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnPanel;->clamp255(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
