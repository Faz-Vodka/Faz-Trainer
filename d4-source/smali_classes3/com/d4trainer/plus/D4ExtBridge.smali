.class public final Lcom/d4trainer/plus/D4ExtBridge;
.super Ljava/lang/Object;
.source "D4ExtBridge.java"


# static fields
.field public static final GP_CB_IFACE:Ljava/lang/String; = "com.d4trainer.IGamepadCallback"

.field public static final GP_CB_TX_EVENT:I = 0x1

.field public static final IFACE:Ljava/lang/String; = "com.d4trainer.IGameSession"

.field private static final MOD_POOL_FILE_NAME:Ljava/lang/String; = "d4t_mod_pool_limit.txt"

.field public static final MOD_POOL_PREF_KEY:Ljava/lang/String; = "modPoolLimit"

.field private static final ONLINE_BLOCKED_REPLY:Ljava/lang/String; = "-3|Disabled in Online session (SP-only)"

.field private static final PREF_LAUNCHER:Ljava/lang/String; = "launcher"

.field private static final TAG:Ljava/lang/String; = "D4ExtBridge"

.field public static final TX_EXEC_SYNC:I = 0x66

.field public static final TX_REGISTER_GAMEPAD_CB:I = 0x68

.field public static final TX_SET_ASPECT:I = 0x67

.field public static final TX_SET_GAMEPAD_CONFIG:I = 0x69

.field public static final TX_SET_MENU_STATE:I = 0x6a

.field public static final TX_SET_TOUCH:I = 0x65

.field private static volatile sFilesDir:Ljava/lang/String;

.field private static volatile sGamepadCb:Landroid/os/IBinder;

.field private static volatile sLastLoadError:Ljava/lang/String;

.field private static volatile sLoaded:Z

.field private static volatile sModsChecked:Z

.field private static volatile sPendingAtPlayer:I

.field private static volatile sPendingAutoSit:I

.field private static volatile sPendingDeleteOld:I

.field private static volatile sPendingInvinc:I

.field private static volatile sPendingNoRagdoll:I

.field private static volatile sPendingPersist:I

.field private static volatile sPendingPreUp:I

.field private static volatile sPendingSeatbelt:I

.field private static volatile sPendingSpoonerSettings:Ljava/lang/String;

.field private static volatile sReady:Z

.field private static volatile sTrainerReady:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetsGamepadCb()Landroid/os/IBinder;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/D4ExtBridge;->sGamepadCb:Landroid/os/IBinder;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsGamepadCb(Landroid/os/IBinder;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/D4ExtBridge;->sGamepadCb:Landroid/os/IBinder;

    return-void
.end method

.method static constructor <clinit>()V
    .locals 3

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    sput-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    sput-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sTrainerReady:Z

    sput-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sModsChecked:Z

    const-string v1, ""

    sput-object v1, Lcom/d4trainer/plus/D4ExtBridge;->sLastLoadError:Ljava/lang/String;

    const/4 v1, 0x0

    sput-object v1, Lcom/d4trainer/plus/D4ExtBridge;->sGamepadCb:Landroid/os/IBinder;

    const/4 v2, 0x1

    sput v2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAutoSit:I

    sput v2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingDeleteOld:I

    sput v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingInvinc:I

    sput v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPreUp:I

    sput v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPersist:I

    sput v2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAtPlayer:I

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingSeatbelt:I

    sput v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingNoRagdoll:I

    sput-object v1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingSpoonerSettings:Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/D4ExtBridge;->sFilesDir:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addAppGameModsFallback(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "mods"

    if-nez p2, :cond_0

    return-void

    :cond_0
    nop

    const-string v1, "game"

    const/4 v2, 0x0

    if-eqz p0, :cond_1

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    goto :goto_0

    :cond_1
    move-object p0, v2

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    filled-new-array {p0, v2}, [Ljava/io/File;

    move-result-object p0

    const/4 p1, 0x0

    move v1, p1

    :goto_1
    const/4 v2, 0x2

    if-ge v1, v2, :cond_f

    aget-object v2, p0, v1

    if-nez v2, :cond_3

    goto/16 :goto_c

    :cond_3
    :try_start_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_5

    array-length v5, v4

    move v6, p1

    :goto_2
    if-ge v6, v5, :cond_5

    aget-object v7, v4, v6

    invoke-virtual {v0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_4

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_3

    :cond_4
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_6

    goto/16 :goto_c

    :cond_6
    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x1

    if-nez v2, :cond_7

    move v5, v4

    goto :goto_4

    :cond_7
    move v5, p1

    :goto_4
    if-eqz v2, :cond_9

    array-length v6, v2

    move v7, p1

    :goto_5
    if-ge v7, v6, :cond_9

    aget-object v8, v2, v7

    if-eqz v8, :cond_8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_8

    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_8

    nop

    move v5, v4

    goto :goto_6

    :cond_8
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_9
    :goto_6
    if-nez v5, :cond_a

    goto :goto_c

    :cond_a
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    nop

    :try_start_1
    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_7

    :catchall_0
    move-exception v3

    move-object v3, v2

    :goto_7
    nop

    :try_start_2
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_8
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    nop

    :try_start_3
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v7

    move-object v7, v6

    :goto_9
    :try_start_4
    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_d

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    goto :goto_a

    :cond_b
    goto :goto_8

    :cond_c
    move v4, p1

    :cond_d
    :goto_a
    if-nez v4, :cond_e

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_b

    :catchall_2
    move-exception v2

    :cond_e
    :goto_b
    nop

    :goto_c
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_1

    :cond_f
    return-void
.end method

.method static allocationTier(IZZZLjava/util/List;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(IZZZ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, -0x1

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    if-nez p1, :cond_0

    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    if-nez p0, :cond_d

    if-eqz p3, :cond_1

    goto/16 :goto_4

    :cond_1
    const/4 p0, 0x0

    if-nez p1, :cond_3

    if-eqz p2, :cond_2

    move v0, p0

    :cond_2
    return v0

    :cond_3
    invoke-interface {p4}, Ljava/util/List;->isEmpty()Z

    move-result p1

    const/4 p3, -0x2

    if-eqz p1, :cond_5

    if-eqz p2, :cond_4

    goto :goto_0

    :cond_4
    move p0, p3

    :goto_0
    return p0

    :cond_5
    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_6

    return p0

    :cond_6
    :try_start_0
    new-instance p1, Ljava/io/File;

    invoke-interface {p4, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Ljava/lang/String;

    invoke-direct {p1, p4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p4

    if-nez p4, :cond_7

    return p0

    :cond_7
    nop

    array-length v0, p4

    move v1, p0

    move v2, v1

    :goto_1
    if-ge v1, v0, :cond_b

    aget-object v3, p4, v1

    const-string v4, ".nomedia"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_2

    :cond_8
    if-nez v2, :cond_a

    const-string v2, "androidv.rpf"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v2, :cond_9

    goto :goto_3

    :cond_9
    move v2, p2

    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_a
    :goto_3
    return p0

    :cond_b
    if-eqz v2, :cond_c

    move p0, p3

    :cond_c
    return p0

    :catch_0
    move-exception p1

    return p0

    :cond_d
    :goto_4
    return p0
.end method

.method private static applySavedAspectRatio(Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "d4t_custom_ratio.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    :try_start_0
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/FileReader;

    invoke-direct {v1, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v1}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v1, v0, v1

    if-ltz v1, :cond_2

    const/high16 v1, 0x40900000    # 4.5f

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_2

    invoke-static {v0}, Lcom/d4trainer/plus/D4ExtBridge;->setAspectRatio(F)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_2
    :try_start_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :goto_1
    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private static describeModDir(Ljava/io/File;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, "null"

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    const-string p0, "missing"

    return-object p0

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    const-string p0, "not_dir"

    return-object p0

    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_3

    const-string p0, "dir(unreadable)"

    return-object p0

    :cond_3
    array-length p0, p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "dir("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ")"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "err:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static declared-synchronized ensureLoaded()Z
    .locals 5

    const-class v0, Lcom/d4trainer/plus/D4ExtBridge;

    monitor-enter v0

    :try_start_0
    sget-boolean v1, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    monitor-exit v0

    return v2

    :cond_0
    :try_start_1
    const-string v1, "d4ext"

    invoke-static {v1}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    sput-boolean v2, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    const-string v1, ""

    sput-object v1, Lcom/d4trainer/plus/D4ExtBridge;->sLastLoadError:Ljava/lang/String;

    const-string v1, "D4ExtBridge"

    const-string v3, "libd4ext.so loaded in :game"

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v2

    :catchall_0
    move-exception v1

    :try_start_2
    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ": "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lcom/d4trainer/plus/D4ExtBridge;->sLastLoadError:Ljava/lang/String;

    const-string v2, "D4ExtBridge"

    const-string v3, "Failed to load libd4ext.so"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v0

    const/4 v0, 0x0

    return v0

    :catchall_1
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw v1
.end method

.method public static execBinderCommand(Ljava/lang/String;IIFLjava/lang/String;I)Ljava/lang/String;
    .locals 1

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p0, 0x3a

    if-eqz p4, :cond_0

    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p5, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    const/4 p4, 0x1

    if-ne p1, p4, :cond_1

    invoke-virtual {p5, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const/4 p4, 0x2

    if-ne p1, p4, :cond_2

    invoke-virtual {p5, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_2
    const/4 p3, 0x3

    if-eq p1, p3, :cond_3

    const/4 p3, 0x4

    if-ne p1, p3, :cond_4

    :cond_3
    invoke-virtual {p5, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_4
    :goto_0
    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4ExtBridge;->execCommand(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    const-string p1, "ERR:"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_6

    const-string p1, "-"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_1

    :cond_5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "0|"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    :goto_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "-1|"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static execCommand(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 4

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "-3|Disabled in Online session (SP-only)"

    return-object p0

    :cond_0
    const-string v0, "OK"

    if-eqz p0, :cond_9

    const-string v1, "ext_sp_flags_sync:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_6

    :try_start_0
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    and-int/lit8 p1, p0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    move p1, v3

    goto :goto_0

    :cond_1
    move p1, v1

    :goto_0
    sput p1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAutoSit:I

    and-int/lit8 p1, p0, 0x2

    if-eqz p1, :cond_2

    move p1, v3

    goto :goto_1

    :cond_2
    move p1, v1

    :goto_1
    sput p1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingDeleteOld:I

    and-int/lit8 p1, p0, 0x4

    if-eqz p1, :cond_3

    move p1, v3

    goto :goto_2

    :cond_3
    move p1, v1

    :goto_2
    sput p1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingInvinc:I

    and-int/lit8 p1, p0, 0x8

    if-eqz p1, :cond_4

    move p1, v3

    goto :goto_3

    :cond_4
    move p1, v1

    :goto_3
    sput p1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPreUp:I

    and-int/lit8 p0, p0, 0x10

    if-eqz p0, :cond_5

    goto :goto_4

    :cond_5
    move v3, v1

    :goto_4
    sput v3, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPersist:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p0

    :goto_5
    nop

    return-object v0

    :cond_6
    const-string v1, "ext_sp_at_player:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "ext_sp_at_player:0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v3

    sput v1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAtPlayer:I

    goto :goto_6

    :cond_7
    const-string v1, "ext_sp_persist_sync:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_8

    const-string v1, "ext_sp_persist_sync:0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    xor-int/2addr v1, v3

    sput v1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPersist:I

    goto :goto_6

    :cond_8
    const-string v1, "ext_spn_settings:"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    sput-object p0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingSpoonerSettings:Ljava/lang/String;

    :cond_9
    :goto_6
    sget-boolean v1, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-nez v1, :cond_a

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->initSafe()I

    move-result v1

    if-eqz v1, :cond_a

    const-string p0, "-1|D4Ext waiting for game script thread"

    return-object p0

    :cond_a
    :try_start_1
    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_b

    move-object v0, p0

    :cond_b
    return-object v0

    :catchall_1
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nativeExecute failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "D4ExtBridge"

    invoke-static {v0, p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const-string p0, "-5|D4Ext execution error"

    return-object p0
.end method

.method private static flushPendingSyncedFlags()V
    .locals 4

    :try_start_0
    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAtPlayer:I

    const/4 v1, 0x0

    if-ltz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_sp_at_player:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    :cond_0
    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPersist:I

    if-ltz v0, :cond_1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_sp_persist_sync:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    :cond_1
    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingNoRagdoll:I

    if-ltz v0, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_noragdoll_sync:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    :cond_2
    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingSeatbelt:I

    if-ltz v0, :cond_3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_seatbelt_sync:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    :cond_3
    sget-object v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingSpoonerSettings:Ljava/lang/String;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    :cond_4
    sget-object v0, Lcom/d4trainer/plus/D4ExtBridge;->sFilesDir:Ljava/lang/String;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "ext_pv_set_dir:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_5
    :goto_0
    nop

    return-void
.end method

.method public static handleExtraTransact(ILandroid/os/Parcel;Landroid/os/Parcel;)Z
    .locals 12

    const/16 v0, 0x66

    const/16 v1, 0x6a

    const-string v2, "com.d4trainer.IGameSession"

    const/4 v3, 0x1

    const/16 v4, 0x65

    if-lt p0, v4, :cond_1

    if-gt p0, v1, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    if-ne p0, v0, :cond_0

    const-string p0, "-3|Disabled in Online session (SP-only)"

    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_0
    return v3

    :cond_1
    if-ne p0, v4, :cond_3

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v4

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v5

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v6

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v7

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v8

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v9

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result v10

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result v11

    invoke-static/range {v4 .. v11}, Lcom/d4trainer/plus/D4ExtBridge;->setTouchInput(IFFFFFFI)V

    if-eqz p2, :cond_2

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    :cond_2
    return v3

    :cond_3
    const/4 v4, 0x0

    if-ne p0, v0, :cond_6

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    if-eqz p1, :cond_4

    move v4, v3

    :cond_4
    invoke-static {p0, v4}, Lcom/d4trainer/plus/D4ExtBridge;->execCommand(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    invoke-virtual {p2, p0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    :cond_5
    return v3

    :cond_6
    const/16 v0, 0x67

    if-ne p0, v0, :cond_8

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readFloat()F

    move-result p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->setAspectRatio(F)V

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    :cond_7
    return v3

    :cond_8
    const/16 v0, 0x68

    if-ne p0, v0, :cond_b

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readStrongBinder()Landroid/os/IBinder;

    move-result-object p0

    sput-object p0, Lcom/d4trainer/plus/D4ExtBridge;->sGamepadCb:Landroid/os/IBinder;

    if-eqz p0, :cond_9

    :try_start_0
    new-instance p1, Lcom/d4trainer/plus/D4ExtBridge$1;

    invoke-direct {p1, p0}, Lcom/d4trainer/plus/D4ExtBridge$1;-><init>(Landroid/os/IBinder;)V

    invoke-interface {p0, p1, v4}, Landroid/os/IBinder;->linkToDeath(Landroid/os/IBinder$DeathRecipient;I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    :cond_9
    if-eqz p2, :cond_a

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    :cond_a
    return v3

    :cond_b
    const/16 v0, 0x69

    if-ne p0, v0, :cond_d

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->createIntArray()[I

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->setGamepadConfig([I)V

    if-eqz p2, :cond_c

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    :cond_c
    return v3

    :cond_d
    if-ne p0, v1, :cond_10

    invoke-virtual {p1, v2}, Landroid/os/Parcel;->enforceInterface(Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p0

    if-eqz p0, :cond_e

    move v4, v3

    :cond_e
    invoke-static {v4}, Lcom/d4trainer/plus/D4ExtBridge;->setMenuState(Z)V

    if-eqz p2, :cond_f

    invoke-virtual {p2}, Landroid/os/Parcel;->writeNoException()V

    :cond_f
    return v3

    :cond_10
    return v4
.end method

.method private static hasActiveLowMemoryMode(Ljava/lang/String;)Z
    .locals 3

    new-instance v0, Ljava/io/File;

    const-string v1, "d4t_low_mem.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    :cond_0
    :try_start_0
    new-instance p0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v0}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    const-string v2, "2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    :goto_1
    :try_start_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    return v0

    :cond_3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception v0

    :try_start_3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :goto_3
    return v1
.end method

.method private static hasBaseX64DlcDir(Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "update/x64/dlcpacks"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string p0, "update"

    const-string v2, "x64"

    const-string v3, "dlcpacks"

    filled-new-array {p0, v2, v3}, [Ljava/lang/String;

    move-result-object p0

    move v2, v0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_6

    new-instance v3, Ljava/io/File;

    aget-object v4, p0, v2

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2

    nop

    move-object v1, v3

    goto :goto_3

    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    nop

    if-eqz v1, :cond_4

    move v3, v0

    :goto_1
    array-length v4, v1

    if-ge v3, v4, :cond_4

    aget-object v4, v1, v3

    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_3

    aget-object v5, p0, v2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_3

    nop

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_4
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_5

    return v0

    :cond_5
    move-object v1, v4

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception p0

    return v0

    :cond_7
    :goto_4
    return v0
.end method

.method private static hasCustomAndroidDlcPack(Ljava/lang/String;)Z
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v2, "update/android/dlcpacks"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_6

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    const-string p0, "update"

    const-string v2, "android"

    const-string v3, "dlcpacks"

    filled-new-array {p0, v2, v3}, [Ljava/lang/String;

    move-result-object p0

    move v2, v0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_5

    new-instance v3, Ljava/io/File;

    aget-object v4, p0, v2

    invoke-direct {v3, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    nop

    move-object v1, v3

    goto :goto_3

    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    nop

    if-eqz v1, :cond_3

    move v3, v0

    :goto_1
    array-length v4, v1

    if-ge v3, v4, :cond_3

    aget-object v4, v1, v3

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    aget-object v5, p0, v2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    nop

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    const/4 v4, 0x0

    :goto_2
    if-nez v4, :cond_4

    return v0

    :cond_4
    move-object v1, v4

    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    nop

    :cond_6
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_7

    return v0

    :cond_7
    move v1, v0

    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_a

    aget-object v2, p0, v1

    if-eqz v2, :cond_9

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_8

    goto :goto_5

    :cond_8
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_9

    const/4 p0, 0x1

    return p0

    :cond_9
    :goto_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :catchall_0
    move-exception p0

    :cond_a
    nop

    return v0

    :cond_b
    :goto_6
    return v0
.end method

.method public static initAllWithRetry(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 12

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    sput-object p1, Lcom/d4trainer/plus/D4ExtBridge;->sFilesDir:Ljava/lang/String;

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/D4ServiceHelper;->isTrainerEnabledFromDir(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string p0, "D4T Trainer disabled via Launcher toggle (OFF) \u2014 skipping :trainer, libd4trainer & libd4bodyguard"

    invoke-static {p0}, La/i;->p(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/d4trainer/plus/D4ExtBridge;->initNonTrainerGameHelpersOnly(Ljava/lang/String;)V

    return-void

    :cond_1
    nop

    nop

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-nez p2, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    move v2, v0

    goto :goto_1

    :cond_3
    :goto_0
    move v2, v1

    :goto_1
    move v3, v0

    move v4, v3

    move v5, v4

    :goto_2
    const/16 v6, 0x28

    if-ge v3, v6, :cond_f

    const-string v6, " failed"

    const-string v7, "D4ExtBridge"

    if-nez v4, :cond_7

    :try_start_0
    sget-boolean v8, Lcom/d4trainer/adapter/NativeBridge;->b:Z

    if-nez v8, :cond_4

    sput-boolean v0, Lcom/d4trainer/adapter/NativeBridge;->a:Z

    :cond_4
    invoke-static {p0, p1, p2}, Lcom/d4trainer/adapter/NativeBridge;->f(Ljava/lang/String;Ljava/lang/String;Z)I

    move-result v8

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->c()I

    move-result v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v8, :cond_5

    if-ne v9, v1, :cond_6

    :cond_5
    nop

    :try_start_1
    sput-boolean v1, Lcom/d4trainer/plus/D4ExtBridge;->sTrainerReady:Z

    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->d()Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "D4T NativeBridge ready on attempt "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v8, ")"

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, La/i;->p(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move v4, v1

    :cond_6
    goto :goto_4

    :catchall_0
    move-exception v8

    move v4, v1

    goto :goto_3

    :catchall_1
    move-exception v8

    :goto_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "NativeBridge attempt "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v7, v9, v8}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :cond_7
    :goto_4
    const/16 v8, 0xf

    if-nez v4, :cond_8

    if-lt v3, v8, :cond_c

    :cond_8
    if-nez v4, :cond_9

    if-lt v3, v8, :cond_9

    if-nez p2, :cond_9

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v8

    if-nez v8, :cond_9

    sput-boolean v1, Lcom/d4trainer/plus/D4ExtBridge;->sTrainerReady:Z

    :cond_9
    if-nez v5, :cond_b

    :try_start_2
    invoke-static {p2}, Lcom/d4trainer/bodyguard/BodyguardNativeBridge;->initSafe(Z)I

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    if-nez v8, :cond_a

    nop

    :try_start_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "D4T Bodyguard ready on attempt "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, La/i;->p(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    move v5, v1

    goto :goto_5

    :catchall_2
    move-exception v5

    move v8, v1

    goto :goto_6

    :cond_a
    :goto_5
    goto :goto_7

    :catchall_3
    move-exception v8

    move-object v11, v8

    move v8, v5

    move-object v5, v11

    :goto_6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Bodyguard attempt "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v7, v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v5, v8

    :cond_b
    :goto_7
    if-nez v2, :cond_c

    if-nez p2, :cond_c

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v6

    if-nez v6, :cond_c

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->initSafe()I

    move-result v6

    if-nez v6, :cond_c

    nop

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "D4Ext v2.6 engine ready on attempt "

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, La/i;->p(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/d4trainer/plus/D4ExtBridge;->applySavedAspectRatio(Ljava/lang/String;)V

    move v2, v1

    :cond_c
    if-eqz v4, :cond_d

    if-eqz v5, :cond_d

    if-eqz v2, :cond_d

    goto :goto_9

    :cond_d
    const/16 v6, 0xa

    if-ge v3, v6, :cond_e

    const-wide/16 v6, 0x15e

    goto :goto_8

    :cond_e
    const-wide/16 v6, 0x2bc

    :goto_8
    :try_start_4
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_4
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_4} :catch_0

    nop

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_2

    :catch_0
    move-exception p0

    nop

    :cond_f
    :goto_9
    :try_start_5
    invoke-static {p1}, La/h;->b(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :goto_a
    goto :goto_b

    :catchall_4
    move-exception p0

    goto :goto_a

    :goto_b
    return-void
.end method

.method private static initNonTrainerGameHelpersOnly(Ljava/lang/String;)V
    .locals 5

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "d4t_custom_ratio.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->hasActiveLowMemoryMode(Ljava/lang/String;)Z

    move-result v1

    if-nez v0, :cond_1

    if-nez v1, :cond_1

    return-void

    :cond_1
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x19

    if-ge v2, v3, :cond_6

    if-eqz v1, :cond_3

    const/4 v3, 0x1

    sput-boolean v3, Lcom/d4trainer/plus/D4ExtBridge;->sTrainerReady:Z

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->initSafe()I

    move-result v3

    if-nez v3, :cond_4

    if-eqz v0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->applySavedAspectRatio(Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    if-eqz v0, :cond_4

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->applySavedAspectRatio(Ljava/lang/String;)V

    return-void

    :cond_4
    const/16 v3, 0xa

    if-ge v2, v3, :cond_5

    const-wide/16 v3, 0x15e

    goto :goto_1

    :cond_5
    const-wide/16 v3, 0x2bc

    :goto_1
    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    nop

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catch_0
    move-exception p0

    nop

    :cond_6
    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method public static declared-synchronized initSafe()I
    .locals 4

    const-class v0, Lcom/d4trainer/plus/D4ExtBridge;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    const/4 v0, -0x3

    return v0

    :cond_0
    :try_start_1
    sget-boolean v1, Lcom/d4trainer/plus/D4ExtBridge;->sTrainerReady:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v2, 0x1

    if-nez v1, :cond_2

    const/4 v1, 0x2

    :try_start_2
    invoke-static {}, Lcom/d4trainer/adapter/NativeBridge;->c()I

    move-result v3

    if-ne v3, v2, :cond_1

    sput-boolean v2, Lcom/d4trainer/plus/D4ExtBridge;->sTrainerReady:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :cond_1
    monitor-exit v0

    return v1

    :catchall_0
    move-exception v2

    monitor-exit v0

    return v1

    :cond_2
    :goto_0
    :try_start_3
    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    move-result v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-nez v1, :cond_3

    monitor-exit v0

    const/4 v0, -0x1

    return v0

    :cond_3
    :try_start_4
    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->nativeInit()I

    move-result v1

    if-nez v1, :cond_4

    sput-boolean v2, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->flushPendingSyncedFlags()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    :cond_4
    monitor-exit v0

    return v1

    :catchall_1
    move-exception v1

    :try_start_5
    const-string v2, "D4ExtBridge"

    const-string v3, "nativeInit error"

    invoke-static {v2, v3, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    monitor-exit v0

    const/4 v0, -0x5

    return v0

    :catchall_2
    move-exception v1

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw v1
.end method

.method public static installEarlyOpenIVModsHook(Landroid/content/Context;Ljava/lang/String;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string v3, "D4ExtBridge"

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sModsChecked:Z

    if-nez v0, :cond_17

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_10

    :cond_0
    const/4 v4, 0x1

    sput-boolean v4, Lcom/d4trainer/plus/D4ExtBridge;->sModsChecked:Z

    :try_start_0
    instance-of v0, v1, Landroid/app/Activity;

    if-eqz v0, :cond_1

    move-object v0, v1

    check-cast v0, Landroid/app/Activity;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/GameVersionDetector;->initForGameProcess(Landroid/app/Activity;Ljava/lang/String;)I

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    :cond_2
    :goto_0
    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->getEngineLibName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    nop

    nop

    const-string v0, ""

    if-eqz v1, :cond_6

    :try_start_1
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    sput-object v6, Lcom/d4trainer/plus/D4ExtBridge;->sFilesDir:Ljava/lang/String;

    goto :goto_1

    :cond_3
    move-object v6, v0

    :cond_4
    :goto_1
    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :cond_5
    move-object v7, v6

    move-object v6, v0

    goto :goto_2

    :cond_6
    move-object v6, v0

    move-object v7, v6

    :goto_2
    invoke-static/range {p0 .. p1}, Lcom/d4trainer/plus/OpenIVModSync;->prepareForGameLaunch(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move-object v9, v0

    goto :goto_3

    :cond_7
    invoke-static/range {p0 .. p1}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    move-object v9, v0

    :goto_3
    if-nez v8, :cond_8

    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-static {v1, v6, v9}, Lcom/d4trainer/plus/D4ExtBridge;->addAppGameModsFallback(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_8
    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-nez v8, :cond_9

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v1, v0, v9}, Lcom/thegwchr/fuzzy/ModMethods;->addRoots(Landroid/content/Context;Ljava/io/File;Ljava/util/ArrayList;)V

    :cond_9
    const/4 v11, 0x0

    if-nez v8, :cond_a

    invoke-static {v2}, Lcom/d4trainer/plus/D4ExtBridge;->hasBaseX64DlcDir(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    move v12, v4

    goto :goto_4

    :cond_a
    move v12, v11

    :goto_4
    if-nez v8, :cond_b

    invoke-static {v2}, Lcom/d4trainer/plus/D4ExtBridge;->hasCustomAndroidDlcPack(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    move v0, v4

    goto :goto_5

    :cond_b
    move v0, v11

    :goto_5
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v13
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v13, :cond_d

    if-nez v12, :cond_d

    if-eqz v0, :cond_c

    goto :goto_6

    :cond_c
    move v13, v11

    goto :goto_7

    :cond_d
    :goto_6
    move v13, v4

    :goto_7
    nop

    :try_start_2
    invoke-static {v5}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    move-result v14
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v14, :cond_10

    nop

    :try_start_3
    invoke-static {v1}, Lcom/d4trainer/plus/D4ExtBridge;->readModPoolTier(Landroid/content/Context;)I

    move-result v14

    invoke-static {v1}, Lcom/d4trainer/plus/LaunchCheck;->heavy(Landroid/content/Context;)Z

    move-result v15

    if-nez v12, :cond_f

    if-eqz v0, :cond_e

    goto :goto_8

    :cond_e
    move v0, v11

    goto :goto_9

    :cond_f
    :goto_8
    move v0, v4

    :goto_9
    invoke-static {v14, v15, v13, v0, v9}, Lcom/d4trainer/plus/D4ExtBridge;->allocationTier(IZZZLjava/util/List;)I

    move-result v0

    invoke-static {v1, v5, v0, v13}, Lcom/d4trainer/plus/GamePressure;->start(Landroid/content/Context;Ljava/lang/String;IZ)V

    invoke-static {v0, v15}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetModPoolTier(IZ)V

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->nativeInstallEarlyBootHooks()Z

    move-result v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Early boot pool guard installed="

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v14, " engine="

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v14, " poolTier="

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " hasMods="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v4, 0x1

    goto :goto_a

    :catchall_0
    move-exception v0

    const/4 v4, 0x1

    goto :goto_b

    :cond_10
    move v4, v11

    :goto_a
    goto :goto_c

    :catchall_1
    move-exception v0

    move v4, v11

    :goto_b
    :try_start_4
    const-string v13, "Early boot pool guard preload failed (non-fatal)"

    invoke-static {v3, v13, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_c
    if-eqz v8, :cond_11

    const-string v0, "OpenIV mods disabled via openiv.disabled marker"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "[D4Ext-OpenIV] Disabled via openiv.disabled (Clean Launch)"

    invoke-static {v1, v0}, Lcom/d4trainer/plus/OpenIVModSync;->appendLog(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return-void

    :cond_11
    :try_start_5
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v9, v11, v10}, Ljava/util/ArrayList;->subList(II)Ljava/util/List;

    move-result-object v8

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v1, v2, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->repairLegacyAutogenPedPacks(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;)I

    move-result v0

    if-lez v0, :cond_12

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "[D4Ext-PedAutoRepair] Added missing peds.meta to "

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v8, " legacy addon ped dlc.rpf pack(s)"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/d4trainer/plus/OpenIVModSync;->appendLog(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    :cond_12
    :goto_d
    nop

    :try_start_6
    invoke-virtual {v9}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_14

    if-nez v12, :cond_14

    new-instance v0, Ljava/io/File;

    const-string v4, "mods"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/d4trainer/plus/D4ExtBridge;->describeModDir(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_13

    const-string v4, "n/a"

    goto :goto_e

    :cond_13
    new-instance v4, Ljava/io/File;

    const-string v5, "game/mods"

    invoke-direct {v4, v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/d4trainer/plus/D4ExtBridge;->describeModDir(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    :goto_e
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "[D4Ext-OpenIV] No mod files found in mods/ | gameDir="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " | ext="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v5, " | gameMods="

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | appGameMods="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/d4trainer/plus/OpenIVModSync;->appendLog(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_14
    if-nez v4, :cond_15

    invoke-static {v5}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    move-result v0

    if-nez v0, :cond_15

    sget-object v0, Lcom/d4trainer/plus/D4ExtBridge;->sLastLoadError:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[D4Ext-OpenIV] Failed to load libd4ext.so: "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/d4trainer/plus/OpenIVModSync;->appendLog(Landroid/content/Context;Ljava/lang/String;)V

    return-void

    :cond_15
    nop

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    invoke-static {v2, v0, v7, v6}, Lcom/d4trainer/plus/D4ExtBridge;->nativeInstallModsRedirect(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Early OpenIV mods/ hook result="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " gameDir="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " modsDirs="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v0, :cond_16

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "[D4Ext-OpenIV] Native hook returned false | gameDir="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " | modsDirs="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/d4trainer/plus/OpenIVModSync;->appendLog(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_16
    goto :goto_f

    :catchall_3
    move-exception v0

    const-string v2, "Early OpenIV mods hook failed (non-fatal)"

    invoke-static {v3, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "[D4Ext-OpenIV] Early hook exception: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lcom/d4trainer/plus/OpenIVModSync;->appendLog(Landroid/content/Context;Ljava/lang/String;)V

    :goto_f
    return-void

    :cond_17
    :goto_10
    return-void
.end method

.method public static interceptNativeBridgeCommand(Ljava/lang/String;IILjava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    :cond_0
    const-string v0, "misc_topdown"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_4

    if-nez p2, :cond_1

    const-string p0, "ext_topdown:0"

    goto :goto_0

    :cond_1
    const-string p0, "ext_topdown:1"

    :goto_0
    invoke-static {p0, v1}, Lcom/d4trainer/plus/D4ExtBridge;->execCommand(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string p1, "0|"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "-"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    :cond_2
    return-object p0

    :cond_3
    const-string p0, "-2|Top-Down View unavailable"

    return-object p0

    :cond_4
    const-string p2, "veh_pv_remember"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v2, "BUSY"

    const-string v3, "OK"

    const-string v4, "veh_pv_tp_to"

    if-nez v0, :cond_15

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    const-string v0, "veh_pv_bring"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto/16 :goto_6

    :cond_5
    const-string p2, "veh_spawn_input"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_14

    if-nez p3, :cond_6

    goto/16 :goto_5

    :cond_6
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7

    return-object p1

    :cond_7
    invoke-static {p0}, Lcom/d4trainer/plus/DualVehicleCatalog;->isGen9StubCrashModel(Ljava/lang/String;)Z

    move-result p2

    const-string p3, "-2|Model unsupported on mobile (crash prevented): "

    if-eqz p2, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_8
    invoke-static {p0}, Lcom/d4trainer/plus/DualVehicleCatalog;->isHexOrNumericHash(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_13

    sget-boolean p2, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz p2, :cond_13

    sget p1, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAutoSit:I

    const/4 p2, 0x0

    if-eqz p1, :cond_9

    move p1, v1

    goto :goto_1

    :cond_9
    move p1, p2

    :goto_1
    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingDeleteOld:I

    if-eqz v0, :cond_a

    const/4 v0, 0x2

    goto :goto_2

    :cond_a
    move v0, p2

    :goto_2
    or-int/2addr p1, v0

    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingInvinc:I

    if-eqz v0, :cond_b

    const/4 v0, 0x4

    goto :goto_3

    :cond_b
    move v0, p2

    :goto_3
    or-int/2addr p1, v0

    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPreUp:I

    if-eqz v0, :cond_c

    const/16 v0, 0x8

    goto :goto_4

    :cond_c
    move v0, p2

    :goto_4
    or-int/2addr p1, v0

    sget v0, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPersist:I

    if-eqz v0, :cond_d

    const/16 p2, 0x10

    :cond_d
    or-int/2addr p1, p2

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "ext_veh_spawn_hash:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ":"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "0|Spawning vehicle: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    const-string p2, "GEN9_STUB"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_f

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_f
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_10

    const-string p0, "-2|Vehicle spawn busy"

    return-object p0

    :cond_10
    const-string p0, "NO_SEAT"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    const-string p0, "-2|No driver seat available"

    return-object p0

    :cond_11
    const-string p0, "INVALID_MODEL"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12

    const-string p0, "-2|Vehicle spawn unavailable"

    return-object p0

    :cond_12
    const-string p0, "-2|Invalid vehicle model name"

    return-object p0

    :cond_13
    return-object p1

    :cond_14
    :goto_5
    return-object p1

    :cond_15
    :goto_6
    sget-boolean p3, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-nez p3, :cond_16

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->initSafe()I

    :cond_16
    sget-boolean p3, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-nez p3, :cond_17

    return-object p1

    :cond_17
    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_18

    const-string p3, "ext_pv_remember"

    goto :goto_7

    :cond_18
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_19

    const-string p3, "ext_pv_tp_to"

    goto :goto_7

    :cond_19
    const-string p3, "ext_pv_bring"

    :goto_7
    nop

    :try_start_0
    invoke-static {p3, v1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1c

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1a

    const-string p0, "0|Personal vehicle saved"

    return-object p0

    :cond_1a
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1b

    const-string p0, "0|Teleported into Personal Vehicle"

    return-object p0

    :cond_1b
    const-string p0, "0|Personal Vehicle delivered nearby"

    return-object p0

    :cond_1c
    const-string p0, "NO_VEH"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1d

    const-string p0, "-2|Enter a vehicle first"

    return-object p0

    :cond_1d
    const-string p0, "NO_PV"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const-string p0, "-2|No saved Personal Vehicle found (use Remember Vehicle first)"

    return-object p0

    :cond_1e
    const-string p0, "MODEL_MISSING"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1f

    const-string p0, "-2|Saved vehicle model is unavailable"

    return-object p0

    :cond_1f
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_20

    const-string p0, "-2|Cannot access Personal Vehicle right now"

    return-object p0

    :cond_20
    if-eqz p1, :cond_21

    goto :goto_8

    :cond_21
    const-string p1, "unknown"

    :goto_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "-1|Personal Vehicle error ("

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :catchall_0
    move-exception p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Persistent PV command failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "D4ExtBridge"

    invoke-static {p3, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object p1
.end method

.method private static isOnlineBlocked()Z
    .locals 1

    :try_start_0
    invoke-static {}, Lcom/d4trainer/adapter/GameSessionBridge;->c()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v0

    :catchall_0
    move-exception v0

    const/4 v0, 0x1

    return v0
.end method

.method public static isReady()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static modPoolOptionLabels()[Ljava/lang/String;
    .locals 3

    const-string v0, "High (8GB+ RAM)"

    const-string v1, "Extreme (12GB+ RAM)"

    const-string v2, "Standard"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static modPoolOptionValues()[Ljava/lang/String;
    .locals 3

    const-string v0, "high"

    const-string v1, "extreme"

    const-string v2, ""

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static native nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;
.end method

.method private static native nativeInit()I
.end method

.method private static native nativeInstallEarlyBootHooks()Z
.end method

.method private static native nativeInstallModsRedirect(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
.end method

.method private static native nativeIsReady()Z
.end method

.method private static native nativeOnTrimMemory(I)V
.end method

.method static native nativePurgeIdleHeap()Z
.end method

.method private static native nativeSetAspectRatio(F)V
.end method

.method private static native nativeSetGamepadConfig([I)V
.end method

.method private static native nativeSetMenuState(Z)V
.end method

.method private static native nativeSetModPoolTier(IZ)V
.end method

.method private static native nativeSetTouchInput(IFFFFFFI)V
.end method

.method private static native nativeSetTouchOffset(FF)V
.end method

.method private static native nativeSetTouchViewport(FFII)V
.end method

.method public static onModPoolOptionChanged(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/D4ExtBridge;->parseModPoolTier(Ljava/lang/String;)I

    move-result p1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v1, "d4t_mod_pool_limit.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/io/File;

    const-string v2, "d4t_mod_pool_limit.txt.tmp"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, p1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_2

    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    :try_start_3
    invoke-virtual {p1, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1}, Ljava/io/File;->delete()Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    :catchall_2
    move-exception p0

    :try_start_7
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception p1

    :try_start_8
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_4

    :catchall_4
    move-exception p0

    :cond_2
    :goto_2
    nop

    return-void
.end method

.method public static onNativeBridgeCommand(Ljava/lang/String;IILjava/lang/String;)V
    .locals 0

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string p1, "sp_set_auto_sit"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingAutoSit:I

    goto/16 :goto_0

    :cond_1
    const-string p1, "sp_set_del_old"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingDeleteOld:I

    goto/16 :goto_0

    :cond_2
    const-string p1, "sp_set_invinc"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingInvinc:I

    goto/16 :goto_0

    :cond_3
    const-string p1, "sp_set_pre_up"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPreUp:I

    goto/16 :goto_0

    :cond_4
    const-string p1, "sp_set_persist"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p3, 0x0

    if-eqz p1, :cond_5

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingPersist:I

    sget-boolean p0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz p0, :cond_8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "ext_sp_persist_sync:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p3}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    goto :goto_0

    :cond_5
    const-string p1, "pl_seatbelt"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingSeatbelt:I

    sget-boolean p0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz p0, :cond_8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "ext_seatbelt_sync:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p3}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    goto :goto_0

    :cond_6
    const-string p1, "pl_noragdoll"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    sput p2, Lcom/d4trainer/plus/D4ExtBridge;->sPendingNoRagdoll:I

    sget-boolean p0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz p0, :cond_8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "ext_noragdoll_sync:"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p3}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;

    goto :goto_0

    :cond_7
    const-string p1, "veh_spawn"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    sget-boolean p0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz p0, :cond_8

    const-string p0, "ext_veh_spawn_pending"

    invoke-static {p0, p3}, Lcom/d4trainer/plus/D4ExtBridge;->nativeExecute(Ljava/lang/String;Z)Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_8
    :goto_0
    nop

    return-void
.end method

.method public static onNativeGamepadEvent(II)V
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/D4ExtBridge;->sGamepadCb:Landroid/os/IBinder;

    if-eqz v0, :cond_2

    invoke-interface {v0}, Landroid/os/IBinder;->isBinderAlive()Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v1

    :try_start_0
    const-string v2, "com.d4trainer.IGamepadCallback"

    invoke-virtual {v1, v2}, Landroid/os/Parcel;->writeInterfaceToken(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Landroid/os/Parcel;->writeInt(I)V

    invoke-virtual {v1, p1}, Landroid/os/Parcel;->writeInt(I)V

    const/4 p0, 0x0

    const/4 p1, 0x1

    invoke-interface {v0, p1, v1, p0, p1}, Landroid/os/IBinder;->transact(ILandroid/os/Parcel;Landroid/os/Parcel;I)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    invoke-virtual {v1}, Landroid/os/Parcel;->recycle()V

    nop

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method public static onTrimMemory(I)V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->nativeOnTrimMemory(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :goto_1
    return-void
.end method

.method public static parseModPoolTier(Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "extreme"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "high"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_1
    const/4 p0, 0x2

    return p0
.end method

.method public static readModPoolTier(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_2

    new-instance v2, Ljava/io/File;

    const-string v3, "d4t_mod_pool_limit.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    invoke-direct {v3, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-static {v2}, Lcom/d4trainer/plus/D4ExtBridge;->parseModPoolTier(Ljava/lang/String;)I

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    return v2

    :cond_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v1

    :cond_2
    :goto_1
    nop

    :try_start_5
    const-string v1, "launcher"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_3

    const-string v1, "modPoolLimit"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->parseModPoolTier(Ljava/lang/String;)I

    move-result p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return p0

    :catchall_3
    move-exception p0

    :cond_3
    nop

    return v0
.end method

.method public static setAspectRatio(F)V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    :cond_0
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetAspectRatio(F)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :goto_1
    return-void
.end method

.method public static setGamepadConfig([I)V
    .locals 2

    if-eqz p0, :cond_3

    array-length v0, p0

    const/4 v1, 0x5

    if-lt v0, v1, :cond_3

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    :cond_1
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_2

    return-void

    :cond_2
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetGamepadConfig([I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :goto_1
    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method public static setMenuState(Z)V
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    :cond_1
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_2

    return-void

    :cond_2
    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetMenuState(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :goto_1
    return-void
.end method

.method public static setTouchInput(IFFFFFFI)V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sReady:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->isOnlineBlocked()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    invoke-static/range {p0 .. p7}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetTouchInput(IFFFFFFI)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :goto_1
    return-void

    :cond_1
    :goto_2
    return-void
.end method

.method public static setTouchOffset(FF)V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    :cond_0
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetTouchOffset(FF)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_0
    goto :goto_1

    :catchall_0
    move-exception p0

    goto :goto_0

    :goto_1
    return-void
.end method

.method public static setTouchViewport(FFII)V
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/D4ExtBridge;->ensureLoaded()Z

    :cond_0
    sget-boolean v0, Lcom/d4trainer/plus/D4ExtBridge;->sLoaded:Z

    if-nez v0, :cond_1

    return-void

    :cond_1
    :try_start_0
    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/D4ExtBridge;->nativeSetTouchViewport(FFII)V

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/GameWindow;->viewport(FFII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method
