.class public final Lcom/d4trainer/plus/D4ServiceHelper;
.super Ljava/lang/Object;
.source "D4ServiceHelper.java"


# static fields
.field private static final ACTION_STOP_OVERLAY:Ljava/lang/String; = "com.d4trainer.action.STOP_OVERLAY"

.field private static final CHANNEL_ID:Ljava/lang/String; = "d4t_overlay_channel"

.field private static final EXTRA_FGS:Ljava/lang/String; = "d4t_fgs"

.field private static final LAUNCHER_CONN:Landroid/content/ServiceConnection;

.field private static final MAIN:Landroid/os/Handler;

.field private static final NOTIF_ID:I = 0xd470

.field private static final PREF_LAUNCHER:Ljava/lang/String; = "launcher"

.field private static final PREF_TRAINER_ENABLED:Ljava/lang/String; = "d4t_trainer_enabled"

.field private static final RECONNECT_DELAYS_MS:[J

.field private static final RECONNECT_TASK:Ljava/lang/Runnable;

.field private static final TAG:Ljava/lang/String; = "D4ServiceHelper"

.field private static final TRAINER_ENABLED_FILE:Ljava/lang/String; = "d4t_trainer_enabled.txt"

.field private static volatile sGameAppContext:Landroid/content/Context;

.field private static volatile sGameForeground:Z

.field private static volatile sLastRegisterMs:J

.field private static volatile sLauncherBound:Z

.field private static sReconnectAttempt:I

.field private static volatile sTrainerCachedVal:Z

.field private static volatile sTrainerFileMtime:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetRECONNECT_DELAYS_MS()[J
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_DELAYS_MS:[J

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsGameAppContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameAppContext:Landroid/content/Context;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsGameForeground()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsReconnectAttempt()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/D4ServiceHelper;->sReconnectAttempt:I

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsLauncherBound(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/D4ServiceHelper;->sLauncherBound:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsReconnectAttempt(I)V
    .locals 0

    sput p0, Lcom/d4trainer/plus/D4ServiceHelper;->sReconnectAttempt:I

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x4

    new-array v0, v0, [J

    fill-array-data v0, :array_0

    sput-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_DELAYS_MS:[J

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->MAIN:Landroid/os/Handler;

    const-wide/high16 v0, -0x8000000000000000L

    sput-wide v0, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerFileMtime:J

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerCachedVal:Z

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sLauncherBound:Z

    sput-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/D4ServiceHelper;->sLastRegisterMs:J

    sput v0, Lcom/d4trainer/plus/D4ServiceHelper;->sReconnectAttempt:I

    new-instance v0, Lcom/d4trainer/plus/D4ServiceHelper$1;

    invoke-direct {v0}, Lcom/d4trainer/plus/D4ServiceHelper$1;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_TASK:Ljava/lang/Runnable;

    new-instance v0, Lcom/d4trainer/plus/D4ServiceHelper$2;

    invoke-direct {v0}, Lcom/d4trainer/plus/D4ServiceHelper$2;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->LAUNCHER_CONN:Landroid/content/ServiceConnection;

    return-void

    :array_0
    .array-data 8
        0x3e8
        0x9c4
        0x1388
        0x2710
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static bindFromLauncher(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :cond_1

    sget-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sLauncherBound:Z

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v1, Lcom/d4trainer/plus/D4ServiceHelper;->LAUNCHER_CONN:Landroid/content/ServiceConnection;

    const/16 v2, 0x41

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    move-result p0

    sput-boolean p0, Lcom/d4trainer/plus/D4ServiceHelper;->sLauncherBound:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "bindFromLauncher failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "D4ServiceHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_0
    return-void

    :cond_1
    :goto_1
    return-void
.end method

.method public static ensureForeground(Landroid/app/Service;Z)Z
    .locals 5

    if-nez p0, :cond_0

    return p1

    :cond_0
    const/4 v0, 0x1

    if-eqz p1, :cond_1

    return v0

    :cond_1
    nop

    const/4 p1, 0x0

    :try_start_0
    const-string v1, "notification"

    invoke-virtual {p0, v1}, Landroid/app/Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v2, "d4t_overlay_channel"

    if-eqz v1, :cond_2

    :try_start_1
    invoke-virtual {v1, v2}, Landroid/app/NotificationManager;->getNotificationChannel(Ljava/lang/String;)Landroid/app/NotificationChannel;

    move-result-object v3

    if-nez v3, :cond_2

    new-instance v3, Landroid/app/NotificationChannel;

    const-string v4, "D4 Trainer Overlay"

    invoke-direct {v3, v2, v4, v0}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    invoke-virtual {v3, p1}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    const/4 v4, 0x0

    invoke-virtual {v3, v4, v4}, Landroid/app/NotificationChannel;->setSound(Landroid/net/Uri;Landroid/media/AudioAttributes;)V

    invoke-virtual {v3, p1}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    invoke-virtual {v1, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "com.d4trainer.action.OPEN_MENU"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    nop

    nop

    const/high16 v3, 0xc000000

    invoke-static {p0, v0, v1, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    nop

    new-instance v3, Landroid/app/Notification$Builder;

    invoke-direct {v3, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x1080042

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "D4 TRAINER"

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    const-string v4, "Overlay active (Single-player)"
    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->syncFromDisk(Landroid/content/Context;)V
    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->trExact(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    invoke-virtual {v3}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x22

    const v4, 0xd470

    if-lt v2, v3, :cond_3

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v4, v1, v2}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_0

    :cond_3
    invoke-virtual {p0, v4, v1}, Landroid/app/Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_0
    return v0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ensureForeground skipped: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "D4ServiceHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return p1
.end method

.method public static ensureForegroundIfNeeded(Landroid/app/Service;Landroid/content/Intent;Z)Z
    .locals 3

    if-nez p0, :cond_0

    return p2

    :cond_0
    const/4 v0, 0x1

    if-eqz p2, :cond_1

    return v0

    :cond_1
    const/4 p2, 0x0

    if-nez p1, :cond_2

    return p2

    :cond_2
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    const-string v2, "d4t_fgs"

    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-nez p1, :cond_4

    invoke-static {v1}, Lcom/d4trainer/plus/D4ServiceHelper;->isActiveGameFgsAction(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "com.d4trainer.action.OPEN_MENU"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isGameProcessAlive(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_3

    goto :goto_0

    :cond_3
    move v0, p2

    goto :goto_1

    :cond_4
    :goto_0
    nop

    :goto_1
    if-nez v0, :cond_5

    return p2

    :cond_5
    invoke-static {p0, p2}, Lcom/d4trainer/plus/D4ServiceHelper;->ensureForeground(Landroid/app/Service;Z)Z

    move-result p0

    return p0
.end method

.method private static isActiveGameFgsAction(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "com.d4trainer.action.REGISTER_GAME_SESSION"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.GAME_FG"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.GAME_RESUMED"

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

.method private static isForegroundStartAction(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "com.d4trainer.action.LAUNCHER_ATTACHED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.REGISTER_GAME_SESSION"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.GAME_RESUMED"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.START_OVERLAY"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.OPEN_MENU"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.LAUNCHER_FG"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "com.d4trainer.action.GAME_FG"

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

.method public static isGameProcessAlive(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ":game"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget-object v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_4
    nop

    return v0
.end method

.method public static isTrainerEnabled(Landroid/content/Context;)Z
    .locals 8

    const-string v0, "d4t_trainer_enabled"

    const/4 v1, 0x1

    if-nez p0, :cond_0

    return v1

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    new-instance v3, Ljava/io/File;

    const-string v4, "d4t_trainer_enabled.txt"

    invoke-direct {v3, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    sget-wide v6, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerFileMtime:J

    cmp-long v2, v4, v6

    if-nez v2, :cond_1

    const-wide/16 v6, 0x0

    cmp-long v2, v4, v6

    if-eqz v2, :cond_1

    sget-boolean p0, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerCachedVal:Z

    return p0

    :cond_1
    invoke-static {v3, v1}, Lcom/d4trainer/plus/D4ServiceHelper;->readToggleMarkerFile(Ljava/io/File;Z)Z

    move-result v2

    sput-boolean v2, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerCachedVal:Z

    sput-wide v4, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerFileMtime:J
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :catchall_0
    move-exception v2

    :cond_2
    nop

    :try_start_1
    const-string v2, "launcher"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return p0

    :catchall_1
    move-exception p0

    :cond_3
    nop

    return v1
.end method

.method public static isTrainerEnabledFromDir(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "d4t_trainer_enabled.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-static {v1, v0}, Lcom/d4trainer/plus/D4ServiceHelper;->readToggleMarkerFile(Ljava/io/File;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0

    :cond_2
    :goto_0
    return v0
.end method

.method public static isTrainerProcessAlive(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "activity"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    if-nez v1, :cond_1

    return v0

    :cond_1
    invoke-virtual {v1}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v1

    if-nez v1, :cond_2

    return v0

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, ":trainer"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager$RunningAppProcessInfo;

    iget-object v2, v2, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_4
    nop

    return v0
.end method

.method public static onBindingDied(Landroid/content/ServiceConnection;)V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    if-eqz p0, :cond_0

    :try_start_0
    invoke-virtual {v0, p0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :cond_0
    :goto_1
    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->scheduleReconnect()V

    return-void
.end method

.method public static onServiceConnectedReRegister()V
    .locals 5

    const/4 v0, 0x1

    sput-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/D4ServiceHelper;->sReconnectAttempt:I

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->MAIN:Landroid/os/Handler;

    sget-object v1, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_TASK:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameAppContext:Landroid/content/Context;

    if-eqz v0, :cond_0

    sget-boolean v1, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-eqz v1, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    sget-wide v3, Lcom/d4trainer/plus/D4ServiceHelper;->sLastRegisterMs:J

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x320

    cmp-long v1, v1, v3

    if-lez v1, :cond_0

    :try_start_0
    invoke-static {v0}, Lcom/d4trainer/adapter/GameSessionBridge;->b(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    const-string v1, "D4ServiceHelper"

    const-string v2, "re-register onServiceConnected failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_0
    :goto_0
    return-void
.end method

.method public static onServiceDisconnected()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->c:Z

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->scheduleReconnect()V

    return-void
.end method

.method private static readToggleMarkerFile(Ljava/io/File;Z)Z
    .locals 2

    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_0
    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileInputStream;->read()I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_3

    const/16 v1, 0x30

    if-ne p0, v1, :cond_1

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    const/4 p0, 0x0

    return p0

    :cond_1
    const/16 v1, 0x31

    if-ne p0, v1, :cond_2

    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    const/4 p0, 0x1

    return p0

    :cond_2
    const/16 v1, 0x20

    if-le p0, v1, :cond_0

    :cond_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :goto_1
    return p1
.end method

.method public static rememberGameContext(Landroid/content/Context;)V
    .locals 0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameAppContext:Landroid/content/Context;

    const/4 p0, 0x1

    sput-boolean p0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    :cond_0
    return-void
.end method

.method private static resetLauncherFgFlag()V
    .locals 3

    :try_start_0
    const-string v0, "com.d4trainer.perf.PerfRuntime"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "sLauncherFgSent"

    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    const/4 v1, 0x0

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Field;->setBoolean(Ljava/lang/Object;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    return-void
.end method

.method private static scheduleReconnect()V
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameAppContext:Landroid/content/Context;

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/d4trainer/adapter/GameSessionBridge;->b:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget v0, Lcom/d4trainer/plus/D4ServiceHelper;->sReconnectAttempt:I

    sget-object v1, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_DELAYS_MS:[J

    array-length v1, v1

    add-int/lit8 v1, v1, -0x1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/D4ServiceHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_TASK:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    sget-object v1, Lcom/d4trainer/plus/D4ServiceHelper;->MAIN:Landroid/os/Handler;

    sget-object v2, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_TASK:Ljava/lang/Runnable;

    sget-object v3, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_DELAYS_MS:[J

    aget-wide v3, v3, v0

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method public static setTrainerEnabled(Landroid/app/Activity;Z)Z
    .locals 2

    if-nez p0, :cond_0

    return p1

    :cond_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    move-object v0, p0

    :cond_1
    invoke-static {v0, p1}, Lcom/d4trainer/plus/D4ServiceHelper;->writeTrainerEnabledMarker(Landroid/content/Context;Z)V

    invoke-static {}, Lcom/d4trainer/plus/D4ServiceHelper;->resetLauncherFgFlag()V

    if-nez p1, :cond_4

    invoke-static {v0}, Lcom/d4trainer/plus/D4ServiceHelper;->unbindFromLauncher(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerProcessAlive(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_2

    :try_start_0
    new-instance p0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {p0, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "com.d4trainer.action.STOP_OVERLAY"

    invoke-virtual {p0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v0, p0}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    :cond_2
    :try_start_1
    new-instance p0, Landroid/content/Intent;

    const-class v1, Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-direct {p0, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, p0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    nop

    :try_start_2
    const-string p0, "notification"

    invoke-virtual {v0, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    if-eqz p0, :cond_3

    const v0, 0xd470

    invoke-virtual {p0, v0}, Landroid/app/NotificationManager;->cancel(I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :cond_3
    :goto_2
    goto :goto_3

    :cond_4
    const/4 v0, 0x0

    :try_start_3
    sput-boolean v0, Lcom/d4trainer/core/D4TBootstrap;->b:Z

    invoke-static {p0}, Lcom/d4trainer/core/D4TBootstrap;->onLauncherResume(Landroid/app/Activity;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Re-enabling Trainer overlay failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "D4ServiceHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_3
    return p1
.end method

.method public static startServiceSafe(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 5

    if-eqz p0, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "com.d4trainer.action.STOP_OVERLAY"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const-string v1, "com.d4trainer.action.REGISTER_GAME_SESSION"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    sput-boolean v2, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/d4trainer/plus/D4ServiceHelper;->sLastRegisterMs:J

    goto :goto_1

    :cond_2
    const-string v1, "com.d4trainer.action.GAME_FG"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "com.d4trainer.action.GAME_RESUMED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_0

    :cond_3
    const-string v1, "com.d4trainer.action.GAME_BG"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "com.d4trainer.action.GAME_SESSION_ENDED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    :cond_4
    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    sget-object v1, Lcom/d4trainer/plus/D4ServiceHelper;->MAIN:Landroid/os/Handler;

    sget-object v3, Lcom/d4trainer/plus/D4ServiceHelper;->RECONNECT_TASK:Ljava/lang/Runnable;

    invoke-virtual {v1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    goto :goto_1

    :cond_5
    :goto_0
    sput-boolean v2, Lcom/d4trainer/plus/D4ServiceHelper;->sGameForeground:Z

    :cond_6
    :goto_1
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v1

    invoke-static {v0}, Lcom/d4trainer/plus/D4ServiceHelper;->isForegroundStartAction(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    :try_start_1
    const-string v0, "d4t_fgs"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    invoke-virtual {p0, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "startForegroundService fallback skipped: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "D4ServiceHelper"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_7
    :goto_2
    return-void

    :cond_8
    :goto_3
    return-void
.end method

.method public static stopForegroundSafe(Landroid/app/Service;Z)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    nop

    const/4 p1, 0x1

    :try_start_0
    invoke-virtual {p0, p1}, Landroid/app/Service;->stopForeground(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return v0

    :cond_1
    :goto_1
    return v0
.end method

.method public static unbindFromLauncher(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_2

    sget-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sLauncherBound:Z

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/D4ServiceHelper;->sLauncherBound:Z

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    move-object p0, v0

    :goto_0
    sget-object v0, Lcom/d4trainer/plus/D4ServiceHelper;->LAUNCHER_CONN:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    nop

    return-void

    :cond_2
    :goto_2
    return-void
.end method

.method private static writeTrainerEnabledMarker(Landroid/content/Context;Z)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "d4t_trainer_enabled.txt"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v2, Ljava/io/File;

    const-string v3, "d4t_trainer_enabled.txt.tmp"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p1, :cond_2

    const-string v0, "1"

    goto :goto_0

    :cond_2
    const-string v0, "0"

    :goto_0
    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_3

    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    invoke-virtual {v3, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    :catchall_0
    move-exception v0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v0

    :cond_3
    :goto_2
    sput-boolean p1, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerCachedVal:Z

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    sput-wide v0, Lcom/d4trainer/plus/D4ServiceHelper;->sTrainerFileMtime:J
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_4

    :catchall_2
    move-exception v0

    :try_start_7
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v1

    :try_start_8
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :cond_4
    :goto_4
    goto :goto_5

    :catchall_4
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "writeTrainerEnabledMarker failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "D4ServiceHelper"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_5
    :try_start_9
    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "d4t_trainer_enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception p0

    :cond_5
    :goto_6
    nop

    return-void
.end method
