.class final Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;
.super Ljava/lang/Object;
.source "AppExitManager.java"

# interfaces
.implements Lcom/thegwchr/fuzzy/AppExitManager$TrainerShutdownOps;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/AppExitManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AndroidTrainerShutdownOps"
.end annotation


# instance fields
.field private final app:Landroid/content/Context;

.field private final pkg:Ljava/lang/String;

.field private final rawContext:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->rawContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    iget-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "com.d4trainer.gtav"

    :goto_0
    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->pkg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public advanceCrashReportSeenAt(J)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->pkg:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smadvanceCrashReportSeenAtImpl(Landroid/content/Context;Ljava/lang/String;J)V

    return-void
.end method

.method public briefGameReapYield()V
    .locals 2

    const-wide/16 v0, 0x3c

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    :goto_0
    return-void
.end method

.method public cancelAllNotifications()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smcancelAllNotificationsImpl(Landroid/content/Context;)V

    return-void
.end method

.method public exitVm(I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method public finishAndRemoveAllTasks()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smremoveAllAppTasksImpl(Landroid/content/Context;)V

    return-void
.end method

.method public flushTrainerPrefsSynchronously()V
    .locals 5

    const-string v0, "ext_main_exit_game"

    const-string v1, "recents_csv"

    const/4 v2, 0x1

    :try_start_0
    invoke-static {v2}, Lcom/d4trainer/perf/PerfRuntime;->flushPendingPrefs(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :goto_0
    :try_start_1
    iget-object v2, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    const-string v3, "d4t_settings_v1"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, ""

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    invoke-virtual {v3, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/AppExitManager;->removeItemFromCsv(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v1, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    invoke-static {v2}, Lcom/thegwchr/fuzzy/AppExitManager;->flushPrefsSynchronously(Landroid/content/SharedPreferences;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :cond_1
    :goto_1
    nop

    return-void
.end method

.method public killProcess(I)V
    .locals 0

    invoke-static {p1}, Landroid/os/Process;->killProcess(I)V

    return-void
.end method

.method public listAppProcesses()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/AppExitManager$ProcEntry;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smlistAppProcessesImpl(Landroid/content/Context;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public myPid()I
    .locals 1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    return v0
.end method

.method public myUid()I
    .locals 1

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v0

    return v0
.end method

.method public nowMs()J
    .locals 2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public packageName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->pkg:Ljava/lang/String;

    return-object v0
.end method

.method public recordCleanGameExit(JJLjava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(JJ",
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    move-object p0, v0

    invoke-static/range {p0 .. p5}, Lcom/thegwchr/fuzzy/AppExitManager;->writeCleanExitFile(Ljava/io/File;JJLjava/util/List;)V

    return-void
.end method

.method public stopDownloadService()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smstopDownloadServiceImpl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public teardownTrainerOverlay()V
    .locals 3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->rawContext:Landroid/content/Context;

    instance-of v0, v0, Lcom/d4trainer/overlay/TrainerOverlayService;

    if-eqz v0, :cond_0

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->rawContext:Landroid/content/Context;

    check-cast v0, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->m(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    :cond_0
    :try_start_1
    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onTrainerDestroy()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :goto_0
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->pkg:Ljava/lang/String;

    const-string v2, "com.d4trainer.overlay.TrainerOverlayService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidTrainerShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception v0

    :goto_1
    nop

    return-void
.end method
