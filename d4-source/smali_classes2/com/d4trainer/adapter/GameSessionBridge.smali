.class public final Lcom/d4trainer/adapter/GameSessionBridge;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static volatile a:La/c;

.field public static volatile b:Z

.field public static volatile c:Z

.field public static final d:La/g;

.field public static final e:La/h;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    new-instance v0, La/c;

    const/4 v1, 0x0

    const-string v2, "Story (Offline)"

    invoke-direct {v0, v2, v1}, La/c;-><init>(Ljava/lang/String;Z)V

    sput-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    sput-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    sput-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    new-instance v0, La/g;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->d:La/g;

    new-instance v0, La/h;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    sput-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->e:La/h;

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .locals 3

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_trainer_a_on

    return-void

    :cond_trainer_a_on
    sget-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v1, Lcom/d4trainer/adapter/GameSessionBridge;->d:La/g;

    const/16 v2, 0x41

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    sput-boolean p0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bindService(:trainer) failed: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public static b(Landroid/content/Context;)V
    .locals 4

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_trainer_b_on

    return-void

    :cond_trainer_b_on
    invoke-static {p0}, Lcom/d4trainer/adapter/GameSessionBridge;->a(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.d4trainer.action.REGISTER_GAME_SESSION"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    sget-object v2, Lcom/d4trainer/adapter/GameSessionBridge;->e:La/h;

    const-string v3, "d4t_game_binder"

    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    sget-object v2, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-boolean v2, v2, La/c;->a:Z

    const-string v3, "d4t_launch_online"

    invoke-virtual {v1, v3, v2}, Landroid/os/BaseBundle;->putBoolean(Ljava/lang/String;Z)V

    sget-object v2, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-object v2, v2, La/c;->b:Ljava/lang/String;

    const-string v3, "d4t_launch_mode"

    invoke-virtual {v1, v3, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-static {p0, v0}, Lcom/d4trainer/adapter/GameSessionBridge;->d(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public static c()Z
    .locals 3

    sget-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-boolean v0, v0, La/c;->a:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    sget-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return v0

    :cond_1
    :try_start_0
    invoke-static {}, Lcom/thegwchr/fuzzy/GTAVNativeActivity;->d4tIsOnlineSession()Z

    move-result v0
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    const-string v2, "d4tIsOnlineSession failed; failing closed"

    invoke-static {v2, v0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    return v1

    :catch_0
    sget-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-boolean v0, v0, La/c;->a:Z

    return v0
.end method

.method public static d(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4ServiceHelper;->startServiceSafe(Landroid/content/Context;Landroid/content/Intent;)V

    return-void
.end method

.method public static onGameCreate(Landroid/app/Activity;)V
    .locals 3

    if-eqz p0, :cond_0

    :try_start_0
    new-instance v0, Lb/b;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lb/b;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    invoke-static {p0}, Lcom/d4trainer/adapter/GameSessionBridge;->onGameCreateOrig(Landroid/app/Activity;)V

    return-void
.end method

.method private static onGameCreateOrig(Landroid/app/Activity;)V
    .locals 4

    const-string v0, ":game launch classified -> online="

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p0}, La/i;->y(Landroid/content/ContextWrapper;)V

    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    const-string v3, "args"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    move-object v3, v2

    :goto_0
    if-eqz v1, :cond_2

    const-string v2, "gwscLaunchToken"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-static {v3, v2}, La/i;->m(Ljava/lang/String;Ljava/lang/String;)La/c;

    move-result-object v1

    sput-object v1, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    sget-object v1, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-boolean v1, v1, La/c;->a:Z

    sget-object v2, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-object v2, v2, La/c;->b:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, " mode="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->rememberGameContext(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_trainer_on

    const-string p0, ":game trainer disabled via Launcher toggle (OFF); skipping libd4trainer & overlay"

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V

    return-void

    :cond_trainer_on
    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->a()Z

    move-result v0

    if-eqz v0, :cond_3

    sget-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->a:La/c;

    iget-boolean v0, v0, La/c;->a:Z

    invoke-static {v0}, Lcom/d4trainer/adapter/NativeBridge;->g(Z)V

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->setOnlineBlocked(Z)V

    :cond_3
    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string p0, ":game overlay skipped: SYSTEM_ALERT_WINDOW not granted"

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    return-void

    :cond_4
    invoke-static {p0}, Lcom/d4trainer/adapter/GameSessionBridge;->b(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string v0, "GameSessionBridge.onGameCreate caught error"

    invoke-static {v0, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_1
    return-void
.end method

.method public static onGameDestroy(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->notifyRamMonitor()V

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_skip_native_shutdown

    invoke-static {}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->shutdown()V

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->h()V

    :cond_skip_native_shutdown
    sget-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    if-eqz v1, :cond_1

    sput-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    sget-object v0, Lcom/d4trainer/adapter/GameSessionBridge;->d:La/g;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :catch_0
    :cond_1
    :try_start_2
    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerProcessAlive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_2

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.d4trainer.action.GAME_SESSION_ENDED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :try_start_3
    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4ServiceHelper;->startServiceSafe(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_1
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    const-string v0, "GameSessionBridge.onGameDestroy caught error"

    invoke-static {v0, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    :catch_1
    :cond_2
    :goto_0
    return-void
.end method

.method public static onGameNativeReady(Landroid/app/Activity;)V
    .locals 7

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-nez p0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, ""

    if-eqz v1, :cond_1

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->sourceDir:Ljava/lang/String;

    goto :goto_0

    :cond_1
    move-object v1, v2

    :goto_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    :cond_2
    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result v3

    new-instance v4, Ljava/lang/Thread;

    new-instance v5, La/f;

    const/4 v6, 0x0

    invoke-direct {v5, v1, v2, v3, v6}, La/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;ZI)V

    const-string v1, "D4T-NativeInit"

    invoke-direct {v4, v5, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v4}, Ljava/lang/Thread;->start()V

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/d4trainer/adapter/GameSessionBridge;->b(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string v0, "GameSessionBridge.onGameNativeReady caught error"

    invoke-static {v0, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    return-void
.end method

.method public static onGameResume(Landroid/app/Activity;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->rememberGameContext(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_resume_trainer_on

    goto :goto_0

    :cond_resume_trainer_on
    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result v0

    invoke-static {v0}, Lcom/d4trainer/adapter/NativeBridge;->g(Z)V

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->setOnlineBlocked(Z)V

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/adapter/GameSessionBridge;->b(Landroid/content/Context;)V

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.d4trainer.action.GAME_RESUMED"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-static {p0, v0}, Lcom/d4trainer/adapter/GameSessionBridge;->d(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    const-string v0, "GameSessionBridge.onGameResume caught error"

    invoke-static {v0, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method
