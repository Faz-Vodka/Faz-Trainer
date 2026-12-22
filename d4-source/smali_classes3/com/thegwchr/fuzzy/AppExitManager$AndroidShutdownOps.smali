.class final Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;
.super Ljava/lang/Object;
.source "AppExitManager.java"

# interfaces
.implements Lcom/thegwchr/fuzzy/AppExitManager$ShutdownOps;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/thegwchr/fuzzy/AppExitManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AndroidShutdownOps"
.end annotation


# instance fields
.field private final activity:Landroid/app/Activity;

.field private final app:Landroid/content/Context;

.field private final pkg:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->activity:Landroid/app/Activity;

    invoke-virtual {p1}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p1, v0

    :cond_0
    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    iget-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const-string p1, "com.d4trainer.gtav"

    :goto_0
    iput-object p1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->pkg:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public advanceCrashReportSeenAt(J)V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->pkg:Ljava/lang/String;

    invoke-static {v0, v1, p1, p2}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smadvanceCrashReportSeenAtImpl(Landroid/content/Context;Ljava/lang/String;J)V

    return-void
.end method

.method public briefTrainerTeardownYield()V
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

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smcancelAllNotificationsImpl(Landroid/content/Context;)V

    return-void
.end method

.method public commitAllPrefsSynchronously()V
    .locals 10

    const-string v0, ".xml"

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "launcher"

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v2, "game-location"

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v2, "d4t_settings_v1"

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v2, "crash-report"

    invoke-interface {v1, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    nop

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    iget-object v4, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_0

    new-instance v5, Ljava/io/File;

    const-string v6, "shared_prefs"

    invoke-direct {v5, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v3, v5

    :cond_0
    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_2

    array-length v5, v4

    move v6, v2

    :goto_0
    if-ge v6, v5, :cond_2

    aget-object v7, v4, v6

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    const/4 v9, 0x4

    if-le v8, v9, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v9

    invoke-virtual {v7, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :catchall_0
    move-exception v4

    :cond_2
    nop

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    :try_start_1
    iget-object v5, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v5, v4, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_1

    :cond_3
    const/4 v6, 0x1

    if-eqz v3, :cond_4

    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v4, :cond_4

    move v4, v6

    goto :goto_2

    :cond_4
    move v4, v2

    :goto_2
    nop

    :try_start_2
    invoke-interface {v5}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-interface {v7}, Ljava/util/Map;->isEmpty()Z

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-nez v7, :cond_5

    goto :goto_3

    :cond_5
    move v6, v2

    :goto_3
    goto :goto_4

    :catchall_1
    move-exception v6

    move v6, v2

    :goto_4
    if-nez v4, :cond_6

    if-eqz v6, :cond_7

    :cond_6
    :try_start_3
    invoke-static {v5}, Lcom/thegwchr/fuzzy/AppExitManager;->flushPrefsSynchronously(Landroid/content/SharedPreferences;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v4

    :cond_7
    :goto_5
    nop

    goto :goto_1

    :cond_8
    return-void
.end method

.method public exitVm(I)V
    .locals 0

    invoke-static {p1}, Ljava/lang/System;->exit(I)V

    return-void
.end method

.method public finishAndRemoveAllTasks()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smremoveAllAppTasksImpl(Landroid/content/Context;)V

    :try_start_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finishAndRemoveTask()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :try_start_1
    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->activity:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->finishAffinity()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :goto_0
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

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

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

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->pkg:Ljava/lang/String;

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

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    move-object p0, v0

    invoke-static/range {p0 .. p5}, Lcom/thegwchr/fuzzy/AppExitManager;->writeCleanExitFile(Ljava/io/File;JJLjava/util/List;)V

    return-void
.end method

.method public sendStopOverlayAction()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.d4trainer.action.STOP_OVERLAY"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->pkg:Ljava/lang/String;

    const-string v2, "com.d4trainer.overlay.TrainerOverlayService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    return-void
.end method

.method public stopDownloadService()V
    .locals 2

    iget-object v0, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->pkg:Ljava/lang/String;

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/AppExitManager;->-$$Nest$smstopDownloadServiceImpl(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public stopMusic()V
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/LauncherMusic;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return-void
.end method

.method public stopTrainerOverlayService()V
    .locals 3

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->pkg:Ljava/lang/String;

    const-string v2, "com.d4trainer.overlay.TrainerOverlayService"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    invoke-virtual {v1, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    return-void
.end method

.method public unbindTrainerFromLauncher()V
    .locals 5

    :try_start_0
    const-string v0, "com.d4trainer.plus.D4ServiceHelper"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "sLauncherBound"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Ljava/lang/reflect/Field;->getBoolean(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const-string v4, "LAUNCHER_CONN"

    invoke-virtual {v0, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V

    instance-of v1, v0, Landroid/content/ServiceConnection;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/AppExitManager$AndroidShutdownOps;->app:Landroid/content/Context;

    check-cast v0, Landroid/content/ServiceConnection;

    invoke-virtual {v1, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_0
    :goto_0
    nop

    return-void
.end method
