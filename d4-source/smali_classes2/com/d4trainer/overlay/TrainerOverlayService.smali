.class public final Lcom/d4trainer/overlay/TrainerOverlayService;
.super Landroid/app/Service;
.source "SourceFile"


# static fields
.field private static volatile menuHostFactory:Ld/m;

.field private static volatile serviceRunning:Z


# instance fields
.field public appHidden:Z

.field private appOpsManager:Landroid/app/AppOpsManager;

.field private foregroundStarted:Z

.field private gameFg:Z

.field private gameSessionActive:Z

.field private lastLandscape:Z

.field private launcherActive:Z

.field private final launcherExitCheck:Ljava/lang/Runnable;

.field private launcherFg:Z

.field private final localBinder:Landroid/os/Binder;

.field private final mainHandler:Landroid/os/Handler;

.field private menuHost:Ld/l;

.field private overlayContext:Landroid/content/Context;

.field private overlayOpListener:Landroid/app/AppOpsManager$OnOpChangedListener;

.field private settings:Lf/a;

.field private toggleParams:Landroid/view/WindowManager$LayoutParams;

.field private toggleView:Ld/a;

.field private windowManager:Landroid/view/WindowManager;


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v0, Landroid/os/Binder;

    invoke-direct {v0}, Landroid/os/Binder;-><init>()V

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->localBinder:Landroid/os/Binder;

    new-instance v0, Lc/p;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Lc/p;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;I)V

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    return-void
.end method

.method public static synthetic a(Lcom/d4trainer/overlay/TrainerOverlayService;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/d4trainer/overlay/TrainerOverlayService;->lambda$registerOverlayOpWatcher$2(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private attachToggleIfNeeded()V
    .locals 8

    const-string v0, "D4T toggle attached at ("

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return-void

    :cond_1
    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    invoke-virtual {v1}, Lf/a;->g()Lg/a;

    move-result-object v1

    new-instance v2, Ld/a;

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    const-string v5, "idle_fade"

    const/4 v6, 0x0

    invoke-virtual {v4, v5, v6}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v4

    invoke-direct {v2, v3, v4, v1}, Ld/a;-><init>(Landroid/content/Context;ZLg/a;)V

    iput-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-static {v1, v2}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result v1

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->lastLandscape:Z

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-static {v2, v3}, La/i;->O(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object v2

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    invoke-virtual {v3, v1}, Lf/a;->h(Z)Ld/g;

    move-result-object v1

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    invoke-virtual {v3}, Ld/a;->b()I

    move-result v3

    iget-object v4, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    iget v4, v4, Ld/a;->i:I

    iget v5, v1, Ld/g;->a:F

    iget v1, v1, Ld/g;->b:F

    invoke-static {v5, v1, v2, v3, v4}, La/i;->q(FFLd/h;II)Ld/f;

    move-result-object v1

    new-instance v2, Landroid/view/WindowManager$LayoutParams;

    const/4 v4, -0x2

    const/16 v5, 0x7f6

    const/4 v3, -0x2

    const/16 v6, 0x108

    const/4 v7, -0x3

    invoke-direct/range {v2 .. v7}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    const v3, 0x800033

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->gravity:I

    iget v3, v1, Ld/f;->a:I

    iput v3, v2, Landroid/view/WindowManager$LayoutParams;->x:I

    iget v1, v1, Ld/f;->b:I

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->y:I

    const-string v4, "D4T_Toggle"

    invoke-virtual {v2, v4}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    const/4 v4, 0x1

    iput v4, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    iget-object v4, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    iput v3, v4, Ld/a;->r:I

    iput v1, v4, Ld/a;->s:I

    new-instance v5, Lc/t;

    invoke-direct {v5, p0}, Lc/t;-><init>(Ljava/lang/Object;)V

    iput-object v5, v4, Ld/a;->g:Lc/t;

    :try_start_0
    iget-object v5, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-interface {v5, v4, v2}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Failed to attach D4T toggle; stopping cleanly"

    invoke-static {v1, v0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    :goto_0
    return-void
.end method

.method public static synthetic b(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->lambda$new$0()V

    return-void
.end method

.method private buildNotification()Landroid/app/Notification;
    .locals 5

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.d4trainer.action.OPEN_MENU"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    const/high16 v2, 0xc000000

    invoke-static {p0, v1, v0, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    new-instance v2, Landroid/app/Notification$Builder;

    const-string v3, "d4t_overlay_channel"

    invoke-direct {v2, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const p0, 0x1080042

    invoke-virtual {v2, p0}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v3, "D4 TRAINER"

    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    const-string v3, "Floating D4T opener active (Single-player offline)"

    invoke-virtual {p0, v3}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p0

    new-instance v1, Landroid/app/Notification$Action$Builder;

    const/4 v3, 0x0

    const-string v4, "Open menu"

    invoke-direct {v1, v3, v4, v0}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v1}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    invoke-virtual {v2}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p0

    return-object p0
.end method

.method public static synthetic c(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->lambda$registerOverlayOpWatcher$1()V

    return-void
.end method

.method private closeMenu()V
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p0, :cond_0

    check-cast p0, Lc/v;

    invoke-virtual {p0}, Lc/v;->g()V

    :cond_0
    return-void
.end method

.method private createNotificationChannel()V
    .locals 0

    return-void
.end method

.method public static synthetic d(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->lambda$onGameProcessDied$3()V

    return-void
.end method

.method private detachToggle()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-interface {v1, v0}, Landroid/view/WindowManager;->removeViewImmediate(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    return-void
.end method

.method public static bridge synthetic e(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/l;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    return-object p0
.end method

.method private ensureForeground()V
    .locals 0

    return-void
.end method

.method private ensureMenuHost()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-nez v0, :cond_0

    sget-object v0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHostFactory:Ld/m;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHostFactory:Ld/m;

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    check-cast v0, Lc/n;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lc/v;

    invoke-direct {v0, p0, v1, v2}, Lc/v;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;Landroid/view/WindowManager;Lf/a;)V

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    :cond_0
    return-void
.end method

.method public static bridge synthetic f(Lcom/d4trainer/overlay/TrainerOverlayService;)Lf/a;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    return-object p0
.end method

.method public static bridge synthetic g(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager$LayoutParams;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    return-object p0
.end method

.method public static bridge synthetic h(Lcom/d4trainer/overlay/TrainerOverlayService;)Ld/a;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    return-object p0
.end method

.method public static bridge synthetic i(Lcom/d4trainer/overlay/TrainerOverlayService;)Landroid/view/WindowManager;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    return-object p0
.end method

.method public static isRunning()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/overlay/TrainerOverlayService;->serviceRunning:Z

    return v0
.end method

.method public static bridge synthetic j(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->closeMenu()V

    return-void
.end method

.method public static bridge synthetic k(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->openMenu()V

    return-void
.end method

.method public static bridge synthetic l(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->safeUpdateToggleLayout()V

    return-void
.end method

.method private synthetic lambda$new$0()V
    .locals 3

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isGameProcessAlive(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    const-wide/16 v1, 0x3a98

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    const-string v0, "Launcher closed without entering :game; stopping overlay service cleanly"

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    :cond_1
    return-void
.end method

.method private lambda$onGameProcessDied$3()V
    .locals 4

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v1, :cond_proceed

    move-object v2, v1

    check-cast v2, Lc/v;

    iget-object v2, v2, Lc/v;->d:La/d;

    iget-object v2, v2, La/d;->f:Landroid/os/IBinder;

    if-eqz v2, :cond_proceed

    invoke-interface {v2}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v2

    if-eqz v2, :cond_proceed

    return-void

    :cond_proceed
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    if-eqz v1, :cond_0

    check-cast v1, Lc/v;

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->invalidateOnlineCache()V

    invoke-static {v1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onGameSessionEnded(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onSessionEnded()V

    iget-object v2, v1, Lc/v;->d:La/d;

    const/4 v3, 0x0

    iput-object v3, v2, La/d;->f:Landroid/os/IBinder;

    iput-boolean v0, v2, La/d;->g:Z

    iput-boolean v0, v2, La/d;->h:Z

    const-string v3, "Launcher (Offline)"

    iput-object v3, v2, La/d;->i:Ljava/lang/String;

    iget-object v2, v1, Lc/v;->f:Lc/G;

    invoke-virtual {v2}, Lc/G;->e()V

    iget-boolean v2, v1, Lc/v;->u:Z

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lc/v;->p()V

    invoke-virtual {v1, v0}, Lc/v;->q(Z)V

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    if-nez v0, :cond_1

    const-string v0, ":game process ended and Launcher is inactive; stopping overlay cleanly"

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    :cond_1
    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4ServiceHelper;->stopForegroundSafe(Landroid/app/Service;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    return-void
.end method

.method private synthetic lambda$registerOverlayOpWatcher$1()V
    .locals 1

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "SYSTEM_ALERT_WINDOW revoked via AppOps; detaching & stopping cleanly"

    invoke-static {v0}, La/i;->M(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    :cond_0
    return-void
.end method

.method private synthetic lambda$registerOverlayOpWatcher$2(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance p2, Lc/p;

    const/4 v0, 0x1

    invoke-direct {p2, p0, v0}, Lc/p;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;I)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method public static bridge synthetic m(Lcom/d4trainer/overlay/TrainerOverlayService;)V
    .locals 0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return-void
.end method

.method private onStartCommandOrig(Landroid/content/Intent;II)I
    .locals 9

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p3

    goto :goto_0

    :cond_0
    move-object p3, p2

    :goto_0
    const-string v0, "com.d4trainer.action.GAME_SESSION_ENDED"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "Launcher (Offline)"

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v0, :cond_3

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p1, :cond_1

    check-cast p1, Lc/v;

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->invalidateOnlineCache()V

    invoke-static {p1}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onGameSessionEnded(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onSessionEnded()V

    iget-object p3, p1, Lc/v;->d:La/d;

    iput-object p2, p3, La/d;->f:Landroid/os/IBinder;

    iput-boolean v2, p3, La/d;->g:Z

    iput-boolean v2, p3, La/d;->h:Z

    iput-object v1, p3, La/d;->i:Ljava/lang/String;

    iget-object p2, p1, Lc/v;->f:Lc/G;

    invoke-virtual {p2}, Lc/G;->e()V

    iget-boolean p2, p1, Lc/v;->u:Z

    if-eqz p2, :cond_1

    invoke-virtual {p1}, Lc/v;->p()V

    invoke-virtual {p1, v2}, Lc/v;->q(Z)V

    :cond_1
    iget-boolean p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    if-nez p1, :cond_2

    const-string p1, ":game session ended cleanly; stopping overlay service"

    invoke-static {p1}, La/i;->p(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return v3

    :cond_2
    iget-boolean p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4ServiceHelper;->stopForegroundSafe(Landroid/app/Service;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    return v3

    :cond_3
    const-string v0, "com.d4trainer.action.LAUNCHER_DESTROYED"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    const-wide/32 p2, 0xafc8

    invoke-virtual {p1, p0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v3

    :cond_4
    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string p1, "SYSTEM_ALERT_WINDOW permission missing; stopping service cleanly"

    invoke-static {p1}, La/i;->M(Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return v3

    :cond_5
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureForeground()V

    const-string v0, "com.d4trainer.action.LAUNCHER_ATTACHED"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    iput-boolean v4, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p1, :cond_6

    check-cast p1, Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-nez p1, :cond_7

    :cond_6
    invoke-virtual {p0, v4}, Lcom/d4trainer/overlay/TrainerOverlayService;->setToggleVisible(Z)V

    :cond_7
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateNotification()V

    return v3

    :cond_8
    const-string v0, "com.d4trainer.action.OPEN_MENU"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-eqz v0, :cond_open_allowed

    return v3

    :cond_open_allowed
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->openMenu()V

    return v3

    :cond_9
    const-string v0, "com.d4trainer.action.CLOSE_MENU"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->closeMenu()V

    return v3

    :cond_a
    const-string v0, "com.d4trainer.action.APPLY_THEME"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    iput-object p2, p1, Lf/a;->c:Lg/a;

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->applyThemeLive()V

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    instance-of p2, p1, Lc/v;

    if-eqz p2, :cond_apply_done

    check-cast p1, Lc/v;

    iget-boolean p2, p1, Lc/v;->v:Z

    if-eqz p2, :cond_apply_done

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lc/v;->t(Z)V

    :cond_apply_done
    return v3

    :cond_b
    const-string v0, "com.d4trainer.action.REGISTER_GAME_SESSION"

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    if-eqz p1, :cond_12

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    iput-boolean v4, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iget-object p3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {p3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p3

    if-eqz p3, :cond_c

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "d4t_game_binder"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getBinder(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object p3

    goto :goto_1

    :cond_c
    move-object p3, p2

    :goto_1
    const-string v0, "d4t_launch_online"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v3, "d4t_launch_mode"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v3, :cond_f

    check-cast v3, Lc/v;

    iget-object v5, v3, Lc/v;->d:La/d;

    iget-object v6, v3, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Lc/p;

    const/4 v8, 0x0

    invoke-direct {v7, v6, v8}, Lc/p;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;I)V

    iget-object v8, v5, La/d;->f:Landroid/os/IBinder;

    iput-object p3, v5, La/d;->f:Landroid/os/IBinder;

    iput-boolean v4, v5, La/d;->g:Z

    iput-boolean v0, v5, La/d;->h:Z

    if-eqz p1, :cond_d

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    move-object v0, p1

    goto :goto_2

    :cond_d
    const-string v0, "Story (Offline)"

    :goto_2
    iput-object v0, v5, La/d;->i:Ljava/lang/String;

    if-eqz p3, :cond_e

    if-eq p3, v8, :cond_e

    :try_start_0
    new-instance v0, La/b;

    invoke-direct {v0, v5, v7}, La/b;-><init>(La/d;Lc/p;)V

    invoke-interface {p3, v0, v2}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    iput-object p2, v5, La/d;->f:Landroid/os/IBinder;

    iput-boolean v2, v5, La/d;->g:Z

    iput-boolean v2, v5, La/d;->h:Z

    iput-object v1, v5, La/d;->i:Ljava/lang/String;

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    invoke-virtual {v7}, Lc/p;->run()V

    const/4 v0, 0x2

    return v0

    :cond_e
    :goto_3
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->invalidateOnlineCache()V

    iget-object p2, v3, Lc/v;->f:Lc/G;

    invoke-virtual {p2}, Lc/G;->e()V

    iget-object p2, v3, Lc/v;->g:Lc/g;

    invoke-static {p2}, Lcom/d4trainer/perf/PerfHudController;->notifyRamMonitorIfNeeded(Lc/g;)V

    invoke-static {v3}, Lcom/d4trainer/plus/GamepadManager;->onSessionConnected(Lc/v;)V

    invoke-static {v3}, Lcom/d4trainer/plus/D4TMenuRegistrar;->syncSpawnSettingsToNative(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->onGameConnected()V

    iget-boolean p2, v3, Lc/v;->u:Z

    if-eqz p2, :cond_f

    invoke-virtual {v3}, Lc/v;->p()V

    invoke-virtual {v3, v2}, Lc/v;->q(Z)V

    :cond_f
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    iget-object p2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p2, :cond_10

    check-cast p2, Lc/v;

    iget-boolean p2, p2, Lc/v;->u:Z

    if-nez p2, :cond_11

    :cond_10
    invoke-virtual {p0, v4}, Lcom/d4trainer/overlay/TrainerOverlayService;->setToggleVisible(Z)V

    :cond_11
    invoke-direct {p0, v2}, Lcom/d4trainer/overlay/TrainerOverlayService;->reclampToggleToSafeArea(Z)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateNotification()V

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p2, "Overlay active over :game session ("

    invoke-direct {p0, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V

    const/4 v0, 0x2

    return v0

    :cond_12
    const-string p1, "com.d4trainer.action.GAME_RESUMED"

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_15

    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->invalidateOnlineCache()V

    iput-boolean v4, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object p2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p1, :cond_13

    check-cast p1, Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-nez p1, :cond_14

    :cond_13
    invoke-virtual {p0, v4}, Lcom/d4trainer/overlay/TrainerOverlayService;->setToggleVisible(Z)V

    :cond_14
    invoke-direct {p0, v2}, Lcom/d4trainer/overlay/TrainerOverlayService;->reclampToggleToSafeArea(Z)V

    const/4 v0, 0x2

    return v0

    :cond_15
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p1, :cond_16

    check-cast p1, Lc/v;

    iget-boolean p1, p1, Lc/v;->u:Z

    if-nez p1, :cond_17

    :cond_16
    invoke-virtual {p0, v4}, Lcom/d4trainer/overlay/TrainerOverlayService;->setToggleVisible(Z)V

    :cond_17
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateNotification()V

    const/4 v0, 0x2

    return v0
.end method

.method private openMenu()V
    .locals 17

    invoke-static/range {p0 .. p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct/range {p0 .. p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return-void

    :cond_0
    invoke-direct/range {p0 .. p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    move-object/from16 v0, p0

    iget-boolean v1, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    if-eqz v1, :cond_fgs_ok

    iget-boolean v1, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    if-nez v1, :cond_fgs_ok

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ServiceHelper;->ensureForeground(Landroid/app/Service;Z)Z

    move-result v1

    iput-boolean v1, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    :cond_fgs_ok
    iget-object v0, v0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v0, :cond_5

    move-object v1, v0

    check-cast v1, Lc/v;

    invoke-static {v1}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onMenuOpening(Lc/v;)V

    iget-boolean v0, v1, Lc/v;->u:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_open_anim_ok

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v3}, Landroid/view/View;->setAlpha(F)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setScaleX(F)V

    invoke-virtual {v0, v3}, Landroid/view/View;->setScaleY(F)V

    :cond_open_anim_ok
    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    iget-boolean v0, v1, Lc/v;->v:Z

    if-eqz v0, :cond_5

    invoke-virtual {v1, v2}, Lc/v;->t(Z)V

    return-void

    :cond_1
    iput-boolean v2, v1, Lc/v;->v:Z

    const-string v0, ""

    iput-object v0, v1, Lc/v;->i:Ljava/lang/String;

    iget-object v3, v1, Lc/v;->f:Lc/G;

    invoke-virtual {v3}, Lc/G;->j()V

    const-string v3, "Menu overlay opened on submenu="

    iget-object v4, v1, Lc/v;->c:Lf/a;

    iget-object v5, v1, Lc/v;->b:Landroid/view/WindowManager;

    if-nez v5, :cond_2

    goto/16 :goto_1

    :cond_2
    iget-object v6, v1, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v6}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v8

    invoke-static {v8, v5}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result v11

    invoke-static {v8, v5}, La/i;->u(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object v10

    invoke-virtual {v4}, Lf/a;->g()Lg/a;

    move-result-object v9

    invoke-virtual {v4}, Lf/a;->e()Ljava/lang/String;

    move-result-object v12

    new-instance v7, Lc/w;

    invoke-direct/range {v7 .. v12}, Lc/w;-><init>(Landroid/content/Context;Lg/a;Ld/h;ZLjava/lang/String;)V

    iput-object v7, v1, Lc/v;->t:Lc/w;

    invoke-virtual {v10}, Ld/h;->b()I

    move-result v7

    iput v7, v1, Lc/v;->x:I

    invoke-virtual {v10}, Ld/h;->a()I

    move-result v7

    iput v7, v1, Lc/v;->y:I

    new-instance v7, Lcom/d4trainer/plus/GamepadOverlayFrame;

    invoke-direct {v7, v8, v1}, Lcom/d4trainer/plus/GamepadOverlayFrame;-><init>(Landroid/content/Context;Lc/v;)V

    iput-object v7, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    const/high16 v9, 0x0

    invoke-virtual {v7, v9}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v7, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    const/4 v9, 0x1

    invoke-virtual {v7, v2}, Landroid/view/View;->setClickable(Z)V

    iget-object v7, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    new-instance v12, Lc/k;

    const/4 v13, 0x2

    invoke-direct {v12, v1, v13}, Lc/k;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v7, v12}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v7, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    new-instance v12, Lc/r;

    invoke-direct {v12, v1}, Lc/r;-><init>(Lc/v;)V

    invoke-virtual {v7, v12}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v7, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v7, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v9}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {v1}, Lc/v;->d()V

    new-instance v7, Lc/m;

    iget-object v12, v1, Lc/v;->t:Lc/w;

    invoke-direct {v7, v8, v12}, Lc/m;-><init>(Landroid/content/Context;Lc/w;)V

    iput-object v7, v1, Lc/v;->m:Lc/m;

    new-instance v12, Lc/t;

    invoke-direct {v12, v1}, Lc/t;-><init>(Ljava/lang/Object;)V

    iput-object v12, v7, Lc/m;->p:Lc/t;

    new-instance v7, Lc/C;

    iget-object v12, v1, Lc/v;->t:Lc/w;

    invoke-direct {v7, v8, v12}, Lc/C;-><init>(Landroid/content/Context;Lc/w;)V

    iput-object v7, v1, Lc/v;->n:Lc/C;

    new-instance v12, Lc/t;

    invoke-direct {v12, v1}, Lc/t;-><init>(Ljava/lang/Object;)V

    iput-object v12, v7, Lc/C;->k:Lc/t;

    new-instance v7, Lc/o;

    iget-object v12, v1, Lc/v;->t:Lc/w;

    invoke-direct {v7, v8, v12}, Lc/o;-><init>(Landroid/content/Context;Lc/w;)V

    iput-object v7, v1, Lc/v;->o:Lc/o;

    const-string v12, "favourites_csv"

    invoke-virtual {v4, v12, v0}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lf/a;->k(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iget-object v12, v7, Lc/o;->G:Ljava/util/HashSet;

    invoke-virtual {v12}, Ljava/util/HashSet;->clear()V

    if-eqz v0, :cond_3

    invoke-interface {v12, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    :cond_3
    invoke-virtual {v7}, Landroid/view/View;->invalidate()V

    iget-object v0, v1, Lc/v;->o:Lc/o;

    new-instance v7, Lc/t;

    invoke-direct {v7, v1}, Lc/t;-><init>(Ljava/lang/Object;)V

    iput-object v7, v0, Lc/o;->E:Lc/t;

    new-instance v0, Lc/l;

    iget-object v7, v1, Lc/v;->t:Lc/w;

    invoke-direct {v0, v8, v7}, Lc/l;-><init>(Landroid/content/Context;Lc/w;)V

    iput-object v0, v1, Lc/v;->p:Lc/l;

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lc/v;->m:Lc/m;

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lc/v;->n:Lc/C;

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lc/v;->o:Lc/o;

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    iget-object v7, v1, Lc/v;->p:Lc/l;

    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v10, v11}, Lc/v;->f(Ld/h;Z)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v0, v7, v11}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Lc/c;

    iget-object v7, v1, Lc/v;->t:Lc/w;

    invoke-direct {v0, v8, v7}, Lc/c;-><init>(Landroid/content/Context;Lc/w;)V

    iput-object v0, v1, Lc/v;->q:Lc/c;

    new-instance v7, Lc/u;

    const/4 v11, 0x3

    invoke-direct {v7, v1, v10, v11}, Lc/u;-><init>(Lc/v;Ljava/lang/Object;I)V

    iput-object v7, v0, Lc/c;->d:Lc/u;

    iget-object v7, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v11, -0x2

    const v12, 0x800055

    invoke-direct {v10, v11, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v11, 0x41800000    # 16.0f

    invoke-static {v6, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    const/high16 v11, 0x41a00000    # 20.0f

    invoke-static {v6, v11}, La/i;->r(Landroid/content/Context;F)I

    move-result v11

    iput v11, v10, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    invoke-virtual {v7, v0, v10}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, v1, Lc/v;->q:Lc/c;

    const-string v7, "classic_nav"

    invoke-virtual {v4, v7, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v7

    const/16 v10, 0x8

    if-eqz v7, :cond_4

    move v7, v2

    goto :goto_0

    :cond_4
    move v7, v10

    :goto_0
    invoke-virtual {v0, v7}, Landroid/view/View;->setVisibility(I)V

    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, v8}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, v1, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v1, Lc/v;->r:Landroid/widget/FrameLayout;

    const/high16 v7, -0x5a000000

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackgroundColor(I)V

    iget-object v0, v1, Lc/v;->r:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v9}, Landroid/view/View;->setClickable(Z)V

    iget-object v0, v1, Lc/v;->r:Landroid/widget/FrameLayout;

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static {v8, v7}, La/i;->r(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v0, v7}, Landroid/view/View;->setElevation(F)V

    iget-object v0, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    iget-object v7, v1, Lc/v;->r:Landroid/widget/FrameLayout;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v2, v1, Lc/v;->w:Z

    new-instance v11, Landroid/view/WindowManager$LayoutParams;

    const/4 v13, -0x2

    const/16 v14, 0x7f6

    const/4 v12, -0x2

    const/16 v15, 0x128

    const/16 v16, -0x3

    invoke-direct/range {v11 .. v16}, Landroid/view/WindowManager$LayoutParams;-><init>(IIIII)V

    iput-object v11, v1, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    const v0, 0x800033

    iput v0, v11, Landroid/view/WindowManager$LayoutParams;->gravity:I

    const-string v0, "D4T_MenuOverlay"

    invoke-virtual {v11, v0}, Landroid/view/WindowManager$LayoutParams;->setTitle(Ljava/lang/CharSequence;)V

    iget-object v0, v1, Lc/v;->s:Landroid/view/WindowManager$LayoutParams;

    iput v9, v0, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    :try_start_0
    iget-object v7, v1, Lc/v;->k:Landroid/widget/FrameLayout;

    invoke-interface {v5, v7, v0}, Landroid/view/ViewManager;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-boolean v9, v1, Lc/v;->u:Z

    invoke-static {v1}, Lcom/d4trainer/plus/GamepadManager;->syncMenuState(Lc/v;)V

    invoke-virtual {v6, v2}, Lcom/d4trainer/overlay/TrainerOverlayService;->setToggleVisible(Z)V

    invoke-virtual {v1}, Lc/v;->p()V

    invoke-virtual {v1, v2}, Lc/v;->q(Z)V

    iget-object v0, v1, Lc/v;->h:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    const-string v3, "Failed to attach menu overlay window"

    invoke-static {v3, v0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Lc/v;->h()V

    :goto_1
    iget-boolean v0, v1, Lc/v;->u:Z

    if-eqz v0, :cond_5

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_5

    const-string v0, "reduce_animations"

    invoke-virtual {v4, v0, v2}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setAlpha(F)V

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    const v2, 0x3f7851ec    # 0.97f

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleX(F)V

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/view/View;->setScaleY(F)V

    iget-object v0, v1, Lc/v;->l:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x6e

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->withLayer()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_5
    return-void
.end method

.method private reclampToggleToSafeArea(Z)V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-static {v0, v1}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-static {v1, v2}, La/i;->O(Landroid/content/Context;Landroid/view/WindowManager;)Ld/h;

    move-result-object v1

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    invoke-virtual {v2}, Ld/a;->b()I

    move-result v2

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    iget v3, v3, Ld/a;->i:I

    if-eqz p1, :cond_1

    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    invoke-virtual {p1, v0}, Lf/a;->h(Z)Ld/g;

    move-result-object p1

    iget v0, p1, Ld/g;->a:F

    iget p1, p1, Ld/g;->b:F

    invoke-static {v0, p1, v1, v2, v3}, La/i;->q(FFLd/h;II)Ld/f;

    move-result-object p1

    goto :goto_0

    :cond_1
    iget-object p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    iget v0, p1, Landroid/view/WindowManager$LayoutParams;->x:I

    iget p1, p1, Landroid/view/WindowManager$LayoutParams;->y:I

    invoke-static {v0, p1, v1, v2, v3}, La/i;->l(IILd/h;II)Ld/f;

    move-result-object p1

    :goto_0
    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    iget v1, p1, Ld/f;->a:I

    iput v1, v0, Landroid/view/WindowManager$LayoutParams;->x:I

    iget p1, p1, Ld/f;->b:I

    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->y:I

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    iput v1, v0, Ld/a;->r:I

    iput p1, v0, Ld/a;->s:I

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->safeUpdateToggleLayout()V

    :cond_2
    :goto_1
    return-void
.end method

.method private registerOverlayOpWatcher()V
    .locals 4

    :try_start_0
    const-string v0, "appops"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/AppOpsManager;

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appOpsManager:Landroid/app/AppOpsManager;

    if-eqz v0, :cond_0

    new-instance v1, Ld/k;

    invoke-direct {v1, p0}, Ld/k;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;)V

    iput-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayOpListener:Landroid/app/AppOpsManager$OnOpChangedListener;

    const-string v1, "android:system_alert_window"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayOpListener:Landroid/app/AppOpsManager$OnOpChangedListener;

    invoke-virtual {v0, v1, v2, v3}, Landroid/app/AppOpsManager;->startWatchingMode(Ljava/lang/String;Ljava/lang/String;Landroid/app/AppOpsManager$OnOpChangedListener;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "AppOps watcher unavailable on this ROM: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, La/i;->M(Ljava/lang/String;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayOpListener:Landroid/app/AppOpsManager$OnOpChangedListener;

    :cond_0
    return-void
.end method

.method private restoreOverlaysIfSaved()V
    .locals 4

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    if-nez v0, :cond_1

    return-void

    :cond_1
    const/4 v1, 0x0

    const-string v2, "hud_fps_ram"

    invoke-virtual {v0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    return-void

    :cond_2
    const-string v2, "hud_clock_mode"

    const-string v3, "OFF"

    invoke-virtual {v0, v2, v3}, Lf/a;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    return-void

    :cond_3
    const-string v2, "speedo_enabled"

    invoke-virtual {v0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_speedo_chk

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    return-void

    :cond_speedo_chk
    const-string v2, "nos_enabled"

    invoke-virtual {v0, v2, v1}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_nos_chk

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    return-void

    :cond_nos_chk
    iget-object v0, v0, Lf/a;->a:Landroid/content/SharedPreferences;

    const-string v2, "speedo_mode"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->ensureMenuHost()V

    :cond_4
    return-void
.end method

.method private safeUpdateToggleLayout()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v1, :cond_1

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    if-nez v2, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    invoke-interface {v2, v0, v1}, Landroid/view/ViewManager;->updateViewLayout(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v0

    const-string v1, "Overlay layout update failed (permission may be revoked)"

    invoke-static {v1, v0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    :cond_1
    :goto_0
    return-void
.end method

.method public static sendAction(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_0
    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4ServiceHelper;->startServiceSafe(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "sendAction skipped ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static setMenuHostFactory(Ld/m;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHostFactory:Ld/m;

    return-void
.end method

.method public static startOverlay(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p0, "startOverlay skipped: SYSTEM_ALERT_WINDOW not granted"

    invoke-static {p0}, La/i;->M(Ljava/lang/String;)V

    return-void

    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.d4trainer.action.START_OVERLAY"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    :try_start_0
    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4ServiceHelper;->startServiceSafe(Landroid/content/Context;Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p0

    const-string v0, "Failed to start TrainerOverlayService"

    invoke-static {v0, p0}, La/i;->s(Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_0
    return-void
.end method

.method private teardownAndStop()V
    .locals 3

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->flushPendingPrefs(Z)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->unregisterOverlayOpWatcher()V

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    if-eqz v1, :cond_no_mh

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_no_mh
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v0, :cond_0

    check-cast v0, Lc/v;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onTrainerDestroy(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onTrainerDestroy()V

    invoke-virtual {v0}, Lc/v;->h()V

    iget-object v1, v0, Lc/v;->g:Lc/g;

    invoke-virtual {v1}, Lc/g;->a()V

    iget-object v0, v0, Lc/v;->e:Le/i;

    iput-object v2, v0, Le/i;->c:Ljava/util/ArrayList;

    iput-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    :cond_0
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->detachToggle()V

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_1

    const v1, 0xd470

    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    sput-boolean v0, Lcom/d4trainer/overlay/TrainerOverlayService;->serviceRunning:Z

    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void
.end method

.method private unregisterOverlayOpWatcher()V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appOpsManager:Landroid/app/AppOpsManager;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayOpListener:Landroid/app/AppOpsManager$OnOpChangedListener;

    if-eqz v1, :cond_0

    :try_start_0
    invoke-virtual {v0, v1}, Landroid/app/AppOpsManager;->stopWatchingMode(Landroid/app/AppOpsManager$OnOpChangedListener;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayOpListener:Landroid/app/AppOpsManager$OnOpChangedListener;

    return-void
.end method

.method private updateNotification()V
    .locals 0

    return-void
.end method


# virtual methods
.method public applyThemeLive()V
    .locals 5

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v0

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleParams:Landroid/view/WindowManager$LayoutParams;

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    const-string v3, "idle_fade"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Lf/a;->b(Ljava/lang/String;Z)Z

    move-result v2

    invoke-virtual {v1, v0, v2}, Ld/a;->a(Lg/a;Z)V

    invoke-direct {p0, v4}, Lcom/d4trainer/overlay/TrainerOverlayService;->reclampToggleToSafeArea(Z)V

    :cond_0
    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p0, :cond_2

    check-cast p0, Lc/v;

    iget-object v0, p0, Lc/v;->c:Lf/a;

    invoke-virtual {v0}, Lf/a;->g()Lg/a;

    move-result-object v0

    iget-object v1, p0, Lc/v;->g:Lc/g;

    iput-object v0, v1, Lc/g;->i:Lg/a;

    iget-object v1, v1, Lc/g;->e:Lc/f;

    if-eqz v1, :cond_1

    invoke-virtual {v1, v0}, Lc/f;->a(Lg/a;)V

    :cond_1
    iget-object v0, p0, Lc/v;->f:Lc/G;

    invoke-virtual {v0}, Lc/G;->j()V

    iget-boolean v0, p0, Lc/v;->u:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lc/v;->e()V

    :cond_2
    return-void
.end method

.method public getOverlayContext()Landroid/content/Context;
    .locals 1

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    return-object p0
.end method

.method public getSettings()Lf/a;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    return-object p0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->localBinder:Landroid/os/Binder;

    return-object p0
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    invoke-super {p0, p1}, Landroid/app/Service;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getOverlayContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-static {p1, v0}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result p1

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->lastLandscape:Z

    if-eq p1, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-boolean p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->lastLandscape:Z

    invoke-direct {p0, v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->reclampToggleToSafeArea(Z)V

    iget-object p0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz p0, :cond_3

    check-cast p0, Lc/v;

    iget-object p1, p0, Lc/v;->g:Lc/g;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lc/g;->d()V

    :cond_2
    invoke-static {}, Lcom/d4trainer/plus/NitroSpeedoHud;->onConfigChanged()V
    iget-boolean p1, p0, Lc/v;->u:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz p1, :cond_3

    invoke-virtual {p0}, Lc/v;->e()V

    iget-object p1, p0, Lc/v;->k:Landroid/widget/FrameLayout;

    new-instance v0, Lc/q;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1}, Lc/q;-><init>(Lc/v;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method

.method public onCreate()V
    .locals 3

    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    invoke-static {p0}, La/i;->y(Landroid/content/ContextWrapper;)V

    new-instance v0, Lc/n;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->setMenuHostFactory(Ld/m;)V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/overlay/TrainerOverlayService;->serviceRunning:Z

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1f

    if-lt v0, v1, :cond_1

    :try_start_0
    const-string v0, "display"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/display/DisplayManager;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/hardware/display/DisplayManager;->getDisplay(I)Landroid/view/Display;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, v0}, Landroid/content/Context;->createDisplayContext(Landroid/view/Display;)Landroid/content/Context;

    move-result-object v0

    const/16 v2, 0x7f6

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->createWindowContext(ILandroid/os/Bundle;)Landroid/content/Context;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_1
    move-object v0, p0

    :goto_1
    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayContext:Landroid/content/Context;

    const-string v1, "window"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    if-nez v0, :cond_2

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    :cond_2
    invoke-static {p0}, Lf/a;->a(Landroid/content/Context;)Lf/a;

    move-result-object v0

    iput-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->settings:Lf/a;

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->overlayContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->windowManager:Landroid/view/WindowManager;

    invoke-static {v0, v1}, La/i;->z(Landroid/content/Context;Landroid/view/WindowManager;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->lastLandscape:Z

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->registerOverlayOpWatcher()V

    const-string p0, "TrainerOverlayService created"

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 3

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/d4trainer/perf/PerfRuntime;->flushPendingPrefs(Z)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->unregisterOverlayOpWatcher()V

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    const/4 v1, 0x0

    if-eqz v0, :cond_no_mh

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_no_mh
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v0, :cond_0

    check-cast v0, Lc/v;

    invoke-static {v0}, Lcom/d4trainer/bodyguard/BodyguardPanel;->onTrainerDestroy(Lc/v;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TMenuRegistrar;->onTrainerDestroy()V

    invoke-virtual {v0}, Lc/v;->h()V

    iget-object v2, v0, Lc/v;->g:Lc/g;

    invoke-virtual {v2}, Lc/g;->a()V

    iget-object v0, v0, Lc/v;->e:Le/i;

    iput-object v1, v0, Le/i;->c:Ljava/util/ArrayList;

    iput-object v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    :cond_0
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->detachToggle()V

    const/4 v0, 0x1

    :try_start_0
    invoke-virtual {p0, v0}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    if-eqz v0, :cond_1

    const v2, 0xd470

    invoke-virtual {v0, v2}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_1
    .catch Ljava/lang/Throwable; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    sput-boolean v0, Lcom/d4trainer/overlay/TrainerOverlayService;->serviceRunning:Z

    const-string v0, "TrainerOverlayService destroyed"

    invoke-static {v0}, La/i;->p(Ljava/lang/String;)V

    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onGameProcessDied()V
    .locals 3

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    new-instance v1, Lc/p;

    const/4 v2, 0x2

    invoke-direct {v1, p0, v2}, Lc/p;-><init>(Lcom/d4trainer/overlay/TrainerOverlayService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 4

    if-nez p1, :cond_has_intent

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isGameProcessAlive(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_null_game_alive

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    const/4 v0, 0x2

    return v0

    :cond_null_game_alive
    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_null_perm_ok

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    const/4 v0, 0x2

    return v0

    :cond_null_perm_ok
    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    invoke-static {p0, v0}, Lcom/d4trainer/plus/D4ServiceHelper;->ensureForeground(Landroid/app/Service;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {v3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->restoreOverlaysIfSaved()V

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    const/4 v0, 0x2

    return v0

    :cond_has_intent
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.d4trainer.action.STOP_OVERLAY"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_not_stop

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    const/4 v0, 0x2

    return v0

    :cond_not_stop
    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_trainer_svc_on

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    const/4 v0, 0x2

    return v0

    :cond_trainer_svc_on
    iget-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    invoke-static {p0, p1, v1}, Lcom/d4trainer/plus/D4ServiceHelper;->ensureForegroundIfNeeded(Landroid/app/Service;Landroid/content/Intent;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->foregroundStarted:Z

    if-eqz v0, :cond_9

    const/4 v1, 0x1

    const/4 v2, 0x0

    const-string v3, "com.d4trainer.action.LAUNCHER_FG"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherActive:Z

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {v3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->restoreOverlaysIfSaved()V

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    const/4 v0, 0x2

    return v0

    :cond_0
    const-string v3, "com.d4trainer.action.LAUNCHER_BG"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    const/4 v0, 0x2

    return v0

    :cond_1
    const-string v3, "com.d4trainer.action.GAME_FG"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->mainHandler:Landroid/os/Handler;

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherExitCheck:Ljava/lang/Runnable;

    invoke-virtual {v3, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->attachToggleIfNeeded()V

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->restoreOverlaysIfSaved()V

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    const/4 v0, 0x2

    return v0

    :cond_2
    const-string v3, "com.d4trainer.action.GAME_BG"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    const/4 v0, 0x2

    return v0

    :cond_3
    const-string v3, "com.d4trainer.action.LAUNCHER_ATTACHED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v3, "com.d4trainer.action.START_OVERLAY"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    :cond_4
    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    goto :goto_1

    :cond_5
    const-string v3, "com.d4trainer.action.REGISTER_GAME_SESSION"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "com.d4trainer.action.GAME_RESUMED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    :cond_6
    iput-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    goto :goto_1

    :cond_7
    const-string v3, "com.d4trainer.action.LAUNCHER_DESTROYED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    goto :goto_0

    :cond_8
    const-string v3, "com.d4trainer.action.GAME_SESSION_ENDED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    iput-boolean v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    :goto_0
    invoke-direct {p0, p1, p2, p3}, Lcom/d4trainer/overlay/TrainerOverlayService;->onStartCommandOrig(Landroid/content/Intent;II)I

    move-result v0

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    return v0

    :goto_1
    invoke-direct {p0, p1, p2, p3}, Lcom/d4trainer/overlay/TrainerOverlayService;->onStartCommandOrig(Landroid/content/Intent;II)I

    move-result v0

    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->restoreOverlaysIfSaved()V

    invoke-virtual {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->updateAppVisibility()V

    return v0

    :cond_9
    invoke-direct {p0, p1, p2, p3}, Lcom/d4trainer/overlay/TrainerOverlayService;->onStartCommandOrig(Landroid/content/Intent;II)I

    move-result v0

    return v0
.end method

.method public onTaskRemoved(Landroid/content/Intent;)V
    .locals 0

    invoke-super {p0, p1}, Landroid/app/Service;->onTaskRemoved(Landroid/content/Intent;)V

    iget-boolean p1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameSessionActive:Z

    if-eqz p1, :cond_1

    invoke-static {p0}, Ld/e;->a(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    invoke-direct {p0}, Lcom/d4trainer/overlay/TrainerOverlayService;->teardownAndStop()V

    return-void
.end method

.method public onTrimMemory(I)V
    .locals 3

    invoke-super {p0, p1}, Landroid/app/Service;->onTrimMemory(I)V

    invoke-static {p1}, Lcom/d4trainer/perf/PerfRuntime;->onTrimMemory(I)V

    const/16 v0, 0xf

    if-lt p1, v0, :cond_2

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v0, :cond_2

    check-cast v0, Lc/v;

    iget-boolean v1, v0, Lc/v;->u:Z

    if-nez v1, :cond_0

    iget-object v1, v0, Lc/v;->e:Le/i;

    const/4 v2, 0x0

    iput-object v2, v1, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_0
    iget-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-eqz v1, :cond_2

    const/16 v1, 0x50

    if-lt p1, v1, :cond_2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Low memory trim ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "): releasing hidden menu views"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, La/i;->p(Ljava/lang/String;)V

    iget-object v1, v0, Lc/v;->e:Le/i;

    const/4 v2, 0x0

    iput-object v2, v1, Le/i;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lc/v;->h()V

    :cond_2
    return-void
.end method

.method public setToggleVisible(Z)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v0, :cond_1

    if-eqz p1, :cond_0

    iget-boolean v1, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/16 v1, 0x8

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    return-void
.end method

.method public updateAppVisibility()V
    .locals 5

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->launcherFg:Z

    if-nez v0, :cond_3

    iget-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->gameFg:Z

    if-nez v0, :cond_3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->onAppHiddenChanged(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->onAppHiddenChanged(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->onAppHiddenChanged(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->onAppHiddenChanged(Z)V

    const/16 v1, 0x8

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_0
    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v2, :cond_8

    check-cast v2, Lc/v;

    iget-object v3, v2, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Lc/v;->u(Z)V

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_1
    iget-object v2, v2, Lc/v;->g:Lc/g;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lc/g;->f()V

    iget-object v3, v2, Lc/g;->e:Lc/f;

    if-eqz v3, :cond_2

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2
    iget-object v3, v2, Lc/g;->z:Lc/f;

    if-eqz v3, :cond_8

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_3
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->appHidden:Z

    invoke-static {v0}, Lcom/d4trainer/plus/NitroSpeedoHud;->onAppHiddenChanged(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/TouchControlHud;->onAppHiddenChanged(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/VehicleDoorsOverlay;->onAppHiddenChanged(Z)V

    invoke-static {v0}, Lcom/d4trainer/plus/TrainerUiStyle;->onAppHiddenChanged(Z)V

    const/16 v1, 0x8

    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->menuHost:Ld/l;

    if-eqz v2, :cond_7

    check-cast v2, Lc/v;

    iget-boolean v3, v2, Lc/v;->u:Z

    if-eqz v3, :cond_4

    iget-object v3, v2, Lc/v;->k:Landroid/widget/FrameLayout;

    if-eqz v3, :cond_4

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v3, :cond_5

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    :cond_4
    iget-object v3, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v3, :cond_5

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_5
    :goto_0
    iget-object v2, v2, Lc/v;->g:Lc/g;

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lc/g;->f()V

    iget-object v3, v2, Lc/g;->e:Lc/f;

    if-eqz v3, :cond_6

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_6
    iget-object v3, v2, Lc/g;->z:Lc/f;

    if-eqz v3, :cond_8

    iget v4, v2, Lc/g;->s:I

    if-eqz v4, :cond_8

    iget v4, v2, Lc/g;->t:I

    if-ltz v4, :cond_8

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_7
    iget-object v2, p0, Lcom/d4trainer/overlay/TrainerOverlayService;->toggleView:Ld/a;

    if-eqz v2, :cond_8

    invoke-virtual {v2, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_8
    return-void
.end method
