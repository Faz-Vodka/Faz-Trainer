.class public final Lcom/d4trainer/plus/AnimAddOnPanel;
.super Ljava/lang/Object;
.source "AnimAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;,
        Lcom/d4trainer/plus/AnimAddOnPanel$Palette;,
        Lcom/d4trainer/plus/AnimAddOnPanel$AnimThumbView;,
        Lcom/d4trainer/plus/AnimAddOnPanel$CardSlot;,
        Lcom/d4trainer/plus/AnimAddOnPanel$AnimEntry;
    }
.end annotation


# static fields
.field private static final DRAW_FILL:Landroid/graphics/Paint;

.field private static final DRAW_PATH:Landroid/graphics/Path;

.field private static final DRAW_RECT:Landroid/graphics/RectF;

.field private static final DRAW_STROKE:Landroid/graphics/Paint;

.field private static final MAIN:Landroid/os/Handler;

.field public static final MODE_LOOP_FULL:I = 0x0

.field public static final MODE_LOOP_UPPER:I = 0x1

.field public static final MODE_PLAY_ONCE:I = 0x2

.field private static final PAGE_SIZE:I = 0xc

.field public static final PLAYBACK_MODE_LABELS:[Ljava/lang/String;

.field private static final PREF_KEY:Ljava/lang/String; = "addon_anims_v1"

.field private static final PREF_MODE_KEY:Ljava/lang/String; = "anim_play_mode"

.field private static final SEARCH_DEBOUNCE_MS:J = 0x50L

.field public static final SUBMENU_ADDONS:Ljava/lang/String; = "anim_addons"

.field public static final SUBMENU_MANAGE:Ljava/lang/String; = "anim_manage_list"

.field private static sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

.field private static sDraftClip:Ljava/lang/String;

.field private static sDraftDict:Ljava/lang/String;

.field private static sDraftTitle:Ljava/lang/String;

.field private static volatile sLiveFilterInFlight:Z

.field private static volatile sLiveFilteredCsv:Ljava/lang/String;

.field private static volatile sLiveMountedDicts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static sManageClipEt:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/EditText;",
            ">;"
        }
    .end annotation
.end field

.field private static sManageDictEt:Ljava/lang/ref/WeakReference;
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

.field private static volatile sPlaybackMode:I

.field private static volatile sPlaybackModeLoaded:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetDRAW_FILL()Landroid/graphics/Paint;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_PATH:Landroid/graphics/Path;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_RECT:Landroid/graphics/RectF;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsActiveSession()Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLiveFilteredCsv()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilteredCsv:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsActiveSession(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveFilterInFlight(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilterInFlight:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveFilteredCsv(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilteredCsv:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLiveMountedDicts(Ljava/util/Set;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveMountedDicts:Ljava/util/Set;

    return-void
.end method

.method static bridge synthetic -$$Nest$smblendColor(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/AnimAddOnPanel;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smbuildDictsCsv(Ljava/util/List;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->buildDictsCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smclearDraftInputs()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->clearDraftInputs()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smderiveCardBg(Lg/a;Z)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->deriveCardBg(Lg/a;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smderiveHairlineBorder(Lg/a;Z)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->deriveHairlineBorder(Lg/a;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smderiveSearchBg(Lg/a;IZ)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/AnimAddOnPanel;->deriveSearchBg(Lg/a;IZ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smmakeCardBg(IIIII)Landroid/graphics/drawable/StateListDrawable;
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeCardBg(IIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmakeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->refreshAddOnsLiveOrRebuild(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrequestLiveDictFilter(Lc/v;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->requestLiveDictFilter(Lc/v;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsanitizeField(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smsanitizeToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smtriggerRescan(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->triggerRescan(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/AnimAddOnPanel;->updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwithAlpha(II)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 3

    const-string v0, "Upper Body (Walk)"

    const-string v1, "Play Once"

    const-string v2, "Loop (Full Body)"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->PLAYBACK_MODE_LABELS:[Ljava/lang/String;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageDictEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageClipEt:Ljava/lang/ref/WeakReference;

    const-string v1, ""

    sput-object v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftTitle:Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftDict:Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftClip:Ljava/lang/String;

    const/4 v1, 0x0

    sput v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackMode:I

    sput-boolean v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackModeLoaded:Z

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilteredCsv:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveMountedDicts:Ljava/util/Set;

    sput-boolean v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilterInFlight:Z

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_PATH:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_RECT:Landroid/graphics/RectF;

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applyLiveFilter(Ljava/util/List;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_3

    :cond_0
    sget-object v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveMountedDicts:Ljava/util/Set;

    if-eqz v1, :cond_6

    if-eqz p1, :cond_6

    sget-object v2, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilteredCsv:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {p1, v2}, Ljava/util/ArrayList;-><init>(I)V

    nop

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_5

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget-object v3, v2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_3
    if-eqz p2, :cond_4

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return-object p1

    :cond_6
    :goto_2
    return-object p0

    :cond_7
    :goto_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0
.end method

.method private static blendColor(IIF)I
    .locals 4

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float/2addr v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float/2addr v2, v0

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    and-int/lit16 v3, p0, 0xff

    int-to-float v3, v3

    mul-float/2addr v3, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 p2, -0x1000000

    and-int/2addr p0, p2

    and-int/lit16 p2, v1, 0xff

    shl-int/lit8 p2, p2, 0x10

    or-int/2addr p0, p2

    and-int/lit16 p2, v2, 0xff

    shl-int/lit8 p2, p2, 0x8

    or-int/2addr p0, p2

    and-int/lit16 p1, p1, 0xff

    or-int/2addr p0, p1

    return p0
.end method

.method private static buildDictsCsv(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_5

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v2

    const/16 v3, 0x200

    if-ge v2, v3, :cond_2

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    if-eqz v2, :cond_1

    iget-object v3, v2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v2, v2, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;->animDict:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x18

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_3

    const/16 v2, 0x2c

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_2
    const-string p0, ""

    return-object p0
.end method

.method private static buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;Ljava/util/List;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Landroid/widget/LinearLayout;",
            "Landroid/content/Context;",
            "Lg/a;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;

    move-object/from16 v5, p3

    invoke-direct {v4, v2, v5}, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;-><init>(Landroid/content/Context;Lg/a;)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v9, "Back to Animations"

    const-string v10, "Kembali ke Animasi"

    invoke-static {v9, v10}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "\u2190 "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v4, v9, v8}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeManageBtn(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    new-instance v10, Lcom/d4trainer/plus/AnimAddOnPanel$5;

    invoke-direct {v10, v0}, Lcom/d4trainer/plus/AnimAddOnPanel$5;-><init>(Lc/v;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const v11, 0x3fa66666    # 1.3f

    const/4 v12, -0x2

    invoke-direct {v10, v8, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v6, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v9, "Auto Scan"

    const-string v10, "Scan Otomatis"

    invoke-static {v9, v10}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    invoke-static {v2, v4, v9, v10}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeManageBtn(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v9

    new-instance v11, Lcom/d4trainer/plus/AnimAddOnPanel$6;

    invoke-direct {v11, v0}, Lcom/d4trainer/plus/AnimAddOnPanel$6;-><init>(Lc/v;)V

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v11, v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v9, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardBg:I

    iget v11, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    iget v14, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget v15, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardRadiusPx:I

    invoke-static {v9, v11, v14, v15}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v7, v9, v9, v9, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v6, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "ADD CUSTOM ANIMATION"

    const-string v15, "TAMBAH ANIMASI KUSTOM"

    invoke-static {v14, v15}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, 0x2

    const/high16 v15, 0x41280000    # 10.5f

    invoke-virtual {v6, v14, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v13, "sans-serif-medium"

    invoke-static {v13, v10}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v8, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accent:I

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v6, "Display Title (e.g. Custom Dance)"

    const-string v8, "Judul (cth: Dance Kustom)"

    invoke-static {v6, v8}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-static {v2, v4, v6, v8}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeInput(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v6

    const-string v8, "Anim Dict (e.g. custom@dance)"

    const-string v14, "Anim Dict (cth: custom@dance)"

    invoke-static {v8, v14}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v14, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftDict:Ljava/lang/String;

    invoke-static {v2, v4, v8, v14}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeInput(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v8

    const-string v14, "Anim Clip Name (e.g. dance_01)"

    const-string v15, "Anim Clip (cth: dance_01)"

    invoke-static {v14, v15}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    sget-object v15, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftClip:Ljava/lang/String;

    invoke-static {v2, v4, v14, v15}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeInput(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v14

    new-instance v15, Ljava/lang/ref/WeakReference;

    invoke-direct {v15, v6}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v15, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    new-instance v15, Ljava/lang/ref/WeakReference;

    invoke-direct {v15, v8}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v15, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageDictEt:Ljava/lang/ref/WeakReference;

    new-instance v15, Ljava/lang/ref/WeakReference;

    invoke-direct {v15, v14}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v15, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageClipEt:Ljava/lang/ref/WeakReference;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    iput v11, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v7, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v7, v14, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v11, "Add Animation"

    const-string v15, "Tambah Animasi"

    invoke-static {v11, v15}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "+ "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v2, v4, v11, v10}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeManageBtn(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v11

    new-instance v15, Lcom/d4trainer/plus/AnimAddOnPanel$7;

    invoke-direct {v15, v6, v8, v14, v0}, Lcom/d4trainer/plus/AnimAddOnPanel$7;-><init>(Landroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lc/v;)V

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v6, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v2, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v7, v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v7, "SAVED ADD-ON ANIMATIONS"

    const-string v8, "ANIMASI ADD-ON TERSIMPAN"

    invoke-static {v7, v8}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v9, " ("

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ")"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v7, 0x2

    const/high16 v11, 0x41280000    # 10.5f

    invoke-virtual {v6, v7, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v13, v10}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v7, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41400000    # 12.0f

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    iput v14, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    const/16 v7, 0x10

    if-eqz v6, :cond_0

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "No saved custom animations yet."

    const-string v15, "Belum ada animasi kustom tersimpan."

    invoke-static {v14, v15}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v14, 0x2

    const/high16 v15, 0x41280000    # 10.5f

    invoke-virtual {v6, v14, v15}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v14, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x40800000    # 4.0f

    invoke-static {v2, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v2, v14}, La/i;->r(Landroid/content/Context;F)I

    move-result v14

    const/4 v11, 0x0

    invoke-virtual {v6, v11, v15, v11, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_1

    :cond_0
    const/4 v6, 0x0

    :goto_0
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v11

    if-ge v6, v11, :cond_1

    nop

    move-object/from16 v11, p4

    invoke-virtual {v11, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, [Ljava/lang/String;

    new-instance v15, Landroid/widget/LinearLayout;

    invoke-direct {v15, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget v10, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardBg:I

    iget v7, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    iget v12, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget v11, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->pillRadiusPx:I

    invoke-static {v10, v7, v12, v11}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    invoke-virtual {v15, v10, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v12, -0x1

    invoke-direct {v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40a00000    # 5.0f

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v16, 0x0

    aget-object v7, v14, v16

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v7, 0x41380000    # 11.5f

    move-object/from16 v18, v14

    const/4 v14, 0x2

    invoke-virtual {v12, v14, v7}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v7, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v7, 0x1

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    aget-object v14, v18, v7

    const/16 v17, 0x2

    aget-object v7, v18, v17

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v14, " / "

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41180000    # 9.5f

    move/from16 v14, v17

    invoke-virtual {v12, v14, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    iget v3, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v7, 0x1

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v12, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v7, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v3, "\u2715"

    invoke-static {v2, v4, v3, v7}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeManageBtn(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v3

    new-instance v7, Lcom/d4trainer/plus/AnimAddOnPanel$8;

    invoke-direct {v7, v0, v6}, Lcom/d4trainer/plus/AnimAddOnPanel$8;-><init>(Lc/v;I)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42080000    # 34.0f

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    const/4 v12, -0x2

    invoke-direct {v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v15, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1, v15, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    const/16 v7, 0x10

    const/4 v10, 0x1

    const/4 v12, -0x2

    goto/16 :goto_0

    :cond_1
    :goto_1
    if-eqz p5, :cond_2

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v6, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v2, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    new-instance v7, Landroid/widget/TextView;

    invoke-direct {v7, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "AUTO-DETECTED ANIMATIONS"

    const-string v11, "ANIMASI TERDETEKSI OTOMATIS"

    invoke-static {v10, v11}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-interface/range {p5 .. p5}, Ljava/util/List;->size()I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x41280000    # 10.5f

    const/4 v14, 0x2

    invoke-virtual {v7, v14, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v12, 0x1

    invoke-static {v13, v12}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget v8, v4, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x0

    const/4 v12, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v8, v10, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v7, "Save All"

    const-string v8, "Simpan Semua"

    invoke-static {v7, v8}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v12, 0x1

    invoke-static {v2, v4, v5, v12}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeManageBtn(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Lcom/d4trainer/plus/AnimAddOnPanel$9;

    move-object/from16 v5, p5

    invoke-direct {v4, v0, v5}, Lcom/d4trainer/plus/AnimAddOnPanel$9;-><init>(Lc/v;Ljava/util/List;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-void
.end method

.method private static captureDraftInputs()V
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageDictEt:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    sget-object v2, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageDictEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/widget/EditText;

    goto :goto_1

    :cond_1
    move-object v2, v1

    :goto_1
    sget-object v3, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageClipEt:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_2

    sget-object v1, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageClipEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    :cond_2
    const-string v3, ""

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    if-eqz v4, :cond_3

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    move-object v0, v3

    :goto_2
    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftTitle:Ljava/lang/String;

    :cond_4
    if-eqz v2, :cond_6

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_5
    move-object v0, v3

    :goto_3
    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftDict:Ljava/lang/String;

    :cond_6
    if-eqz v1, :cond_8

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_7
    sput-object v3, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftClip:Ljava/lang/String;

    :cond_8
    return-void
.end method

.method private static clearDraftInputs()V
    .locals 1

    const-string v0, ""

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftTitle:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftDict:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sDraftClip:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageDictEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sManageClipEt:Ljava/lang/ref/WeakReference;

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

    invoke-static {v3, v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->rgbDistance(II)I

    move-result v3

    if-lt v3, v2, :cond_0

    iget p0, p0, Lg/a;->f:I

    invoke-static {p0, v1}, Lcom/d4trainer/plus/AnimAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    const/4 p0, -0x1

    goto :goto_0

    :cond_1
    const p0, -0xe1d6c5

    :goto_0
    if-eqz p1, :cond_2

    const p1, 0x3eb33333    # 0.35f

    goto :goto_1

    :cond_2
    const p1, 0x3e75c28f    # 0.24f

    :goto_1
    invoke-static {v0, p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->blendColor(IIF)I

    move-result p0

    invoke-static {p0, v1}, Lcom/d4trainer/plus/AnimAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method private static deriveHairlineBorder(Lg/a;Z)I
    .locals 2

    iget v0, p0, Lg/a;->m:I

    if-eqz v0, :cond_1

    iget v0, p0, Lg/a;->m:I

    const/16 v1, 0x18

    ushr-int/2addr v0, v1

    and-int/lit16 v0, v0, 0xff

    if-lt v0, v1, :cond_1

    iget p0, p0, Lg/a;->m:I

    if-eqz p1, :cond_0

    const/16 p1, 0x48

    goto :goto_0

    :cond_0
    const/16 p1, 0x38

    :goto_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0

    :cond_1
    if-eqz p1, :cond_2

    const p0, 0x260f172a

    goto :goto_1

    :cond_2
    const p0, 0x24ffffff

    :goto_1
    return p0
.end method

.method private static deriveSearchBg(Lg/a;IZ)I
    .locals 1

    ushr-int/lit8 p0, p1, 0x18

    and-int/lit16 p0, p0, 0xff

    const/16 v0, 0xd2

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/16 v0, 0xf6

    invoke-static {v0, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    if-eqz p2, :cond_0

    const v0, -0x1d1710

    goto :goto_0

    :cond_0
    const v0, -0xfdf9e9

    :goto_0
    if-eqz p2, :cond_1

    const p2, 0x3e851eb8    # 0.26f

    goto :goto_1

    :cond_1
    const p2, 0x3e8f5c29    # 0.28f

    :goto_1
    invoke-static {p1, v0, p2}, Lcom/d4trainer/plus/AnimAddOnPanel;->blendColor(IIF)I

    move-result p1

    invoke-static {p1, p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method private static detachActiveSession()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->dispose()V

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    :cond_0
    return-void
.end method

.method public static getPlaybackFlags(Lf/a;)I
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->getPlaybackMode(Lf/a;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const/16 p0, 0x31

    return p0

    :cond_0
    const/4 v1, 0x2

    if-ne p0, v1, :cond_1

    const/4 p0, 0x0

    return p0

    :cond_1
    return v0
.end method

.method public static getPlaybackMode(Lf/a;)I
    .locals 2

    sget-boolean v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackModeLoaded:Z

    if-nez v0, :cond_1

    if-eqz p0, :cond_1

    iget-object v0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackModeLoaded:Z

    :try_start_0
    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v0, "anim_play_mode"

    const/4 v1, 0x0

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_0

    const/4 v0, 0x2

    if-gt p0, v0, :cond_0

    sput p0, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackMode:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    :cond_1
    sget p0, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackMode:I

    return p0
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "anim_addons"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "anim_manage_list"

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

.method public static load(Lf/a;)Ljava/util/ArrayList;
    .locals 10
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

    const-string v0, ""

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_9

    iget-object v2, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    nop

    :try_start_0
    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v2, "addon_anims_v1"

    invoke-interface {p0, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    if-eqz v0, :cond_8

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    goto/16 :goto_3

    :cond_1
    const-string p0, "\n"

    invoke-virtual {v0, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    array-length v4, p0

    if-ge v3, v4, :cond_7

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    const-string v5, "\t"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    const/4 v6, 0x3

    if-ge v5, v6, :cond_3

    goto :goto_2

    :cond_3
    aget-object v5, v4, v2

    invoke-static {v5}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    aget-object v6, v4, v6

    invoke-static {v6}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x2

    aget-object v4, v4, v7

    invoke-static {v4}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-static {v6, v4}, Lcom/d4trainer/plus/AnimAddOnScanner;->formatDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_5
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "|"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    filled-new-array {v5, v6, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v7, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v1

    :cond_8
    :goto_3
    return-object v1

    :cond_9
    :goto_4
    return-object v1
.end method

.method private static makeCardBg(IIIII)Landroid/graphics/drawable/StateListDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p0, p4

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance p4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p4, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p4, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p4, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    new-instance p0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const p1, 0x10100a7

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1, p4}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    new-array p1, p1, [I

    invoke-virtual {p0, p1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p0
.end method

.method private static makeInput(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/EditText;
    .locals 2

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_0

    goto :goto_0

    :cond_0
    const-string p3, ""

    :goto_0
    invoke-virtual {v0, p3}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    const/4 p2, 0x2

    const/high16 p3, 0x41380000    # 11.5f

    invoke-virtual {v0, p2, p3}, Landroid/widget/EditText;->setTextSize(IF)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSingleLine(Z)V

    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->searchBg:I

    iget p3, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    iget v1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->pillRadiusPx:I

    invoke-static {p2, p3, v1, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41100000    # 9.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    const/high16 p2, 0x40c00000    # 6.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/EditText;->setPadding(IIII)V

    const p0, 0x80001

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setImeOptions(I)V

    return-object v0
.end method

.method private static makeManageBtn(Landroid/content/Context;Lcom/d4trainer/plus/AnimAddOnPanel$Palette;Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p2, 0x1

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v1, "sans-serif-medium"

    invoke-static {v1, p2}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p3, :cond_0

    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accentFg:I

    goto :goto_0

    :cond_0
    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->textPrimary:I

    :goto_0
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    nop

    if-eqz p3, :cond_1

    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accentSoftBg:I

    goto :goto_1

    :cond_1
    iget p2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardBg:I

    :goto_1
    iget v1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->cardPressBg:I

    if-eqz p3, :cond_2

    iget p3, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->accentBorder:I

    goto :goto_2

    :cond_2
    iget p3, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->border:I

    :goto_2
    iget v2, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->strokePx:I

    iget p1, p1, Lcom/d4trainer/plus/AnimAddOnPanel$Palette;->pillRadiusPx:I

    invoke-static {p2, v1, p3, v2, p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->makeCardBg(IIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p0, p1}, La/i;->r(Landroid/content/Context;F)I

    move-result p1

    const/high16 p2, 0x40e00000    # 7.0f

    invoke-static {p0, p2}, La/i;->r(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p1, p0, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private static makeRoundedBox(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p0, p3

    invoke-virtual {v0, p0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p2, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {v0, p2, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method public static playAnim(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->getPlaybackFlags(Lf/a;)I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_anim_play:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "|"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/d4trainer/plus/AnimAddOnPanel$1;

    invoke-direct {p2, p0, p3}, Lcom/d4trainer/plus/AnimAddOnPanel$1;-><init>(Lc/v;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {p1, p0, p2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_2
    :goto_0
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static refreshAddOnsLiveOrRebuild(Lc/v;)V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->isBoundTo(Lc/v;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "anim_addons"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lc/v;->c:Lf/a;

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnScanner;->getCachedAnims()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/AnimAddOnPanel;->buildDictsCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1, v2, v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->applyLiveFilter(Ljava/util/List;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1, v3, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->updateDataInPlace(Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->show(Lc/v;)V

    return-void
.end method

.method private static requestLiveDictFilter(Lc/v;Ljava/lang/String;)V
    .locals 3

    sget-boolean v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilterInFlight:Z

    if-nez v0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilterInFlight:Z

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ext_anim_filter_dicts:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/plus/AnimAddOnPanel$4;

    invoke-direct {v2, p1, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$4;-><init>(Ljava/lang/String;Lc/v;)V

    invoke-static {v1, v0, v2}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static resetLiveFilter()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilteredCsv:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveMountedDicts:Ljava/util/Set;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilterInFlight:Z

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

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p1, 0x10

    and-int/lit16 v1, v1, 0xff

    sub-int/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p1, 0x8

    and-int/lit16 v2, v2, 0xff

    sub-int/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    and-int/lit16 p0, p0, 0xff

    and-int/lit16 p1, p1, 0xff

    sub-int/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(I)I

    move-result p0

    add-int/2addr v0, p0

    return v0
.end method

.method private static sanitizeField(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x9

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x7c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static sanitizeToken(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_6

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/16 v3, 0x78

    if-ge v2, v3, :cond_6

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x61

    if-lt v2, v3, :cond_1

    const/16 v3, 0x7a

    if-le v2, v3, :cond_4

    :cond_1
    const/16 v3, 0x41

    if-lt v2, v3, :cond_2

    const/16 v3, 0x5a

    if-le v2, v3, :cond_4

    :cond_2
    const/16 v3, 0x30

    if-lt v2, v3, :cond_3

    const/16 v3, 0x39

    if-le v2, v3, :cond_4

    :cond_3
    const/16 v3, 0x5f

    if-eq v2, v3, :cond_4

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_4

    const/16 v3, 0x40

    if-eq v2, v3, :cond_4

    const/16 v3, 0x2e

    if-eq v2, v3, :cond_4

    const/16 v3, 0x2f

    if-ne v2, v3, :cond_5

    :cond_4
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static save(Lf/a;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_7

    iget-object v0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz p1, :cond_6

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_6

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    if-eqz v3, :cond_5

    array-length v4, v3

    const/4 v5, 0x3

    if-ge v4, v5, :cond_1

    goto :goto_1

    :cond_1
    aget-object v4, v3, v1

    invoke-static {v4}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v5, v3, v5

    invoke-static {v5}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    aget-object v3, v3, v6

    invoke-static {v3}, Lcom/d4trainer/plus/AnimAddOnPanel;->sanitizeToken(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {v5, v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->formatDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_4

    const/16 v6, 0xa

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v6, 0x9

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    :try_start_0
    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "addon_anims_v1"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    :goto_2
    nop

    return-void

    :cond_7
    :goto_3
    return-void
.end method

.method public static setPlaybackMode(Lf/a;I)V
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-le p1, v0, :cond_1

    :cond_0
    const/4 p1, 0x0

    :cond_1
    sput p1, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackMode:I

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/AnimAddOnPanel;->sPlaybackModeLoaded:Z

    if-eqz p0, :cond_2

    iget-object v0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_2

    :try_start_0
    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "anim_play_mode"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_2
    :goto_0
    return-void
.end method

.method public static shortModeChipLabel(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    const-string p0, "UPPER"

    const-string v0, "ATAS"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "ONCE"

    const-string v0, "1X"

    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "LOOP"

    return-object p0
.end method

.method public static show(Lc/v;)V
    .locals 11

    if-eqz p0, :cond_7

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnPanel;->resolveTheme(Lc/v;)Lg/a;

    move-result-object v4

    if-nez v4, :cond_1

    return-void

    :cond_1
    iget-object v0, p0, Lc/v;->t:Lc/w;

    iget v0, v0, Lc/w;->d:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v1

    iget-object v2, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/4 v7, 0x1

    const/4 v5, 0x0

    if-nez v2, :cond_2

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    iput-object v2, p0, Lc/v;->B:Landroid/widget/ScrollView;

    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v0, v2

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v0, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    move-object v0, v2

    :goto_0
    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    const-string v2, "anim_manage_list"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->captureDraftInputs()V

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->detachActiveSession()V

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->clearDraftInputs()V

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

    invoke-static {p0, v5}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1}, Lcom/d4trainer/plus/AnimAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnScanner;->getCachedAnims()Ljava/util/List;

    move-result-object v6

    invoke-static {v6}, Lcom/d4trainer/plus/AnimAddOnPanel;->buildDictsCsv(Ljava/util/List;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    sget-object v9, Lcom/d4trainer/plus/AnimAddOnPanel;->sLiveFilteredCsv:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_5

    invoke-static {p0, v8}, Lcom/d4trainer/plus/AnimAddOnPanel;->requestLiveDictFilter(Lc/v;Ljava/lang/String;)V

    :cond_5
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v6, v8, v9}, Lcom/d4trainer/plus/AnimAddOnPanel;->applyLiveFilter(Ljava/util/List;Ljava/lang/String;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    iget-object v8, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    new-instance v10, Lcom/d4trainer/plus/AnimAddOnPanel$2;

    invoke-direct {v10, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$2;-><init>(Lc/v;)V

    invoke-static {v8, v5, v10}, Lcom/d4trainer/plus/AnimAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;)V

    iget-object v8, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/high16 v8, 0x41200000    # 10.0f

    if-eqz v2, :cond_6

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v3, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v2, v5, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move-object v10, v6

    new-instance v6, Ljava/util/ArrayList;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v8

    add-int/2addr v5, v8

    invoke-direct {v6, v5}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    move-object v5, v1

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/AnimAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;Ljava/util/List;)V

    move-object p0, v5

    invoke-virtual {v1, v7}, Lc/v;->u(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {v1}, Lc/v;->z()V

    nop

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p0

    const-string v0, "animations"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, " "

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "Add or remove custom add-on animations."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, p0, v0}, Lcom/d4trainer/plus/AnimAddOnPanel;->updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    move-object v10, v1

    move-object v1, p0

    move-object p0, v10

    move-object v10, v6

    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->detachActiveSession()V

    invoke-virtual {v0}, Landroid/widget/ScrollView;->removeAllViews()V

    invoke-virtual {v1, v5}, Lc/v;->u(Z)V

    invoke-virtual {v0, v5, v5}, Landroid/widget/ScrollView;->scrollTo(II)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v3, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v3, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v2, v5, v6, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-direct {v5, v1, v0, v3, v4}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;-><init>(Lc/v;Landroid/widget/ScrollView;Landroid/content/Context;Lg/a;)V

    sput-object v5, Lcom/d4trainer/plus/AnimAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;

    invoke-virtual {v5, v2, v10, v9, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->buildInto(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/List;Ljava/util/ArrayList;)V

    new-instance p0, Lcom/d4trainer/plus/AnimAddOnPanel$3;

    invoke-direct {p0, v5}, Lcom/d4trainer/plus/AnimAddOnPanel$3;-><init>(Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;)V

    invoke-virtual {v2, p0}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {p0, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v1}, Lc/v;->z()V

    invoke-virtual {v5}, Lcom/d4trainer/plus/AnimAddOnPanel$AnimGridSession;->syncFooterChrome()V

    :goto_3
    return-void

    :cond_7
    :goto_4
    return-void
.end method

.method public static stopAnim(Lc/v;)V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    const-string v2, "ext_anim_stop"

    invoke-static {v2, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    if-eqz p0, :cond_0

    const-string v0, "Animation stopped"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static triggerRescan(Lc/v;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/AnimAddOnPanel;->resetLiveFilter()V

    const-string v0, "Scanning add-on animations..."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    new-instance v1, Lcom/d4trainer/plus/AnimAddOnPanel$10;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/AnimAddOnPanel$10;-><init>(Lc/v;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/AnimAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;)V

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

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
