.class public final Lcom/d4trainer/plus/VehicleSpawnerGridPanel;
.super Ljava/lang/Object;
.source "VehicleSpawnerGridPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;,
        Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;,
        Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;,
        Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;,
        Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;
    }
.end annotation


# static fields
.field private static final GRID_MODE_CATS:I = 0x1

.field private static final GRID_MODE_EMPTY:I = 0x3

.field private static final GRID_MODE_NONE:I = 0x0

.field private static final GRID_MODE_VEHICLES:I = 0x2

.field private static final PAGE_SIZE:I = 0xc

.field private static final SEARCH_DEBOUNCE_MS:J = 0x50L

.field private static sAllVehicles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static sCatCount:I

.field private static sCatCtx:Landroid/content/Context;

.field private static sCatHost:Lc/v;

.field private static sCatLanguage:I

.field private static sCatRows:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static sCatScale:F

.field private static sCatTheme:Lg/a;

.field private static sCatTwoCol:Z

.field private static sCategories:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static sClearBtn:Landroid/widget/TextView;

.field private static sCurrentPage:I

.field private static sEmptyTv:Landroid/widget/TextView;

.field private static sFilterCat:I

.field private static sFilterQ:Ljava/lang/String;

.field private static sFilterSrc:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static sFiltered:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;",
            ">;"
        }
    .end annotation
.end field

.field private static sGridContainer:Landroid/widget/LinearLayout;

.field private static sGridMode:I

.field private static final sHandler:Landroid/os/Handler;

.field private static sIndexedSource:[Ljava/lang/String;

.field private static sLastSubmenu:Ljava/lang/String;

.field private static sPendingFilter:Ljava/lang/Runnable;

.field private static sPoolCards:[Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

.field private static sPoolCtx:Landroid/content/Context;

.field private static sPoolLanguage:I

.field private static sPoolPerRow:I

.field private static sPoolRows:[Landroid/widget/LinearLayout;

.field private static sPoolScale:F

.field private static sPoolTheme:Lg/a;

.field private static sQuery:Ljava/lang/String;

.field private static sScrollView:Landroid/widget/ScrollView;

.field private static sSearchEdit:Landroid/widget/EditText;

.field private static sSelectedCategory:I

.field private static sSuppressWatcher:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetsHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingFilter()Ljava/lang/Runnable;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPendingFilter:Ljava/lang/Runnable;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsSuppressWatcher()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSuppressWatcher:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsCurrentPage(I)V
    .locals 0

    sput p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingFilter(Ljava/lang/Runnable;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPendingFilter:Ljava/lang/Runnable;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsQuery(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsSuppressWatcher(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSuppressWatcher:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smcancelPendingFilter()V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->cancelPendingFilter()V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhideKeyboard(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->hideKeyboard(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrenderCurrentPage(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->renderCurrentPage(Lc/v;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sHandler:Landroid/os/Handler;

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    const/4 v1, 0x0

    sput v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    const-string v2, ""

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    sput-boolean v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSuppressWatcher:Z

    const/4 v2, 0x0

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sLastSubmenu:Ljava/lang/String;

    sput v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatLanguage:I

    sput v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCount:I

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sput-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFiltered:Ljava/util/ArrayList;

    const/high16 v3, -0x80000000

    sput v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterCat:I

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterQ:Ljava/lang/String;

    sput v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    const/4 v1, 0x2

    sput v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolPerRow:I

    sput v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolLanguage:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static bindVehicleCard(Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;Z)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->entry:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-object p1, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->entry:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->thumb:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;

    iget v1, p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->vehClass:I

    invoke-virtual {v0, v1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;->setVehClass(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->nameTv:Landroid/widget/TextView;

    iget-object v1, p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->displayName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->catTv:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->categoryName:Ljava/lang/String;

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static buildCategoryCard(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;ZF)Landroid/view/View;
    .locals 16

    move-object/from16 v1, p1

    move-object/from16 v5, p2

    move-object/from16 v6, p3

    const/high16 v0, 0x42800000    # 64.0f

    invoke-static {v1, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/4 v10, 0x0

    if-eqz v5, :cond_0

    iget v11, v5, Lg/a;->n:I

    if-eqz v11, :cond_0

    iget v11, v5, Lg/a;->n:I

    goto :goto_0

    :cond_0
    sget-object v11, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v11, v11, v10

    iget v11, v11, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    if-eqz v5, :cond_1

    iget v12, v5, Lg/a;->i:I

    if-eqz v12, :cond_1

    iget v12, v5, Lg/a;->i:I

    goto :goto_1

    :cond_1
    sget-object v12, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v12, v12, v10

    iget v12, v12, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_1
    if-eqz v5, :cond_2

    iget v13, v5, Lg/a;->j:I

    if-eqz v13, :cond_2

    iget v13, v5, Lg/a;->j:I

    goto :goto_2

    :cond_2
    sget-object v13, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v13, v13, v10

    iget v13, v13, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_2
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-virtual {v14, v3, v2, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v5, v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v2

    invoke-virtual {v0, v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;

    iget v2, v6, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->vehClass:I

    move v3, v11

    move v4, v13

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;-><init>(Landroid/content/Context;IIILg/a;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x42080000    # 34.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v3, v6, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->name:Ljava/lang/String;

    if-eqz p4, :cond_3

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v5, p5, v3

    invoke-virtual {v2, v9, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v5, "sans-serif"

    invoke-static {v5, v9}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v8, 0x4

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget v8, v6, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;->count:I

    const-string v11, " vehicles"

    const-string v12, " kendaraan"

    invoke-static {v11, v12}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const v8, 0x41333333    # 11.2f

    mul-float v8, v8, p5

    invoke-virtual {v2, v9, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v5, v10}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v5, 0x3

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v11, -0x2

    invoke-direct {v5, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40200000    # 2.5f

    invoke-static {v1, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;

    const/16 v2, 0x19

    invoke-direct {v0, v1, v2, v4}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;-><init>(Landroid/content/Context;II)V

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v14, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    new-instance v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v6}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$6;-><init>(Lc/v;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v14
.end method

.method private static buildInlineSearchBar(Lc/v;Landroid/content/Context;Lg/a;I)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v3

    const/high16 v4, 0x42200000    # 40.0f

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-static {v1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    const/4 v9, 0x1

    invoke-static {v9, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/4 v10, 0x0

    if-eqz v2, :cond_0

    iget v11, v2, Lg/a;->i:I

    if-eqz v11, :cond_0

    iget v11, v2, Lg/a;->i:I

    goto :goto_0

    :cond_0
    sget-object v11, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v11, v11, v10

    iget v11, v11, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_0
    if-eqz v2, :cond_1

    iget v12, v2, Lg/a;->j:I

    if-eqz v12, :cond_1

    iget v12, v2, Lg/a;->j:I

    goto :goto_1

    :cond_1
    sget-object v12, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v12, v12, v10

    iget v12, v12, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_1
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v14, 0x10

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    const/high16 v15, 0x40800000    # 4.0f

    invoke-static {v1, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v13, v5, v10, v15, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v2}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveControlSurface(Lg/a;)I

    move-result v15

    invoke-virtual {v5, v15}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v6, v6

    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v2, v10}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v2

    invoke-virtual {v5, v8, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v13, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;

    invoke-direct {v2, v1, v14, v12}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VectorMiniView;-><init>(Landroid/content/Context;II)V

    const/high16 v5, 0x41900000    # 18.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v13, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v2

    if-ltz p3, :cond_4

    invoke-static/range {p3 .. p3}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryName(I)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    if-eqz v2, :cond_3

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_2
    const-string v5, ""

    :cond_3
    :goto_2
    const-string v2, "Search in "

    const-string v6, "Cari di "

    invoke-static {v2, v6}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, "..."

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_4
    const-string v2, "Search all vehicles..."

    const-string v5, "Cari semua kendaraan..."

    invoke-static {v2, v5}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_3
    new-instance v5, Landroid/widget/EditText;

    invoke-direct {v5, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    sput-object v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSearchEdit:Landroid/widget/EditText;

    invoke-virtual {v5, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v6, 0x0

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v5, v11}, Landroid/widget/EditText;->setTextColor(I)V

    invoke-virtual {v5, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/high16 v6, 0x41500000    # 13.0f

    mul-float/2addr v3, v6

    invoke-virtual {v5, v9, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    const-string v6, "sans-serif"

    invoke-static {v6, v10}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v2, 0x10000003

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v5, v10, v6, v10, v2}, Landroid/widget/EditText;->setPadding(IIII)V

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    if-eqz v2, :cond_5

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    sput-boolean v9, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSuppressWatcher:Z

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setSelection(I)V

    sput-boolean v10, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSuppressWatcher:Z

    :cond_5
    new-instance v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$1;

    invoke-direct {v2, v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$1;-><init>(Lc/v;)V

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    new-instance v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;

    invoke-direct {v2, v0, v5, v1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$2;-><init>(Lc/v;Landroid/widget/EditText;Landroid/content/Context;)V

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$3;

    invoke-direct {v2, v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$3;-><init>(Lc/v;)V

    invoke-virtual {v5, v2}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sClearBtn:Landroid/widget/TextView;

    const-string v6, "\u2715"

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v9, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v3, 0x11

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    if-eqz v3, :cond_6

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    move v3, v10

    goto :goto_4

    :cond_6
    const/16 v3, 0x8

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    new-instance v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;

    invoke-direct {v3, v0, v5, v2}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$4;-><init>(Lc/v;Landroid/widget/EditText;Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;

    invoke-direct {v3, v2, v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$5;-><init>(Landroid/widget/TextView;Lc/v;)V

    invoke-virtual {v5, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v10, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v0, 0x42080000    # 34.0f

    invoke-static {v1, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v0, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v13
.end method

.method private static buildPool(Lc/v;Landroid/content/Context;Lg/a;ZFI)V
    .locals 9

    add-int/lit8 v0, p5, 0xc

    add-int/lit8 v0, v0, -0x1

    div-int/2addr v0, p5

    new-array v1, v0, [Landroid/widget/LinearLayout;

    sput-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    const/16 v1, 0xc

    new-array v1, v1, [Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    sput-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCards:[Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    sput p5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolPerRow:I

    sput-object p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCtx:Landroid/content/Context;

    sput-object p2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolTheme:Lg/a;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    sput v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolLanguage:I

    sput p4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolScale:F

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    move v4, v1

    :goto_1
    if-ge v4, p5, :cond_0

    invoke-static {p0, p1, p2, p3, p4}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildVehicleCard(Lc/v;Landroid/content/Context;Lg/a;ZF)Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    move-result-object v5

    sget-object v6, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCards:[Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    mul-int v7, v2, p5

    add-int/2addr v7, v4

    aput-object v5, v6, v7

    iget-object v5, v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->card:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_0
    sget-object v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    aput-object v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static buildVehicleCard(Lc/v;Landroid/content/Context;Lg/a;ZF)Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;
    .locals 16

    move-object/from16 v1, p1

    move-object/from16 v5, p2

    const/high16 v0, 0x42800000    # 64.0f

    invoke-static {v1, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    const/high16 v2, 0x41100000    # 9.0f

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v1, v2}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-static {v1, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, 0x1

    invoke-static {v8, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const/4 v9, 0x0

    if-eqz v5, :cond_0

    iget v10, v5, Lg/a;->n:I

    if-eqz v10, :cond_0

    iget v10, v5, Lg/a;->n:I

    goto :goto_0

    :cond_0
    sget-object v10, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v10, v10, v9

    iget v10, v10, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->accentPrimary:I

    :goto_0
    if-eqz v5, :cond_1

    iget v11, v5, Lg/a;->i:I

    if-eqz v11, :cond_1

    iget v11, v5, Lg/a;->i:I

    goto :goto_1

    :cond_1
    sget-object v11, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v11, v11, v9

    iget v11, v11, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textPrimary:I

    :goto_1
    if-eqz v5, :cond_2

    iget v12, v5, Lg/a;->j:I

    if-eqz v12, :cond_2

    iget v12, v5, Lg/a;->j:I

    goto :goto_2

    :cond_2
    sget-object v12, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v12, v12, v9

    iget v12, v12, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_2
    new-instance v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    const/4 v14, 0x0

    invoke-direct {v13, v14}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;-><init>(Lcom/d4trainer/plus/VehicleSpawnerGridPanel-IA;)V

    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v14, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v15, 0x10

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-virtual {v14, v3, v2, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-static {v5}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardSurface(Lg/a;)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v2, v4

    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v5, v9}, Lcom/d4trainer/plus/TrainerDesignTokens;->resolveCardBorder(Lg/a;Z)I

    move-result v2

    invoke-virtual {v0, v7, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;

    const/4 v2, 0x0

    move v3, v10

    move v4, v12

    invoke-direct/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;-><init>(Landroid/content/Context;IIILg/a;)V

    iput-object v0, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->thumb:Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleThumbView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42400000    # 48.0f

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x42080000    # 34.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v14, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->nameTv:Landroid/widget/TextView;

    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41500000    # 13.0f

    mul-float v3, v3, p4

    invoke-virtual {v2, v8, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v3, "sans-serif"

    invoke-static {v3, v8}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v5, 0x4

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v2, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->catTv:Landroid/widget/TextView;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const v4, 0x41333333    # 11.2f

    mul-float v4, v4, p4

    invoke-virtual {v2, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v3, v9}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v3, 0x3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40200000    # 2.5f

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v9, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    new-instance v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;

    move-object/from16 v1, p0

    invoke-direct {v0, v13, v1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$9;-><init>(Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;Lc/v;)V

    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v13
.end method

.method private static cancelPendingFilter()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPendingFilter:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sHandler:Landroid/os/Handler;

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPendingFilter:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPendingFilter:Ljava/lang/Runnable;

    :cond_0
    return-void
.end method

.method private static ensureCatalogIndexed()V
    .locals 13

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategories()[Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sIndexedSource:[Ljava/lang/String;

    if-ne v0, v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sIndexedSource:[Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x352

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryCount()I

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    const/16 v3, 0x10

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v1, :cond_7

    invoke-static {v4}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryName(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategoryItems(I)[Ljava/lang/String;

    move-result-object v6

    nop

    if-eqz v6, :cond_4

    move v7, v3

    move v8, v7

    :goto_1
    array-length v9, v6

    if-ge v7, v9, :cond_5

    aget-object v9, v6, v7

    if-eqz v9, :cond_3

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_1

    goto :goto_3

    :cond_1
    const/16 v10, 0x3a

    invoke-virtual {v9, v10}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-lez v10, :cond_2

    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v12

    if-ge v11, v12, :cond_2

    invoke-virtual {v9, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    :goto_2
    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    new-instance v11, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

    invoke-direct {v11, v10, v9, v5, v4}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    :cond_3
    :goto_3
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_4
    move v8, v3

    :cond_5
    if-eqz v5, :cond_6

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    if-lez v8, :cond_6

    new-instance v6, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    invoke-direct {v6, v4, v5, v8}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;-><init>(ILjava/lang/String;I)V

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    return-void
.end method

.method private static getFiltered(Ljava/lang/String;Z)Ljava/util/ArrayList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z)",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterSrc:Ljava/util/ArrayList;

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    if-ne v0, v1, :cond_0

    sget v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterCat:I

    sget v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterQ:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterQ:Ljava/lang/String;

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFiltered:Ljava/util/ArrayList;

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    if-eqz p1, :cond_1

    const/16 v1, 0x40

    goto :goto_0

    :cond_1
    const/16 v1, 0x80

    :goto_0
    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v1, 0x0

    :goto_1
    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

    sget v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    if-ltz v3, :cond_2

    iget v3, v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->categoryIdx:I

    sget v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    if-eq v3, v4, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p1, :cond_3

    iget-object v3, v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->displayLower:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->codeLower:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    iget-object v3, v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;->catLower:Ljava/lang/String;

    invoke-virtual {v3, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFiltered:Ljava/util/ArrayList;

    sget-object p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sAllVehicles:Ljava/util/ArrayList;

    sput-object p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterSrc:Ljava/util/ArrayList;

    sget p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    sput p1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterCat:I

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sFilterQ:Ljava/lang/String;

    return-object v0
.end method

.method public static hide(Lc/v;)V
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->onLeave(Lc/v;)V

    if-eqz p0, :cond_0

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    :cond_0
    if-eqz p0, :cond_1

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_1

    iget-object p0, p0, Lc/v;->o:Lc/o;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lc/o;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method private static hideKeyboard(Lc/v;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSearchEdit:Landroid/widget/EditText;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    :try_start_0
    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSearchEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "input_method"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSearchEdit:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSearchEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    :cond_1
    if-eqz p0, :cond_2

    invoke-virtual {p0, v1}, Lc/v;->u(Z)V

    :cond_2
    return-void
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "veh_categories"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/d4trainer/spawner/VehicleCatalog;->parseCategoryIndex(Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static onLeave(Lc/v;)V
    .locals 0

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->cancelPendingFilter()V

    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->clearFooterPagination()V

    const/4 p0, 0x0

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->resetPool()V

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSearchEdit:Landroid/widget/EditText;

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sClearBtn:Landroid/widget/TextView;

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sScrollView:Landroid/widget/ScrollView;

    sput-object p0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sLastSubmenu:Ljava/lang/String;

    return-void
.end method

.method public static onPeek(Lc/v;Z)V
    .locals 2

    if-eqz p0, :cond_4

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-eqz p1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVisibility(I)V

    :cond_2
    if-eqz p1, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->cancelPendingFilter()V

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->hideKeyboard(Lc/v;)V

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private static renderCategoriesGrid(Lc/v;)V
    .locals 18

    move-object/from16 v0, p0

    iget-object v1, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, v0, Lc/v;->t:Lc/w;

    iget-object v2, v2, Lc/w;->a:Lg/a;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v4

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v5

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iget-object v3, v0, Lc/v;->t:Lc/w;

    iget v3, v3, Lc/w;->d:I

    const/high16 v7, 0x43800000    # 256.0f

    invoke-static {v1, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-lt v3, v7, :cond_0

    move v7, v8

    goto :goto_0

    :cond_0
    move v7, v9

    :goto_0
    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v10

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatRows:Ljava/util/ArrayList;

    if-eqz v3, :cond_2

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCtx:Landroid/content/Context;

    if-ne v3, v1, :cond_2

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatTheme:Lg/a;

    if-ne v3, v2, :cond_2

    sget v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatLanguage:I

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v11

    if-ne v3, v11, :cond_2

    sget v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatScale:F

    cmpl-float v3, v3, v5

    if-nez v3, :cond_2

    sget-boolean v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatTwoCol:Z

    if-ne v3, v7, :cond_2

    sget v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCount:I

    if-ne v3, v10, :cond_2

    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatHost:Lc/v;

    if-eq v3, v0, :cond_1

    goto :goto_1

    :cond_1
    move v3, v9

    goto :goto_2

    :cond_2
    :goto_1
    move v3, v8

    :goto_2
    if-eqz v3, :cond_a

    new-instance v11, Ljava/util/ArrayList;

    if-eqz v7, :cond_3

    add-int/lit8 v3, v10, 0x1

    div-int/lit8 v3, v3, 0x2

    goto :goto_3

    :cond_3
    move v3, v10

    :goto_3
    invoke-direct {v11, v3}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v13, -0x1

    if-eqz v7, :cond_7

    if-le v10, v8, :cond_7

    move v14, v9

    :goto_4
    if-ge v14, v10, :cond_6

    add-int/lit8 v15, v14, 0x1

    if-ge v15, v10, :cond_5

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    sget-object v8, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    invoke-virtual {v8, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    move-object/from16 v17, v8

    move-object v8, v3

    move-object/from16 v3, v17

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildCategoryCard(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;ZF)Landroid/view/View;

    move-result-object v3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v0, v9, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v8, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    invoke-virtual {v0, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildCategoryCard(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;ZF)Landroid/view/View;

    move-result-object v3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    add-int/lit8 v3, v14, 0x2

    if-ge v3, v10, :cond_4

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_4
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v11, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_5
    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildCategoryCard(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;ZF)Landroid/view/View;

    move-result-object v3

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v0, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_5
    add-int/lit8 v14, v14, 0x2

    const/4 v8, 0x1

    move-object/from16 v0, p0

    goto :goto_4

    :cond_6
    move-object/from16 v0, p0

    goto :goto_7

    :cond_7
    move v8, v9

    :goto_6
    if-ge v8, v10, :cond_9

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCategories:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildCategoryCard(Lc/v;Landroid/content/Context;Lg/a;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$CategoryEntry;ZF)Landroid/view/View;

    move-result-object v3

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    add-int/lit8 v8, v8, 0x1

    if-ge v8, v10, :cond_8

    iput v6, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_8
    invoke-virtual {v3, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_9
    move-object/from16 v0, p0

    :goto_7
    sput-object v11, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatRows:Ljava/util/ArrayList;

    sput-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCtx:Landroid/content/Context;

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatTheme:Lg/a;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    sput v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatLanguage:I

    sput v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatScale:F

    sput-boolean v7, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatTwoCol:Z

    sput v10, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCount:I

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatHost:Lc/v;

    sput v9, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    :cond_a
    sget v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    const/4 v2, 0x1

    if-eq v1, v2, :cond_d

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    move v1, v9

    :goto_8
    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatRows:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_c

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatRows:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    instance-of v3, v3, Landroid/view/ViewGroup;

    if-eqz v3, :cond_b

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    check-cast v3, Landroid/view/ViewGroup;

    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_b
    sget-object v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_c
    const/16 v16, 0x1

    sput v16, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    :cond_d
    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sScrollView:Landroid/widget/ScrollView;

    if-eqz v1, :cond_e

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v9, v9}, Landroid/widget/ScrollView;->scrollTo(II)V

    :cond_e
    invoke-static {}, Lcom/d4trainer/plus/TrainerUiStyle;->clearFooterPagination()V

    iget-object v1, v0, Lc/v;->p:Lc/l;

    if-eqz v1, :cond_f

    iget-object v1, v0, Lc/v;->p:Lc/l;

    const-string v2, " classes"

    const-string v3, " kategori"

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lc/l;->g:Ljava/lang/String;

    iget-object v1, v0, Lc/v;->p:Lc/l;

    const-string v2, "Select a vehicle category."

    const-string v3, "Pilih kategori kendaraan."

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lc/l;->h:Ljava/lang/String;

    iget-object v1, v0, Lc/v;->p:Lc/l;

    invoke-virtual {v1}, Lc/l;->b()V

    iget-object v0, v0, Lc/v;->p:Lc/l;

    invoke-virtual {v0}, Lc/l;->invalidate()V

    :cond_f
    return-void
.end method

.method private static renderCurrentPage(Lc/v;)V
    .locals 4

    if-eqz p0, :cond_3

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_3

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    xor-int/lit8 v2, v1, 0x1

    sget v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    if-gez v3, :cond_2

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->renderCategoriesGrid(Lc/v;)V

    return-void

    :cond_2
    invoke-static {p0, v0, v2}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->renderVehicleGrid(Lc/v;Ljava/lang/String;Z)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static renderVehicleGrid(Lc/v;Ljava/lang/String;Z)V
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v1}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, v0, Lc/v;->t:Lc/w;

    iget-object v2, v2, Lc/w;->a:Lg/a;

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isLocalized()Z

    move-result v3

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v4

    invoke-static/range {p1 .. p2}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->getFiltered(Ljava/lang/String;Z)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    add-int/lit8 v5, v7, 0xc

    const/4 v8, 0x1

    sub-int/2addr v5, v8

    div-int/lit8 v5, v5, 0xc

    invoke-static {v8, v5}, Ljava/lang/Math;->max(II)I

    move-result v9

    sget v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    if-lt v5, v9, :cond_0

    add-int/lit8 v5, v9, -0x1

    sput v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    :cond_0
    sget v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    const/4 v10, 0x0

    if-gez v5, :cond_1

    sput v10, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    :cond_1
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    if-eqz v2, :cond_2

    iget v5, v2, Lg/a;->j:I

    if-eqz v5, :cond_2

    iget v5, v2, Lg/a;->j:I

    goto :goto_0

    :cond_2
    sget-object v5, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v5, v5, v10

    iget v5, v5, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->textMuted:I

    :goto_0
    iget-object v12, v0, Lc/v;->t:Lc/w;

    iget v12, v12, Lc/w;->d:I

    const/high16 v13, 0x43800000    # 256.0f

    invoke-static {v1, v13}, La/i;->r(Landroid/content/Context;F)I

    move-result v13

    if-lt v12, v13, :cond_3

    move v12, v8

    goto :goto_1

    :cond_3
    move v12, v10

    :goto_1
    const/4 v13, -0x2

    const/4 v14, -0x1

    if-nez v7, :cond_6

    sget v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_4

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sEmptyTv:Landroid/widget/TextView;

    if-nez v2, :cond_5

    :cond_4
    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41500000    # 13.0f

    mul-float/2addr v4, v5

    invoke-virtual {v2, v8, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    const/16 v4, 0x11

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41e00000    # 28.0f

    invoke-static {v1, v4}, La/i;->r(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v6, v4, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    sput-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sEmptyTv:Landroid/widget/TextView;

    sput v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    :cond_5
    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sEmptyTv:Landroid/widget/TextView;

    const-string v2, "No matching vehicles found. Try another search term."

    const-string v3, "Kendaraan tidak ditemukan. Coba kata kunci lain."

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move/from16 p1, v8

    goto/16 :goto_c

    :cond_6
    const/4 v15, 0x2

    if-eqz v12, :cond_7

    move v5, v15

    goto :goto_2

    :cond_7
    move v5, v8

    :goto_2
    sget-object v12, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCards:[Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    if-eqz v12, :cond_9

    sget-object v12, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCtx:Landroid/content/Context;

    if-ne v12, v1, :cond_9

    sget-object v12, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolTheme:Lg/a;

    if-ne v12, v2, :cond_9

    sget v12, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolLanguage:I

    move/from16 p1, v8

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v8

    if-ne v12, v8, :cond_a

    sget v8, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolScale:F

    cmpl-float v8, v8, v4

    if-nez v8, :cond_a

    sget v8, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolPerRow:I

    if-eq v8, v5, :cond_8

    goto :goto_3

    :cond_8
    move v8, v10

    goto :goto_4

    :cond_9
    move/from16 p1, v8

    :cond_a
    :goto_3
    move/from16 v8, p1

    :goto_4
    if-eqz v8, :cond_b

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildPool(Lc/v;Landroid/content/Context;Lg/a;ZFI)V

    sput v10, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    :cond_b
    sget v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    if-eq v1, v15, :cond_d

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    move v1, v10

    :goto_5
    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    array-length v2, v2

    if-ge v1, v2, :cond_c

    sget-object v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    sget-object v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    aget-object v4, v4, v1

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_c
    sput v15, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    :cond_d
    sget v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    mul-int/lit8 v1, v1, 0xc

    add-int/lit8 v2, v1, 0xc

    invoke-static {v7, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    sub-int v4, v2, v1

    add-int/2addr v4, v5

    add-int/lit8 v4, v4, -0x1

    div-int/2addr v4, v5

    move v7, v10

    :goto_6
    sget-object v8, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    array-length v8, v8

    if-ge v7, v8, :cond_15

    sget-object v8, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    aget-object v8, v8, v7

    const/16 v12, 0x8

    if-lt v7, v4, :cond_e

    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_b

    :cond_e
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    invoke-virtual {v8}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v13

    check-cast v13, Landroid/widget/LinearLayout$LayoutParams;

    add-int/lit8 v14, v7, 0x1

    if-ge v14, v4, :cond_f

    move v14, v11

    goto :goto_7

    :cond_f
    move v14, v10

    :goto_7
    iget v15, v13, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    if-eq v15, v14, :cond_10

    iput v14, v13, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v13}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10
    move v8, v10

    :goto_8
    if-ge v8, v5, :cond_14

    mul-int v13, v7, v5

    add-int v14, v1, v13

    add-int v15, v14, v8

    sget-object v16, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCards:[Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    add-int/2addr v13, v8

    aget-object v13, v16, v13

    if-ge v15, v2, :cond_11

    invoke-virtual {v6, v15}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;

    invoke-static {v13, v15, v3}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->bindVehicleCard(Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VehicleEntry;Z)V

    iget-object v15, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v15, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_9

    :cond_11
    iget-object v15, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v15, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :goto_9
    if-nez v8, :cond_13

    const/4 v15, 0x2

    if-ne v5, v15, :cond_13

    iget-object v12, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v12}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    check-cast v12, Landroid/widget/LinearLayout$LayoutParams;

    add-int/lit8 v14, v14, 0x1

    if-ge v14, v2, :cond_12

    move v14, v11

    goto :goto_a

    :cond_12
    move v14, v10

    :goto_a
    iget v15, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    if-eq v15, v14, :cond_13

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v13, v13, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;->card:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v12}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_13
    add-int/lit8 v8, v8, 0x1

    const/16 v12, 0x8

    goto :goto_8

    :cond_14
    :goto_b
    add-int/lit8 v7, v7, 0x1

    const/4 v15, 0x2

    goto :goto_6

    :cond_15
    :goto_c
    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sScrollView:Landroid/widget/ScrollView;

    if-eqz v1, :cond_16

    sget-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sScrollView:Landroid/widget/ScrollView;

    invoke-virtual {v1, v10, v10}, Landroid/widget/ScrollView;->scrollTo(II)V

    :cond_16
    iget-object v1, v0, Lc/v;->p:Lc/l;

    if-eqz v1, :cond_17

    iget-object v1, v0, Lc/v;->p:Lc/l;

    sget v2, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    add-int/lit8 v2, v2, 0x1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " / "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lc/l;->g:Ljava/lang/String;

    iget-object v1, v0, Lc/v;->p:Lc/l;

    const-string v2, "Tap a vehicle to spawn."

    const-string v3, "Pilih kendaraan untuk di-spawn."

    invoke-static {v2, v3}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lc/l;->h:Ljava/lang/String;

    sget v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    nop

    iget-object v2, v0, Lc/v;->p:Lc/l;

    add-int/lit8 v3, v1, 0x1

    new-instance v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;

    invoke-direct {v4, v1, v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$7;-><init>(ILc/v;)V

    new-instance v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;

    invoke-direct {v5, v1, v9, v0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel$8;-><init>(IILc/v;)V

    invoke-static {v2, v3, v9, v4, v5}, Lcom/d4trainer/plus/TrainerUiStyle;->setFooterPagination(Lc/l;IILjava/lang/Runnable;Ljava/lang/Runnable;)V

    iget-object v1, v0, Lc/v;->p:Lc/l;

    invoke-virtual {v1}, Lc/l;->b()V

    iget-object v0, v0, Lc/v;->p:Lc/l;

    invoke-virtual {v0}, Lc/l;->invalidate()V

    :cond_17
    return-void
.end method

.method private static resetPool()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCards:[Lcom/d4trainer/plus/VehicleSpawnerGridPanel$VCard;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolRows:[Landroid/widget/LinearLayout;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolCtx:Landroid/content/Context;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sPoolTheme:Lg/a;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sEmptyTv:Landroid/widget/TextView;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatRows:Ljava/util/ArrayList;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCtx:Landroid/content/Context;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatTheme:Lg/a;

    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatHost:Lc/v;

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCatCount:I

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridMode:I

    return-void
.end method

.method public static show(Lc/v;)V
    .locals 12

    if-eqz p0, :cond_d

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->cancelPendingFilter()V

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->ensureCatalogIndexed()V

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/spawner/VehicleCatalog;->parseCategoryIndex(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v0, :cond_1

    sget-object v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sLastSubmenu:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    move v4, v2

    goto :goto_0

    :cond_1
    move v4, v3

    :goto_0
    const-string v5, ""

    const/4 v6, -0x1

    if-ltz v1, :cond_3

    if-nez v4, :cond_2

    sget v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    if-eq v4, v1, :cond_5

    :cond_2
    sput v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    sput v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    sput-object v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    goto :goto_1

    :cond_3
    if-nez v4, :cond_4

    sget v4, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    if-eq v4, v6, :cond_5

    :cond_4
    sput v6, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sSelectedCategory:I

    sput v3, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sCurrentPage:I

    sput-object v5, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sQuery:Ljava/lang/String;

    :cond_5
    :goto_1
    sput-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sLastSubmenu:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    iget-object v4, p0, Lc/v;->t:Lc/w;

    iget-object v4, v4, Lc/w;->a:Lg/a;

    iget-object v7, p0, Lc/v;->t:Lc/w;

    iget v7, v7, Lc/w;->d:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v8

    iget-object v9, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-nez v9, :cond_6

    new-instance v9, Landroid/widget/ScrollView;

    invoke-direct {v9, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    iput-object v9, p0, Lc/v;->B:Landroid/widget/ScrollView;

    iget-object v10, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v11, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v10, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v7, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v8, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    :cond_6
    invoke-virtual {v9, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_2
    sput-object v9, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sScrollView:Landroid/widget/ScrollView;

    iget-object v7, p0, Lc/v;->o:Lc/o;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Lc/o;->setVisibility(I)V

    iget-boolean v7, p0, Lc/v;->v:Z

    if-eqz v7, :cond_7

    goto :goto_3

    :cond_7
    move v8, v3

    :goto_3
    invoke-virtual {v9, v8}, Landroid/widget/ScrollView;->setVisibility(I)V

    if-eqz v4, :cond_8

    iget v7, v4, Lg/a;->h:I

    if-eqz v7, :cond_8

    iget v7, v4, Lg/a;->h:I

    goto :goto_4

    :cond_8
    sget-object v7, Lcom/d4trainer/plus/TrainerDesignTokens;->PRESETS:[Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;

    aget-object v7, v7, v3

    iget v7, v7, Lcom/d4trainer/plus/TrainerDesignTokens$ThemeSpec;->panelBg:I

    :goto_4
    invoke-static {v4}, Lcom/d4trainer/plus/TrainerDesignTokens;->panelAlpha(Lg/a;)I

    move-result v8

    invoke-static {v7, v8}, Lcom/d4trainer/plus/TrainerDesignTokens;->withAlpha(II)I

    move-result v7

    invoke-virtual {v9, v7}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    invoke-virtual {v9}, Landroid/widget/ScrollView;->removeAllViews()V

    const/4 v7, 0x0

    invoke-virtual {v9, v7}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    invoke-virtual {v9, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    iget-object v7, p0, Lc/v;->n:Lc/C;

    if-eqz v7, :cond_9

    iget-object v7, p0, Lc/v;->n:Lc/C;

    invoke-static {v7}, Lcom/d4trainer/plus/TrainerUiStyle;->collapseInlineSearch(Lc/C;)V

    :cond_9
    invoke-virtual {p0, v3}, Lc/v;->u(Z)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v0, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v8, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-static {p0, v0, v4, v1}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->buildInlineSearchBar(Lc/v;Landroid/content/Context;Lg/a;I)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v8, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->resetPool()V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    sget-object v0, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->sGridContainer:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v0, v6, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v8, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lc/v;->z()V

    iget-object v0, p0, Lc/v;->m:Lc/m;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lc/v;->m:Lc/m;

    invoke-virtual {v0}, Lc/m;->invalidate()V

    :cond_a
    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_c

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_b

    move-object v5, v0

    :cond_b
    iput-object v5, v1, Lc/C;->l:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->d()V

    :cond_c
    invoke-static {p0}, Lcom/d4trainer/plus/VehicleSpawnerGridPanel;->renderCurrentPage(Lc/v;)V

    return-void

    :cond_d
    :goto_5
    return-void
.end method
