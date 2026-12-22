.class public final Lcom/thegwchr/fuzzy/AppExitManager;
.super Ljava/lang/Object;
.source "AppExitManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;,
        Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;,
        Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;,
        Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;,
        Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;,
        Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;
    }
.end annotation


# static fields
.field public static final ACTION_STOP_OVERLAY:Ljava/lang/String; = "com.d4trainer.action.STOP_OVERLAY"

.field private static final CLEAN_EXIT_FALLBACK_POST_MS:J = 0x2ee0L

.field private static final CLEAN_EXIT_FALLBACK_PRE_MS:J = 0x1388L

.field static final CLEAN_EXIT_FILE:Ljava/lang/String; = "d4t_clean_exit.txt"

.field private static final CLEAN_EXIT_POST_TOLERANCE_MS:J = 0xea60L

.field private static final CLEAN_EXIT_PRE_TOLERANCE_MS:J = 0x3a98L

.field public static final DOWNLOAD_SERVICE_CLASS:Ljava/lang/String; = "com.thegwchr.fuzzy.DownloadService"

.field static final KEY_CRASH_SEEN_AT:Ljava/lang/String; = "seenAt"

.field static final KEY_EXIT_FLUSH_TS:Ljava/lang/String; = "_d4t_exit_flush_ts"

.field static final KEY_RECENTS_CSV:Ljava/lang/String; = "recents_csv"

.field static final PREF_CRASH_REPORT:Ljava/lang/String; = "crash-report"

.field static final PREF_TRAINER_SETTINGS:Ljava/lang/String; = "d4t_settings_v1"

.field private static final SERVICE_HELPER_CLASS:Ljava/lang/String; = "com.d4trainer.plus.D4ServiceHelper"

.field private static final TAG:Ljava/lang/String; = "AppExitManager"

.field public static final TAG_EXIT_GAME:Ljava/lang/String; = "d4t_exit_game"

.field public static final TAG_FRIENDS_PANEL:Ljava/lang/String; = "d4t_friends_panel"

.field public static final TAG_TRAINER_TOGGLE:Ljava/lang/String; = "d4t_trainer_toggle"

.field public static final TRAINER_EXIT_ITEM_ID:Ljava/lang/String; = "ext_main_exit_game"

.field public static final TRAINER_OVERLAY_CLASS:Ljava/lang/String; = "com.d4trainer.overlay.TrainerOverlayService"

.field private static volatile sExitPillRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private static final sExiting:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static volatile sTrainerPillRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smadvanceCrashReportSeenAtImpl(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/thegwchr/fuzzy/AppExitManager;->advanceCrashReportSeenAtImpl(Landroid/content/Context;Ljava/lang/String;J)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcancelAllNotificationsImpl(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->cancelAllNotificationsImpl(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smfocusPill(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->focusPill(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smlistAppProcessesImpl(Landroid/content/Context;)Ljava/util/List;
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->listAppProcessesImpl(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smremoveAllAppTasksImpl(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->removeAllAppTasksImpl(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smstopDownloadServiceImpl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/AppExitManager;->stopDownloadServiceImpl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smunfocusPill(Landroid/view/View;)V
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->unfocusPill(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExiting:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/lang/ref/WeakReference;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExitPillRef:Ljava/lang/ref/WeakReference;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sTrainerPillRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static advanceCrashReportSeenAtImpl(Landroid/content/Context;Ljava/lang/String;J)V
    .locals 8

    const-string v0, "seenAt"

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-lez v3, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p2

    :goto_0
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1e

    const/4 v5, 0x0

    if-lt v3, v4, :cond_4

    :try_start_0
    const-string v3, "activity"

    invoke-virtual {p0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    if-eqz v3, :cond_3

    const/16 v4, 0x10

    invoke-virtual {v3, p1, v5, v4}, Landroid/app/ActivityManager;->getHistoricalProcessExitReasons(Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    if-eqz p1, :cond_3

    move v3, v5

    :goto_1
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ApplicationExitInfo;

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    cmp-long v4, v6, p2

    if-lez v4, :cond_2

    move-wide p2, v6

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :catchall_0
    move-exception p1

    :cond_3
    nop

    :cond_4
    :try_start_1
    const-string p1, "crash-report"

    invoke-virtual {p0, p1, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    invoke-static {v1, v2, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :cond_5
    :goto_2
    nop

    return-void
.end method

.method private static cancelAllNotificationsImpl(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/app/NotificationManager;->cancelAll()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    nop

    return-void
.end method

.method public static clearLandingExitFocus()V
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExitPillRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->unfocusPill(Landroid/view/View;)V

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sTrainerPillRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->unfocusPill(Landroid/view/View;)V

    :cond_1
    return-void
.end method

.method public static clearLandingExitFocusIfActive()Z
    .locals 4

    nop

    sget-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExitPillRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->isFocused()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->isSelected()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->unfocusPill(Landroid/view/View;)V

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/thegwchr/fuzzy/AppExitManager;->sTrainerPillRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->isShown()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v2}, Landroid/view/View;->isFocused()Z

    move-result v3

    if-nez v3, :cond_2

    invoke-virtual {v2}, Landroid/view/View;->isSelected()Z

    move-result v3

    if-eqz v3, :cond_3

    :cond_2
    invoke-static {v2}, Lcom/thegwchr/fuzzy/AppExitManager;->unfocusPill(Landroid/view/View;)V

    goto :goto_1

    :cond_3
    move v1, v0

    :goto_1
    return v1
.end method

.method static executeShutdown(Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;)V
    .locals 13

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->commitAllPrefsSynchronously()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    :try_start_1
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->stopMusic()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    :try_start_2
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->unbindTrainerFromLauncher()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    :goto_2
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->myPid()I

    move-result v1

    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->myUid()I

    move-result v2

    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->packageName()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    nop

    :try_start_3
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->listAppProcesses()Ljava/util/List;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    const/4 v0, 0x0

    :goto_3
    const/4 v12, 0x0

    if-eqz v0, :cond_8

    move v4, v12

    :goto_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_8

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;

    if-eqz v5, :cond_7

    iget v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    if-lez v6, :cond_7

    iget v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    if-ne v6, v1, :cond_1

    goto :goto_7

    :cond_1
    iget v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->uid:I

    if-eq v6, v2, :cond_3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_5

    :cond_2
    move v6, v12

    goto :goto_6

    :cond_3
    :goto_5
    const/4 v6, 0x1

    :goto_6
    if-nez v6, :cond_4

    goto :goto_7

    :cond_4
    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    const-string v7, ":game"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    iget v5, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_5
    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    const-string v7, ":trainer"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    iget v5, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    :cond_6
    iget v5, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v11, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_7
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_4

    :cond_8
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->nowMs()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/AppExitManager;->safeNowMs(J)J

    move-result-wide v5

    move-wide v7, v5

    move-object v4, p0

    :try_start_4
    invoke-interface/range {v4 .. v9}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->recordCleanGameExit(JJLjava/util/List;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    :goto_8
    :try_start_5
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->stopDownloadService()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    :goto_9
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_9

    :try_start_6
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->sendStopOverlayAction()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_a

    :catchall_6
    move-exception v0

    :cond_9
    :goto_a
    :try_start_7
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->stopTrainerOverlayService()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_b

    :catchall_7
    move-exception v0

    :goto_b
    :try_start_8
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->cancelAllNotifications()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_c

    :catchall_8
    move-exception v0

    :goto_c
    move p0, v12

    :goto_d
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_a

    :try_start_9
    invoke-interface {v9, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v4, v0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->killProcess(I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_e

    :catchall_9
    move-exception v0

    :goto_e
    add-int/lit8 p0, p0, 0x1

    goto :goto_d

    :cond_a
    :try_start_a
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->finishAndRemoveAllTasks()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto :goto_f

    :catchall_a
    move-exception v0

    :goto_f
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_b

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_c

    :cond_b
    :try_start_b
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->briefTrainerTeardownYield()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_10

    :catchall_b
    move-exception v0

    :cond_c
    :goto_10
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->nowMs()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/AppExitManager;->safeNowMs(J)J

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    :try_start_c
    invoke-interface/range {v4 .. v9}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->recordCleanGameExit(JJLjava/util/List;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    goto :goto_11

    :catchall_c
    move-exception v0

    :goto_11
    :try_start_d
    invoke-interface {v4, v7, v8}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->advanceCrashReportSeenAt(J)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    goto :goto_12

    :catchall_d
    move-exception v0

    :goto_12
    move p0, v12

    :goto_13
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_d

    :try_start_e
    invoke-interface {v10, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v4, v0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->killProcess(I)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_e

    goto :goto_14

    :catchall_e
    move-exception v0

    :goto_14
    add-int/lit8 p0, p0, 0x1

    goto :goto_13

    :cond_d
    move p0, v12

    :goto_15
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_e

    :try_start_f
    invoke-interface {v11, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v4, v0}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->killProcess(I)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_f

    goto :goto_16

    :catchall_f
    move-exception v0

    :goto_16
    add-int/lit8 p0, p0, 0x1

    goto :goto_15

    :cond_e
    :try_start_10
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->cancelAllNotifications()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_10

    goto :goto_17

    :catchall_10
    move-exception v0

    :goto_17
    :try_start_11
    invoke-interface {v4, v1}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->killProcess(I)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_11

    goto :goto_18

    :catchall_11
    move-exception v0

    :goto_18
    :try_start_12
    invoke-interface {v4, v12}, Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;->exitVm(I)V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_12

    goto :goto_19

    :catchall_12
    move-exception v0

    :goto_19
    return-void
.end method

.method static executeTrainerShutdown(Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;)V
    .locals 13

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->flushTrainerPrefsSynchronously()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->myPid()I

    move-result v1

    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->myUid()I

    move-result v2

    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->packageName()Ljava/lang/String;

    move-result-object v3

    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    nop

    :try_start_1
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->listAppProcesses()Ljava/util/List;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    const/4 v0, 0x0

    :goto_1
    const/4 v12, 0x0

    if-eqz v0, :cond_8

    move v4, v12

    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_8

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;

    if-eqz v5, :cond_7

    iget v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    if-lez v6, :cond_7

    iget v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    if-ne v6, v1, :cond_1

    goto/16 :goto_5

    :cond_1
    iget v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->uid:I

    if-eq v6, v2, :cond_3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, ":"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_3

    :cond_2
    move v6, v12

    goto :goto_4

    :cond_3
    :goto_3
    const/4 v6, 0x1

    :goto_4
    if-nez v6, :cond_4

    goto :goto_5

    :cond_4
    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    const-string v7, ":game"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    iget v5, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v9, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_5
    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->processName:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_6

    iget v5, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v10, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_6
    iget v5, v5, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;->pid:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v11, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_8
    invoke-interface {p0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->nowMs()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/AppExitManager;->safeNowMs(J)J

    move-result-wide v5

    move-wide v7, v5

    move-object v4, p0

    :try_start_2
    invoke-interface/range {v4 .. v9}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->recordCleanGameExit(JJLjava/util/List;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    :goto_6
    :try_start_3
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->teardownTrainerOverlay()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception v0

    :goto_7
    :try_start_4
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->stopDownloadService()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    :goto_8
    :try_start_5
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->cancelAllNotifications()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    goto :goto_9

    :catchall_5
    move-exception v0

    :goto_9
    move p0, v12

    :goto_a
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_9

    :try_start_6
    invoke-interface {v10, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v4, v0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->killProcess(I)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    goto :goto_b

    :catchall_6
    move-exception v0

    :goto_b
    add-int/lit8 p0, p0, 0x1

    goto :goto_a

    :cond_9
    move p0, v12

    :goto_c
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_a

    :try_start_7
    invoke-interface {v9, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v4, v0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->killProcess(I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    goto :goto_d

    :catchall_7
    move-exception v0

    :goto_d
    add-int/lit8 p0, p0, 0x1

    goto :goto_c

    :cond_a
    :try_start_8
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->finishAndRemoveAllTasks()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_8

    goto :goto_e

    :catchall_8
    move-exception v0

    :goto_e
    move p0, v12

    :goto_f
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v0

    if-ge p0, v0, :cond_b

    :try_start_9
    invoke-interface {v11, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-interface {v4, v0}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->killProcess(I)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_9

    goto :goto_10

    :catchall_9
    move-exception v0

    :goto_10
    add-int/lit8 p0, p0, 0x1

    goto :goto_f

    :cond_b
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_c

    :try_start_a
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->briefGameReapYield()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto :goto_11

    :catchall_a
    move-exception v0

    :cond_c
    :goto_11
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->nowMs()J

    move-result-wide v2

    invoke-static {v2, v3}, Lcom/thegwchr/fuzzy/AppExitManager;->safeNowMs(J)J

    move-result-wide v2

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    :try_start_b
    invoke-interface/range {v4 .. v9}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->recordCleanGameExit(JJLjava/util/List;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_b

    goto :goto_12

    :catchall_b
    move-exception v0

    :goto_12
    :try_start_c
    invoke-interface {v4, v7, v8}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->advanceCrashReportSeenAt(J)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    goto :goto_13

    :catchall_c
    move-exception v0

    :goto_13
    :try_start_d
    invoke-interface {v4}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->cancelAllNotifications()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_d

    goto :goto_14

    :catchall_d
    move-exception v0

    :goto_14
    :try_start_e
    invoke-interface {v4, v1}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->killProcess(I)V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_e

    goto :goto_15

    :catchall_e
    move-exception v0

    :goto_15
    :try_start_f
    invoke-interface {v4, v12}, Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;->exitVm(I)V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_f

    goto :goto_16

    :catchall_f
    move-exception v0

    :goto_16
    return-void
.end method

.method public static exitGameFromTrainer(Landroid/content/Context;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExiting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    new-instance v0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->executeTrainerShutdown(Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string v0, "AppExitManager"

    const-string v1, "exitGameFromTrainer failed, forcing process termination"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    :try_start_2
    invoke-static {v2}, Ljava/lang/System;->exit(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :goto_1
    return-void
.end method

.method public static exitGameNow(Landroid/app/Activity;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExiting:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    new-instance v0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;

    invoke-direct {v0, p0}, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;-><init>(Landroid/app/Activity;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->executeShutdown(Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    const-string v0, "AppExitManager"

    const-string v1, "exitGameNow failed, forcing process termination"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_1
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result p0

    invoke-static {p0}, Landroid/os/Process;->killProcess(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    :try_start_2
    invoke-static {v2}, Ljava/lang/System;->exit(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :goto_1
    return-void
.end method

.method private static findVisibleByTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return-object p0

    :cond_1
    instance-of v1, p0, Landroid/view/ViewGroup;

    if-eqz v1, :cond_3

    check-cast p0, Landroid/view/ViewGroup;

    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_3

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2, p1}, Lcom/thegwchr/fuzzy/AppExitManager;->findVisibleByTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_3
    return-object v0

    :cond_4
    :goto_1
    return-object v0
.end method

.method static flushPrefsSynchronously(Landroid/content/SharedPreferences;)Z
    .locals 6

    const-string v0, "_d4t_exit_flush_ts"

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    nop

    const-wide/16 v1, 0x0

    :try_start_0
    invoke-interface {p0, v0, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v3

    :goto_0
    nop

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    cmp-long v5, v3, v1

    if-gtz v5, :cond_1

    const-wide/16 v3, 0x1

    add-long/2addr v3, v1

    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    return p0
.end method

.method private static focusPill(Landroid/view/View;)V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setSelected(Z)V

    invoke-virtual {p0}, Landroid/view/View;->requestFocus()Z

    return-void
.end method

.method static handleLandingBarKeyCore(IILcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    return v0

    :cond_0
    if-nez p3, :cond_1

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/AppExitManager;->handleLandingKeyCore(IILcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;)Z

    move-result p0

    return p0

    :cond_1
    if-nez p2, :cond_2

    invoke-static {p0, p1, p3}, Lcom/thegwchr/fuzzy/AppExitManager;->handleLandingKeyCore(IILcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;)Z

    move-result p0

    return p0

    :cond_2
    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->isActive()Z

    move-result v1

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->isActive()Z

    move-result v2

    const/16 v3, 0x60

    const/4 v4, 0x1

    if-eq p0, v3, :cond_12

    const/16 v3, 0x17

    if-eq p0, v3, :cond_12

    const/16 v3, 0x42

    if-ne p0, v3, :cond_3

    goto :goto_3

    :cond_3
    const/16 p1, 0x14

    if-ne p0, p1, :cond_5

    if-nez v1, :cond_4

    if-nez v2, :cond_4

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->focus()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    :cond_4
    return v4

    :cond_5
    const/16 p1, 0x15

    if-ne p0, p1, :cond_8

    if-eqz v2, :cond_6

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->unfocus()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->focus()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    goto :goto_0

    :cond_6
    if-nez v1, :cond_7

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->focus()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    :cond_7
    :goto_0
    return v4

    :cond_8
    const/16 p1, 0x16

    if-ne p0, p1, :cond_b

    if-eqz v1, :cond_9

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->unfocus()V

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->focus()V

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    goto :goto_1

    :cond_9
    if-nez v2, :cond_a

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->focus()V

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    :cond_a
    :goto_1
    return v4

    :cond_b
    const/16 p1, 0x13

    if-ne p0, p1, :cond_11

    if-nez v1, :cond_d

    if-eqz v2, :cond_c

    goto :goto_2

    :cond_c
    return v0

    :cond_d
    :goto_2
    if-eqz v1, :cond_e

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->unfocus()V

    :cond_e
    if-eqz v2, :cond_f

    invoke-interface {p3}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->unfocus()V

    :cond_f
    if-eqz v2, :cond_10

    move-object p2, p3

    :cond_10
    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    return v4

    :cond_11
    return v0

    :cond_12
    :goto_3
    if-nez v1, :cond_13

    if-nez v2, :cond_13

    return v0

    :cond_13
    if-nez p1, :cond_15

    if-eqz v2, :cond_14

    move-object p2, p3

    :cond_14
    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playAcceptSound()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->triggerClick()V

    :cond_15
    return v4
.end method

.method public static handleLandingKey(Landroid/view/View;II)Z
    .locals 3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->resolveVisibleExitPill(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/AppExitManager;->resolveVisibleTrainerPill(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    if-nez p0, :cond_0

    return v1

    :cond_0
    nop

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/AppExitManager;->wrapPillTarget(Landroid/view/View;Z)Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;

    move-result-object v0

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->wrapPillTarget(Landroid/view/View;Z)Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;

    move-result-object p0

    invoke-static {p1, p2, v0, p0}, Lcom/thegwchr/fuzzy/AppExitManager;->handleLandingBarKeyCore(IILcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;)Z

    move-result p0

    return p0
.end method

.method static handleLandingKeyCore(IILcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p2, :cond_0

    return v0

    :cond_0
    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->isActive()Z

    move-result v1

    const/16 v2, 0x60

    const/4 v3, 0x1

    if-eq p0, v2, :cond_7

    const/16 v2, 0x17

    if-eq p0, v2, :cond_7

    const/16 v2, 0x42

    if-ne p0, v2, :cond_1

    goto :goto_1

    :cond_1
    const/16 p1, 0x14

    if-eq p0, p1, :cond_5

    const/16 p1, 0x15

    if-eq p0, p1, :cond_5

    const/16 p1, 0x16

    if-ne p0, p1, :cond_2

    goto :goto_0

    :cond_2
    const/16 p1, 0x13

    if-ne p0, p1, :cond_4

    if-eqz v1, :cond_3

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->unfocus()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    return v3

    :cond_3
    return v0

    :cond_4
    return v0

    :cond_5
    :goto_0
    if-nez v1, :cond_6

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->focus()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playMoveSound()V

    :cond_6
    return v3

    :cond_7
    :goto_1
    if-nez v1, :cond_8

    return v0

    :cond_8
    if-nez p1, :cond_9

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->playAcceptSound()V

    invoke-interface {p2}, Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;->triggerClick()V

    :cond_9
    return v3
.end method

.method public static isCleanExitInfo(Landroid/content/Context;Landroid/app/ApplicationExitInfo;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-ge v1, v2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p1}, Landroid/app/ApplicationExitInfo;->getPid()I

    move-result v1

    invoke-virtual {p1}, Landroid/app/ApplicationExitInfo;->getTimestamp()J

    move-result-wide v2

    invoke-static {p0, v1, v2, v3}, Lcom/thegwchr/fuzzy/AppExitManager;->matchesCleanExitFile(Ljava/io/File;IJ)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0

    :cond_1
    :goto_0
    return v0
.end method

.method private static isDescendantOf(Landroid/view/View;Landroid/view/View;)Z
    .locals 2

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    :goto_0
    instance-of v1, p0, Landroid/view/View;

    if-eqz v1, :cond_2

    if-ne p0, p1, :cond_1

    return v0

    :cond_1
    invoke-interface {p0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private static listAppProcessesImpl(Landroid/content/Context;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object p0

    if-nez p0, :cond_1

    return-object v0

    :cond_1
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager$RunningAppProcessInfo;

    if-eqz v1, :cond_2

    new-instance v2, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;

    iget v3, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->pid:I

    iget v4, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->uid:I

    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v1}, Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;-><init>(IILjava/lang/String;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_2
    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_3
    nop

    return-object v0
.end method

.method static matchesCleanExitFile(Ljava/io/File;IJ)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_f

    const-wide/16 v1, 0x0

    cmp-long v3, p2, v1

    if-gtz v3, :cond_0

    goto/16 :goto_a

    :cond_0
    new-instance v3, Ljava/io/File;

    const-string v4, "d4t_clean_exit.txt"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    nop

    const/4 p0, 0x0

    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/InputStreamReader;

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v5, v6, v3}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz p0, :cond_d

    if-nez v3, :cond_2

    goto/16 :goto_6

    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    cmp-long p0, v6, v1

    if-gtz p0, :cond_3

    nop

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return v0

    :cond_3
    cmp-long p0, v8, v6

    if-gez p0, :cond_4

    move-wide v8, v6

    :cond_4
    nop

    nop

    const/4 p0, 0x1

    if-eqz v5, :cond_8

    :try_start_3
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, ","

    invoke-virtual {v5, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    move v2, v0

    move v3, v2

    move v5, v3

    :goto_1
    array-length v10, v1

    if-ge v2, v10, :cond_9

    aget-object v10, v1, v2

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    if-eqz v11, :cond_5

    goto :goto_3

    :cond_5
    :try_start_4
    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10
    :try_end_4
    .catch Ljava/lang/NumberFormatException; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    if-lez v10, :cond_7

    nop

    if-ne v10, p1, :cond_6

    move v3, p0

    move v5, v3

    goto :goto_2

    :cond_6
    move v3, p0

    :cond_7
    :goto_2
    goto :goto_3

    :catch_0
    move-exception v10

    goto :goto_2

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_8
    move v3, v0

    move v5, v3

    :cond_9
    if-eqz v3, :cond_b

    if-eqz v5, :cond_a

    const-wide/16 v1, 0x3a98

    sub-long/2addr v6, v1

    cmp-long p1, p2, v6

    if-ltz p1, :cond_a

    const-wide/32 v1, 0xea60

    add-long/2addr v8, v1

    cmp-long p1, p2, v8

    if-gtz p1, :cond_a

    move v0, p0

    :cond_a
    nop

    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception p0

    :goto_4
    return v0

    :cond_b
    const-wide/16 v1, 0x1388

    sub-long/2addr v6, v1

    cmp-long p1, p2, v6

    if-ltz p1, :cond_c

    const-wide/16 v1, 0x2ee0

    add-long/2addr v8, v1

    cmp-long p1, p2, v8

    if-gtz p1, :cond_c

    move v0, p0

    :cond_c
    nop

    :try_start_6
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception p0

    :goto_5
    return v0

    :cond_d
    :goto_6
    nop

    :try_start_7
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_7

    :catchall_3
    move-exception p0

    :goto_7
    return v0

    :catchall_4
    move-exception p0

    move-object p0, v4

    goto :goto_8

    :catchall_5
    move-exception p1

    :goto_8
    nop

    if-eqz p0, :cond_e

    :try_start_8
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_9

    :catchall_6
    move-exception p0

    :cond_e
    :goto_9
    return v0

    :cond_f
    :goto_a
    return v0
.end method

.method public static playAcceptSoundSafe()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/UiSounds;->accept()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method

.method public static registerExitPill(Landroid/view/View;)V
    .locals 1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExitPillRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method public static registerTrainerPill(Landroid/view/View;)V
    .locals 1

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sTrainerPillRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private static removeAllAppTasksImpl(Landroid/content/Context;)V
    .locals 1

    :try_start_0
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/ActivityManager;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/app/ActivityManager;->getAppTasks()Ljava/util/List;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager$AppTask;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v0, :cond_0

    :try_start_1
    invoke-virtual {v0}, Landroid/app/ActivityManager$AppTask;->finishAndRemoveTask()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_0
    :goto_1
    goto :goto_0

    :catchall_1
    move-exception p0

    :cond_1
    nop

    return-void
.end method

.method static removeItemFromCsv(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    const-string v0, ","

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    nop

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    array-length v4, v0

    if-ge v2, v4, :cond_4

    aget-object v4, v0, v2

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_1

    nop

    move v3, v6

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_2

    nop

    move v3, v6

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3

    const/16 v5, 0x2c

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_5
    return-object p0

    :cond_6
    :goto_2
    return-object p0
.end method

.method private static resolveVisibleExitPill(Landroid/view/View;)Landroid/view/View;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "d4t_friends_panel"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->findVisibleByTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    sget-object v1, Lcom/thegwchr/fuzzy/AppExitManager;->sExitPillRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v1, p0}, Lcom/thegwchr/fuzzy/AppExitManager;->isDescendantOf(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_2
    const-string v1, "d4t_exit_game"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->findVisibleByTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sExitPillRef:Ljava/lang/ref/WeakReference;

    return-object p0

    :cond_3
    return-object v0
.end method

.method private static resolveVisibleTrainerPill(Landroid/view/View;)Landroid/view/View;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const-string v1, "d4t_friends_panel"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->findVisibleByTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    sget-object v1, Lcom/thegwchr/fuzzy/AppExitManager;->sTrainerPillRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isShown()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v1, p0}, Lcom/thegwchr/fuzzy/AppExitManager;->isDescendantOf(Landroid/view/View;Landroid/view/View;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    :cond_2
    const-string v1, "d4t_trainer_toggle"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->findVisibleByTag(Landroid/view/View;Ljava/lang/String;)Landroid/view/View;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_3

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/AppExitManager;->sTrainerPillRef:Ljava/lang/ref/WeakReference;

    return-object p0

    :cond_3
    return-object v0
.end method

.method private static safeNowMs(J)J
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-lez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    :goto_0
    return-wide p0
.end method

.method private static stopDownloadServiceImpl(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.thegwchr.fuzzy.DownloadService"

    invoke-virtual {v0, p1, v1}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method private static unfocusPill(Landroid/view/View;)V
    .locals 2

    invoke-virtual {p0}, Landroid/view/View;->isSelected()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v1}, Landroid/view/View;->setSelected(Z)V

    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/view/View;->clearFocus()V

    :cond_1
    invoke-virtual {p0, v1}, Landroid/view/View;->setFocusable(Z)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setFocusableInTouchMode(Z)V

    return-void
.end method

.method private static wrapPillTarget(Landroid/view/View;Z)Lcom/thegwchr/fuzzy/AppExitManager$ExitFocusTarget;
    .locals 1

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/thegwchr/fuzzy/AppExitManager$1;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/AppExitManager$1;-><init>(Landroid/view/View;Z)V

    return-object v0
.end method

.method static writeCleanExitFile(Ljava/io/File;JJLjava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "JJ",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    invoke-static {p1, p2, p3, p4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p3

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const/16 p2, 0xa

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz p5, :cond_5

    nop

    const/4 p1, 0x0

    const/4 p3, 0x1

    move p4, p1

    :goto_0
    invoke-interface {p5}, Ljava/util/List;->size()I

    move-result v1

    if-ge p4, v1, :cond_5

    invoke-interface {p5, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-gtz v2, :cond_2

    goto :goto_1

    :cond_2
    if-nez p3, :cond_3

    const/16 p3, 0x2c

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move p3, p1

    :cond_4
    :goto_1
    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    new-instance p2, Ljava/io/File;

    const-string p3, "d4t_clean_exit.txt"

    invoke-direct {p2, p0, p3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p3, Ljava/io/File;

    const-string p4, "d4t_clean_exit.txt.tmp"

    invoke-direct {p3, p0, p4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    nop

    const/4 p0, 0x0

    :try_start_1
    new-instance p4, Ljava/io/FileOutputStream;

    invoke-direct {p4, p3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    :try_start_2
    invoke-virtual {p4, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p4}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    :try_start_3
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p5

    invoke-virtual {p5}, Ljava/io/FileDescriptor;->sync()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p5

    :goto_2
    nop

    :try_start_4
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p4

    :goto_3
    :try_start_5
    invoke-virtual {p3, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p4
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_a

    if-nez p4, :cond_7

    nop

    :try_start_6
    new-instance p4, Ljava/io/FileOutputStream;

    invoke-direct {p4, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    :try_start_7
    invoke-virtual {p4, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p4}, Ljava/io/FileOutputStream;->flush()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    :try_start_8
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    goto :goto_4

    :catchall_2
    move-exception p0

    :goto_4
    nop

    :try_start_9
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p0

    :goto_5
    :try_start_a
    invoke-virtual {p3}, Ljava/io/File;->delete()Z
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_a

    goto :goto_8

    :catchall_4
    move-exception p0

    goto :goto_6

    :catchall_5
    move-exception p1

    move-object p4, p0

    move-object p0, p1

    :goto_6
    if-eqz p4, :cond_6

    :try_start_b
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception p1

    :cond_6
    :goto_7
    :try_start_c
    throw p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_a

    :cond_7
    :goto_8
    goto :goto_b

    :catchall_7
    move-exception p0

    goto :goto_9

    :catchall_8
    move-exception p1

    move-object p4, p0

    move-object p0, p1

    :goto_9
    if-eqz p4, :cond_8

    :try_start_d
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    goto :goto_a

    :catchall_9
    move-exception p1

    :cond_8
    :goto_a
    :try_start_e
    throw p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_a

    :catchall_a
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "writeCleanExitFile failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AppExitManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_b
    return-void
.end method
