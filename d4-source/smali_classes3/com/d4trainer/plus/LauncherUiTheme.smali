.class public final Lcom/d4trainer/plus/LauncherUiTheme;
.super Ljava/lang/Object;
.source "LauncherUiTheme.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;,
        Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;,
        Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;
    }
.end annotation


# static fields
.field public static final ACCENT:I = -0xa55701

.field public static final ACCENT_AMBER:I = -0x41ab

.field public static final ACCENT_GREEN:I = -0xc02974

.field public static final ACCENT_RED:I = -0x9495

.field public static final ACCENT_SOFT:I = -0x7d3b01

.field public static final BG_OBSIDIAN:I = -0xf8f6f1

.field public static final BG_SCRIM:I = -0x47f9f7f4

.field public static final CARD_BG:I = -0x11efebe3

.field public static final CARD_SURFACE:I = -0x19e9e3d9

.field public static final CARD_SURFACE_HI:I = -0xfdfd5c6

.field public static final DIVIDER:I = 0x1affffff

.field public static final PILL_BG:I = -0x47ede8de

.field public static final PILL_BG_ACTIVE:I = -0x19e3d1b8

.field public static final PILL_BG_PRESSED:I = -0x19dacab3

.field public static final ROW_BG_IDLE:I = -0x75ece7dd

.field public static final ROW_BG_SELECTED:I = -0x14e3d2ba

.field public static final STROKE_ACTIVE:I = -0x33a55701

.field public static final STROKE_DANGER:I = -0x33009495

.field public static final STROKE_HAIRLINE:I = 0x1affffff

.field public static final STROKE_SUBTLE:I = 0x28ffffff

.field public static final TEXT_MUTED:I = -0x8d806a

.field public static final TEXT_PRIMARY:I = -0xa0806

.field public static final TEXT_SECONDARY:I = -0x5d5343

.field private static sMediumFont:Landroid/graphics/Typeface;

.field private static sRegularFont:Landroid/graphics/Typeface;

.field private static sVersionBadgeRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smeffectiveWideDp(Landroid/content/Context;)F
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result p0

    return p0
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDataVersionBadgeToCard(Landroid/view/View;Landroid/content/Context;)V
    .locals 5

    instance-of v0, p0, Landroid/widget/FrameLayout;

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto/16 :goto_1

    :cond_0
    check-cast p0, Landroid/widget/FrameLayout;

    const-string v0, "d4t_data_ver_badge"

    invoke-virtual {p0, v0}, Landroid/widget/FrameLayout;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    return-void

    :cond_1
    invoke-static {p1}, Lcom/d4trainer/plus/GameVersionDetector;->getFastCachedOrStateVersion(Landroid/content/Context;)I

    move-result v1

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getStatusBadgeTextCached()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41280000    # 10.5f

    const/4 v4, 0x2

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v3, 0x3cf5c28f    # 0.03f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-ne v1, v4, :cond_2

    const v1, -0xc02974

    goto :goto_0

    :cond_2
    const v1, -0x7d3b01

    :goto_0
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v0, 0x10

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41300000    # 11.0f

    invoke-static {p1, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x40b00000    # 5.5f

    invoke-static {p1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p1, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v1, v4, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const v0, -0x33f2ede5    # -3.6980844E7f

    const v1, 0x28ffffff

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {p1, v0, v1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40400000    # 3.0f

    invoke-static {p1, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setElevation(F)V

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800035

    const/4 v4, -0x2

    invoke-direct {v0, v4, v4, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-static {p1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-static {p1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    invoke-virtual {p0, v2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p0, Ljava/lang/ref/WeakReference;

    invoke-direct {p0, v2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sVersionBadgeRef:Ljava/lang/ref/WeakReference;

    invoke-static {p1}, Lcom/d4trainer/plus/GameVersionDetector;->onLauncherResumeAsync(Landroid/content/Context;)V

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static addExitGamePill(Landroid/app/Activity;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    if-nez v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v4

    iget v4, v4, Landroid/content/res/Configuration;->smallestScreenWidthDp:I

    int-to-float v4, v4

    const/high16 v5, 0x443e0000    # 760.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    const v5, 0x3f3851ec    # 0.72f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    invoke-static {v3}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result v5

    const/high16 v6, 0x44200000    # 640.0f

    cmpg-float v6, v5, v6

    const/high16 v8, 0x44390000    # 740.0f

    if-gez v6, :cond_1

    const/high16 v6, 0x40800000    # 4.0f

    goto :goto_0

    :cond_1
    cmpg-float v6, v5, v8

    if-gez v6, :cond_2

    const/high16 v6, 0x40c00000    # 6.0f

    goto :goto_0

    :cond_2
    const/high16 v6, 0x41200000    # 10.0f

    :goto_0
    invoke-static {v3, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v10, "d4t_exit_game"

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    const-string v10, "EXIT GAME"
    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V
    invoke-static {v10}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v10, 0x10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v10, 0x0

    invoke-static {v10}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v11, -0x171109

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41580000    # 13.5f

    mul-float/2addr v12, v4

    const/4 v13, 0x2

    invoke-virtual {v9, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    const/4 v12, 0x1

    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMinimumHeight(I)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMinimumWidth(I)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    const/high16 v13, 0x41100000    # 9.0f

    invoke-static {v3, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v4

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    cmpg-float v8, v5, v8

    if-gez v8, :cond_3

    const/high16 v14, 0x41400000    # 12.0f

    goto :goto_1

    :cond_3
    const/high16 v14, 0x41700000    # 15.0f

    :goto_1
    invoke-static {v3, v14}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v4

    invoke-static {v14}, Ljava/lang/Math;->round(F)I

    move-result v14

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-static {v3, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v7, v4

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v9, v13, v7, v14, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v13, 0x41f00000    # 30.0f

    invoke-static {v3, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    int-to-float v13, v13

    mul-float/2addr v13, v4

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    invoke-static {v3, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->makePowerIconDisc(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v9, v14, v2, v2, v2}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    if-gez v8, :cond_4

    goto :goto_2

    :cond_4
    const/high16 v15, 0x41200000    # 10.0f

    :goto_2
    invoke-static {v3, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v4

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    invoke-static {v3}, Lcom/d4trainer/plus/LauncherUiTheme;->exitPillDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v2, Landroid/content/res/ColorStateList;

    const v8, 0x10100a7

    filled-new-array {v8}, [I

    move-result-object v8

    const v14, 0x101009c

    filled-new-array {v14}, [I

    move-result-object v14

    const v15, 0x10100a1

    filled-new-array {v15}, [I

    move-result-object v15

    new-array v12, v10, [I

    filled-new-array {v8, v14, v15, v12}, [[I

    move-result-object v8

    const/4 v12, -0x1

    filled-new-array {v12, v12, v12, v11}, [I

    move-result-object v11

    invoke-direct {v2, v8, v11}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextColor(Landroid/content/res/ColorStateList;)V

    const/4 v2, 0x1

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setClickable(Z)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setFocusable(Z)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setFocusableInTouchMode(Z)V

    nop

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setDefaultFocusHighlightEnabled(Z)V

    new-instance v2, Lcom/d4trainer/plus/LauncherUiTheme$6;

    invoke-direct {v2, v9, v3}, Lcom/d4trainer/plus/LauncherUiTheme$6;-><init>(Landroid/widget/TextView;Landroid/content/Context;)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    new-instance v2, Lcom/d4trainer/plus/LauncherUiTheme$7;

    invoke-direct {v2, v0}, Lcom/d4trainer/plus/LauncherUiTheme$7;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v1, v9, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v9}, Lcom/thegwchr/fuzzy/AppExitManager;->registerExitPill(Landroid/view/View;)V

    move v2, v4

    move v3, v5

    move v5, v7

    move v4, v13

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/LauncherUiTheme;->addTrainerTogglePill(Landroid/app/Activity;Landroid/view/ViewGroup;FFIII)Landroid/view/View;

    return-object v9

    :cond_5
    :goto_3
    return-object v2
.end method

.method public static addTelegramChannelChip(Landroid/view/ViewGroup;)V
    .locals 17

    move-object/from16 v0, p0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result v2

    const/high16 v3, 0x44390000    # 740.0f

    cmpg-float v3, v2, v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gez v3, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    move v3, v5

    :goto_0
    if-nez v3, :cond_3

    const/high16 v6, 0x44520000    # 840.0f

    cmpg-float v2, v2, v6

    if-gez v2, :cond_3

    move v2, v4

    goto :goto_1

    :cond_3
    move v2, v5

    :goto_1
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v6

    if-lez v6, :cond_4

    sub-int/2addr v6, v4

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_4

    instance-of v8, v7, Landroid/view/ViewGroup;

    if-nez v8, :cond_4

    instance-of v8, v7, Landroid/widget/TextView;

    if-nez v8, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v7

    instance-of v8, v7, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v8, :cond_4

    check-cast v7, Landroid/widget/LinearLayout$LayoutParams;

    iget v7, v7, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v8, 0x0

    cmpl-float v7, v7, v8

    if-lez v7, :cond_4

    invoke-virtual {v0, v6}, Landroid/view/ViewGroup;->removeViewAt(I)V

    :cond_4
    if-eqz v3, :cond_5

    const/high16 v6, 0x41c80000    # 25.0f

    goto :goto_2

    :cond_5
    if-eqz v2, :cond_6

    const/high16 v6, 0x41e00000    # 28.0f

    goto :goto_2

    :cond_6
    const/high16 v6, 0x41f00000    # 30.0f

    :goto_2
    invoke-static {v1, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    if-eqz v3, :cond_7

    const/high16 v10, 0x40c00000    # 6.0f

    goto :goto_3

    :cond_7
    if-eqz v2, :cond_8

    const/high16 v10, 0x41000000    # 8.0f

    goto :goto_3

    :cond_8
    const/high16 v10, 0x41100000    # 9.0f

    :goto_3
    invoke-static {v1, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    add-int v11, v6, v10

    new-instance v12, Landroid/widget/TextView;

    invoke-direct {v12, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, "Join Channel"
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V
    invoke-static {v13}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v4}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v3, :cond_9

    const/high16 v14, 0x41380000    # 11.5f

    goto :goto_4

    :cond_9
    if-eqz v2, :cond_a

    const/high16 v14, 0x41400000    # 12.0f

    goto :goto_4

    :cond_a
    const/high16 v14, 0x41480000    # 12.5f

    :goto_4
    const/4 v15, 0x2

    invoke-virtual {v12, v15, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    const v14, -0xa0806

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v7, 0x0

    invoke-virtual {v12, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v12, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v13, "Get the latest D4 Project news and updates"
    invoke-static {v13}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v5}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz v3, :cond_b

    const/high16 v13, 0x41100000    # 9.0f

    goto :goto_5

    :cond_b
    if-eqz v2, :cond_c

    const v13, 0x411ccccd    # 9.8f

    goto :goto_5

    :cond_c
    const/high16 v13, 0x41280000    # 10.5f

    :goto_5
    invoke-virtual {v9, v15, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    const v13, -0x5d4f3a

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v9, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance v7, Lcom/d4trainer/plus/LauncherUiTheme$4;

    invoke-direct {v7, v1, v11, v12, v9}, Lcom/d4trainer/plus/LauncherUiTheme$4;-><init>(Landroid/content/Context;ILandroid/widget/TextView;Landroid/widget/TextView;)V

    const-string v11, "d4t_tg_chip"

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    const v11, 0x24ffffff

    const/high16 v13, 0x41b00000    # 22.0f

    const v15, -0x66efeae0

    const v8, -0x33e5dbca    # -4.0407256E7f

    invoke-static {v1, v15, v8, v11, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    nop

    if-eqz v3, :cond_d

    const/high16 v8, 0x40c00000    # 6.0f

    goto :goto_6

    :cond_d
    if-eqz v2, :cond_e

    const/high16 v8, 0x40e00000    # 7.0f

    goto :goto_6

    :cond_e
    const/high16 v8, 0x41000000    # 8.0f

    :goto_6
    invoke-static {v1, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v11, 0x40800000    # 4.0f

    const/high16 v13, 0x40a00000    # 5.0f

    if-eqz v3, :cond_f

    move v15, v11

    goto :goto_7

    :cond_f
    move v15, v13

    :goto_7
    invoke-static {v1, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v15

    const/high16 v16, 0x41200000    # 10.0f

    if-eqz v3, :cond_10

    move/from16 v2, v16

    goto :goto_8

    :cond_10
    if-eqz v2, :cond_11

    const/high16 v2, 0x41400000    # 12.0f

    goto :goto_8

    :cond_11
    const/high16 v2, 0x41600000    # 14.0f

    :goto_8
    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    if-eqz v3, :cond_12

    goto :goto_9

    :cond_12
    move v11, v13

    :goto_9
    invoke-static {v1, v11}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v7, v8, v15, v2, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v2, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;

    invoke-direct {v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme$TelegramBadgeView;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v7, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x800003

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Lcom/d4trainer/plus/LauncherUiTheme$5;

    invoke-direct {v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme$5;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x800015

    const/4 v8, -0x2

    invoke-direct {v4, v8, v8, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v7, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v5, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz v3, :cond_13

    const/high16 v9, 0x40c00000    # 6.0f

    goto :goto_a

    :cond_13
    move/from16 v9, v16

    :goto_a
    invoke-static {v1, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v1, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v0, v2, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private static addTrainerTogglePill(Landroid/app/Activity;Landroid/view/ViewGroup;FFIII)Landroid/view/View;
    .locals 13

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    new-array v4, v2, [Z

    const/4 v11, 0x0

    aput-boolean v1, v4, v11

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const-string v1, "d4t_trainer_toggle"

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setMinimumWidth(I)V

    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setStateListAnimator(Landroid/animation/StateListAnimator;)V

    const/high16 v1, 0x44390000    # 740.0f

    cmpg-float v1, p3, v1

    if-gez v1, :cond_0

    const/high16 v3, 0x41200000    # 10.0f

    goto :goto_0

    :cond_0
    const/high16 v3, 0x41500000    # 13.0f

    :goto_0
    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-gez v1, :cond_1

    const/high16 v6, 0x41100000    # 9.0f

    goto :goto_1

    :cond_1
    const/high16 v6, 0x41300000    # 11.0f

    :goto_1
    invoke-static {v0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, p2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    move/from16 v7, p5

    invoke-virtual {v5, v3, v7, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    new-instance v8, Landroid/widget/TextView;

    invoke-direct {v8, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "TRAINER"

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-static {v11}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x41580000    # 13.5f

    mul-float/2addr v3, p2

    const/4 v6, 0x2

    invoke-virtual {v8, v6, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v8, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    move/from16 v3, p4

    int-to-float v3, v3

    const v7, 0x3f47ae14    # 0.78f

    mul-float/2addr v3, v7

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const/high16 v7, 0x41b00000    # 22.0f

    invoke-static {v0, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-static {v0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, p2

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v7

    new-instance v9, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;

    invoke-direct {v9, v0}, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;-><init>(Landroid/content/Context;)V

    aget-boolean v10, v4, v11

    invoke-virtual {v9, v10}, Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;->setChecked(Z)V

    new-instance v10, Landroid/widget/TextView;

    invoke-direct {v10, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v12, 0x41280000    # 10.5f

    mul-float/2addr v12, p2

    invoke-virtual {v10, v6, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    const v6, 0x3d23d70a    # 0.04f

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/16 v6, 0x11

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, p2

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v10, v6}, Landroid/widget/TextView;->setMinWidth(I)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v6, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v7, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-gez v1, :cond_2

    const/high16 v1, 0x40c00000    # 6.0f

    goto :goto_2

    :cond_2
    const/high16 v1, 0x41000000    # 8.0f

    :goto_2
    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40800000    # 4.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->trainerPillDrawable(Landroid/content/Context;Z)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-static {v0, v11}, Lcom/d4trainer/plus/LauncherUiTheme;->trainerPillDrawable(Landroid/content/Context;Z)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v7

    new-instance v3, Lcom/d4trainer/plus/LauncherUiTheme$8;

    invoke-direct/range {v3 .. v10}, Lcom/d4trainer/plus/LauncherUiTheme$8;-><init>([ZLandroid/widget/LinearLayout;Landroid/graphics/drawable/StateListDrawable;Landroid/graphics/drawable/StateListDrawable;Landroid/widget/TextView;Lcom/d4trainer/plus/LauncherUiTheme$TrainerToggleSwitchView;Landroid/widget/TextView;)V

    invoke-interface {v3}, Ljava/lang/Runnable;->run()V

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setFocusableInTouchMode(Z)V

    nop

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setDefaultFocusHighlightEnabled(Z)V

    new-instance p2, Lcom/d4trainer/plus/LauncherUiTheme$9;

    invoke-direct {p2, v3, v5, v0}, Lcom/d4trainer/plus/LauncherUiTheme$9;-><init>(Ljava/lang/Runnable;Landroid/widget/LinearLayout;Landroid/content/Context;)V

    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    new-instance p2, Lcom/d4trainer/plus/LauncherUiTheme$10;

    invoke-direct {p2, v4, p0, v3}, Lcom/d4trainer/plus/LauncherUiTheme$10;-><init>([ZLandroid/app/Activity;Ljava/lang/Runnable;)V

    invoke-virtual {v5, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 p2, p6

    iput p2, p0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p1, v5, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v5}, Lcom/thegwchr/fuzzy/AppExitManager;->registerTrainerPill(Landroid/view/View;)V

    return-object v5
.end method

.method public static bumpRightColumnGap(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_1

    move-object v1, v0

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public static cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {p0, p3}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    ushr-int/lit8 p1, p2, 0x18

    if-lez p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method static computeBottomBarPillCaps(II[I[II)[I
    .locals 15

    move/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    array-length v4, v1

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    new-array v5, v4, [I

    if-eqz v4, :cond_14

    if-gtz p0, :cond_1

    goto/16 :goto_d

    :cond_1
    move/from16 v6, p4

    invoke-static {v3, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    if-lez v0, :cond_2

    move v7, v4

    goto :goto_1

    :cond_2
    add-int/lit8 v7, v4, -0x1

    invoke-static {v3, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    :goto_1
    mul-int/2addr v6, v7

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    sub-int v0, p0, v0

    sub-int/2addr v0, v6

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    nop

    move v6, v3

    move v7, v6

    :goto_2
    if-ge v6, v4, :cond_3

    aget v8, v1, v6

    invoke-static {v3, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    add-int/2addr v7, v8

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_3
    if-gt v7, v0, :cond_4

    return-object v5

    :cond_4
    new-array v6, v4, [I

    nop

    move v8, v3

    move v9, v8

    :goto_3
    const/4 v10, 0x1

    if-ge v8, v4, :cond_6

    aget v11, v1, v8

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    if-eqz v2, :cond_5

    array-length v12, v2

    if-ge v8, v12, :cond_5

    aget v10, v2, v8

    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    invoke-static {v3, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_4

    :cond_5
    invoke-static {v11, v10}, Ljava/lang/Math;->min(II)I

    move-result v10

    :goto_4
    aput v10, v6, v8

    add-int/2addr v9, v10

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_6
    if-gt v0, v9, :cond_d

    if-lez v9, :cond_d

    nop

    move v1, v3

    move v7, v1

    :goto_5
    if-ge v1, v4, :cond_7

    aget v8, v6, v1

    int-to-long v11, v8

    int-to-long v13, v0

    mul-long/2addr v11, v13

    int-to-long v13, v9

    div-long/2addr v11, v13

    long-to-int v8, v11

    invoke-static {v10, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    aput v8, v5, v1

    aget v8, v5, v1

    add-int/2addr v7, v8

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_7
    :goto_6
    if-le v7, v0, :cond_c

    nop

    move v1, v3

    const/4 v6, -0x1

    :goto_7
    if-ge v1, v4, :cond_a

    aget v8, v5, v1

    if-le v8, v10, :cond_9

    if-ltz v6, :cond_8

    aget v8, v5, v1

    aget v9, v5, v6

    if-le v8, v9, :cond_9

    :cond_8
    move v6, v1

    :cond_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_a
    if-gez v6, :cond_b

    goto :goto_8

    :cond_b
    aget v1, v5, v6

    sub-int/2addr v1, v10

    aput v1, v5, v6

    add-int/lit8 v7, v7, -0x1

    goto :goto_6

    :cond_c
    :goto_8
    return-object v5

    :cond_d
    sub-int v8, v0, v9

    sub-int/2addr v7, v9

    invoke-static {v10, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    nop

    move v9, v3

    move v11, v9

    :goto_9
    if-ge v9, v4, :cond_e

    aget v12, v1, v9

    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    aget v13, v6, v9

    sub-int v13, v12, v13

    invoke-static {v3, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    aget v14, v6, v9

    int-to-long v2, v13

    move/from16 p1, v10

    move/from16 p3, v11

    int-to-long v10, v8

    mul-long/2addr v2, v10

    int-to-long v10, v7

    div-long/2addr v2, v10

    long-to-int v2, v2

    add-int/2addr v14, v2

    aget v2, v6, v9

    invoke-static {v2, v14}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    aput v2, v5, v9

    aget v2, v5, v9

    add-int v11, p3, v2

    add-int/lit8 v9, v9, 0x1

    move/from16 v10, p1

    const/4 v3, 0x0

    goto :goto_9

    :cond_e
    move/from16 p1, v10

    move/from16 p3, v11

    :goto_a
    if-le v11, v0, :cond_13

    nop

    const/4 v1, 0x0

    const/4 v2, -0x1

    :goto_b
    if-ge v1, v4, :cond_11

    aget v3, v5, v1

    aget v7, v6, v1

    if-le v3, v7, :cond_10

    if-ltz v2, :cond_f

    aget v3, v5, v1

    aget v7, v6, v1

    sub-int/2addr v3, v7

    aget v7, v5, v2

    aget v8, v6, v2

    sub-int/2addr v7, v8

    if-le v3, v7, :cond_10

    :cond_f
    move v2, v1

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    :cond_11
    if-gez v2, :cond_12

    goto :goto_c

    :cond_12
    aget v1, v5, v2

    add-int/lit8 v1, v1, -0x1

    aput v1, v5, v2

    add-int/lit8 v11, v11, -0x1

    goto :goto_a

    :cond_13
    :goto_c
    return-object v5

    :cond_14
    :goto_d
    return-object v5
.end method

.method public static createLandingBottomBar(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/LauncherUiTheme$ResponsiveBottomBar;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method public static dp(Landroid/content/Context;F)I
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40200000    # 2.5f

    :goto_0
    mul-float/2addr p1, p0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p0

    const/4 p1, 0x1

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static dpF(Landroid/content/Context;F)F
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    goto :goto_0

    :cond_0
    const/high16 p0, 0x40200000    # 2.5f

    :goto_0
    mul-float/2addr p1, p0

    return p1
.end method

.method public static drawSliderBar(Landroid/view/View;Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/RectF;FZZ)V
    .locals 6

    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    if-eqz p2, :cond_9

    if-nez p3, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    cmpg-float v3, v0, v2

    if-lez v3, :cond_8

    cmpg-float v3, v1, v2

    if-gtz v3, :cond_1

    goto/16 :goto_3

    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    const/4 v3, 0x1

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {v2, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    const v2, 0x3ee147ae    # 0.44f

    mul-float/2addr v2, v1

    const/high16 v4, 0x40b00000    # 5.5f

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const v4, 0x3eae147b    # 0.34f

    mul-float/2addr v4, v1

    const/high16 v5, 0x40900000    # 4.5f

    invoke-static {p0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p0

    invoke-static {v4, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float v5, p0, v4

    mul-float/2addr v1, v4

    nop

    add-float/2addr v3, v2

    sub-float/2addr v0, v2

    invoke-static {v3, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    sub-float v3, v0, v2

    mul-float/2addr v3, p4

    add-float/2addr v3, v2

    if-eqz p5, :cond_2

    const p4, 0x3dffffff    # 0.12499999f

    goto :goto_0

    :cond_2
    const p4, 0x24ffffff

    :goto_0
    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setColor(I)V

    sub-float p4, v1, v5

    add-float v4, v1, v5

    invoke-virtual {p3, v2, p4, v0, v4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p1, p3, v5, v5, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-nez p6, :cond_3

    const v0, -0xb2a998

    goto :goto_1

    :cond_3
    if-eqz p5, :cond_4

    const v0, -0xa55701

    goto :goto_1

    :cond_4
    const v0, -0x6b583e

    :goto_1
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    add-float/2addr p0, v2

    invoke-static {p0, v3}, Ljava/lang/Math;->max(FF)F

    move-result p0

    invoke-virtual {p3, v2, p4, p0, v4}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p1, p3, v5, v5, p2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    if-eqz p5, :cond_5

    if-eqz p6, :cond_5

    const p0, 0x3d5aa8ff

    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3fb9999a    # 1.45f

    mul-float/2addr p0, v2

    invoke-virtual {p1, v3, v1, p0, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_5
    if-nez p6, :cond_6

    const p0, -0x948b79

    goto :goto_2

    :cond_6
    if-eqz p5, :cond_7

    const/4 p0, -0x1

    goto :goto_2

    :cond_7
    const p0, -0x231b10

    :goto_2
    invoke-virtual {p2, p0}, Landroid/graphics/Paint;->setColor(I)V

    invoke-virtual {p1, v3, v1, v2, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_8
    :goto_3
    return-void

    :cond_9
    :goto_4
    return-void
.end method

.method private static effectiveWideDp(Landroid/content/Context;)F
    .locals 4

    if-nez p0, :cond_0

    const/high16 p0, 0x44480000    # 800.0f

    return p0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v0, p0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget v2, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v3, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v0

    iget p0, p0, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr p0, v0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    div-float/2addr v2, p0

    return v2
.end method

.method private static exitPillDrawable(Landroid/content/Context;)Landroid/graphics/drawable/StateListDrawable;
    .locals 5

    const v0, -0x14d0eae3

    const v1, -0x9495

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-static {p0, v0, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const v3, 0x3fe66666    # 1.8f

    invoke-static {p0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v4, 0x2

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, -0x8586

    invoke-virtual {v0, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const v3, -0x14c4e5dc

    invoke-static {p0, v3, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    const v3, -0x47eee9de

    const v4, 0x26ffffff

    invoke-static {p0, v3, v4, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    new-instance v2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v3, 0x10100a7

    filled-new-array {v3}, [I

    move-result-object v3

    invoke-virtual {v2, v3, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v1, 0x10100a1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v2, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-virtual {v2, v0, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v2
.end method

.method public static makeDivider(Landroid/content/Context;)Landroid/view/View;
    .locals 3

    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x1affffff

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {p0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 v2, 0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const/4 v2, -0x1

    invoke-direct {v1, v2, p0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method public static makeMinimalGlyphDisc(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 2

    const-string v0, "A"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    int-to-float p2, p2

    const v1, 0x3f47ae14    # 0.78f

    mul-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    new-instance v1, Lcom/d4trainer/plus/LauncherUiTheme$3;

    invoke-direct {v1, v0, p0, p1, p2}, Lcom/d4trainer/plus/LauncherUiTheme$3;-><init>(ZLandroid/content/Context;Ljava/lang/String;I)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0, p0, p2, p2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-object v1
.end method

.method public static makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 p1, 0x1

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const v1, -0xf7f3ee

    goto :goto_0

    :cond_0
    const v1, -0xa0806

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v1, 0x41800000    # 16.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {p0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v1, 0x42300000    # 44.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const/high16 v1, 0x41b00000    # 22.0f

    if-eqz p2, :cond_1

    const p2, -0x813f01

    const/4 v2, 0x0

    const v3, -0xa55701

    invoke-static {p0, v3, p2, v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_1
    const p2, -0x19dacab3

    const v2, 0x28ffffff

    const v3, -0x19e9e3d9

    invoke-static {p0, v3, p2, v2, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    if-eqz p3, :cond_2

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_2
    return-object v0
.end method

.method private static makePowerIconDisc(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    .locals 1

    int-to-float p1, p1

    const v0, 0x3f47ae14    # 0.78f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    new-instance v0, Lcom/d4trainer/plus/LauncherUiTheme$11;

    invoke-direct {v0, p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme$11;-><init>(Landroid/content/Context;I)V

    const/4 p0, 0x0

    invoke-virtual {v0, p0, p0, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    return-object v0
.end method

.method public static paintLandingTab(Landroid/widget/TextView;Z)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x442f0000    # 700.0f

    cmpg-float v3, v1, v3

    const/high16 v4, 0x44480000    # 800.0f

    if-gez v3, :cond_1

    const/high16 v5, 0x41280000    # 10.5f

    goto :goto_0

    :cond_1
    cmpg-float v5, v1, v4

    if-gez v5, :cond_2

    const/high16 v5, 0x41380000    # 11.5f

    goto :goto_0

    :cond_2
    const/high16 v5, 0x41480000    # 12.5f

    :goto_0
    const/4 v6, 0x2

    invoke-virtual {p0, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    if-gez v3, :cond_3

    const v5, 0x3d23d70a    # 0.04f

    goto :goto_1

    :cond_3
    cmpg-float v5, v1, v4

    if-gez v5, :cond_4

    const v5, 0x3d75c28f    # 0.06f

    goto :goto_1

    :cond_4
    const v5, 0x3db851ec    # 0.09f

    :goto_1
    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v6, 0x0

    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-gez v3, :cond_5

    const/high16 v1, 0x41000000    # 8.0f

    goto :goto_2

    :cond_5
    cmpg-float v1, v1, v4

    if-gez v1, :cond_6

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_2

    :cond_6
    const/high16 v1, 0x41600000    # 14.0f

    :goto_2
    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v1, v6, v1, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v3, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v3, :cond_7

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_3

    :cond_7
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_3
    if-eqz p1, :cond_8

    const p1, -0xf6f2ec

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const p1, -0xa0d0904

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v1, v6, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 p1, 0x40000000    # 2.0f

    invoke-static {v0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setElevation(F)V

    goto :goto_4

    :cond_8
    const p1, -0x4b3f2c

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const p1, 0x4a121824    # 2393609.0f

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-static {v0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    const v0, 0x1effffff

    invoke-virtual {v1, p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setElevation(F)V

    :goto_4
    return-void
.end method

.method public static paintLauncherRow(Landroid/view/View;I)V
    .locals 11

    const v0, -0x14e3d2ba

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_1

    const v0, 0xffffff

    and-int v3, p1, v0

    if-ne v3, v0, :cond_0

    goto :goto_0

    :cond_0
    move v9, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v9, v2

    :goto_1
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    move v10, v1

    goto :goto_3

    :cond_3
    :goto_2
    move v10, v2

    :goto_3
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v8, -0x1

    move-object v4, p0

    move v7, p1

    invoke-static/range {v4 .. v10}, Lcom/d4trainer/plus/LauncherUiTheme;->paintLauncherRow(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;IIZZ)V

    return-void
.end method

.method public static paintLauncherRow(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;IIZZ)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    instance-of v2, v1, Landroid/graphics/drawable/GradientDrawable;

    if-eqz v2, :cond_1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    goto :goto_0

    :cond_1
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41400000    # 12.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    invoke-virtual {v1, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    if-eqz p5, :cond_2

    if-eqz p6, :cond_2

    const p0, 0x3f99999a    # 1.2f

    goto :goto_1

    :cond_2
    const/high16 p0, 0x3f800000    # 1.0f

    :goto_1
    invoke-static {v0, p0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    const/4 p3, 0x1

    invoke-static {p3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    if-nez p6, :cond_3

    const v0, 0x10ffffff

    goto :goto_2

    :cond_3
    if-eqz p5, :cond_4

    const v0, -0x33a55701    # -5.7320444E7f

    goto :goto_2

    :cond_4
    const v0, 0x18ffffff

    :goto_2
    invoke-virtual {v1, p0, v0}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/4 p0, 0x0

    if-eqz p1, :cond_6

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p5, :cond_5

    if-eqz p6, :cond_5

    move p4, p3

    goto :goto_3

    :cond_5
    move p4, p0

    :goto_3
    invoke-static {p4}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p4

    invoke-virtual {p1}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    if-eq v0, p4, :cond_6

    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_6
    if-eqz p2, :cond_a

    if-nez p6, :cond_7

    const p1, -0xa59c8a

    goto :goto_4

    :cond_7
    if-eqz p5, :cond_8

    const p1, -0x7d3b01

    goto :goto_4

    :cond_8
    const p1, -0x695c48

    :goto_4
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p5, :cond_9

    if-eqz p6, :cond_9

    goto :goto_5

    :cond_9
    move p3, p0

    :goto_5
    invoke-static {p3}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p2}, Landroid/widget/TextView;->getTypeface()Landroid/graphics/Typeface;

    move-result-object p1

    if-eq p1, p0, :cond_a

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_a
    return-void
.end method

.method public static pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;
    .locals 0

    invoke-static {p0, p1, p3, p4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    const p3, -0xa55701

    invoke-static {p0, p2, p3, p4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    new-instance p2, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const p3, 0x10100a7

    filled-new-array {p3}, [I

    move-result-object p3

    invoke-virtual {p2, p3, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 p0, 0x0

    new-array p0, p0, [I

    invoke-virtual {p2, p0, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p2
.end method

.method public static refreshDataVersionBadge(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :cond_3

    sget-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sVersionBadgeRef:Ljava/lang/ref/WeakReference;

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    sget-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sVersionBadgeRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-nez p0, :cond_1

    return-void

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getStatusBadgeTextCached()Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v1

    if-eqz v1, :cond_2

    const v1, -0xc02974

    goto :goto_0

    :cond_2
    const v1, -0x7d3b01

    :goto_0
    new-instance v2, Lcom/d4trainer/plus/LauncherUiTheme$12;

    invoke-direct {v2, p0, v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme$12;-><init>(Landroid/widget/TextView;Ljava/lang/String;I)V

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method public static styleAccountChip(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x24ffffff

    const/high16 v2, 0x41b00000    # 22.0f

    const v3, -0x66efeae0

    const v4, -0x33e5dbca    # -4.0407256E7f

    invoke-static {v0, v3, v4, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v1, v3, v4, v0}, Landroid/view/View;->setPadding(IIII)V

    const/4 p0, 0x2

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_1

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p1, p0, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v2, -0xa0806

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    :cond_1
    if-eqz p2, :cond_2

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41280000    # 10.5f

    invoke-virtual {p2, p0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p0, -0x736650

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    :cond_2
    return-void
.end method

.method public static styleActionPill(Landroid/view/View;Ljava/lang/String;ZF)V
    .locals 9

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result v1

    const/high16 v2, 0x442a0000    # 680.0f

    cmpg-float v1, v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gez v1, :cond_1

    move v1, v3

    goto :goto_0

    :cond_1
    move v1, v2

    :goto_0
    const-string v4, "A"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p2, :cond_2

    const v4, 0x20ffffff

    const/high16 v5, 0x41900000    # 18.0f

    const v6, -0x33f2ede5    # -3.6980844E7f

    invoke-static {v0, v6, v4, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_2
    const/high16 v4, 0x41a00000    # 20.0f

    if-eqz p1, :cond_3

    const v5, -0x14ddbb90

    const v6, -0x75a55701

    const v7, -0x33e6ccac    # -4.0160592E7f

    invoke-static {v0, v7, v5, v6, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    :cond_3
    const v5, -0x19e3d6c2

    const v6, 0x26ffffff

    const v7, -0x47eee9de

    invoke-static {v0, v7, v5, v6, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {p0, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_1
    const/high16 v4, 0x40e00000    # 7.0f

    if-eqz v1, :cond_4

    move v5, v4

    goto :goto_2

    :cond_4
    if-eqz p2, :cond_5

    const/high16 v5, 0x41200000    # 10.0f

    goto :goto_2

    :cond_5
    const/high16 v5, 0x41100000    # 9.0f

    :goto_2
    invoke-static {v0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    int-to-float v5, v5

    mul-float/2addr v5, p3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    if-eqz v1, :cond_6

    const/high16 v6, 0x41300000    # 11.0f

    goto :goto_3

    :cond_6
    const/high16 v6, 0x41700000    # 15.0f

    :goto_3
    invoke-static {v0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    int-to-float v6, v6

    mul-float/2addr v6, p3

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-static {v0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p3

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-virtual {p0, v5, v4, v6, v4}, Landroid/view/View;->setPadding(IIII)V

    instance-of v4, p0, Landroid/widget/TextView;

    const/high16 v5, 0x41580000    # 13.5f

    const v6, -0x171109

    const/4 v7, 0x2

    const/4 v8, -0x1

    if-eqz v4, :cond_8

    check-cast p0, Landroid/widget/TextView;

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p1, :cond_7

    move v6, v8

    :cond_7
    invoke-virtual {p0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    mul-float/2addr v5, p3

    invoke-virtual {p0, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz v1, :cond_e

    const/high16 p1, 0x40c00000    # 6.0f

    invoke-static {v0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    goto/16 :goto_7

    :cond_8
    instance-of v1, p0, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_e

    check-cast p0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-le v1, v3, :cond_a

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Landroid/widget/TextView;

    if-eqz v1, :cond_a

    invoke-virtual {p0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p1, :cond_9

    move v6, v8

    :cond_9
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    mul-float/2addr v5, p3

    invoke-virtual {v1, v7, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    :cond_a
    if-nez p2, :cond_f

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_f

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    instance-of p2, p2, Landroid/widget/TextView;

    if-eqz p2, :cond_f

    invoke-virtual {p0, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p0

    check-cast p0, Landroid/widget/TextView;

    if-eqz p1, :cond_b

    goto :goto_4

    :cond_b
    const v8, -0x2b2012

    :goto_4
    invoke-virtual {p0, v8}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p2, 0x41380000    # 11.5f

    mul-float/2addr p2, p3

    invoke-virtual {p0, v7, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-static {v3}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance p2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {p2, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p1, :cond_c

    const v1, 0x525aa8ff

    goto :goto_5

    :cond_c
    const v1, 0x22ffffff

    :goto_5
    invoke-virtual {p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz p1, :cond_d

    const p1, -0x66a55701

    goto :goto_6

    :cond_d
    const p1, 0x2effffff

    :goto_6
    invoke-virtual {p2, v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41b00000    # 22.0f

    invoke-static {v0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p3

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    if-eqz p2, :cond_f

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->width:I

    iput p1, p2, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_8

    :cond_e
    :goto_7
    nop

    :cond_f
    :goto_8
    return-void
.end method

.method public static styleBumper(Landroid/widget/TextView;)V
    .locals 7

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {p0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v3, 0x44480000    # 800.0f

    cmpg-float v3, v1, v3

    const/high16 v4, 0x41200000    # 10.0f

    if-gez v3, :cond_1

    const/high16 v5, 0x41180000    # 9.5f

    goto :goto_0

    :cond_1
    move v5, v4

    :goto_0
    const/4 v6, 0x2

    invoke-virtual {p0, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const v5, -0x6b5e48

    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x442f0000    # 700.0f

    cmpg-float v1, v1, v5

    if-gez v1, :cond_2

    const v5, 0x3cf5c28f    # 0.03f

    goto :goto_1

    :cond_2
    const v5, 0x3d75c28f    # 0.06f

    :goto_1
    invoke-virtual {p0, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    if-gez v1, :cond_3

    const/high16 v1, 0x40c00000    # 6.0f

    goto :goto_2

    :cond_3
    if-gez v3, :cond_4

    const/high16 v1, 0x40e00000    # 7.0f

    goto :goto_2

    :cond_4
    const/high16 v1, 0x41000000    # 8.0f

    :goto_2
    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    if-gez v3, :cond_5

    const/high16 v2, 0x40400000    # 3.0f

    goto :goto_3

    :cond_5
    const/high16 v2, 0x40600000    # 3.5f

    :goto_3
    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {p0, v1, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const v1, -0x75ede8de

    const v2, 0x22ffffff

    invoke-static {v0, v1, v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static styleDescriptionBox(Landroid/widget/TextView;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41480000    # 12.5f

    invoke-virtual {p0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, -0x594d39

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x0

    const v2, 0x3f9eb852    # 1.24f

    invoke-virtual {p0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const v1, -0x52f2ede4

    const v2, 0x1effffff

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41200000    # 10.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v1, v4, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void
.end method

.method public static styleDialogCard(Landroid/view/View;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, -0x11f0ece3

    const v2, 0x28ffffff

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {v0, v1, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v1, v0, v1, v0}, Landroid/view/View;->setPadding(IIII)V

    if-eqz p1, :cond_1

    const/4 p0, 0x1

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x2

    invoke-virtual {p1, p0, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const p0, -0xa0806

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p0, 0x0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 p0, 0x3f800000    # 1.0f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextScaleX(F)V

    const p0, -0x43dc28f6    # -0.01f

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    :cond_1
    if-eqz p2, :cond_2

    const p0, 0x1affffff

    invoke-virtual {p2, p0}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_2
    return-void
.end method

.method public static styleDialogEditText(Landroid/widget/EditText;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x33ffffff

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x2bebe5da

    invoke-static {v0, v3, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v1, -0xa0806

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    const v1, -0x8d806a

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v1, 0x2

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {p0, v1, v2}, Landroid/widget/EditText;->setTextSize(IF)V

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v3, 0x41300000    # 11.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v1, v4, v2, v0}, Landroid/widget/EditText;->setPadding(IIII)V

    return-void
.end method

.method public static styleFriendsPanel(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "d4t_friends_panel"

    invoke-virtual {p0, v1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v1, 0x28ffffff

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0x13f2eee6

    invoke-static {v0, v3, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setElevation(F)V

    return-void
.end method

.method public static styleHeroCard(Landroid/view/View;Landroid/view/View;Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-static {v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v7

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v8

    iget v9, v8, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v10, v8, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    int-to-float v9, v9

    iget v8, v8, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v8}, Ljava/lang/Math;->max(FF)F

    move-result v8

    div-float/2addr v9, v8

    const/high16 v8, 0x43d20000    # 420.0f

    cmpg-float v8, v9, v8

    const/4 v9, 0x1

    const/4 v11, 0x0

    if-gez v8, :cond_1

    move v8, v9

    goto :goto_0

    :cond_1
    move v8, v11

    :goto_0
    const v12, -0xf3efe8

    invoke-virtual {v0, v12}, Landroid/view/View;->setBackgroundColor(I)V

    new-instance v12, Lcom/d4trainer/plus/LauncherUiTheme$1;

    invoke-direct {v12, v7}, Lcom/d4trainer/plus/LauncherUiTheme$1;-><init>(F)V

    invoke-virtual {v0, v12}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {v0, v9}, Landroid/view/View;->setClipToOutline(Z)V

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v5, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v12

    invoke-virtual {v0, v12}, Landroid/view/View;->setElevation(F)V

    nop

    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    invoke-virtual {v12, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v12, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-static {v5, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v13, 0x26ffffff

    invoke-virtual {v12, v7, v13}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    invoke-virtual {v0, v12}, Landroid/view/View;->setForeground(Landroid/graphics/drawable/Drawable;)V

    instance-of v7, v0, Landroid/view/ViewGroup;

    const/4 v12, 0x2

    if-eqz v7, :cond_2

    move-object v7, v0

    check-cast v7, Landroid/view/ViewGroup;

    invoke-virtual {v7}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v13

    if-le v13, v12, :cond_2

    invoke-virtual {v7, v12}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-eqz v7, :cond_2

    instance-of v13, v7, Landroid/widget/ImageView;

    if-nez v13, :cond_2

    instance-of v13, v7, Landroid/view/ViewGroup;

    if-nez v13, :cond_2

    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    sget-object v14, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v15, -0x75f5f1e9

    const v12, 0x1607090f

    const v10, -0x11f8f6f1

    filled-new-array {v10, v15, v12}, [I

    move-result-object v10

    invoke-direct {v13, v14, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :cond_2
    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v10, 0x41b00000    # 22.0f

    if-eqz v1, :cond_4

    const/high16 v12, 0x41300000    # 11.0f

    invoke-static {v5, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v12

    new-instance v13, Lcom/d4trainer/plus/LauncherUiTheme$2;

    invoke-direct {v13, v12}, Lcom/d4trainer/plus/LauncherUiTheme$2;-><init>(F)V

    invoke-virtual {v1, v13}, Landroid/view/View;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    invoke-virtual {v1, v9}, Landroid/view/View;->setClipToOutline(Z)V

    invoke-static {v5, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v12

    invoke-virtual {v1, v12}, Landroid/view/View;->setElevation(F)V

    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v12

    instance-of v13, v12, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v13, :cond_4

    check-cast v12, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v8, :cond_3

    const/high16 v13, 0x42a40000    # 82.0f

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/high16 v13, 0x41a00000    # 20.0f

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v13, 0x41600000    # 14.0f

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    goto :goto_1

    :cond_3
    const/high16 v13, 0x42fc0000    # 126.0f

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->width:I

    invoke-static {v5, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-static {v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    :goto_1
    invoke-virtual {v1, v12}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    const/high16 v1, 0x66000000

    const/high16 v12, 0x41400000    # 12.0f

    const/4 v14, 0x0

    const/4 v15, -0x2

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/high16 v13, 0x40000000    # 2.0f

    if-eqz v3, :cond_6

    invoke-static {v9}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v10, 0x2

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-eqz v8, :cond_5

    const/high16 v16, 0x41a80000    # 21.0f

    move/from16 v14, v16

    goto :goto_2

    :cond_5
    const/high16 v14, 0x41d00000    # 26.0f

    :goto_2
    invoke-virtual {v3, v10, v14}, Landroid/widget/TextView;->setTextSize(IF)V

    const v10, -0x70502

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {v5, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v3, v11, v10, v14, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v10, 0x40400000    # 3.0f

    invoke-static {v5, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v10

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v5, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v14

    invoke-virtual {v3, v10, v7, v14, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v10}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    const/high16 v3, 0x40200000    # 2.5f

    if-eqz v4, :cond_8

    invoke-static {v11}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setTextScaleX(F)V

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v10, 0x2

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v9, 0x0

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v9, 0x7fffffff

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setMaxWidth(I)V

    if-eqz v8, :cond_7

    const/high16 v9, 0x41500000    # 13.0f

    goto :goto_3

    :cond_7
    const/high16 v9, 0x41680000    # 14.5f

    :goto_3
    const/4 v10, 0x2

    invoke-virtual {v4, v10, v9}, Landroid/widget/TextView;->setTextSize(IF)V

    const v9, -0x3d3120

    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const v9, 0x3f970a3d    # 1.18f

    invoke-virtual {v4, v7, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v5, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    const/high16 v12, 0x40800000    # 4.0f

    invoke-static {v5, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v4, v11, v9, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {v5, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v9

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-static {v5, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v10

    invoke-virtual {v4, v9, v7, v10, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    instance-of v1, v2, Landroid/widget/LinearLayout;

    if-eqz v1, :cond_b

    move-object v1, v2

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    invoke-static {v5, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v1, v11, v11, v11, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    instance-of v4, v2, Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v4, :cond_a

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v15, v2, Landroid/widget/FrameLayout$LayoutParams;->height:I

    const v4, 0x800053

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-static {v5, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-static {v5, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    if-eqz v8, :cond_9

    const/high16 v6, 0x41900000    # 18.0f

    goto :goto_4

    :cond_9
    move v6, v4

    :goto_4
    invoke-static {v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-lez v2, :cond_b

    invoke-virtual {v1, v11}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v2

    const-string v4, "d4t_accent_bar"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_b

    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v4}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v4, -0xa55701

    invoke-static {v5, v4, v11, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-static {v5, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v5, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v4, v6, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-static {v5, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v2, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    :cond_b
    invoke-static {v0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->addDataVersionBadgeToCard(Landroid/view/View;Landroid/content/Context;)V

    return-void
.end method

.method public static styleLandingBottomLine(Landroid/widget/TextView;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/4 v2, 0x2

    const/high16 v3, 0x41480000    # 12.5f

    invoke-virtual {p0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v2, -0x695c48

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v1, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void
.end method

.method public static styleLandingRoot(Landroid/view/View;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    const v0, -0xf8f6f1

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public static styleLauncherRow(Landroid/view/View;Z)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    nop

    if-eqz p1, :cond_1

    const v0, -0x14e3d2ba

    goto :goto_0

    :cond_1
    const v0, -0x75ece7dd

    :goto_0
    move v4, v0

    if-eqz p1, :cond_2

    const/4 v0, -0x1

    goto :goto_1

    :cond_2
    const v0, -0x1b150d

    :goto_1
    move v5, v0

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v7

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    move v6, p1

    invoke-static/range {v1 .. v7}, Lcom/d4trainer/plus/LauncherUiTheme;->paintLauncherRow(Landroid/view/View;Landroid/widget/TextView;Landroid/widget/TextView;IIZZ)V

    return-void
.end method

.method public static stylePanelCard(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x24ffffff

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0x2bf1ede5

    invoke-static {v0, v3, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static styleSectionHeader(Landroid/widget/TextView;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {p0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v2, -0x82735a

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const v1, 0x3e19999a    # 0.15f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextScaleX(F)V

    const v1, 0x800013

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v2, v3, v4, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-void
.end method

.method public static styleSettingsBackdrop(Landroid/view/View;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x41f6f2ea

    const v3, -0x1df9f7f2

    const v4, -0x2df9f7f2

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method public static styleSettingsHeaderBadge(Landroid/widget/TextView;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v2, 0x2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-virtual {p0, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    const v2, -0x7d3b01

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const v1, 0x3e23d70a    # 0.16f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextScaleX(F)V

    const/16 v1, 0x11

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v1, 0x41600000    # 14.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x40b00000    # 5.5f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {p0, v2, v4, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const v2, -0x66ebdcc8

    const v3, 0x555aa8ff

    invoke-static {v0, v2, v3, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    instance-of v1, v0, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v1, :cond_1

    check-cast v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->width:I

    const/4 v1, 0x0

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    return-void
.end method

.method public static styleSettingsRightPane(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x22ffffff

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0x3df2ede5

    invoke-static {v0, v3, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p0, v1, v1, v1, v1}, Landroid/view/View;->setPadding(IIII)V

    instance-of v1, p0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move-object v1, p0

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setClipToPadding(Z)V

    :cond_1
    instance-of v1, p0, Landroid/widget/ScrollView;

    if-eqz v1, :cond_2

    invoke-virtual {p0, v2}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Landroid/view/View;->setOverScrollMode(I)V

    :cond_2
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    instance-of v2, v1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_3

    move-object v2, v1

    check-cast v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {v0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-virtual {p0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    return-void
.end method

.method public static styleSettingsSidebar(Landroid/view/View;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x22ffffff

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0x39f3efe8

    invoke-static {v0, v3, v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p0, v0, v0, v0, v0}, Landroid/view/View;->setPadding(IIII)V

    return-void
.end method

.method public static styleTitle(Landroid/widget/TextView;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setTextScaleX(F)V

    const v2, -0x43dc28f6    # -0.01f

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const v2, -0x90704

    invoke-virtual {p0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dpF(Landroid/content/Context;F)F

    move-result v0

    const/high16 v1, 0x55000000

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3, v0, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-void
.end method

.method private static trainerPillDrawable(Landroid/content/Context;Z)Landroid/graphics/drawable/StateListDrawable;
    .locals 6

    nop

    if-eqz p1, :cond_0

    const v0, -0x14ecd5d2

    goto :goto_0

    :cond_0
    const v0, -0x14e3d2ba

    :goto_0
    const v1, -0xc02974

    const v2, -0xa55701

    if-eqz p1, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    move v3, v2

    :goto_1
    const/high16 v4, 0x41a00000    # 20.0f

    invoke-static {p0, v0, v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    const v3, 0x3fe66666    # 1.8f

    invoke-static {p0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    const/4 v5, 0x2

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    if-eqz p1, :cond_2

    move v5, v1

    goto :goto_2

    :cond_2
    move v5, v2

    :goto_2
    invoke-virtual {v0, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    nop

    if-eqz p1, :cond_3

    const v3, -0x14e9cdcc

    goto :goto_3

    :cond_3
    const v3, -0x19e3d6c2

    :goto_3
    if-eqz p1, :cond_4

    goto :goto_4

    :cond_4
    move v1, v2

    :goto_4
    invoke-static {p0, v3, v1, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    nop

    if-eqz p1, :cond_5

    const v2, -0x3befe3dc

    goto :goto_5

    :cond_5
    const v2, -0x47eee9de

    :goto_5
    if-eqz p1, :cond_6

    const p1, 0x5a3fd68c

    goto :goto_6

    :cond_6
    const p1, 0x26ffffff

    :goto_6
    invoke-static {p0, v2, p1, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    new-instance p1, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v2, 0x10100a7

    filled-new-array {v2}, [I

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v1, 0x101009c

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const v1, 0x10100a1

    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {p1, v1, v0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-virtual {p1, v0, p0}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method public static tuneTopBarLayout(Landroid/view/View;Landroid/view/ViewGroup;)V
    .locals 11

    if-nez p1, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    iget v3, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v3, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    const/high16 v2, 0x44160000    # 600.0f

    cmpg-float v1, v1, v2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gez v1, :cond_2

    move v1, v3

    goto :goto_0

    :cond_2
    move v1, v2

    :goto_0
    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->effectiveWideDp(Landroid/content/Context;)F

    move-result v4

    const/high16 v5, 0x442f0000    # 700.0f

    if-eqz p0, :cond_5

    if-eqz v1, :cond_5

    const/high16 v6, 0x44520000    # 840.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_5

    cmpg-float v6, v4, v5

    if-gez v6, :cond_3

    const/high16 v6, 0x41600000    # 14.0f

    goto :goto_1

    :cond_3
    const/high16 v6, 0x44430000    # 780.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_4

    const/high16 v6, 0x41900000    # 18.0f

    goto :goto_1

    :cond_4
    const/high16 v6, 0x41b00000    # 22.0f

    :goto_1
    invoke-static {v0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v7

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v8

    invoke-virtual {p0, v6, v7, v6, v8}, Landroid/view/View;->setPadding(IIII)V

    :cond_5
    if-eqz v1, :cond_6

    const/high16 p0, 0x42300000    # 44.0f

    goto :goto_2

    :cond_6
    const/high16 p0, 0x42500000    # 52.0f

    :goto_2
    invoke-static {v0, p0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->setMinimumHeight(I)V

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p0

    if-eqz p0, :cond_7

    const/4 v1, -0x2

    iput v1, p0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result p0

    cmpg-float v1, v4, v5

    if-gez v1, :cond_8

    const/high16 v4, 0x40a00000    # 5.0f

    goto :goto_3

    :cond_8
    const/high16 v5, 0x44480000    # 800.0f

    cmpg-float v4, v4, v5

    if-gez v4, :cond_9

    const/high16 v4, 0x40e00000    # 7.0f

    goto :goto_3

    :cond_9
    const/high16 v4, 0x41100000    # 9.0f

    :goto_3
    invoke-static {v0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    if-gez v1, :cond_a

    const/high16 v5, 0x40800000    # 4.0f

    goto :goto_4

    :cond_a
    const/high16 v5, 0x40c00000    # 6.0f

    :goto_4
    invoke-static {v0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    if-gez v1, :cond_b

    const/high16 v1, 0x42000000    # 32.0f

    goto :goto_5

    :cond_b
    const/high16 v1, 0x42080000    # 34.0f

    :goto_5
    invoke-static {v0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    move v1, v3

    :goto_6
    const/4 v6, 0x4

    if-gt v1, v6, :cond_12

    if-ge v1, p0, :cond_12

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v7

    if-nez v7, :cond_c

    goto :goto_9

    :cond_c
    const/4 v8, 0x3

    if-gt v1, v8, :cond_d

    instance-of v9, v7, Landroid/widget/TextView;

    if-eqz v9, :cond_d

    move-object v9, v7

    check-cast v9, Landroid/widget/TextView;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    :cond_d
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    instance-of v10, v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v10, :cond_11

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    if-eq v1, v3, :cond_f

    if-ne v1, v6, :cond_e

    goto :goto_7

    :cond_e
    iput v5, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_8

    :cond_f
    :goto_7
    iput v4, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    :goto_8
    if-gt v1, v8, :cond_10

    iput v0, v9, Landroid/widget/LinearLayout$LayoutParams;->height:I

    :cond_10
    invoke-virtual {v7, v9}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    :goto_9
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_12
    return-void
.end method

.method public static uiFont(Z)Landroid/graphics/Typeface;
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    sget-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sMediumFont:Landroid/graphics/Typeface;

    if-nez p0, :cond_0

    const-string p0, "sans-serif-medium"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sMediumFont:Landroid/graphics/Typeface;

    :cond_0
    sget-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sMediumFont:Landroid/graphics/Typeface;

    return-object p0

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sRegularFont:Landroid/graphics/Typeface;

    if-nez p0, :cond_2

    const-string p0, "sans-serif"

    invoke-static {p0, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p0

    sput-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sRegularFont:Landroid/graphics/Typeface;

    :cond_2
    sget-object p0, Lcom/d4trainer/plus/LauncherUiTheme;->sRegularFont:Landroid/graphics/Typeface;

    return-object p0
.end method
