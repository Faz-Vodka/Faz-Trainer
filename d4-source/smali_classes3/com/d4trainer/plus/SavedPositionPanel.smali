.class public final Lcom/d4trainer/plus/SavedPositionPanel;
.super Ljava/lang/Object;
.source "SavedPositionPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;
    }
.end annotation


# static fields
.field private static final MAX_NAME_LENGTH:I = 0x30

.field private static final MAX_SAVED_POSITIONS:I = 0xc8

.field private static final PREF_KEY:Ljava/lang/String; = "saved_positions_v1"

.field static final SCENES:Ljava/lang/String; = "ext_spn_scenes"

.field private static final SCENE_KEY:Ljava/lang/String; = "d4_spooner_scenes_v1"

.field public static final SUBMENU_SAVED_POS:Ljava/lang/String; = "tp_saved_pos"

.field private static sCached:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;"
        }
    .end annotation
.end field

.field private static sFetchingSinceMs:J


# direct methods
.method static bridge synthetic -$$Nest$sfputsFetchingSinceMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddSavedPosition(Lf/a;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->addSavedPosition(Lf/a;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcapture(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->capture(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smdeleteSavedPosition(Lc/v;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->deleteSavedPosition(Lc/v;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smloadScenes(Lf/a;)Ljava/util/ArrayList;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->loadScenes(Lf/a;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smpromptSaveCurrentPosition(Lc/v;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->promptSaveCurrentPosition(Lc/v;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrestore(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->restore(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsaveScenes(Lf/a;Ljava/util/ArrayList;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->saveScenes(Lf/a;Ljava/util/ArrayList;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowDeleteConfirmDialog(Lc/v;ILcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/SavedPositionPanel;->showDeleteConfirmDialog(Lc/v;ILcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowNameInputDialog(Lc/v;FFFFLjava/lang/String;)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lcom/d4trainer/plus/SavedPositionPanel;->showNameInputDialog(Lc/v;FFFFLjava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smteleportToSaved(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->teleportToSaved(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/SavedPositionPanel;->sCached:Ljava/util/ArrayList;

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addSavedPosition(Lf/a;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    :goto_0
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    const/16 v1, 0xc8

    if-le p1, v1, :cond_0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    invoke-static {p0, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    return-void
.end method

.method private static buildContent(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Landroid/widget/LinearLayout;",
            "Landroid/content/Context;",
            "Lg/a;",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-string v4, "ext_spn_scenes"

    iget-object v5, v0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    iget v5, v3, Lg/a;->n:I

    const-wide/high16 v6, 0x4012000000000000L    # 4.5

    invoke-static {v5, v5, v6, v7}, La/i;->L(IID)I

    move-result v6

    iget v7, v3, Lg/a;->w:I

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-static {v2, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    if-eqz v4, :cond_0

    const-string v9, "SAVE CURRENT SCENE"

    goto :goto_0

    :cond_0
    const-string v9, "SAVE CURRENT POSITION"

    :goto_0
    invoke-static {v9}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v2, v9, v5, v6, v7}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Lcom/d4trainer/plus/SavedPositionPanel$1;

    invoke-direct {v6, v0, v4}, Lcom/d4trainer/plus/SavedPositionPanel$1;-><init>(Lc/v;Z)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41200000    # 10.0f

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    iput v12, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->uiScaleOf(Lc/v;)F

    move-result v5

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v4, :cond_1

    const-string v12, "SAVED SCENES"

    goto :goto_1

    :cond_1
    const-string v12, "SAVED POSITIONS"

    :goto_1
    invoke-static {v12}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v14, " ("

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v12

    const-string v13, ")"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v12, v3, Lg/a;->v:I

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v12, 0x41380000    # 11.5f

    mul-float/2addr v12, v5

    const/4 v13, 0x1

    invoke-virtual {v6, v13, v12}, Landroid/widget/TextView;->setTextSize(IF)V

    const-string v12, "sans-serif-medium"

    const/4 v14, 0x0

    invoke-static {v12, v14}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v8, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v1, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    const/16 v12, 0x11

    const/high16 v15, 0x41500000    # 13.0f

    if-eqz v6, :cond_3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz v4, :cond_2

    const-string v4, "Save a scene to get started."

    goto :goto_2

    :cond_2
    const-string v4, "No saved positions yet. Tap Save Current Position above to save one."

    :goto_2
    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v3, Lg/a;->v:I

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    mul-float/2addr v5, v15

    invoke-virtual {v0, v13, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    invoke-virtual {v0, v12}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x41800000    # 16.0f

    invoke-static {v2, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v14, v2, v14, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_3
    const/high16 v6, 0x42300000    # 44.0f

    invoke-static {v2, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    move/from16 v16, v15

    const/high16 v15, 0x42500000    # 52.0f

    invoke-static {v2, v15}, La/i;->r(Landroid/content/Context;F)I

    move-result v15

    invoke-static {v2, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    const/high16 v12, 0x41000000    # 8.0f

    invoke-static {v2, v12}, La/i;->r(Landroid/content/Context;F)I

    move-result v12

    const/high16 v9, 0x40200000    # 2.5f

    invoke-static {v2, v9}, La/i;->r(Landroid/content/Context;F)I

    move-result v9

    int-to-float v9, v9

    move v10, v14

    :goto_3
    invoke-virtual/range {p4 .. p4}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v10, v13, :cond_4

    nop

    move-object/from16 v13, p4

    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v14, v17

    check-cast v14, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    move/from16 v17, v5

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/16 v13, 0x10

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const-string v13, ""

    const/4 v1, 0x0

    invoke-static {v2, v3, v13, v1}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeCardBtn(Landroid/content/Context;Lg/a;Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v13

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v1, 0x5

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    mul-float v1, v17, v16

    move/from16 v19, v8

    const/4 v8, 0x1

    invoke-virtual {v13, v8, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, 0x800013

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    invoke-virtual {v13, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v13, v9, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v13, v11, v12, v11, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    iget v8, v3, Lg/a;->v:I

    invoke-static {v14, v8}, Lcom/d4trainer/plus/SavedPositionPanel;->formatPositionLabel(Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;I)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v8, Lcom/d4trainer/plus/SavedPositionPanel$2;

    invoke-direct {v8, v0, v4, v14}, Lcom/d4trainer/plus/SavedPositionPanel$2;-><init>(Lc/v;ZLcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v18, v4

    const/4 v3, -0x2

    const/4 v4, 0x0

    invoke-direct {v8, v4, v3, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "X"

    const v3, -0x23d9da

    const/4 v8, -0x1

    invoke-static {v2, v1, v3, v8, v7}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setMinWidth(I)V

    invoke-virtual {v1, v15}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v1, v4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v3, 0x11

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    new-instance v8, Lcom/d4trainer/plus/SavedPositionPanel$3;

    invoke-direct {v8, v0, v10, v14}, Lcom/d4trainer/plus/SavedPositionPanel$3;-><init>(Lc/v;ILcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v8, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    move/from16 v14, v19

    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v5, v1, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v1, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v14, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object/from16 v3, p1

    invoke-virtual {v3, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    move-object v1, v3

    move v8, v14

    move/from16 v5, v17

    const/4 v13, 0x1

    move-object/from16 v3, p3

    move v14, v4

    move/from16 v4, v18

    goto/16 :goto_3

    :cond_4
    return-void
.end method

.method private static capture(Lc/v;)V
    .locals 6

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_1

    sget-wide v2, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x9c4

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    :cond_1
    sput-wide v0, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    new-instance v0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda1;-><init>(Lc/v;)V

    const-string p0, "ext_scene_capture"

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method private static checkLoad(Lc/v;I)V
    .locals 2

    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    if-eqz v0, :cond_1

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lc/v;->B:Landroid/widget/ScrollView;

    new-instance v1, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda0;-><init>(Lc/v;I)V

    const-wide/16 p0, 0x1f4

    invoke-virtual {v0, v1, p0, p1}, Landroid/widget/ScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static countLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    nop

    const/4 v0, 0x1

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x3b

    if-ne v2, v3, :cond_0

    add-int/lit8 v0, v0, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const-string p0, "Objects"

    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static deleteSavedPosition(Lc/v;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v0

    if-ltz p1, :cond_1

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p1, v1, :cond_1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v1, p0, Lc/v;->c:Lf/a;

    invoke-static {v1, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->save(Lf/a;Ljava/util/ArrayList;)V

    const-string v0, "Removed"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object p1, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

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

    iget-boolean p1, p0, Lc/v;->u:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-static {p1}, Lcom/d4trainer/plus/SavedPositionPanel;->isCustomSubmenu(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->show(Lc/v;)V

    :cond_1
    return-void
.end method

.method private static formatPositionLabel(Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;I)Ljava/lang/CharSequence;
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    invoke-static {v0}, Lcom/d4trainer/plus/SavedPositionPanel;->countLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->x:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->y:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->z:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v1, v2, v3}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "X: %.1f  Y: %.1f  Z: %.1f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    iget-object v1, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroid/text/SpannableString;

    invoke-direct {v1, v0}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    new-instance v2, Landroid/text/style/RelativeSizeSpan;

    const v3, 0x3f5c8dc9

    invoke-direct {v2, v3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    const/16 v3, 0x21

    invoke-virtual {v1, v2, p0, v0, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    invoke-direct {v2, p1}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1, v2, p0, v0, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-object v1
.end method

.method public static isCustomSubmenu(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "tp_saved_pos"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ext_spn_scenes"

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

.method static synthetic lambda$capture$0(Lc/v;Ljava/lang/String;)V
    .locals 7

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_5

    const-string v0, "ext_spn_scenes"

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "SCENE:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move-object v6, v0

    invoke-static {v6}, Lcom/d4trainer/plus/SavedPositionPanel;->validScene(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/SavedPositionPanel;->showNameInputDialog(Lc/v;FFFFLjava/lang/String;)V

    goto :goto_2

    :cond_2
    move-object v1, p0

    const-string p0, "EMPTY"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    const-string p0, "No Spooner objects to save"

    goto :goto_1

    :cond_3
    const-string p0, "LIMIT"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "Limit reached"

    goto :goto_1

    :cond_4
    const-string p0, "Could not save scene"

    :goto_1
    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Lc/v;->w(Ljava/lang/String;)V

    :goto_2
    return-void

    :cond_5
    :goto_3
    return-void
.end method

.method static synthetic lambda$checkLoad$2(Lc/v;ILjava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_3

    const-string v0, "ext_spn_scenes"

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, "WAIT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    add-int/lit8 p1, p1, -0x1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->checkLoad(Lc/v;I)V

    goto :goto_1

    :cond_1
    const-string p1, "OK"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Scene loaded"

    goto :goto_0

    :cond_2
    const-string p1, "Could not load scene"

    :goto_0
    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    :goto_1
    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method static synthetic lambda$checkLoad$3(Lc/v;I)V
    .locals 2

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_1

    const-string v0, "ext_spn_scenes"

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda2;-><init>(Lc/v;I)V

    const-string p0, "ext_scene_state"

    const/4 p1, 0x1

    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method static synthetic lambda$restore$1(Lc/v;Ljava/lang/String;)V
    .locals 2

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_4

    const-string v0, "ext_spn_scenes"

    iget-object v1, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "WAIT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "BUSY"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p1, "Wait for the previous operation to finish."

    goto :goto_0

    :cond_1
    const-string v0, "LIMIT"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "Limit reached"

    goto :goto_0

    :cond_2
    const-string p1, "Could not load scene"

    :goto_0
    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_3
    const-string p1, "Loading scene"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    const/16 p1, 0x78

    invoke-static {p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel;->checkLoad(Lc/v;I)V

    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static load(Lf/a;)Ljava/util/ArrayList;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/d4trainer/plus/SavedPositionPanel;->sCached:Ljava/util/ArrayList;

    if-eqz v0, :cond_0

    sget-object p0, Lcom/d4trainer/plus/SavedPositionPanel;->sCached:Ljava/util/ArrayList;

    return-object p0

    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_1

    const-string v1, "saved_positions_v1"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0, v0}, Lcom/d4trainer/plus/SavedPositionPanel;->parseSerialized(Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_1
    sput-object v0, Lcom/d4trainer/plus/SavedPositionPanel;->sCached:Ljava/util/ArrayList;

    return-object v0
.end method

.method private static loadScenes(Lf/a;)Ljava/util/ArrayList;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v0, "d4_spooner_scenes_v1"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/SavedPositionPanel;->parseScenes(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0
.end method

.method static parseLiveReply(Ljava/lang/String;)Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;
    .locals 9

    const/4 v1, 0x0

    if-eqz p0, :cond_6

    const-string v0, "OK:"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v2, 0x4

    if-ge v0, v2, :cond_1

    return-object v1

    :cond_1
    const/4 v0, 0x1

    :try_start_0
    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    const/4 v0, 0x2

    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    const/4 v0, 0x3

    aget-object v0, p0, v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    array-length v0, p0

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-lt v0, v3, :cond_2

    aget-object p0, p0, v2

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    goto :goto_0

    :cond_2
    move p0, v4

    :goto_0
    invoke-static {v5}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_2

    :cond_3
    invoke-static {p0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v0

    if-nez v0, :cond_4

    move v8, v4

    goto :goto_1

    :cond_4
    move v8, p0

    :goto_1
    new-instance v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    const-string v4, ""

    invoke-direct/range {v3 .. v8}, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;-><init>(Ljava/lang/String;FFFF)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v3

    :cond_5
    :goto_2
    return-object v1

    :catch_0
    move-exception v0

    return-object v1

    :cond_6
    :goto_3
    return-object v1
.end method

.method static parseScenes(Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const v2, 0x668a0

    if-le v1, v2, :cond_0

    goto :goto_3

    :cond_0
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p0, v3

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    const/4 v6, 0x1

    if-lt v5, v6, :cond_3

    const/16 v6, 0x30

    if-le v5, v6, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v6, v5, 0x1

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/d4trainer/plus/SavedPositionPanel;->validScene(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    new-instance v7, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4, v6}, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/16 v5, 0x32

    if-ne v4, v5, :cond_3

    goto :goto_2

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0

    :cond_5
    :goto_3
    return-object v0
.end method

.method static parseSerialized(Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    if-nez p1, :cond_0

    goto/16 :goto_5

    :cond_0
    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    array-length v0, p0

    if-ge v2, v0, :cond_8

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/16 v3, 0xc8

    if-ge v0, v3, :cond_8

    aget-object v0, p0, v2

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_4

    :cond_1
    const-string v3, "\t"

    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x4

    if-ge v3, v4, :cond_2

    goto :goto_4

    :cond_2
    aget-object v3, v0, v1

    invoke-static {v3}, Lcom/d4trainer/plus/SavedPositionPanel;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_4

    :cond_3
    const/4 v3, 0x1

    :try_start_0
    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v7

    const/4 v3, 0x2

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v8

    const/4 v3, 0x3

    aget-object v3, v0, v3

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    array-length v3, v0

    const/4 v5, 0x5

    const/high16 v10, -0x40800000    # -1.0f

    if-lt v3, v5, :cond_4

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    goto :goto_1

    :cond_4
    move v0, v10

    :goto_1
    invoke-static {v7}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {v8}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-static {v9}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-nez v3, :cond_5

    goto :goto_4

    :cond_5
    invoke-static {v0}, Ljava/lang/Float;->isFinite(F)Z

    move-result v3

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    move v10, v0

    :goto_2
    new-instance v5, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    invoke-direct/range {v5 .. v10}, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;-><init>(Ljava/lang/String;FFFF)V

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    move-exception v0

    :goto_3
    nop

    :cond_7
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_8
    return-void

    :cond_9
    :goto_5
    return-void
.end method

.method private static promptSaveCurrentPosition(Lc/v;)V
    .locals 6

    if-eqz p0, :cond_3

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "Waiting for Story Mode"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-eqz v2, :cond_2

    sget-wide v2, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x9c4

    cmp-long v2, v2, v4

    if-gez v2, :cond_2

    return-void

    :cond_2
    sput-wide v0, Lcom/d4trainer/plus/SavedPositionPanel;->sFetchingSinceMs:J

    new-instance v0, Lcom/d4trainer/plus/SavedPositionPanel$5;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/SavedPositionPanel$5;-><init>(Lc/v;)V

    const-string p0, "ext_tp_get_pos"

    const/4 v1, 0x1

    invoke-static {p0, v1, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_3
    :goto_0
    return-void
.end method

.method private static restore(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_0

    const-string p1, "Waiting for Story Mode"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_0
    iget-object p1, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_scene_load:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lcom/d4trainer/plus/SavedPositionPanel$$ExternalSyntheticLambda3;-><init>(Lc/v;)V

    const/4 p0, 0x1

    invoke-static {p1, p0, v0}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void
.end method

.method static sanitizeName(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x30

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-ge v3, v2, :cond_3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x9

    const/16 v5, 0x20

    if-eq v3, v4, :cond_2

    const/16 v4, 0xa

    if-eq v3, v4, :cond_2

    const/16 v4, 0xd

    if-eq v3, v4, :cond_2

    if-ge v3, v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_2
    :goto_1
    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static save(Lf/a;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;)V"
        }
    .end annotation

    sput-object p1, Lcom/d4trainer/plus/SavedPositionPanel;->sCached:Ljava/util/ArrayList;

    if-eqz p0, :cond_1

    iget-object v0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "saved_positions_v1"

    invoke-static {p1}, Lcom/d4trainer/plus/SavedPositionPanel;->serialize(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static saveScenes(Lf/a;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lf/a;",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;)V"
        }
    .end annotation

    iget-object p0, p0, Lf/a;->a:Landroid/content/SharedPreferences;

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "d4_spooner_scenes_v1"

    invoke-static {p1}, Lcom/d4trainer/plus/SavedPositionPanel;->serializeScenes(Ljava/util/ArrayList;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static serialize(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    mul-int/lit8 v1, v1, 0x2c

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/16 v2, 0xc8

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_3

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    if-lez v4, :cond_2

    const/16 v4, 0xa

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_2
    iget-object v4, v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    invoke-static {v4}, Lcom/d4trainer/plus/SavedPositionPanel;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x9

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v7, v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->x:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%.2f"

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v7, v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->y:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v7, v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->z:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    invoke-static {v6, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v3, v3, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->heading:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v6, "%.1f"

    invoke-static {v5, v6, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4
    :goto_2
    const-string p0, ""

    return-object p0
.end method

.method static serializeScenes(Ljava/util/ArrayList;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;

    iget-object v2, v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    invoke-static {v2}, Lcom/d4trainer/plus/SavedPositionPanel;->sanitizeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x9

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0xa

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static show(Lc/v;)V
    .locals 8

    if-eqz p0, :cond_8

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/v;->o:Lc/o;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lc/v;->t:Lc/w;

    iget-object v1, v1, Lc/w;->a:Lg/a;

    iget-object v2, p0, Lc/v;->t:Lc/w;

    iget v2, v2, Lc/w;->d:I

    invoke-static {p0}, Lcom/d4trainer/plus/TrainerUiStyle;->computeCustomPanelHeightPx(Lc/v;)I

    move-result v3

    iget-object v4, p0, Lc/v;->B:Landroid/widget/ScrollView;

    const/4 v5, 0x1

    if-nez v4, :cond_1

    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v5}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    iput-object v4, p0, Lc/v;->B:Landroid/widget/ScrollView;

    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    iget-object v6, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    :cond_1
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    :goto_0
    iget-object v2, p0, Lc/v;->o:Lc/o;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lc/o;->setVisibility(I)V

    iget-boolean v2, p0, Lc/v;->v:Z

    const/4 v6, 0x0

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    move v3, v6

    :goto_1
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setVisibility(I)V

    iget v2, v1, Lg/a;->h:I

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setBackgroundColor(I)V

    invoke-virtual {v4}, Landroid/widget/ScrollView;->removeAllViews()V

    const/4 v2, 0x0

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setOnScrollChangeListener(Landroid/view/View$OnScrollChangeListener;)V

    invoke-virtual {v4, v6, v6}, Landroid/widget/ScrollView;->scrollTo(II)V

    invoke-static {p0, v5}, Lcom/d4trainer/spawner/AddOnCarPanel;->setGlobalSearchEnabled(Lc/v;Z)V

    invoke-virtual {p0, v6}, Lc/v;->u(Z)V

    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {v0, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3, v3, v3, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const-string v3, "ext_spn_scenes"

    iget-object v5, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    iget-object v5, p0, Lc/v;->c:Lf/a;

    if-eqz v3, :cond_3

    invoke-static {v5}, Lcom/d4trainer/plus/SavedPositionPanel;->loadScenes(Lf/a;)Ljava/util/ArrayList;

    move-result-object v5

    goto :goto_2

    :cond_3
    invoke-static {v5}, Lcom/d4trainer/plus/SavedPositionPanel;->load(Lf/a;)Ljava/util/ArrayList;

    move-result-object v5

    :goto_2
    invoke-static {p0, v2, v0, v1, v5}, Lcom/d4trainer/plus/SavedPositionPanel;->buildContent(Lc/v;Landroid/widget/LinearLayout;Landroid/content/Context;Lg/a;Ljava/util/ArrayList;)V

    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    invoke-virtual {p0}, Lc/v;->z()V

    iget-object v0, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_5

    iget-object v0, p0, Lc/v;->h:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lc/v;->r(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc/v;->n:Lc/C;

    if-eqz v0, :cond_4

    goto :goto_3

    :cond_4
    const-string v0, ""

    :goto_3
    iput-object v0, v1, Lc/C;->l:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->n:Lc/C;

    invoke-virtual {v0}, Lc/C;->d()V

    :cond_5
    iget-object v0, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-eqz v3, :cond_6

    const-string v2, "SAVED SCENES"

    goto :goto_4

    :cond_6
    const-string v2, "positions"

    :goto_4
    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lc/l;->g:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->p:Lc/l;

    if-eqz v3, :cond_7

    const-string v1, "Tap a scene to load it."

    goto :goto_5

    :cond_7
    const-string v1, "Tap a saved position to teleport."

    :goto_5
    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lc/l;->h:Ljava/lang/String;

    iget-object v0, p0, Lc/v;->p:Lc/l;

    invoke-virtual {v0}, Lc/l;->b()V

    iget-object p0, p0, Lc/v;->p:Lc/l;

    invoke-virtual {p0}, Lc/l;->invalidate()V

    return-void

    :cond_8
    :goto_6
    return-void
.end method

.method private static showDeleteConfirmDialog(Lc/v;ILcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 9

    if-eqz p0, :cond_6

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_6

    iget-object v0, p0, Lc/v;->t:Lc/w;

    if-eqz v0, :cond_6

    if-nez p2, :cond_0

    goto/16 :goto_4

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lc/v;->t:Lc/w;

    iget-object v1, v1, Lc/w;->a:Lg/a;

    if-eqz v1, :cond_1

    iget-object v1, p0, Lc/v;->t:Lc/w;

    iget-object v1, v1, Lc/w;->a:Lg/a;

    goto :goto_0

    :cond_1
    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v1

    :goto_0
    iget v2, v1, Lg/a;->w:I

    invoke-static {v0, v1}, La/i;->h(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v3

    if-nez v3, :cond_2

    return-void

    :cond_2
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v5, p2, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    if-nez v5, :cond_3

    const-string v5, "Delete Position"

    goto :goto_1

    :cond_3
    const-string v5, "Delete scene?"

    :goto_1
    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v1, Lg/a;->i:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41880000    # 17.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v5, 0x1

    const-string v6, "sans-serif"

    invoke-static {v6, v5}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v5, p2, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->placement:Ljava/lang/String;

    if-nez v5, :cond_4

    const-string v5, "Remove saved position"

    goto :goto_2

    :cond_4
    const-string v5, "Delete"

    :goto_2
    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v7, p2, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->name:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, " \""

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, "\"?"

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v5, v1, Lg/a;->v:I

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-static {v0, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v0, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v4, v7, v6, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x800005

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v1}, Lg/a;->i()Z

    move-result v5

    if-eqz v5, :cond_5

    const v5, -0x1d1710

    goto :goto_3

    :cond_5
    const v5, -0xdcd4c5

    :goto_3
    const-string v6, "Cancel"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget v1, v1, Lg/a;->i:I

    invoke-static {v0, v6, v5, v1, v2}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v1

    new-instance v5, Lcom/d4trainer/plus/SavedPositionPanel$11;

    invoke-direct {v5, p0}, Lcom/d4trainer/plus/SavedPositionPanel$11;-><init>(Lc/v;)V

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v0, v8}, La/i;->r(Landroid/content/Context;F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v1, "Confirm"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const v5, -0x23d9da

    const/4 v8, -0x1

    invoke-static {v0, v1, v5, v8, v2}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/SavedPositionPanel$12;

    invoke-direct {v1, p0, p2, p1}, Lcom/d4trainer/plus/SavedPositionPanel$12;-><init>(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;I)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {p0, v3, v7}, Lcom/d4trainer/plus/TrainerUiStyle;->showModalDialog(Lc/v;Landroid/widget/LinearLayout;Z)V

    return-void

    :cond_6
    :goto_4
    return-void
.end method

.method private static showNameInputDialog(Lc/v;FFFFLjava/lang/String;)V
    .locals 16

    move-object/from16 v2, p0

    if-eqz v2, :cond_7

    iget-object v0, v2, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_7

    iget-object v0, v2, Lc/v;->t:Lc/w;

    if-nez v0, :cond_0

    goto/16 :goto_5

    :cond_0
    iget-object v0, v2, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v8

    iget-object v0, v2, Lc/v;->t:Lc/w;

    iget-object v0, v0, Lc/w;->a:Lg/a;

    if-eqz v0, :cond_1

    iget-object v0, v2, Lc/v;->t:Lc/w;

    iget-object v0, v0, Lc/w;->a:Lg/a;

    goto :goto_0

    :cond_1
    invoke-static {}, Lg/a;->g()Lg/a;

    move-result-object v0

    :goto_0
    move-object v9, v0

    iget v10, v9, Lg/a;->w:I

    iget v11, v9, Lg/a;->n:I

    const-wide/high16 v0, 0x4012000000000000L    # 4.5

    invoke-static {v11, v11, v0, v1}, La/i;->L(IID)I

    move-result v12

    invoke-static {v8, v9}, La/i;->h(Landroid/content/Context;Lg/a;)Landroid/widget/LinearLayout;

    move-result-object v13

    if-nez v13, :cond_2

    return-void

    :cond_2
    const-string v0, "sans-serif"

    const/4 v14, 0x1

    invoke-static {v0, v14}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    const/4 v15, 0x0

    invoke-static {v0, v15}, Lcom/d4trainer/perf/PerfRuntime;->getTypeface(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-nez p5, :cond_3

    const-string v4, "Save Current Position"

    goto :goto_1

    :cond_3
    const-string v4, "Save scene"

    :goto_1
    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v4, v9, Lg/a;->i:I

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v8}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-eqz p5, :cond_4

    invoke-static/range {p5 .. p5}, Lcom/d4trainer/plus/SavedPositionPanel;->countLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static/range {p1 .. p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static/range {p2 .. p2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    invoke-static/range {p3 .. p3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v6

    filled-new-array {v4, v5, v6}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "X: %.1f  Y: %.1f  Z: %.1f"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget v3, v9, Lg/a;->v:I

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v0, 0x40800000    # 4.0f

    invoke-static {v8, v0}, La/i;->r(Landroid/content/Context;F)I

    move-result v0

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v8, v3}, La/i;->r(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v1, v15, v0, v15, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez p5, :cond_5

    const-string v0, "Position name (e.g. Secret Base)"

    goto :goto_3

    :cond_5
    const-string v0, "Scene name"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_3
    invoke-static {v8, v9, v0}, Lcom/d4trainer/spawner/AddOnCarPanel;->makeInput(Landroid/content/Context;Lg/a;Ljava/lang/String;)Landroid/widget/EditText;

    move-result-object v1

    new-array v0, v14, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x30

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v0, v15

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v0, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v8, v5}, La/i;->r(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v13, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/d4trainer/plus/SavedPositionPanel$6;

    move/from16 v5, p2

    move/from16 v6, p3

    move/from16 v7, p4

    move-object/from16 v3, p5

    move v14, v4

    move/from16 v4, p1

    invoke-direct/range {v0 .. v7}, Lcom/d4trainer/plus/SavedPositionPanel$6;-><init>(Landroid/widget/EditText;Lc/v;Ljava/lang/String;FFFF)V

    new-instance v3, Lcom/d4trainer/plus/SavedPositionPanel$7;

    invoke-direct {v3, v2, v0}, Lcom/d4trainer/plus/SavedPositionPanel$7;-><init>(Lc/v;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v9}, Lg/a;->i()Z

    move-result v4

    if-eqz v4, :cond_6

    const v4, -0x1d1710

    goto :goto_4

    :cond_6
    const v4, -0xdcd4c5

    :goto_4
    const-string v5, "Cancel"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget v6, v9, Lg/a;->i:I

    invoke-static {v8, v5, v4, v6, v10}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/d4trainer/plus/SavedPositionPanel$8;

    invoke-direct {v5, v2, v1}, Lcom/d4trainer/plus/SavedPositionPanel$8;-><init>(Lc/v;Landroid/widget/EditText;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    invoke-static {v8, v6}, La/i;->r(Landroid/content/Context;F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v4, "Confirm"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v8, v4, v11, v12, v10}, La/i;->C(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Lcom/d4trainer/plus/SavedPositionPanel$9;

    invoke-direct {v5, v2, v0}, Lcom/d4trainer/plus/SavedPositionPanel$9;-><init>(Lc/v;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v0, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    invoke-static {v2, v13, v0}, Lcom/d4trainer/plus/TrainerUiStyle;->showModalDialog(Lc/v;Landroid/widget/LinearLayout;Z)V

    new-instance v0, Lcom/d4trainer/plus/SavedPositionPanel$10;

    invoke-direct {v0, v1, v8}, Lcom/d4trainer/plus/SavedPositionPanel$10;-><init>(Landroid/widget/EditText;Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_7
    :goto_5
    return-void
.end method

.method private static teleportToSaved(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V
    .locals 5

    if-eqz p0, :cond_2

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_1

    const-string p1, "Waiting for Story Mode"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_1
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v1, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->x:F

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    iget v2, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->y:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget v3, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->z:F

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    iget v4, p1, Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;->heading:F

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v1, v2, v3, v4}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "ext_tp_xyz:%.2f:%.2f:%.2f:%.1f"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/SavedPositionPanel$4;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/SavedPositionPanel$4;-><init>(Lc/v;Lcom/d4trainer/plus/SavedPositionPanel$SavedPos;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method static validScene(Ljava/lang/String;)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x2000

    if-gt v1, v2, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    const-string v1, ";"

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/16 v3, 0x40

    if-le v1, v3, :cond_1

    return v0

    :cond_1
    :try_start_0
    array-length v1, p0

    move v3, v0

    :goto_0
    const/4 v4, 0x1

    if-ge v3, v1, :cond_a

    aget-object v5, p0, v3

    const-string v6, ","

    invoke-virtual {v5, v6, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v5

    array-length v6, v5

    const/16 v7, 0x8

    if-ne v6, v7, :cond_9

    aget-object v6, v5, v0

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-ne v6, v4, :cond_9

    aget-object v6, v5, v4

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v8, 0xa

    if-le v6, v8, :cond_2

    goto :goto_5

    :cond_2
    aget-object v6, v5, v0

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    aget-object v8, v5, v4

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    if-lt v6, v4, :cond_8

    const/4 v4, 0x3

    if-gt v6, v4, :cond_8

    const-wide/16 v10, 0x1

    cmp-long v4, v8, v10

    if-ltz v4, :cond_8

    const-wide v10, 0xffffffffL

    cmp-long v4, v8, v10

    if-lez v4, :cond_3

    goto :goto_4

    :cond_3
    const/4 v4, 0x2

    :goto_1
    if-ge v4, v7, :cond_7

    aget-object v6, v5, v4

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Float;->isFinite(F)Z

    move-result v8

    if-eqz v8, :cond_6

    invoke-static {v6}, Ljava/lang/Math;->abs(F)F

    move-result v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v8, 0x5

    if-ge v4, v8, :cond_4

    const v8, 0x469c4000    # 20000.0f

    goto :goto_2

    :cond_4
    const/high16 v8, 0x43b40000    # 360.0f

    :goto_2
    cmpl-float v6, v6, v8

    if-lez v6, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    return v0

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    :goto_4
    return v0

    :cond_9
    :goto_5
    return v0

    :cond_a
    return v4

    :catch_0
    move-exception p0

    return v0

    :cond_b
    :goto_6
    return v0
.end method
