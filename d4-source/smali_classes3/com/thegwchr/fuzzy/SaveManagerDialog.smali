.class public final Lcom/thegwchr/fuzzy/SaveManagerDialog;
.super Ljava/lang/Object;
.source "SaveManagerDialog.java"


# static fields
.field private static final IO_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final MAIN:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$sfgetIO_EXEC()Ljava/util/concurrent/ExecutorService;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/SaveManagerDialog;->IO_EXEC:Ljava/util/concurrent/ExecutorService;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/SaveManagerDialog;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smapplySaveFolderSelection(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->applySaveFolderSelection(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smbuildBackupCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Landroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 0

    invoke-static/range {p0 .. p8}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->buildBackupCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Landroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smbuildSaveCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 0

    invoke-static/range {p0 .. p6}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->buildSaveCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smconfirmDeleteBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmDeleteBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smconfirmDeleteSave(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmDeleteSave(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smconfirmRestoreBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmRestoreBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smconfirmRestoreSelectedBackups(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmRestoreSelectedBackups(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smconfirmStartNewGame(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->confirmStartNewGame(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smisActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->isActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smopenAllFilesAccessSettings(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->openAllFilesAccessSettings(Lcom/thegwchr/fuzzy/LauncherActivity;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smpaintCheckbox(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Z)V
    .locals 0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->paintCheckbox(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsetBusy(Landroid/view/View;Z)V
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->setBusy(Landroid/view/View;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowAllFilesAccessDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->showAllFilesAccessDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowFolderPicker(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->showFolderPicker(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smshowRestoreDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->showRestoreDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/thegwchr/fuzzy/SaveManagerDialog;->MAIN:Landroid/os/Handler;

    invoke-static {}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createIoExec()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/SaveManagerDialog;->IO_EXEC:Ljava/util/concurrent/ExecutorService;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static applySaveFolderSelection(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Landroid/view/View;Ljava/lang/Runnable;)V
    .locals 9

    if-eqz p3, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x1

    invoke-static {p5, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->setBusy(Landroid/view/View;Z)V

    sget-object v0, Lcom/thegwchr/fuzzy/SaveManagerDialog;->IO_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;

    move-object v2, p0

    move-object v3, p1

    move-object v5, p2

    move-object v8, p3

    move-object v7, p4

    move-object v4, p5

    move-object v6, p6

    invoke-direct/range {v1 .. v8}, Lcom/thegwchr/fuzzy/SaveManagerDialog$21;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Landroid/view/View;Ljava/lang/String;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/widget/TextView;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static buildBackupCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Landroid/app/Dialog;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/thegwchr/fuzzy/LauncherActivity;",
            "Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;",
            "Ljava/text/SimpleDateFormat;",
            "Z",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Runnable;",
            "Landroid/app/Dialog;",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    iget-object v0, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/4 v0, 0x0

    const/4 v8, 0x1

    if-eqz p3, :cond_0

    move-object/from16 v2, p4

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move v1, v8

    goto :goto_0

    :cond_0
    move-object/from16 v2, p4

    :cond_1
    move v1, v0

    :goto_0
    const/high16 v9, 0x41600000    # 14.0f

    invoke-static {p0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {p0, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v6, v4, v5, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    nop

    if-eqz v1, :cond_2

    const v4, -0x19e3d1b8

    goto :goto_1

    :cond_2
    const v4, -0x19e9e3d9

    :goto_1
    if-eqz v1, :cond_3

    const v5, -0x33a55701    # -5.7320444E7f

    goto :goto_2

    :cond_3
    const v5, 0x28ffffff

    :goto_2
    invoke-static {p0, v4, v5, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p3, :cond_4

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x11

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v7, 0x41700000    # 15.0f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v7, "sans-serif-medium"

    invoke-static {v7, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-static {p0, v5, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->paintCheckbox(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Z)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v6, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;

    move-object v4, p0

    move-object/from16 v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$36;-><init>(Ljava/util/LinkedHashSet;Ljava/lang/String;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v2, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    if-eqz v2, :cond_6

    iget-object v2, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    iget v2, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestPercent:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-ltz v2, :cond_5

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-object v3, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    iget v5, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestPercent:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v3, v5}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%s  \u00b7  %.1f%%"

    invoke-static {v2, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_3

    :cond_5
    iget-object v2, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    :goto_3
    goto :goto_4

    :cond_6
    iget-object v2, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->name:Ljava/lang/String;

    :goto_4
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0xa0806

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v3, v9}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v8}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-wide v2, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->totalBytes:J

    const-wide/32 v11, 0x100000

    cmp-long v2, v2, v11

    if-ltz v2, :cond_7

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v11, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->totalBytes:J

    long-to-float v3, v11

    const/high16 v5, 0x49800000    # 1048576.0f

    div-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%.2f MB"

    invoke-static {v2, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_7
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget-wide v11, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->totalBytes:J

    long-to-float v3, v11

    const/high16 v5, 0x44800000    # 1024.0f

    div-float/2addr v3, v5

    invoke-static {v3}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v5, "%.1f KB"

    invoke-static {v2, v5, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    :goto_5
    iget-object v3, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->name:Ljava/lang/String;

    new-instance v5, Ljava/util/Date;

    iget-wide v11, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->lastModified:J

    invoke-direct {v5, v11, v12}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {p2, v5}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v5

    iget v7, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->slotCount:I

    iget v11, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->slotCount:I

    if-ne v11, v8, :cond_8

    const-string v11, " slot"

    goto :goto_6

    :cond_8
    const-string v11, " slots"

    :goto_6
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v12, "  \u00b7  "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x5d5343

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41300000    # 11.0f

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v2, 0x40400000    # 3.0f

    invoke-static {p0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {p0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v0, v2, v5, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v5, -0x2

    invoke-direct {v2, v0, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41000000    # 8.0f

    if-nez p3, :cond_9

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$37;

    move-object/from16 v3, p7

    invoke-direct {v2, p0, p1, v3}, Lcom/thegwchr/fuzzy/SaveManagerDialog$37;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;)V

    const-string v3, "Delete"

    invoke-static {p0, v3, v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {p0, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v10}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v0, v2, v3, v7, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {p0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setMinimumHeight(I)V

    const v3, -0x9495

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const v3, -0x33009495

    const/high16 v7, 0x41900000    # 18.0f

    const v11, 0x2aff6b6b

    const v12, 0x4dff6b6b    # 5.35653728E8f

    invoke-static {p0, v11, v12, v3, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;

    move-object/from16 v3, p6

    move-object/from16 v7, p8

    invoke-direct {v0, p0, p1, v3, v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$38;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string p1, "Restore"

    invoke-static {p0, p1, v8, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {p0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v9}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {p1, v0, v3, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-static {p0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMinimumHeight(I)V

    invoke-virtual {v6, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_9
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v6, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v6
.end method

.method private static buildSaveCard(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/text/SimpleDateFormat;ZLjava/util/LinkedHashSet;Ljava/lang/Runnable;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/thegwchr/fuzzy/LauncherActivity;",
            "Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;",
            "Ljava/text/SimpleDateFormat;",
            "Z",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/Runnable;",
            "Ljava/lang/Runnable;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v3, p0

    move-object/from16 v7, p1

    move-object/from16 v8, p6

    iget-object v0, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->file:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const/4 v9, 0x1

    const/4 v10, 0x0

    if-eqz p3, :cond_0

    move-object/from16 v1, p4

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    move v0, v9

    goto :goto_0

    :cond_0
    move-object/from16 v1, p4

    :cond_1
    move v0, v10

    :goto_0
    if-eqz p3, :cond_2

    move v4, v0

    goto :goto_1

    :cond_2
    iget-boolean v4, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isNextToLoad:Z

    :goto_1
    const/high16 v5, 0x41600000    # 14.0f

    invoke-static {v3, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v11, v6, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    nop

    if-eqz v4, :cond_3

    const v6, -0x19e3d1b8

    goto :goto_2

    :cond_3
    const v6, -0x19e9e3d9

    :goto_2
    if-eqz v4, :cond_4

    const v4, -0x33a55701    # -5.7320444E7f

    goto :goto_3

    :cond_4
    const v4, 0x28ffffff

    :goto_3
    invoke-static {v3, v6, v4, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    const/4 v15, -0x2

    invoke-direct {v4, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41200000    # 10.0f

    invoke-static {v3, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v14, 0x41700000    # 15.0f

    const-string v4, "sans-serif-medium"

    if-eqz p3, :cond_5

    const/high16 v6, 0x41d00000    # 26.0f

    invoke-static {v3, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/16 v15, 0x11

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setGravity(I)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v4, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v13, v10}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-static {v3, v13, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->paintCheckbox(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Z)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v3, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v11, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$13;

    move-object/from16 v6, p5

    move-object v5, v11

    move-object v11, v4

    move-object v4, v13

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/SaveManagerDialog$13;-><init>(Ljava/util/LinkedHashSet;Ljava/lang/String;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/widget/LinearLayout;Ljava/lang/Runnable;)V

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    :cond_5
    move v13, v6

    move-object v5, v11

    move-object v11, v4

    :goto_4
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->missionName:Ljava/lang/String;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v11, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v6, v10, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isNextToLoad:Z

    if-eqz v2, :cond_6

    const-string v2, "ACTIVE / NEXT TO LOAD"

    goto :goto_5

    :cond_6
    iget-boolean v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isAutosave:Z

    if-eqz v2, :cond_7

    const-string v2, "AUTOSAVE"

    goto :goto_5

    :cond_7
    iget v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->slotIndex:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "Slot "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_5
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41280000    # 10.5f

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v11, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    iget-boolean v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isNextToLoad:Z

    if-eqz v2, :cond_8

    const v2, -0xf5f1ec

    goto :goto_6

    :cond_8
    const v2, -0x5d5343

    :goto_6
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-static {v3, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v15, 0x40800000    # 4.0f

    invoke-static {v3, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v6, v2, v9, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    nop

    iget-boolean v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isNextToLoad:Z

    if-eqz v2, :cond_9

    const v2, -0xc02974

    goto :goto_7

    :cond_9
    const v2, 0x33ffffff

    :goto_7
    invoke-static {v3, v2, v10, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    move-object v6, v5

    iget-wide v4, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->fileSize:J

    long-to-float v4, v4

    const/high16 v5, 0x44800000    # 1024.0f

    div-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    filled-new-array {v4}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%.1f KB"

    invoke-static {v2, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v4, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->checksumValid:Z

    if-eqz v4, :cond_a

    const-string v4, "Verified"

    goto :goto_8

    :cond_a
    const-string v4, "Checksum Warning"

    :goto_8
    iget-object v5, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->fileName:Ljava/lang/String;

    new-instance v9, Ljava/util/Date;

    iget-wide v13, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->lastModified:J

    invoke-direct {v9, v13, v14}, Ljava/util/Date;-><init>(J)V

    move-object/from16 v13, p2

    invoke-virtual {v13, v9}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v9

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v13, "  \u00b7  "

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-boolean v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->checksumValid:Z

    if-eqz v2, :cond_b

    const v2, -0x5d5343

    goto :goto_9

    :cond_b
    const/16 v2, -0x41ab

    :goto_9
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41380000    # 11.5f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v3, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iget v4, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->progressPercent:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-ltz v4, :cond_d

    :cond_c
    const/high16 v4, 0x41000000    # 8.0f

    goto :goto_a

    :cond_d
    if-eqz p3, :cond_c

    move v4, v5

    :goto_a
    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v10, v2, v10, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget v1, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->progressPercent:F

    cmpl-float v1, v1, v5

    if-ltz v1, :cond_10

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-static {v3, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v12, 0x28ffffff

    invoke-virtual {v5, v12}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float v12, v4

    const/high16 v13, 0x40000000    # 2.0f

    div-float/2addr v12, v13

    invoke-virtual {v5, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v2, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    iget-boolean v14, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isNextToLoad:Z

    if-eqz v14, :cond_e

    const v14, -0xc02974

    goto :goto_b

    :cond_e
    const v14, -0xa55701

    :goto_b
    invoke-virtual {v13, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {v13, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    invoke-virtual {v5, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    iget v12, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->progressPercent:F

    const/high16 v13, 0x42c80000    # 100.0f

    div-float/2addr v12, v13

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    const v13, 0x3ca3d70a    # 0.02f

    invoke-static {v13, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v10, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const v15, 0x3a83126f    # 0.001f

    const/high16 v9, 0x3f800000    # 1.0f

    sub-float v12, v9, v12

    invoke-static {v15, v12}, Ljava/lang/Math;->max(FF)F

    move-result v12

    invoke-direct {v14, v10, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v5, v12, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v13, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v10, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    iget v5, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->progressPercent:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v9, "%.1f%%"

    invoke-static {v4, v9, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41480000    # 12.5f

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v4, 0x1

    invoke-static {v11, v4}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v13, 0x41200000    # 10.0f

    invoke-static {v3, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v2, v4, v10, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/4 v15, -0x2

    invoke-direct {v2, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez p3, :cond_f

    invoke-static {v3, v13}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    :cond_f
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_10
    if-nez p3, :cond_11

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x800005

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;

    invoke-direct {v2, v3, v7, v8}, Lcom/thegwchr/fuzzy/SaveManagerDialog$14;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V

    const-string v4, "Delete"

    invoke-static {v3, v4, v10, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    invoke-direct {v4, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {v3, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-boolean v2, v7, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->isNextToLoad:Z

    const/16 v16, 0x1

    xor-int/lit8 v2, v2, 0x1

    new-instance v4, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;

    invoke-direct {v4, v3, v7, v8}, Lcom/thegwchr/fuzzy/SaveManagerDialog$15;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V

    const-string v5, "Load This Save"

    invoke-static {v3, v5, v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_11
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v1, v10, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object v5, v6

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method

.method private static confirmDeleteBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;)V
    .locals 9

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x1b8

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v1

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "DELETE BACKUP?"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v4, "sans-serif-medium"

    const/4 v5, 0x1

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->name:Ljava/lang/String;

    iget v6, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->slotCount:I

    iget v7, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->slotCount:I

    if-ne v7, v5, :cond_0

    const-string v5, " slot"

    goto :goto_0

    :cond_0
    const-string v5, " slots"

    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Permanently remove "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " ("

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ")? Your active saves will not be affected."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x5d5343

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v2, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x800005

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Lcom/thegwchr/fuzzy/SaveManagerDialog$43;

    invoke-direct {v5, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$43;-><init>(Landroid/app/Dialog;)V

    const-string v6, "Cancel"

    invoke-static {p0, v6, v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Lcom/thegwchr/fuzzy/SaveManagerDialog$44;

    invoke-direct {v4, p0, p1, p2, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$44;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;Landroid/app/Dialog;)V

    const-string p1, "Delete"

    invoke-static {p0, p1, v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    const p2, -0x9495

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, -0x33009495

    const/high16 v2, 0x41b00000    # 22.0f

    const v4, 0x33ff6b6b

    const v5, 0x55ff6b6b

    invoke-static {p0, v4, v5, p2, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static confirmDeleteSave(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Ljava/lang/Runnable;)V
    .locals 8

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x1b8

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v1

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->fileName:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "DELETE "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "?"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v4, "sans-serif-medium"

    const/4 v5, 0x1

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iget-object v4, p1, Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;->displayName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x5d5343

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v2, v5, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x800005

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v5, Lcom/thegwchr/fuzzy/SaveManagerDialog$24;

    invoke-direct {v5, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$24;-><init>(Landroid/app/Dialog;)V

    const-string v6, "Cancel"

    invoke-static {p0, v6, v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Lcom/thegwchr/fuzzy/SaveManagerDialog$25;

    invoke-direct {v4, p1, p0, p2, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$25;-><init>(Lcom/thegwchr/fuzzy/SaveManager$SaveSlotInfo;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;Landroid/app/Dialog;)V

    const-string p1, "Delete"

    invoke-static {p0, p1, v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    const p2, -0x9495

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, -0x33009495

    const/high16 v2, 0x41b00000    # 22.0f

    const v4, 0x33ff6b6b

    const v5, 0x55ff6b6b

    invoke-static {p0, v4, v5, p2, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static confirmRestoreBackup(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 11

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x1cc

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v7

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "RESTORE BACKUP?"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xa0806

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v3, "sans-serif-medium"

    const/4 v9, 0x1

    invoke-static {v3, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    iget-object v1, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->latestMission:Ljava/lang/String;

    iget-object v3, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->name:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " ("

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ")"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;->name:Ljava/lang/String;

    :goto_0
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Restore "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "?\n\nYour current active saves will be snapshotted first, and the newest slot in this backup will be set as ACTIVE / NEXT TO LOAD."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x5d5343

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v2, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x800005

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v3, Lcom/thegwchr/fuzzy/SaveManagerDialog$41;

    invoke-direct {v3, v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$41;-><init>(Landroid/app/Dialog;)V

    const-string v4, "Cancel"

    invoke-static {p0, v4, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/thegwchr/fuzzy/SaveManagerDialog$42;

    move-object v4, p0

    move-object v5, p1

    move-object v8, p2

    move-object v6, p3

    invoke-direct/range {v3 .. v8}, Lcom/thegwchr/fuzzy/SaveManagerDialog$42;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/app/Dialog;)V

    const-string p0, "Restore Now"

    invoke-static {v4, p0, v9, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v10, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static confirmRestoreSelectedBackups(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/thegwchr/fuzzy/LauncherActivity;",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/SaveManager$BackupInfo;",
            ">;",
            "Landroid/app/Dialog;",
            "Ljava/lang/Runnable;",
            ")V"
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x1cc

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v7

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v3, "RESTORE SELECTED BACKUPS?"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, -0xa0806

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v3, 0x41880000    # 17.0f

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v3, "sans-serif-medium"

    const/4 v9, 0x1

    invoke-static {v3, v9}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    if-ne v1, v9, :cond_0

    const-string v4, " selected backup"

    goto :goto_0

    :cond_0
    const-string v4, " selected backups"

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Restore "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "?\n\nYour current active saves will be snapshotted first, and the newest restored slot will be set as ACTIVE / NEXT TO LOAD."

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, -0x5d5343

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {p0, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-virtual {v3, v2, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x800005

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v3, Lcom/thegwchr/fuzzy/SaveManagerDialog$39;

    invoke-direct {v3, v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$39;-><init>(Landroid/app/Dialog;)V

    const-string v4, "Cancel"

    invoke-static {p0, v4, v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v10, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v3, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;

    move-object v5, p0

    move-object v4, p1

    move-object v8, p2

    move-object v6, p3

    invoke-direct/range {v3 .. v8}, Lcom/thegwchr/fuzzy/SaveManagerDialog$40;-><init>(Ljava/util/List;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;Landroid/app/Dialog;Landroid/app/Dialog;)V

    const-string p0, "Restore Selected"

    invoke-static {v5, p0, v9, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v10, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static confirmStartNewGame(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
    .locals 8

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x1cc

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v1

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "START NEW GAME?"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v4, "sans-serif-medium"

    const/4 v5, 0x1

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "Active saves will be safely backed up before clearing slots so GTA V starts a fresh Prologue."

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0x5d5343

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v7, 0x41800000    # 16.0f

    invoke-static {p0, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-virtual {v3, v2, v6, v2, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v6, 0x800005

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v6, Lcom/thegwchr/fuzzy/SaveManagerDialog$26;

    invoke-direct {v6, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$26;-><init>(Landroid/app/Dialog;)V

    const-string v7, "Cancel"

    invoke-static {p0, v7, v2, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;

    invoke-direct {v2, p0, p1, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$27;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;Landroid/app/Dialog;)V

    const-string p1, "Start New Game"

    invoke-static {p0, p1, v5, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static createIoExec()Ljava/util/concurrent/ExecutorService;
    .locals 8

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/thegwchr/fuzzy/SaveManagerDialog$1;

    invoke-direct {v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$1;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x1e

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-object v0
.end method

.method private static createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;
    .locals 5

    new-instance v0, Landroid/app/Dialog;

    invoke-direct {v0, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    new-instance v1, Landroid/view/ViewGroup$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {v1, v3, v4}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/16 v1, 0x10

    invoke-virtual {p1, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    invoke-static {p0, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v3, 0x41e00000    # 28.0f

    invoke-static {p0, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    sub-int/2addr v1, v3

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-lez p3, :cond_0

    int-to-float p3, p3

    invoke-static {p0, p3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p3

    const/high16 v1, 0x41c00000    # 24.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    sub-int/2addr v2, p0

    invoke-static {p3, v2}, Ljava/lang/Math;->min(II)I

    move-result v4

    goto :goto_0

    :cond_0
    nop

    :goto_0
    invoke-virtual {p1, p2, v4}, Landroid/view/Window;->setLayout(II)V

    :cond_1
    return-object v0
.end method

.method private static isActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z
    .locals 1

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->isDestroyed()Z

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;
    .locals 4

    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v0, 0x28ffffff

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0x11efebe3

    invoke-static {p0, v3, v0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v1
.end method

.method private static makePresetFolderCard(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 8

    const/high16 v0, 0x41600000    # 14.0f

    invoke-static {p0, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    invoke-static {p0, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    invoke-virtual {v4, v1, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setFocusable(Z)V

    nop

    if-eqz p3, :cond_0

    const v3, -0x19e3d1b8

    goto :goto_0

    :cond_0
    const v3, -0x19e9e3d9

    :goto_0
    if-eqz p3, :cond_1

    const v6, -0x33a55701    # -5.7320444E7f

    goto :goto_1

    :cond_1
    const v6, 0x28ffffff

    :goto_1
    const v7, -0x19dacab3

    invoke-static {p0, v3, v7, v6, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->pillDrawable(Landroid/content/Context;IIIF)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v0

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v4, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance p4, Landroid/widget/LinearLayout;

    invoke-direct {p4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {p4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_2

    const p1, -0x7d3b01

    goto :goto_2

    :cond_2
    const p1, -0xa0806

    :goto_2
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41580000    # 13.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    invoke-virtual {p4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0x5d5343

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v5}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object p2, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 p2, 0x40000000    # 2.0f

    invoke-static {p0, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-virtual {p1, v5, p2, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x3f800000    # 1.0f

    const/4 v0, -0x2

    invoke-direct {p1, v5, v0, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, p4, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_3

    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string p2, "ACTIVE"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const p3, -0xf5f1ec

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p3, 0x41100000    # 9.0f

    invoke-static {p0, p3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p4

    const/high16 v1, 0x40600000    # 3.5f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {p1, p4, v2, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const p3, -0xc02974

    invoke-static {p0, p3, v5, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p2

    iput p2, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    invoke-virtual {v4, p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_3
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p1, p2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v4, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v4
.end method

.method private static makeSectionLabel(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x8d806a

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41280000    # 10.5f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, 0x3dcccccd    # 0.1f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 p1, 0x1

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-static {p0, v1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    const p2, 0x41433333    # 12.2f

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p2, 0x41200000    # 10.0f

    invoke-static {p0, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p3

    invoke-static {p0, p2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {p1, p3, p0, p3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-object p1
.end method

.method private static openAllFilesAccessSettings(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 5

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "package:"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/thegwchr/fuzzy/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    nop

    const-string v0, "Open Android Settings > Apps > Special app access > All files access to grant permission."

    const-string v1, "Buka Pengaturan Android > Aplikasi > Akses aplikasi khusus > Akses semua file untuk memberi izin."

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private static paintCheckbox(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Z)V
    .locals 2

    const/high16 v0, 0x41000000    # 8.0f

    if-eqz p2, :cond_0

    const-string p2, "\u2713"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0xf7f3ee

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    const p2, -0xa55701

    invoke-static {p0, p2, p2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    :cond_0
    const-string p2, ""

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x55101622

    const v1, 0x66ffffff

    invoke-static {p0, p2, v1, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    return-void
.end method

.method private static setBusy(Landroid/view/View;Z)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    xor-int/lit8 v0, p1, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :cond_1

    const p1, 0x3f0ccccd    # 0.55f

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method public static show(Lcom/thegwchr/fuzzy/LauncherActivity;)V
    .locals 25

    move-object/from16 v2, p0

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    :cond_0
    new-instance v11, Landroid/app/Dialog;

    invoke-direct {v11, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    invoke-virtual {v11, v8}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v11, v8}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v11, v8}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v12, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0x11efebe3

    const v3, 0x28ffffff

    invoke-static {v2, v1, v3, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v13, 0x0

    invoke-virtual {v1, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v5, Landroid/widget/TextView;

    invoke-direct {v5, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v6, "SAVE MANAGER"

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v6, -0xa0806

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v0, "sans-serif-medium"

    invoke-static {v0, v8}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v14, Landroid/widget/TextView;

    invoke-direct {v14, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v9, -0x5d5343

    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v0, 0x41380000    # 11.5f

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v14, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v0, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v14, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v0, v13, v10, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$2;

    invoke-direct {v0, v11}, Lcom/thegwchr/fuzzy/SaveManagerDialog$2;-><init>(Landroid/app/Dialog;)V

    const-string v4, "Close"

    invoke-static {v2, v4, v13, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-array v4, v8, [Z

    aput-boolean v13, v4, v13

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    filled-new-array {v13}, [I

    move-result-object v22

    new-array v6, v8, [Ljava/lang/Runnable;

    new-array v7, v8, [Ljava/lang/Runnable;

    new-array v9, v8, [Ljava/lang/Runnable;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {v2, v8}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v8

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v15, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v10

    iput v10, v15, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    invoke-static {v2, v3}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v15, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    move-object v3, v5

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object/from16 v21, v6

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v10, 0x8

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v10, Lcom/thegwchr/fuzzy/SaveManagerDialog$3;

    invoke-direct {v10, v2, v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$3;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;)V

    move-object/from16 v17, v0

    const-string v0, "Change Folder"

    invoke-static {v2, v0, v13, v10}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v19, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, -0x2

    invoke-direct {v10, v13, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    iput v8, v10, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;

    move-object/from16 v2, p0

    move-object v1, v3

    move-object/from16 v24, v7

    move-object/from16 v23, v17

    move-object/from16 v3, v19

    move-object/from16 v7, v21

    invoke-direct/range {v0 .. v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$4;-><init>(Ljava/util/List;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;)V

    move-object/from16 v21, v3

    move-object v3, v1

    move-object/from16 v1, v21

    move-object/from16 v21, v6

    move-object v6, v5

    move-object/from16 v5, v21

    move-object/from16 v21, v7

    const-string v7, "Backup Now"

    invoke-static {v2, v7, v13, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$5;

    move-object/from16 v7, v24

    invoke-direct {v0, v2, v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$5;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;)V

    move-object/from16 v17, v1

    const-string v1, "Restore Backup"

    invoke-static {v2, v1, v13, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$6;

    invoke-direct {v0, v2, v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$6;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;)V

    const-string v1, "Start New Game"

    const/4 v10, 0x1

    invoke-static {v2, v1, v10, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v24, v3

    const/4 v3, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v1, v13, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v12, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-string v0, "Select All"

    const/4 v1, 0x0

    invoke-static {v2, v0, v13, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v10

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v1, -0x5d5343

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v1, 0x41480000    # 12.5f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v18, v4

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v4, -0x2

    invoke-direct {v1, v13, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v16, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;

    move-object/from16 v19, v5

    move-object/from16 v20, v6

    invoke-direct/range {v16 .. v21}, Lcom/thegwchr/fuzzy/SaveManagerDialog$7;-><init>(Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;)V

    move-object/from16 v3, v16

    move-object/from16 v1, v17

    const-string v4, "Cancel"

    invoke-static {v2, v4, v13, v3}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v16, v13

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v4, v0

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;

    move-object v8, v4

    move-object/from16 v4, v18

    move-object/from16 v13, v21

    move-object/from16 v3, v24

    invoke-direct/range {v0 .. v7}, Lcom/thegwchr/fuzzy/SaveManagerDialog$8;-><init>(Ljava/util/LinkedHashSet;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;[ZLandroid/widget/LinearLayout;Landroid/widget/LinearLayout;[Ljava/lang/Runnable;)V

    move-object v4, v0

    move-object v0, v5

    const-string v5, "Confirm"

    const/4 v6, 0x1

    invoke-static {v2, v5, v6, v4}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v12, v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v19, v0

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$9;

    move-object v6, v2

    move-object v2, v3

    move-object v4, v8

    move-object v3, v10

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/SaveManagerDialog$9;-><init>(Ljava/util/LinkedHashSet;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/thegwchr/fuzzy/LauncherActivity;)V

    move-object v4, v0

    move-object v0, v3

    move-object v3, v2

    move-object v2, v6

    aput-object v4, v9, v16

    new-instance v4, Lcom/thegwchr/fuzzy/SaveManagerDialog$10;

    invoke-direct {v4, v3, v1, v13}, Lcom/thegwchr/fuzzy/SaveManagerDialog$10;-><init>(Ljava/util/List;Ljava/util/LinkedHashSet;[Ljava/lang/Runnable;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makeDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/high16 v4, 0x41200000    # 10.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    move/from16 v15, v16

    invoke-virtual {v0, v15, v4, v15, v15}, Landroid/widget/ScrollView;->setPadding(IIII)V

    move-object/from16 v4, v23

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v8, v9

    new-instance v9, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd  HH:mm"

    sget-object v5, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v9, v0, v5}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;

    move-object v5, v4

    move-object v4, v1

    move-object v1, v5

    move-object v10, v7

    move-object/from16 v5, v19

    move-object/from16 v6, v20

    move-object v7, v2

    move-object v2, v3

    move-object/from16 v3, v18

    invoke-direct/range {v0 .. v10}, Lcom/thegwchr/fuzzy/SaveManagerDialog$11;-><init>(Landroid/widget/LinearLayout;Ljava/util/List;[ZLjava/util/LinkedHashSet;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;Ljava/text/SimpleDateFormat;[Ljava/lang/Runnable;)V

    move-object v3, v2

    move-object v7, v10

    aput-object v0, v13, v15

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;

    move-object/from16 v2, p0

    move-object v5, v3

    move-object v3, v11

    move-object v6, v13

    move-object v4, v14

    move-object/from16 v1, v22

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/SaveManagerDialog$12;-><init>([ILcom/thegwchr/fuzzy/LauncherActivity;Landroid/app/Dialog;Landroid/widget/TextView;Ljava/util/List;[Ljava/lang/Runnable;)V

    aput-object v0, v7, v15

    invoke-virtual {v3, v12}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v5, 0x442a0000    # 680.0f

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41e00000    # 28.0f

    invoke-static {v2, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    sub-int/2addr v1, v6

    invoke-static {v5, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/high16 v5, 0x43e60000    # 460.0f

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/high16 v6, 0x41c00000    # 24.0f

    invoke-static {v2, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v4, v2

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    :cond_1
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    const/16 v16, 0x0

    aget-object v0, v7, v16

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method private static showAllFilesAccessDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)V
    .locals 8

    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->isActivityAlive(Lcom/thegwchr/fuzzy/LauncherActivity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x1e0

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v1

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v4, "ALL FILES ACCESS REQUIRED"

    const-string v5, "IZIN AKSES SEMUA FILE DIPERLUKAN"

    invoke-static {v4, v5}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, -0xa0806

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x41880000    # 17.0f

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v4, "sans-serif-medium"

    const/4 v5, 0x1

    invoke-static {v4, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "/storage/emulated/0/Download/GTAV_Saves"

    :goto_0
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Android requires All Files Access permission to read and write GTA V save files in shared storage:\n\n"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v6, "\n\nGrant permission in Android Settings, then return and select this folder again."

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Android memerlukan izin Akses Semua File untuk membaca dan menulis file save GTA V di penyimpanan bersama:\n\n"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v6, "\n\nBerikan izin di Pengaturan Android, lalu kembali dan pilih folder ini lagi."

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, -0x5d5343

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 p1, 0x41500000    # 13.0f

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 p1, 0x41000000    # 8.0f

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-virtual {v3, v2, v4, v2, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x800005

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Lcom/thegwchr/fuzzy/SaveManagerDialog$22;

    invoke-direct {v4, v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog$22;-><init>(Landroid/app/Dialog;)V

    const-string v6, "Cancel"

    invoke-static {p0, v6, v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {p0, p1}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result p1

    iput p1, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    nop

    const-string p1, "Grant Permission"

    const-string v2, "Berikan Izin"

    invoke-static {p1, v2}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$23;

    invoke-direct {v2, v1, p0}, Lcom/thegwchr/fuzzy/SaveManagerDialog$23;-><init>(Landroid/app/Dialog;Lcom/thegwchr/fuzzy/LauncherActivity;)V

    invoke-static {p0, p1, v5, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v3, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v1}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static showFolderPicker(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
    .locals 16

    move-object/from16 v1, p0

    invoke-static {v1}, Lcom/thegwchr/fuzzy/SaveManager;->getActiveSaveDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {v1}, Lcom/thegwchr/fuzzy/SaveManager;->getDefaultSaveDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    new-instance v3, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v4

    const-string v5, "Download/GTAV_Saves"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, ""

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    move-object v6, v5

    goto :goto_0

    :cond_0
    move-object v6, v4

    :goto_0
    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-eqz v0, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v6, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    move v0, v8

    goto :goto_2

    :cond_3
    :goto_1
    move v0, v7

    :goto_2
    if-nez v0, :cond_4

    invoke-virtual {v6, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    move v9, v7

    goto :goto_3

    :cond_4
    move v9, v8

    :goto_3
    invoke-static {v1}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeCardShell(Lcom/thegwchr/fuzzy/LauncherActivity;)Landroid/widget/LinearLayout;

    move-result-object v10

    const/16 v2, 0x230

    invoke-static {v1, v10, v2, v8}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->createLauncherModal(Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/LinearLayout;II)Landroid/app/Dialog;

    move-result-object v2

    move-object v5, v3

    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v11, -0x9495

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v11, 0x41380000    # 11.5f

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const/16 v11, 0x8

    invoke-virtual {v3, v11}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-static {v1, v11}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v11

    invoke-virtual {v3, v8, v11, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "SAVE FOLDER"

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v14, -0xa0806

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x418c0000    # 17.5f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v13, Landroid/widget/TextView;

    invoke-direct {v13, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "Choose a quick location or enter a custom save directory path."

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v14, -0x5d5343

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v15, 0x40400000    # 3.0f

    invoke-static {v1, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v15

    invoke-virtual {v13, v8, v15, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    const/4 v7, -0x2

    invoke-direct {v13, v8, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v12, Lcom/thegwchr/fuzzy/SaveManagerDialog$16;

    invoke-direct {v12, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog$16;-><init>(Landroid/app/Dialog;)V

    const-string v13, "Close"

    invoke-static {v1, v13, v8, v12}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v12, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v1, v14}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v10, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v1}, Lcom/d4trainer/plus/LauncherUiTheme;->makeDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v11, "QUICK LOCATIONS"

    invoke-static {v1, v11}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeSectionLabel(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v11, Lcom/thegwchr/fuzzy/SaveManagerDialog$17;

    move-object/from16 v12, p1

    invoke-direct {v11, v1, v12, v2}, Lcom/thegwchr/fuzzy/SaveManagerDialog$17;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;Landroid/app/Dialog;)V

    const-string v14, "Default App Folder"

    invoke-static {v1, v14, v4, v0, v11}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makePresetFolderCard(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;

    move-object v4, v2

    move-object v2, v5

    move-object v5, v12

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/SaveManagerDialog$18;-><init>(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    const-string v5, "Download / GTAV_Saves"

    invoke-static {v1, v5, v2, v9, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makePresetFolderCard(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const-string v0, "CUSTOM FOLDER PATH"

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeSectionLabel(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const-string v2, "/storage/emulated/0/Download/GTAV_Saves"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const v2, 0x80001

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setInputType(I)V

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherUiTheme;->styleDialogEditText(Landroid/widget/EditText;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, 0x800005

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {v1, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    new-instance v2, Lcom/thegwchr/fuzzy/SaveManagerDialog$19;

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/SaveManagerDialog$19;-><init>(Landroid/app/Dialog;)V

    const-string v5, "Cancel"

    invoke-static {v1, v5, v8, v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {v1, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v6, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v1, v0

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;

    move-object/from16 v2, p0

    move-object/from16 v5, p1

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/SaveManagerDialog$20;-><init>(Landroid/widget/EditText;Lcom/thegwchr/fuzzy/LauncherActivity;Landroid/widget/TextView;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    move-object v1, v2

    const-string v2, "Apply Folder"

    const/4 v3, 0x1

    invoke-static {v1, v2, v3, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v10, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v4}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private static showRestoreDialog(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/Runnable;)V
    .locals 24

    move-object/from16 v2, p0

    new-instance v10, Landroid/app/Dialog;

    invoke-direct {v10, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    invoke-virtual {v10, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v10, v7}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v10, v7}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    const/high16 v0, 0x41900000    # 18.0f

    invoke-static {v2, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v1

    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v13, v1, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v1, -0x11efebe3

    const v3, 0x28ffffff

    invoke-static {v2, v1, v3, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->cardDrawable(Landroid/content/Context;IIF)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v0

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    new-array v3, v7, [Z

    const/4 v8, 0x0

    aput-boolean v8, v3, v8

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v19, Ljava/util/ArrayList;

    invoke-direct/range {v19 .. v19}, Ljava/util/ArrayList;-><init>()V

    filled-new-array {v8}, [I

    move-result-object v21

    new-array v5, v7, [Ljava/lang/Runnable;

    new-array v11, v7, [Ljava/lang/Runnable;

    new-array v9, v7, [Ljava/lang/Runnable;

    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "RESTORE BACKUP"

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v14, -0xa0806

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v14, 0x418c0000    # 17.5f

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTextSize(F)V

    const-string v14, "sans-serif-medium"

    invoke-static {v14, v7}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v14

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const-string v14, "Active saves are snapshotted automatically before restoring, and the newest restored slot loads next."

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v14, -0x5d5343

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41380000    # 11.5f

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v15, 0x40400000    # 3.0f

    invoke-static {v2, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v15

    move/from16 v22, v7

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {v2, v7}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v14

    invoke-virtual {v6, v8, v15, v14, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v6, v8, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v12, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v20, v5

    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v0, 0x8

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;

    move-object v4, v3

    move-object/from16 v6, v20

    move-object v3, v1

    move-object/from16 v1, v19

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/SaveManagerDialog$28;-><init>(Ljava/util/List;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;[Ljava/lang/Runnable;)V

    move-object v1, v3

    move-object v3, v4

    const-string v4, "Select"

    invoke-static {v2, v4, v8, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v12, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$29;

    invoke-direct {v0, v10}, Lcom/thegwchr/fuzzy/SaveManagerDialog$29;-><init>(Landroid/app/Dialog;)V

    const-string v7, "Close"

    invoke-static {v2, v7, v8, v0}, Lcom/d4trainer/plus/LauncherUiTheme;->makePillButton(Landroid/content/Context;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v0, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x41400000    # 12.0f

    invoke-static {v2, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v8

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v13, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v0

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-static {v2, v15}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    iput v4, v8, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const-string v4, "Select All"

    const/4 v12, 0x0

    const/4 v15, 0x0

    invoke-static {v2, v4, v15, v12}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v12

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v5, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const v15, -0x5d5343

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v15, 0x41480000    # 12.5f

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-static/range {v22 .. v22}, Lcom/d4trainer/plus/LauncherUiTheme;->uiFont(Z)Landroid/graphics/Typeface;

    move-result-object v15

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    move/from16 v15, v22

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setSingleLine(Z)V

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v16, v1

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v15, v7, v14, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v15, v14

    new-instance v14, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;

    move-object/from16 v17, v5

    move-object/from16 v18, v6

    move v6, v15

    move-object/from16 v15, v16

    move-object/from16 v16, v3

    invoke-direct/range {v14 .. v20}, Lcom/thegwchr/fuzzy/SaveManagerDialog$30;-><init>(Ljava/util/LinkedHashSet;[ZLandroid/widget/LinearLayout;Landroid/widget/TextView;Ljava/util/List;[Ljava/lang/Runnable;)V

    move-object v5, v14

    move-object/from16 v3, v17

    move-object/from16 v14, v20

    const-string v1, "Cancel"

    invoke-static {v2, v1, v7, v5}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;

    move-object v1, v10

    move-object v10, v4

    move-object v4, v1

    move-object/from16 v5, p1

    move-object v7, v3

    move-object v1, v15

    move-object/from16 v3, v19

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/SaveManagerDialog$31;-><init>(Ljava/util/LinkedHashSet;Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/util/List;Landroid/app/Dialog;Ljava/lang/Runnable;)V

    move-object/from16 v19, v10

    move-object v10, v4

    move-object/from16 v4, v19

    move-object/from16 v19, v3

    const-string v3, "Confirm"

    const/4 v5, 0x1

    invoke-static {v2, v3, v5, v0}, Lcom/thegwchr/fuzzy/SaveManagerDialog;->makeToolbarPill(Lcom/thegwchr/fuzzy/LauncherActivity;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v13, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-static {v2}, Lcom/d4trainer/plus/LauncherUiTheme;->makeDivider(Landroid/content/Context;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5, v6, v6}, Landroid/widget/ScrollView;->setPadding(IIII)V

    invoke-virtual {v3, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    move-object/from16 v17, v0

    const/4 v0, -0x1

    invoke-direct {v5, v0, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;

    move/from16 v23, v6

    move-object v3, v12

    move-object/from16 v5, v17

    move-object v6, v2

    move-object/from16 v2, v19

    invoke-direct/range {v0 .. v6}, Lcom/thegwchr/fuzzy/SaveManagerDialog$32;-><init>(Ljava/util/LinkedHashSet;Ljava/util/List;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lcom/thegwchr/fuzzy/LauncherActivity;)V

    aput-object v0, v9, v23

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;

    invoke-direct {v0, v2, v1, v14}, Lcom/thegwchr/fuzzy/SaveManagerDialog$33;-><init>(Ljava/util/List;Ljava/util/LinkedHashSet;[Ljava/lang/Runnable;)V

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v15, v1

    move-object v1, v8

    move-object v8, v9

    new-instance v9, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy-MM-dd  HH:mm"

    sget-object v3, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-direct {v9, v0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;

    move-object/from16 v12, p1

    move-object v5, v7

    move-object v4, v15

    move-object/from16 v3, v16

    move-object/from16 v6, v18

    move/from16 v15, v23

    move-object/from16 v7, p0

    invoke-direct/range {v0 .. v12}, Lcom/thegwchr/fuzzy/SaveManagerDialog$34;-><init>(Landroid/widget/LinearLayout;Ljava/util/List;[ZLjava/util/LinkedHashSet;Landroid/widget/LinearLayout;Landroid/widget/TextView;Lcom/thegwchr/fuzzy/LauncherActivity;[Ljava/lang/Runnable;Ljava/text/SimpleDateFormat;Landroid/app/Dialog;[Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    aput-object v0, v14, v15

    new-instance v0, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;

    move-object/from16 v2, p0

    move-object v3, v10

    move-object v5, v14

    move-object/from16 v4, v19

    move-object/from16 v1, v21

    invoke-direct/range {v0 .. v5}, Lcom/thegwchr/fuzzy/SaveManagerDialog$35;-><init>([ILcom/thegwchr/fuzzy/LauncherActivity;Landroid/app/Dialog;Ljava/util/List;[Ljava/lang/Runnable;)V

    aput-object v0, v11, v15

    invoke-virtual {v10, v13}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    invoke-virtual {v10}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v1, v15}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    const/high16 v4, 0x44200000    # 640.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v5

    sub-int/2addr v1, v5

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    const/high16 v4, 0x43e10000    # 450.0f

    invoke-static {v2, v4}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v4

    const/high16 v5, 0x41c00000    # 24.0f

    invoke-static {v2, v5}, Lcom/d4trainer/plus/LauncherUiTheme;->dp(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v3, v2

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    :cond_0
    invoke-virtual {v10}, Landroid/app/Dialog;->show()V

    aget-object v0, v11, v15

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method
