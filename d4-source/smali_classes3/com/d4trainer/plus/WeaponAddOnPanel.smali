.class public final Lcom/d4trainer/plus/WeaponAddOnPanel;
.super Ljava/lang/Object;
.source "WeaponAddOnPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;,
        Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;,
        Lcom/d4trainer/plus/WeaponAddOnPanel$ActionIconView;,
        Lcom/d4trainer/plus/WeaponAddOnPanel$SearchIconView;,
        Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponThumbView;,
        Lcom/d4trainer/plus/WeaponAddOnPanel$CardSlot;,
        Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponEntry;
    }
.end annotation


# static fields
.field private static final DRAW_FILL:Landroid/graphics/Paint;

.field private static final DRAW_PATH:Landroid/graphics/Path;

.field private static final DRAW_RECT:Landroid/graphics/RectF;

.field private static final DRAW_STROKE:Landroid/graphics/Paint;

.field private static final MAIN:Landroid/os/Handler;

.field private static final PAGE_SIZE:I = 0xc

.field private static final PREF_KEY:Ljava/lang/String; = "addon_weapons_v1"

.field private static final SEARCH_DEBOUNCE_MS:J = 0x50L

.field public static final SUBMENU_ADDONS:Ljava/lang/String; = "wpn_addons"

.field public static final SUBMENU_MANAGE:Ljava/lang/String; = "wpn_manage_weapons"

.field private static final WTYPE_HEAVY:I = 0x5

.field private static final WTYPE_MELEE:I = 0x6

.field private static final WTYPE_PISTOL:I = 0x1

.field private static final WTYPE_RIFLE:I = 0x0

.field private static final WTYPE_SHOTGUN:I = 0x3

.field private static final WTYPE_SMG:I = 0x2

.field private static final WTYPE_SNIPER:I = 0x4

.field private static final WTYPE_THROWABLE:I = 0x7

.field private static sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

.field private static sDraftCode:Ljava/lang/String;

.field private static sDraftTitle:Ljava/lang/String;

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

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_PATH()Landroid/graphics/Path;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_PATH:Landroid/graphics/Path;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_RECT()Landroid/graphics/RectF;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_RECT:Landroid/graphics/RectF;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetDRAW_STROKE()Landroid/graphics/Paint;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsActiveSession()Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsActiveSession(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddWeapon(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->addWeapon(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smblendColor(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->blendColor(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smclassifyWeaponType(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->classifyWeaponType(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdeleteWeapon(Lc/v;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->deleteWeapon(Lc/v;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smderiveCardBg(Lg/a;Z)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->deriveCardBg(Lg/a;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smderiveHairlineBorder(Lg/a;Z)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->deriveHairlineBorder(Lg/a;Z)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smderiveSearchBg(Lg/a;IZ)I
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->deriveSearchBg(Lg/a;IZ)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smformatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->formatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmakeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrefreshAddOnsLiveOrRebuild(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->refreshAddOnsLiveOrRebuild(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smupdateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smwithAlpha(II)I
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->MAIN:Landroid/os/Handler;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    const-string v1, ""

    sput-object v1, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_PATH:Landroid/graphics/Path;

    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_RECT:Landroid/graphics/RectF;

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_FILL:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->DRAW_STROKE:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSectionHeader(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;I)V
    .locals 1

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p1, p2, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x1

    const/high16 p2, 0x41380000    # 11.5f

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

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

.method private static addWeapon(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V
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

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v1

    filled-new-array {p1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clearDraftInputs()V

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

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->show(Lc/v;)V

    return-void

    :cond_2
    :goto_0
    const-string p1, "Enter Title and Weapon Code"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_3
    :goto_1
    return-void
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

    invoke-static {v2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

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

    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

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

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

    move-result p0

    shl-int/lit8 p1, v0, 0x18

    shl-int/lit8 p2, v2, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v3, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V
    .locals 17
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
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;

    move-object/from16 v4, p3

    invoke-direct {v3, v2, v4}, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;-><init>(Landroid/content/Context;Lg/a;)V

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    const/high16 v4, 0x42100000    # 36.0f

    invoke-static {v2, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v10

    iget v4, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    iget v5, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    const-wide/high16 v6, 0x4012000000000000L    # 4.5

    invoke-static {v4, v5, v6, v7}, La/i;->L(IID)I

    move-result v11

    nop

    const-string v4, "BACK TO MY ADD-ON WEAPONS"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget v5, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accentSoftBg:I

    iget v6, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->cardPressBg:I

    iget v7, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accentBorder:I

    iget v8, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accentFg:I

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/d4trainer/plus/WeaponAddOnPanel$3;

    invoke-direct {v5, v0}, Lcom/d4trainer/plus/WeaponAddOnPanel$3;-><init>(Lc/v;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v5, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "ADD CUSTOM WEAPON TO LIST"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4, v9}, Lcom/d4trainer/plus/WeaponAddOnPanel;->addSectionHeader(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;I)V

    const-string v4, "Title (e.g. M4A1 Tactical)"

    invoke-static {v2, v3, v4}, Lcom/d4trainer/plus/WeaponAddOnPanel;->styleInput(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v10

    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

    if-eqz v4, :cond_0

    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setSelection(I)V

    :cond_0
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, v10}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    new-instance v4, Lcom/d4trainer/plus/WeaponAddOnPanel$4;

    invoke-direct {v4, v0, v10}, Lcom/d4trainer/plus/WeaponAddOnPanel$4;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v4, "Weapon code (e.g. WEAPON_M4A1)"

    invoke-static {v2, v3, v4}, Lcom/d4trainer/plus/WeaponAddOnPanel;->styleInput(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v4

    sget-object v5, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

    if-eqz v5, :cond_1

    sget-object v5, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1

    sget-object v5, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    sget-object v5, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setSelection(I)V

    :cond_1
    new-instance v5, Ljava/lang/ref/WeakReference;

    invoke-direct {v5, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v5, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    new-instance v5, Lcom/d4trainer/plus/WeaponAddOnPanel$5;

    invoke-direct {v5, v0, v4}, Lcom/d4trainer/plus/WeaponAddOnPanel$5;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v5, v15, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string v5, "ADD"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object v7, v4

    move-object v4, v5

    iget v5, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    iget v8, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    const/high16 v6, -0x1000000

    const v15, 0x3e19999a    # 0.15f

    invoke-static {v8, v6, v15}, Lcom/d4trainer/plus/WeaponAddOnPanel;->blendColor(IIF)I

    move-result v6

    move-object v8, v7

    iget v7, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    move v15, v11

    move-object v11, v8

    move v8, v15

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x42800000    # 64.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v5, Lcom/d4trainer/plus/WeaponAddOnPanel$6;

    invoke-direct {v5, v0, v10, v11}, Lcom/d4trainer/plus/WeaponAddOnPanel$6;-><init>(Lc/v;Landroid/widget/EditText;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v14, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string v4, "SAVED WEAPONS"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v10, " ("

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v11, ")"

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v2, v3, v4, v9}, Lcom/d4trainer/plus/WeaponAddOnPanel;->addSectionHeader(Landroid/widget/LinearLayout;Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;I)V

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v2, "No saved weapons yet."

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v2, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->textMuted:I

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_2
    const/4 v14, 0x0

    :goto_0
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v14, v4, :cond_4

    nop

    move-object/from16 v4, p4

    invoke-virtual {v4, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    aget-object v8, v5, v7

    const/4 v7, 0x1

    aget-object v7, v5, v7

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v3, v7}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makeManageRowLabel(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/WeaponAddOnPanel$7;

    invoke-direct {v8, v0, v5}, Lcom/d4trainer/plus/WeaponAddOnPanel$7;-><init>(Lc/v;[Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    invoke-direct {v5, v12, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    iget-boolean v5, v3, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->light:Z

    if-eqz v5, :cond_3

    const v5, -0x46e3e4

    goto :goto_1

    :cond_3
    const v5, -0x35a5b

    :goto_1
    move v8, v5

    const-string v4, "\u2715"

    const v5, 0x28dc2626

    move-object v7, v6

    const v6, 0x55dc2626

    move-object/from16 v16, v7

    const v7, -0x5510bbbc

    move-object/from16 v12, v16

    invoke-static/range {v2 .. v8}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x42280000    # 42.0f

    invoke-static {v2, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v5, Lcom/d4trainer/plus/WeaponAddOnPanel$8;

    invoke-direct {v5, v0, v14}, Lcom/d4trainer/plus/WeaponAddOnPanel$8;-><init>(Lc/v;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v12, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v14, v14, 0x1

    move v12, v6

    goto/16 :goto_0

    :cond_4
    return-void
.end method

.method private static captureDraftInputs()V
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/EditText;

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1

    sget-object v1, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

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
    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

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
    sput-object v2, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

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

.method private static classifyWeaponType(Ljava/lang/String;Ljava/lang/String;)I
    .locals 23

    const-string v0, ""

    if-eqz p0, :cond_0

    move-object/from16 v1, p0

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    if-eqz p1, :cond_1

    move-object/from16 v0, p1

    :cond_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v11, "stinger"

    const-string v12, "heavy_"

    const-string v1, "rpg"

    const-string v2, "launcher"

    const-string v3, "minigun"

    const-string v4, "railgun"

    const-string v5, "bazooka"

    const-string v6, "missile"

    const-string v7, "homing"

    const-string v8, "flamethrower"

    const-string v9, "cannon"

    const-string v10, "javelin"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v0, 0x5

    return v0

    :cond_2
    const-string v19, "scythe"

    const-string v20, "spear"

    const-string v1, "knife"

    const-string v2, "sword"

    const-string v3, "katana"

    const-string v4, "machete"

    const-string v5, "dagger"

    const-string v6, "axe"

    const-string v7, "hatchet"

    const-string v8, "baseball"

    const-string v9, "_bat"

    const-string v10, "baton"

    const-string v11, "crowbar"

    const-string v12, "hammer"

    const-string v13, "wrench"

    const-string v14, "blade"

    const-string v15, "lightsaber"

    const-string v16, "knuckle"

    const-string v17, "club"

    const-string v18, "melee"

    filled-new-array/range {v1 .. v20}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x6

    return v0

    :cond_3
    const-string v21, "fn57"

    const-string v22, "five_seven"

    const-string v1, "pistol"

    const-string v2, "revolver"

    const-string v3, "glock"

    const-string v4, "g17"

    const-string v5, "g18"

    const-string v6, "g19"

    const-string v7, "deagle"

    const-string v8, "beretta"

    const-string v9, "m9"

    const-string v10, "1911"

    const-string v11, "usp"

    const-string v12, "p226"

    const-string v13, "p250"

    const-string v14, "vp9"

    const-string v15, "taser"

    const-string v16, "stungun"

    const-string v17, "flaregun"

    const-string v18, "handgun"

    const-string v19, "colt"

    const-string v20, "magnum"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    const-string v13, "bzgas"

    const-string v14, "throw"

    const-string v1, "grenade"

    const-string v2, "molotov"

    const-string v3, "sticky"

    const-string v4, "c4"

    const-string v5, "proxmine"

    const-string v6, "landmine"

    const-string v7, "_mine"

    const-string v8, "flare"

    const-string v9, "smoke"

    const-string v10, "flashbang"

    const-string v11, "snowball"

    const-string v12, "pipebomb"

    filled-new-array/range {v1 .. v14}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v0, 0x7

    return v0

    :cond_5
    const-string v5, "lmg"

    const-string v6, "minimi"

    const-string v1, "m249"

    const-string v2, "m60"

    const-string v3, "pkm"

    const-string v4, "rpk"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_6

    return v2

    :cond_6
    const-string v19, "sr25"

    const-string v20, "sv98"

    const-string v3, "sniper"

    const-string v4, "awp"

    const-string v5, "awm"

    const-string v6, "barrett"

    const-string v7, "m82"

    const-string v8, "m24_"

    const-string v9, "m24a"

    const-string v10, "r700"

    const-string v11, "svd"

    const-string v12, "dmr"

    const-string v13, "marksman"

    const-string v14, "kar98"

    const-string v15, "mosin"

    const-string v16, "cheytac"

    const-string v17, "m200"

    const-string v18, "precision"

    filled-new-array/range {v3 .. v20}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v0, 0x4

    return v0

    :cond_7
    const-string v14, "sawnoff"

    const-string v15, "dbshotgun"

    const-string v3, "shotgun"

    const-string v4, "pump"

    const-string v5, "spas"

    const-string v6, "remington"

    const-string v7, "mossberg"

    const-string v8, "benelli"

    const-string v9, "saiga"

    const-string v10, "m870"

    const-string v11, "m1014"

    const-string v12, "aa12"

    const-string v13, "musket"

    filled-new-array/range {v3 .. v15}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const/4 v0, 0x3

    return v0

    :cond_8
    const-string v17, "thompson"

    const-string v18, "scorpion"

    const-string v3, "smg"

    const-string v4, "mp5"

    const-string v5, "mp7"

    const-string v6, "mp9"

    const-string v7, "mp40"

    const-string v8, "uzi"

    const-string v9, "vector"

    const-string v10, "p90"

    const-string v11, "mac10"

    const-string v12, "tec9"

    const-string v13, "pdw"

    const-string v14, "ump"

    const-string v15, "pp19"

    const-string v16, "bizon"

    filled-new-array/range {v3 .. v18}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->containsAny(Ljava/lang/String;[Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v0, 0x2

    return v0

    :cond_9
    return v2
.end method

.method private static clearDraftInputs()V
    .locals 1

    const-string v0, ""

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftTitle:Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sDraftCode:Ljava/lang/String;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageTitleEt:Ljava/lang/ref/WeakReference;

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sManageCodeEt:Ljava/lang/ref/WeakReference;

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

.method private static deleteWeapon(Lc/v;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    if-ltz p1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/String;

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1, v0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->save(Lf/a;Ljava/util/ArrayList;)V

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

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->show(Lc/v;)V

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

    invoke-static {v3, v0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->rgbDistance(II)I

    move-result v3

    if-lt v3, v2, :cond_0

    iget p0, p0, Lg/a;->f:I

    invoke-static {p0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    const/16 p0, -0xa

    goto :goto_0

    :cond_1
    const/16 p0, 0xe

    :goto_0
    invoke-static {v0, p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->shiftRgb(II)I

    move-result p0

    invoke-static {p0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->withAlpha(II)I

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

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->withAlpha(II)I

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
    invoke-static {p0, p2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->shiftRgb(II)I

    move-result p0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->withAlpha(II)I

    move-result p0

    return p0
.end method

.method private static detachActiveSession()V
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->dispose()V

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    :cond_0
    return-void
.end method

.method private static formatDetectedSubtitle(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "mods"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "update.rpf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "update2.rpf"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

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

    :cond_0
    const-string p0, "Weapon Add-On"

    return-object p0
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "wpn_addons"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "wpn_manage_weapons"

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
    .locals 7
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

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "addon_weapons_v1"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p0, v3

    if-nez v4, :cond_2

    goto :goto_1

    :cond_2
    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    filled-new-array {v6, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-object v0

    :cond_5
    :goto_2
    return-object v0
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

.method private static makeManageRowLabel(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 7

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget p2, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->textPrimary:I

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

    iget v1, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->cardBg:I

    iget v2, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->cardPressBg:I

    iget v3, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->border:I

    iget v4, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accentBorder:I

    iget v5, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->pillRadiusPx:I

    iget v6, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->strokePx:I

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static makePillButton(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;IIII)Landroid/widget/TextView;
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

    iget v4, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accent:I

    iget v5, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->pillRadiusPx:I

    iget v6, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->strokePx:I

    move v1, p3

    move v2, p4

    move v3, p5

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static refreshAddOnsLiveOrRebuild(Lc/v;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    if-eqz v0, :cond_0

    invoke-virtual {v0, p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->isBoundTo(Lc/v;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "wpn_addons"

    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lc/v;->c:Lf/a;

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->getCachedWeapons()Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1, p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->updateDataInPlace(Ljava/util/List;Ljava/util/ArrayList;)V

    return-void

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->show(Lc/v;)V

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

.method private static save(Lf/a;Ljava/util/ArrayList;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            "Ljava/util/ArrayList<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_3

    iget-object v0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    if-lez v2, :cond_1

    const/16 v3, 0xa

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/String;

    aget-object v4, v3, v1

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const/4 v5, 0x1

    aget-object v3, v3, v5

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "addon_weapons_v1"

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, p1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_3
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

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

    move-result v1

    ushr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    add-int/2addr v2, p1

    invoke-static {v2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

    move-result v2

    and-int/lit16 p0, p0, 0xff

    add-int/2addr p0, p1

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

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
    .locals 10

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

    move-result-object v0

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnPanel;->resolveTheme(Lc/v;)Lg/a;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    iget-object v2, p0, Lc/v;->t:Lc/w;

    iget v2, v2, Lc/w;->d:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v3

    iget-object v4, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_2

    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    iput-object v4, p0, Lc/v;->B:Landroid/widget/ScrollView;

    iget-object v7, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v7, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_2
    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    iget-object v2, p0, Lc/v;->h:Ljava/lang/String;

    const-string v3, "wpn_manage_weapons"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->captureDraftInputs()V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->detachActiveSession()V

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clearDraftInputs()V

    :goto_1
    iget-object v2, p0, Lc/v;->o:Lc/o;

    const/16 v7, 0x8

    invoke-virtual {v2, v7}, Lc/o;->setVisibility(I)V

    iget-boolean v2, p0, Lc/v;->v:Z

    if-eqz v2, :cond_4

    goto :goto_2

    :cond_4
    move v7, v6

    :goto_2
    invoke-virtual {v4, v7}, Landroid/widget/ScrollView;->setVisibility(I)V

    iget v2, v1, Lg/a;->h:I

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    const/4 v2, 0x0

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    invoke-static {p0, v6}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    iget-object v2, p0, Lc/v;->c:Lf/a;

    invoke-static {v2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v2

    iget-object v7, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v7, 0x41200000    # 10.0f

    if-eqz v3, :cond_5

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p0, v3, v0, v1, v2}, Lcom/d4trainer/plus/WeaponAddOnPanel;->buildManage(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V

    invoke-virtual {p0, v5}, Lc/v;->u(Z)V

    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lc/v;->z()V

    nop

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v0

    const-string v1, "weapons"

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

    const-string v1, "Add or remove custom add-on weapons."

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->updateChrome(Lc/v;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :cond_5
    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnPanel;->detachActiveSession()V

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    invoke-virtual {p0, v6}, Lc/v;->u(Z)V

    invoke-virtual {v4, v6, v6}, Landroid/widget/ScrollView;->scrollTo(II)V

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->getCachedWeapons()Ljava/util/List;

    move-result-object v3

    iget-object v8, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    new-instance v9, Lcom/d4trainer/plus/WeaponAddOnPanel$1;

    invoke-direct {v9, p0}, Lcom/d4trainer/plus/WeaponAddOnPanel$1;-><init>(Lc/v;)V

    invoke-static {v8, v6, v9}, Lcom/d4trainer/plus/WeaponAddOnScanner;->scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-static {v0, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v0, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v6, v5, v7, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    invoke-direct {v5, p0, v4, v0, v1}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;-><init>(Lc/v;Landroid/widget/ScrollView;Landroid/content/Context;Lg/a;)V

    sput-object v5, Lcom/d4trainer/plus/WeaponAddOnPanel;->sActiveSession:Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;

    invoke-virtual {v5, v6, v3, v2}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->buildInto(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/util/ArrayList;)V

    new-instance v0, Lcom/d4trainer/plus/WeaponAddOnPanel$2;

    invoke-direct {v0, v5}, Lcom/d4trainer/plus/WeaponAddOnPanel$2;-><init>(Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lc/v;->z()V

    invoke-virtual {v5}, Lcom/d4trainer/plus/WeaponAddOnPanel$WeaponGridSession;->syncFooterChrome()V

    :goto_3
    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method private static styleInput(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;Ljava/lang/String;)Landroid/widget/EditText;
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

    iget p2, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->textPrimary:I

    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setTextColor(I)V

    iget p2, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->textMuted:I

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

    iget v1, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->searchBg:I

    iget v2, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->searchBg:I

    iget v3, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->border:I

    iget v4, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->accentBorder:I

    iget v5, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->pillRadiusPx:I

    iget v6, p1, Lcom/d4trainer/plus/WeaponAddOnPanel$Palette;->strokePx:I

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/WeaponAddOnPanel;->makeCardSelector(IIIIII)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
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

    invoke-static {p1}, Lcom/d4trainer/plus/WeaponAddOnPanel;->clamp255(I)I

    move-result p1

    shl-int/lit8 p1, p1, 0x18

    or-int/2addr p0, p1

    return p0
.end method
