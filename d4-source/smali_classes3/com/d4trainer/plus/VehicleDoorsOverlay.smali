.class public final Lcom/d4trainer/plus/VehicleDoorsOverlay;
.super Ljava/lang/Object;
.source "VehicleDoorsOverlay.java"


# static fields
.field private static sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;


# instance fields
.field private brokenMask:I

.field private final ctx:Landroid/content/Context;

.field private detachMode:Z

.field private detachModeBtn:Landroid/widget/TextView;

.field private final doorBtns:[Landroid/widget/TextView;

.field private doorsPanel:Landroid/widget/LinearLayout;

.field private engineBtn:Landroid/widget/TextView;

.field private engineOn:I

.field private extrasExistMask:I

.field private extrasOnMask:I

.field private extrasWrap:Landroid/widget/LinearLayout;

.field private frontBumperBroken:I

.field private frontBumperBtn:Landroid/widget/TextView;

.field private hazardsOn:Z

.field private hiddenForApp:Z

.field private lockBtn:Landroid/widget/TextView;

.field private lockedState:I

.field private final mainHandler:Landroid/os/Handler;

.field private openAllBtn:Landroid/widget/TextView;

.field private openMask:I

.field private partsPanel:Landroid/widget/LinearLayout;

.field private partsTab:Z

.field private rearBumperBroken:I

.field private rearBumperBtn:Landroid/widget/TextView;

.field private rootView:Landroid/view/View;

.field private showing:Z

.field private tabDoorsBtn:Landroid/widget/TextView;

.field private tabPartsBtn:Landroid/widget/TextView;

.field private final wm:Landroid/view/WindowManager;

.field private wmParams:Landroid/view/WindowManager$LayoutParams;


# direct methods
.method static bridge synthetic -$$Nest$fgetctx(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdetachMode(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethazardsOn(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hazardsOn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetopenMask(Lcom/d4trainer/plus/VehicleDoorsOverlay;)I
    .locals 0

    iget p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openMask:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrootView(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshowing(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetwm(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wm:Landroid/view/WindowManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwmParams(Lcom/d4trainer/plus/VehicleDoorsOverlay;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputdetachMode(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhazardsOn(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hazardsOn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpartsTab(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mparseAndApplyState(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->parseAndApplyState(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpollStateAsync(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pollStateAsync()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrefreshButtonStates(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->refreshButtonStates()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendDoorCmd(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sendDoorCmd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msendSimpleCmd(Lcom/d4trainer/plus/VehicleDoorsOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sendSimpleCmd(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msetHiddenForApp(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->setHiddenForApp(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateTabUi(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->updateTabUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetsInstance()Lcom/d4trainer/plus/VehicleDoorsOverlay;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    return-object v0
.end method

.method private constructor <init>(Landroid/content/Context;Landroid/view/WindowManager;)V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->mainHandler:Landroid/os/Handler;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hiddenForApp:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    iput-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    const/4 v1, 0x6

    new-array v1, v1, [Landroid/widget/TextView;

    iput-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorBtns:[Landroid/widget/TextView;

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openMask:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->brokenMask:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockedState:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBroken:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBroken:I

    const/4 v1, 0x1

    iput v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineOn:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasOnMask:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasExistMask:I

    iput-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hazardsOn:Z

    iput-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    iput-object p2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wm:Landroid/view/WindowManager;

    return-void
.end method

.method private attach()V
    .locals 7

    iget-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->buildRoot()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    nop

    nop

    nop

    new-instance v1, Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v2, 0x43b20000    # 356.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v3, -0x2

    const/4 v6, -0x3

    const/16 v4, 0x7f6

    const/16 v5, 0x108

    invoke-direct/range {v1 .. v6}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const v1, 0x800033

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    nop

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v1, 0x1

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :try_start_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hiddenForApp:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wm:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    iget-object v3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wmParams:Landroid/view/WindowManager$LayoutParams;

    invoke-interface {v0, v2, v3}, Landroid/view/WindowManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pollStateAsync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private attachDragListener(Landroid/view/View;)V
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$25;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private buildRoot()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    new-instance v4, Lcom/d4trainer/plus/VehicleDoorsOverlay$2;

    iget-object v5, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v4, v0, v5}, Lcom/d4trainer/plus/VehicleDoorsOverlay$2;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v6, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-static {v6, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v4, v1, v6, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const v6, 0x26ffffff

    const/high16 v7, 0x41900000    # 18.0f

    const v8, -0x19f5f1ea

    invoke-static {v1, v8, v6, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherLowMem;->isLowMemoryEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setElevation(F)V

    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-static {v7, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    iget-object v8, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-static {v8, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v1, v7, v6, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v7, Landroid/widget/TextView;

    iget-object v8, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v8, "VEHICLE DOORS"

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, -0xd000001

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTextSize(F)V

    const v2, 0x3da3d70a    # 0.08f

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const-string v2, "sans-serif-medium"

    invoke-static {v2, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v2, v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "DOORS"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Lcom/d4trainer/plus/VehicleDoorsOverlay$3;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$3;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v2, v5, v7}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeSmallTab(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabDoorsBtn:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-static {v7, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabDoorsBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v7, "PARTS"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/d4trainer/plus/VehicleDoorsOverlay$4;

    invoke-direct {v10, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$4;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v6, v10}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeSmallTab(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabPartsBtn:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabPartsBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/d4trainer/plus/VehicleDoorsOverlay$5;

    invoke-direct {v2, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$5;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    const-string v7, "\u2715"

    invoke-direct {v0, v7, v6, v2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeSmallTab(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->attachDragListener(Landroid/view/View;)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v1, "OPEN ALL DOORS"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/d4trainer/plus/VehicleDoorsOverlay$6;

    invoke-direct {v2, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$6;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v1, v2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeDoorPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openAllBtn:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v7, 0x42400000    # 48.0f

    invoke-static {v2, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v10, -0x1

    invoke-direct {v1, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    iget-object v11, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openAllBtn:Landroid/widget/TextView;

    invoke-virtual {v2, v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string v1, "FRONT LEFT"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v1, "FRONT RIGHT"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v1, "REAR LEFT"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const-string v1, "REAR RIGHT"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v1, "HOOD"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v1, "TRUNK"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    filled-new-array/range {v11 .. v16}, [Ljava/lang/String;

    move-result-object v1

    move v2, v6

    :goto_0
    const/4 v11, 0x3

    if-ge v2, v11, :cond_3

    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v3, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move v13, v6

    :goto_1
    const/4 v14, 0x2

    if-ge v13, v14, :cond_2

    mul-int/lit8 v14, v2, 0x2

    add-int/2addr v14, v13

    aget-object v15, v1, v14

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$7;

    invoke-direct {v8, v0, v14}, Lcom/d4trainer/plus/VehicleDoorsOverlay$7;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;I)V

    invoke-direct {v0, v15, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeDoorPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v10, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-direct {v15, v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v13, :cond_1

    iput v3, v15, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_1
    invoke-virtual {v11, v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v10, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorBtns:[Landroid/widget/TextView;

    aput-object v8, v10, v14

    add-int/lit8 v13, v13, 0x1

    const/4 v8, -0x2

    const/4 v10, -0x1

    goto :goto_1

    :cond_2
    iget-object v8, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v8, -0x2

    const/4 v10, -0x1

    goto :goto_0

    :cond_3
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v2, "DETACH MODE: OFF"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Lcom/d4trainer/plus/VehicleDoorsOverlay$8;

    invoke-direct {v7, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$8;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v2, v7}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachModeBtn:Landroid/widget/TextView;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v8, 0x42280000    # 42.0f

    invoke-static {v7, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    const v10, 0x3fb33333    # 1.4f

    invoke-direct {v2, v6, v7, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachModeBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v2, "REPAIR ALL"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcom/d4trainer/plus/VehicleDoorsOverlay$9;

    invoke-direct {v10, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$9;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v10}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v11, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v10, v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v6, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    const/16 v6, 0x8

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v1, Landroid/widget/ScrollView;

    iget-object v6, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v1, v6}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const-string v7, "FRONT BUMPER"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$10;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$10;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBtn:Landroid/widget/TextView;

    const-string v7, "REAR BUMPER"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$11;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$11;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBtn:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBtn:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBtn:Landroid/widget/TextView;

    invoke-direct {v0, v7, v8, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    const-string v7, "WINDOWS DOWN"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$12;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$12;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    const-string v8, "WINDOWS UP"

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/plus/VehicleDoorsOverlay$13;

    invoke-direct {v9, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$13;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v8, v9}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-direct {v0, v7, v8, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    const-string v7, "SMASH WINDOWS"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$14;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$14;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    const-string v8, "FIX WINDOWS"

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/plus/VehicleDoorsOverlay$15;

    invoke-direct {v9, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$15;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v8, v9}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-direct {v0, v7, v8, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    const-string v7, "POP WINDSCREEN"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$16;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$16;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    const-string v8, "CONVERTIBLE ROOF"

    invoke-static {v8}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/plus/VehicleDoorsOverlay$17;

    invoke-direct {v9, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$17;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v8, v9}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    invoke-direct {v0, v7, v8, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v7, "LOCK DOORS"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$18;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$18;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockBtn:Landroid/widget/TextView;

    const-string v7, "ENGINE TOGGLE"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$19;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$19;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineBtn:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockBtn:Landroid/widget/TextView;

    iget-object v8, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineBtn:Landroid/widget/TextView;

    invoke-direct {v0, v7, v8, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    nop

    const-string v7, "HAZARD LIGHTS"

    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$20;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v7

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v8, Lcom/d4trainer/plus/VehicleDoorsOverlay$21;

    invoke-direct {v8, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$21;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    invoke-direct {v0, v2, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {v0, v7, v2, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    iget-object v2, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v6, 0x43700000    # 240.0f

    invoke-static {v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-direct {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->refreshButtonStates()V

    return-object v4
.end method

.method private detach()V
    .locals 2

    iget-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wm:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->wm:Landroid/view/WindowManager;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    invoke-interface {v0, v1}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    invoke-static {v0}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method public static dismiss()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    const/4 v1, 0x0

    sput-object v1, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-eqz v0, :cond_0

    invoke-direct {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detach()V

    :cond_0
    return-void
.end method

.method public static getActiveGamepadRoot()Landroid/view/View;
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    iget-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    if-eqz v1, :cond_1

    iget-object v0, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    goto :goto_0

    :cond_1
    iget-object v0, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    :goto_0
    return-object v0

    :cond_2
    :goto_1
    const/4 v0, 0x0

    return-object v0
.end method

.method public static isShowing()Z
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xf0b06

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    const p1, -0x57eae5dc

    const v1, 0x58ffffff

    invoke-direct {p0, p1, v1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeDoorPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 2

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0xa0806

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, 0x3d4ccccd    # 0.05f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const-string p1, "sans-serif-medium"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    const p1, -0x57ede9e2

    const v1, 0x77ffffff

    invoke-direct {p0, p1, v1}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeSmallTab(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41480000    # 12.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const-string p1, "sans-serif-medium"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 p1, 0x11

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {p1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    iget-object v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, p1, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p2, :cond_0

    const p1, -0xa55701

    goto :goto_0

    :cond_0
    const p1, -0x5d5343

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p2, :cond_1

    const p1, -0x33e1d3be    # -4.1464072E7f

    goto :goto_1

    :cond_1
    const p1, 0x66151922

    :goto_1
    if-eqz p2, :cond_2

    const p2, -0x33a55701    # -5.7320444E7f

    goto :goto_2

    :cond_2
    const p2, 0x33ffffff

    :goto_2
    invoke-direct {p0, p1, p2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private makeTwoColRow(Landroid/view/View;Landroid/view/View;I)Landroid/widget/LinearLayout;
    .locals 6

    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput p3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v4, 0x42280000    # 42.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput p3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object p3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {p3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-direct {p1, v1, p3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static onAppHiddenChanged(Z)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v1, v2, :cond_1

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->setHiddenForApp(Z)V

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->mainHandler:Landroid/os/Handler;

    new-instance v2, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;

    invoke-direct {v2, v0, p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$1;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;Z)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private parseAndApplyState(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_3

    const-string v0, ","

    invoke-virtual {p1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/16 v1, 0xa

    if-ge v0, v1, :cond_1

    return-void

    :cond_1
    const/4 v0, 0x0

    :try_start_0
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_2

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openMask:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->brokenMask:I

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasExistMask:I

    goto :goto_0

    :cond_2
    const/4 v0, 0x1

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openMask:I

    const/4 v0, 0x2

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->brokenMask:I

    const/4 v0, 0x3

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockedState:I

    const/4 v0, 0x5

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBroken:I

    const/4 v0, 0x6

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBroken:I

    const/4 v0, 0x7

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineOn:I

    const/16 v0, 0x8

    aget-object v0, p1, v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasOnMask:I

    const/16 v0, 0x9

    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasExistMask:I

    :goto_0
    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->refreshButtonStates()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p1

    :goto_1
    nop

    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private pillStyle(II)Landroid/graphics/drawable/GradientDrawable;
    .locals 2

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-static {p1, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    iget-object p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const v1, 0x3f99999a    # 1.2f

    invoke-static {p1, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private pollStateAsync()V
    .locals 1

    const-string v0, "ext_veh_door_state"

    invoke-direct {p0, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sendDoorCmd(Ljava/lang/String;)V

    return-void
.end method

.method private rebuildExtrasStrip()V
    .locals 11

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    iget v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasExistMask:I

    if-nez v0, :cond_1

    return-void

    :cond_1
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v1, "VEHICLE EXTRAS"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x5d5343

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41280000    # 10.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iget-object v3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    iget-object v4, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-static {v4, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    nop

    nop

    const/4 v1, 0x1

    const/4 v2, 0x0

    move v3, v1

    move v5, v4

    :goto_0
    const/16 v6, 0xc

    if-gt v3, v6, :cond_8

    iget v6, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasExistMask:I

    add-int/lit8 v7, v3, -0x1

    shl-int v7, v1, v7

    and-int/2addr v6, v7

    if-nez v6, :cond_2

    goto/16 :goto_4

    :cond_2
    rem-int/lit8 v6, v5, 0x4

    if-nez v6, :cond_3

    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v0, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iget-object v9, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasWrap:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    nop

    iget v8, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->extrasOnMask:I

    and-int/2addr v7, v8

    if-eqz v7, :cond_4

    move v7, v1

    goto :goto_1

    :cond_4
    move v7, v4

    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "E"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcom/d4trainer/plus/VehicleDoorsOverlay$24;

    invoke-direct {v9, p0, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay$24;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;I)V

    invoke-direct {p0, v8, v9}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->makeCompactPill(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v8

    if-eqz v7, :cond_5

    const v9, -0x33e3ceb6    # -4.0944936E7f

    goto :goto_2

    :cond_5
    const v9, -0x66eae5dc

    :goto_2
    if-eqz v7, :cond_6

    const v7, -0x33a55701    # -5.7320444E7f

    goto :goto_3

    :cond_6
    const v7, 0x33ffffff

    :goto_3
    invoke-direct {p0, v9, v7}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->ctx:Landroid/content/Context;

    const/high16 v10, 0x42080000    # 34.0f

    invoke-static {v9, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v4, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v9, 0x3

    if-ge v6, v9, :cond_7

    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    :cond_7
    invoke-virtual {v2, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_8
    return-void
.end method

.method private refreshButtonStates()V
    .locals 15

    iget-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openMask:I

    const/16 v1, 0x3f

    and-int/2addr v0, v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_1

    move v0, v3

    goto :goto_0

    :cond_1
    move v0, v2

    :goto_0
    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openAllBtn:Landroid/widget/TextView;

    const v4, 0x66ffffff

    const v5, -0x66ede9e2

    const v6, -0x33a55701    # -5.7320444E7f

    if-eqz v1, :cond_5

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openAllBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string v7, "CLOSE ALL DOORS"

    goto :goto_1

    :cond_2
    const-string v7, "OPEN ALL DOORS"

    :goto_1
    invoke-static {v7}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openAllBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const v7, -0x33e1cfb8    # -4.1468192E7f

    goto :goto_2

    :cond_3
    move v7, v5

    :goto_2
    if-eqz v0, :cond_4

    move v0, v6

    goto :goto_3

    :cond_4
    move v0, v4

    :goto_3
    invoke-direct {p0, v7, v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_5
    move v0, v2

    :goto_4
    const/4 v1, 0x6

    const/4 v7, -0x1

    const v8, -0x33e3ceb6    # -4.0944936E7f

    const v9, -0x9495

    const v10, -0x55c5e7e4

    const v11, -0x33009495

    if-ge v0, v1, :cond_c

    iget-object v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorBtns:[Landroid/widget/TextView;

    aget-object v1, v1, v0

    if-nez v1, :cond_6

    goto :goto_7

    :cond_6
    iget v12, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->brokenMask:I

    shl-int v13, v3, v0

    and-int/2addr v12, v13

    if-eqz v12, :cond_7

    move v12, v3

    goto :goto_5

    :cond_7
    move v12, v2

    :goto_5
    iget v14, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->openMask:I

    and-int/2addr v13, v14

    if-eqz v13, :cond_8

    move v13, v3

    goto :goto_6

    :cond_8
    move v13, v2

    :goto_6
    if-eqz v12, :cond_9

    invoke-direct {p0, v10, v11}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v9}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    :cond_9
    iget-boolean v9, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    if-eqz v9, :cond_a

    const v7, -0x55d4e4e2

    const v8, -0x6600779a

    invoke-direct {p0, v7, v8}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v7, -0x2934

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    :cond_a
    if-eqz v13, :cond_b

    invoke-direct {p0, v8, v6}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_7

    :cond_b
    invoke-direct {p0, v5, v4}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v7, -0xa0806

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setTextColor(I)V

    :goto_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_c
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachModeBtn:Landroid/widget/TextView;

    const v1, 0x44ffffff    # 2047.9999f

    const v4, -0x66eae5dc

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachModeBtn:Landroid/widget/TextView;

    iget-boolean v5, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    if-eqz v5, :cond_d

    const-string v5, "DETACH MODE: ON"

    goto :goto_8

    :cond_d
    const-string v5, "DETACH MODE: OFF"

    :goto_8
    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachModeBtn:Landroid/widget/TextView;

    iget-boolean v5, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    if-eqz v5, :cond_e

    const v5, -0x33bbe5e0    # -5.1406976E7f

    goto :goto_9

    :cond_e
    move v5, v4

    :goto_9
    iget-boolean v12, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    if-eqz v12, :cond_f

    move v12, v11

    goto :goto_a

    :cond_f
    move v12, v1

    :goto_a
    invoke-direct {p0, v5, v12}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachModeBtn:Landroid/widget/TextView;

    iget-boolean v5, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->detachMode:Z

    if-eqz v5, :cond_10

    goto :goto_b

    :cond_10
    const v9, -0x19140e

    :goto_b
    invoke-virtual {v0, v9}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_11
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockBtn:Landroid/widget/TextView;

    iget v5, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockedState:I

    if-eqz v5, :cond_12

    const-string v5, "UNLOCK DOORS"

    goto :goto_c

    :cond_12
    const-string v5, "LOCK DOORS"

    :goto_c
    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockBtn:Landroid/widget/TextView;

    iget v5, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockedState:I

    if-eqz v5, :cond_13

    const v5, -0x33d3d9e8    # -4.5127776E7f

    goto :goto_d

    :cond_13
    move v5, v4

    :goto_d
    iget v9, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->lockedState:I

    if-eqz v9, :cond_14

    const/16 v9, -0x41ab

    goto :goto_e

    :cond_14
    move v9, v1

    :goto_e
    invoke-direct {p0, v5, v9}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_15
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_1b

    iget v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineOn:I

    if-eqz v0, :cond_16

    move v2, v3

    :cond_16
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_17

    const-string v3, "ENGINE: ON"

    goto :goto_f

    :cond_17
    const-string v3, "ENGINE: OFF"

    :goto_f
    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_18

    goto :goto_10

    :cond_18
    move v8, v4

    :goto_10
    if-eqz v2, :cond_19

    goto :goto_11

    :cond_19
    move v6, v1

    :goto_11
    invoke-direct {p0, v8, v6}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->engineBtn:Landroid/widget/TextView;

    if-eqz v2, :cond_1a

    goto :goto_12

    :cond_1a
    const v7, -0x43392a

    :goto_12
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_1b
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBtn:Landroid/widget/TextView;

    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBroken:I

    if-eqz v2, :cond_1c

    move v2, v10

    goto :goto_13

    :cond_1c
    move v2, v4

    :goto_13
    iget v3, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->frontBumperBroken:I

    if-eqz v3, :cond_1d

    move v3, v11

    goto :goto_14

    :cond_1d
    move v3, v1

    :goto_14
    invoke-direct {p0, v2, v3}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_1e
    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBtn:Landroid/widget/TextView;

    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBroken:I

    if-eqz v2, :cond_1f

    goto :goto_15

    :cond_1f
    move v10, v4

    :goto_15
    iget v2, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rearBumperBroken:I

    if-eqz v2, :cond_20

    goto :goto_16

    :cond_20
    move v11, v1

    :goto_16
    invoke-direct {p0, v10, v11}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_21
    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rebuildExtrasStrip()V

    return-void
.end method

.method private sendDoorCmd(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/d4trainer/plus/VehicleDoorsOverlay$23;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$23;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method private sendSimpleCmd(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Lcom/d4trainer/plus/VehicleDoorsOverlay$22;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay$22;-><init>(Lcom/d4trainer/plus/VehicleDoorsOverlay;)V

    const/4 v1, 0x1

    invoke-static {p1, v1, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method private setHiddenForApp(Z)V
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hiddenForApp:Z

    if-ne v0, p1, :cond_0

    return-void

    :cond_0
    iput-boolean p1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hiddenForApp:Z

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->rootView:Landroid/view/View;

    if-eqz p1, :cond_1

    const/16 p1, 0x8

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    return-void
.end method

.method public static show(Lc/v;)V
    .locals 3

    if-eqz p0, :cond_2

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V

    :try_start_0
    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lc/v;->g()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_1
    :goto_0
    nop

    invoke-static {}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->dismiss()V

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iget-object v2, p0, Lc/v;->b:Landroid/view/WindowManager;

    invoke-direct {v1, v0, v2}, Lcom/d4trainer/plus/VehicleDoorsOverlay;-><init>(Landroid/content/Context;Landroid/view/WindowManager;)V

    sput-object v1, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    iget-boolean p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iput-boolean p0, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->hiddenForApp:Z

    sget-object p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    invoke-direct {p0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->attach()V

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static toggleTabFromGamepad()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->sInstance:Lcom/d4trainer/plus/VehicleDoorsOverlay;

    if-eqz v0, :cond_2

    iget-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->showing:Z

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    xor-int/lit8 v1, v1, 0x1

    iput-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    invoke-direct {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->updateTabUi()V

    iget-boolean v1, v0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    if-eqz v1, :cond_1

    invoke-direct {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pollStateAsync()V

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private updateTabUi()V
    .locals 9

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->doorsPanel:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsPanel:Landroid/widget/LinearLayout;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    if-eqz v1, :cond_1

    move v2, v3

    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabDoorsBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    const v2, -0xa55701

    const v3, -0x5d5343

    if-nez v1, :cond_2

    move v1, v2

    goto :goto_1

    :cond_2
    move v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabDoorsBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    const v4, -0x33e1d3be    # -4.1464072E7f

    const v5, 0x66151922

    if-nez v1, :cond_3

    move v1, v4

    goto :goto_2

    :cond_3
    move v1, v5

    :goto_2
    iget-boolean v6, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    const v7, -0x33a55701    # -5.7320444E7f

    const v8, 0x33ffffff

    if-nez v6, :cond_4

    move v6, v7

    goto :goto_3

    :cond_4
    move v6, v8

    :goto_3
    invoke-direct {p0, v1, v6}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabPartsBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move v2, v3

    :goto_4
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object v0, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->tabPartsBtn:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    if-eqz v1, :cond_6

    goto :goto_5

    :cond_6
    move v4, v5

    :goto_5
    iget-boolean v1, p0, Lcom/d4trainer/plus/VehicleDoorsOverlay;->partsTab:Z

    if-eqz v1, :cond_7

    goto :goto_6

    :cond_7
    move v7, v8

    :goto_6
    invoke-direct {p0, v4, v7}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->pillStyle(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method
