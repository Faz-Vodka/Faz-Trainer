.class public final Lcom/thegwchr/fuzzy/ModsToggleManager;
.super Ljava/lang/Object;
.source "ModsToggleManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;
    }
.end annotation


# static fields
.field private static final ENC_AES:I = 0xffffff9

.field private static final ENC_NG:I = 0xfefffff

.field private static final ENC_NONE2:I = 0xfffffff

.field private static final ENC_OPEN:I = 0x4e45504f

.field private static final LOCK:Ljava/lang/Object;

.field private static final MAGIC_RPF7:I = 0x52504637

.field private static final MAGIC_URP1:I = 0x31505255

.field private static final MAGIC_URP2:I = 0x32505255

.field private static final MANAGED_OPENIV_MARKER:Ljava/lang/String; = "mods_disabled_by_mods_manager"

.field public static final MENU_DESC:Ljava/lang/String; = "Enable or disable mods, import new mods, and manage installed mods."

.field public static final MENU_TITLE:Ljava/lang/String; = "Mods Manager"

.field private static final MODS_STRUCTURAL_DIRS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final PAGE_HEADER:Ljava/lang/String; = "MODS MANAGER"

.field private static final PREF_DLCLIST_SIG:Ljava/lang/String; = "d4t_dlclist_sync_sig_v2"

.field public static final PREF_MODS_ENABLED:Ljava/lang/String; = "d4t_mods_enabled"

.field public static final PREF_NAME:Ljava/lang/String; = "launcher"

.field public static final SNAP_DIR_NAME:Ljava/lang/String; = "mods_toggle_rpf_snaps"

.field public static final STASH_DIR_NAME:Ljava/lang/String; = ".d4t_mods_disabled"

.field public static final STATE_FILE_NAME:Ljava/lang/String; = "mods_toggle_state.json"

.field private static final TAG:Ljava/lang/String; = "ModsToggleManager"

.field private static volatile sActiveUiCallback:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private static final sLaunchSyncing:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static final sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;


# direct methods
.method static bridge synthetic -$$Nest$sfgetsLaunchSyncing()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sLaunchSyncing:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsToggling()Ljava/util/concurrent/atomic/AtomicBoolean;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smnotifyActiveUiCallback()V
    .locals 0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->notifyActiveUiCallback()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 11

    new-instance v0, Ljava/util/HashSet;

    const-string v9, "levels"

    const-string v10, "models"

    const-string v1, "update"

    const-string v2, "x64"

    const-string v3, "android"

    const-string v4, "common"

    const-string v5, "data"

    const-string v6, "dlcpacks"

    const-string v7, "mods"

    const-string v8, "game"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->MODS_STRUCTURAL_DIRS:Ljava/util/Set;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->LOCK:Ljava/lang/Object;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sLaunchSyncing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v0, 0x0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sActiveUiCallback:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canModifyInstalledMods(Landroid/content/Context;)Z
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->isCurrentThreadBatchWorker()Z

    move-result v0

    if-nez v0, :cond_1

    return v1

    :cond_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result p0

    return p0
.end method

.method private static canonicalPathOf(Ljava/io/File;)Ljava/lang/String;
    .locals 1

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static cleanupFolderSnaps(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, ""

    if-eqz p1, :cond_1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    move-object p1, v0

    :goto_0
    const-string v1, "rpfRestores"

    const-string v2, "dlclistSnap"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    const/4 v4, 0x2

    if-ge v3, v4, :cond_8

    aget-object v4, v1, v3

    invoke-virtual {p0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_4

    :cond_2
    move v5, v2

    :goto_2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_7

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_3

    goto :goto_3

    :cond_3
    const-string v7, "snapPath"

    invoke-virtual {v6, v7, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_3

    :cond_4
    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_5

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    :cond_5
    :try_start_0
    invoke-virtual {v7}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v6

    :cond_6
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_7
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_8
    return-void
.end method

.method public static clearActiveUiCallback(Ljava/lang/Runnable;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sActiveUiCallback:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p0, :cond_1

    const/4 p0, 0x0

    sput-object p0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sActiveUiCallback:Ljava/lang/ref/WeakReference;

    :cond_1
    return-void
.end method

.method private static collectScopedDlcPackContainers(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Z)",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "update/android/dlcpacks"

    const-string v3, "update/x64/dlcpacks"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    const/4 v7, 0x2

    if-ge v6, v7, :cond_2

    aget-object v7, v4, v6

    invoke-static {p1, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v0, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->collectScopedModsDirsForGame(Landroid/content/Context;Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object p0

    const-string p1, "x64/dlcpacks"

    const-string v4, "dlcpacks"

    const-string v6, "android/dlcpacks"

    filled-new-array {v2, v3, v6, p1, v4}, [Ljava/lang/String;

    move-result-object p1

    move v2, v5

    :goto_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_7

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    move v4, v5

    :goto_2
    const/4 v6, 0x5

    if-ge v4, v6, :cond_5

    aget-object v6, p1, v4

    invoke-static {v3, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_3

    new-instance v7, Ljava/io/File;

    aget-object v8, p1, v4

    invoke-direct {v7, v3, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-eqz v8, :cond_3

    move-object v6, v7

    :cond_3
    if-eqz v6, :cond_4

    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    if-eqz p2, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_7
    return-object v0
.end method

.method private static collectScopedModsDirsForGame(Landroid/content/Context;Ljava/io/File;)Ljava/util/ArrayList;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "mods"

    invoke-static {p1, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_1

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    if-eqz v3, :cond_2

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isDirOrHasDlcSubdir(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    if-eqz p0, :cond_9

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_9

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    # Always allow active mods dirs returned by OpenIVModSync.collectActiveModsDirs
    # (including app-owned Android/data/<pkg>/files/game/mods when using a custom gameDir);
    # v1 deduplicates canonical paths.
    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_9

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isDirOrHasDlcSubdir(Ljava/io/File;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_2

    :cond_4
    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    sget-object v7, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    :cond_5
    const/4 v7, 0x1

    goto :goto_1

    :cond_6
    move v7, v3

    :goto_1
    nop

    :cond_7
    invoke-virtual {v1, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_9
    return-object v0
.end method

.method private static computeDlcSyncSignature(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;
    .locals 10

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x100

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x7c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsManifest;->manifestFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    const/16 v3, 0x30

    const/16 v4, 0x3a

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v1, "update/update.rpf"

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectModsUpdateRpfFiles(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    const/4 v3, 0x0

    move v5, v3

    :goto_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_2

    invoke-interface {v1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_2
    const/4 v1, 0x1

    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->collectScopedDlcPackContainers(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/ArrayList;

    move-result-object p0

    nop

    :goto_3
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v3, p1, :cond_4

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    array-length v1, v1

    goto :goto_4

    :cond_3
    const/4 v1, -0x1

    :goto_4
    const-string v2, "|D:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static copyFileAtomic(Ljava/io/File;Ljava/io/File;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_8

    if-nez p1, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".d4t_mt.tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    nop

    nop

    const/4 v1, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    const/high16 v4, 0x10000

    :try_start_2
    new-array v4, v4, [B

    :goto_0
    invoke-virtual {v3, v4}, Ljava/io/FileInputStream;->read([B)I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {p0, v4, v0, v5}, Ljava/io/FileOutputStream;->write([BII)V

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/FileDescriptor;->sync()V

    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    nop

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    nop

    :try_start_4
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_3
    invoke-virtual {v2, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    nop

    nop

    return p0

    :catchall_0
    move-exception p1

    goto :goto_1

    :catchall_1
    move-exception p0

    move-object p0, v1

    :goto_1
    move-object v1, v3

    goto :goto_2

    :catchall_2
    move-exception p0

    move-object p0, v1

    :goto_2
    :try_start_5
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_5

    nop

    if-eqz v1, :cond_4

    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p1

    :cond_4
    :goto_3
    if-eqz p0, :cond_5

    :try_start_7
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p0

    :cond_5
    :goto_4
    return v0

    :catchall_5
    move-exception p1

    if-eqz v1, :cond_6

    :try_start_8
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_5

    :catchall_6
    move-exception v0

    :cond_6
    :goto_5
    if-eqz p0, :cond_7

    :try_start_9
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    goto :goto_6

    :catchall_7
    move-exception p0

    :cond_7
    :goto_6
    throw p1

    :cond_8
    :goto_7
    return v0
.end method

.method public static createModsToggleRow(Landroid/app/Activity;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->createModsToggleRow(Landroid/app/Activity;Ljava/lang/Runnable;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    move-result-object p0

    return-object p0
.end method

.method public static createModsToggleRow(Landroid/app/Activity;Ljava/lang/Runnable;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;
    .locals 1

    if-eqz p1, :cond_0

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sActiveUiCallback:Ljava/lang/ref/WeakReference;

    :cond_0
    new-instance p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v0, "Mods"

    invoke-direct {p1, p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->syncToggleRow(Landroid/content/Context;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    new-instance v0, Lcom/thegwchr/fuzzy/ModsToggleManager$1;

    invoke-direct {v0, p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager$1;-><init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    invoke-virtual {p1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private static deleteEmptyDirs(Ljava/io/File;)V
    .locals 5

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_2

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->deleteEmptyDirs(Ljava/io/File;)V

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    array-length v0, v0

    if-nez v0, :cond_4

    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_4
    return-void

    :cond_5
    :goto_1
    return-void
.end method

.method private static deleteTree(Ljava/io/File;)V
    .locals 4

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->deleteTree(Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method static discoverCustomDlcPacksOnDisk(Landroid/content/Context;Ljava/io/File;Ljava/util/LinkedHashSet;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_4

    if-nez p3, :cond_0

    goto :goto_2

    :cond_0
    if-nez p2, :cond_1

    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->excludeSeparated(Landroid/content/Context;Ljava/io/File;Ljava/util/Set;)Z
    move-result v0
    if-nez v0, :d4_dlc_ready
    return-void

    :d4_dlc_ready
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->collectScopedDlcPackContainers(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/ArrayList;

    move-result-object v1

    move v2, v0

    :goto_0
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-static {v3, v0, p2, p3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->scanCustomDlcContainer(Ljava/io/File;ZLjava/util/LinkedHashSet;Ljava/util/List;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->collectScopedModsDirsForGame(Landroid/content/Context;Ljava/io/File;)Ljava/util/ArrayList;

    move-result-object p0

    nop

    :goto_1
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge v0, p1, :cond_3

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    const/4 v1, 0x1

    invoke-static {p1, v1, p2, p3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->scanCustomDlcContainer(Ljava/io/File;ZLjava/util/LinkedHashSet;Ljava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    return-void

    :cond_4
    :goto_2
    return-void
.end method

.method private static ensureArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;
    .locals 1

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    :try_start_0
    invoke-virtual {p0, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    return-object v0
.end method

.method public static ensureSyncedForLaunch(Landroid/content/Context;)V
    .locals 11

    if-nez p0, :cond_0

    return-void

    :cond_0
    sget-object v1, Lcom/thegwchr/fuzzy/ModsToggleManager;->LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isUserPlacedOpenIvDisabled(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string p0, "ModsToggleManager"

    const-string v0, "Preserving user-placed openiv.disabled Clean Launch marker"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    monitor-exit v1

    return-void

    :cond_1
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v0, :cond_2

    move v4, v2

    goto :goto_0

    :cond_2
    move v4, v3

    :goto_0
    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->syncOpenIvMarkerIfNeeded(Landroid/content/Context;Z)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getStateFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_3

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    :cond_3
    move v2, v3

    :goto_1
    if-eqz v0, :cond_5

    nop

    if-eqz v2, :cond_4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getSnapDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const/4 v2, 0x0

    invoke-static {p0, v8, v0, v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->restoreBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z

    move-result v3

    :cond_4
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->reconcileActiveDlcListLocked(Landroid/content/Context;Ljava/io/File;Z)V

    goto :goto_2

    :cond_5
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_6

    monitor-exit v1

    return-void

    :cond_6
    if-eqz v2, :cond_7

    invoke-static {v8, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isFolderCompletelyStashed(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_7

    monitor-exit v1

    return-void

    :cond_7
    nop

    invoke-static {p0, v6, v3}, Lcom/thegwchr/fuzzy/ModsManifest;->loadForGameFolder(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/List;

    move-result-object v7

    if-eqz v7, :cond_8

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getSnapDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v9

    const/4 v10, 0x0

    move-object v5, p0

    invoke-static/range {v5 .. v10}, Lcom/thegwchr/fuzzy/ModsToggleManager;->stashBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z

    :cond_8
    :goto_2
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method public static ensureSyncedForLaunchAsyncIfDirty(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 3

    if-nez p0, :cond_1

    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void

    :cond_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isLaunchSyncDirty(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_3

    if-eqz p1, :cond_2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_2
    return-void

    :cond_3
    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sLaunchSyncing:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_4

    return-void

    :cond_4
    :try_start_0
    const-string v0, "Syncing mods..."

    invoke-static {p0, v0, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    nop

    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lcom/thegwchr/fuzzy/ModsToggleManager$2;

    invoke-direct {v2, v0, p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager$2;-><init>(Landroid/content/Context;Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string p0, "d4t-launch-sync"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static findFolderEntry(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_2

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1

    const-string v3, "gameFolder"

    const-string v4, ""

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    return-object v2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-object v0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private static findValidDlcRpfInDir(Ljava/io/File;)Ljava/io/File;
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "dlc.rpf"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-nez v3, :cond_1

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x200

    cmp-long p0, v2, v4

    if-gez p0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->hasRpf7Magic(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_3

    move-object v0, v1

    :cond_3
    return-object v0

    :cond_4
    :goto_0
    return-object v0

    :cond_5
    :goto_1
    return-object v0
.end method

.method public static getModsOffGuardMessage(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "Updating mods state, please wait..."

    return-object p0

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->isRunning()Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "Batch install is in progress, please wait until it finishes."

    return-object p0

    :cond_1
    const-string p0, "Mods are OFF \u2014 switch Mods ON first to import or remove mods."

    return-object p0
.end method

.method private static getSnapDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsManifest;->modsRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    new-instance p0, Ljava/io/File;

    const-string v1, "mods_toggle_rpf_snaps"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static getStateFile(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsManifest;->modsRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "mods"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance p0, Ljava/io/File;

    const-string v1, "mods_toggle_state.json"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method public static getToggleValueLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "ON"

    goto :goto_0

    :cond_0
    const-string p0, "OFF"

    :goto_0
    return-object p0
.end method

.method private static hasActionableStateFolder(Ljava/io/File;Ljava/io/File;)Z
    .locals 6

    const/4 v0, 0x1

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->parseStateRoot(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "folders"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_3

    :cond_1
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    goto :goto_2

    :cond_2
    const-string v4, "gameFolder"

    const-string v5, ""

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_1

    :cond_3
    move-object v4, p1

    :goto_1
    if-eqz v4, :cond_4

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {v4}, Ljava/io/File;->canWrite()Z

    move-result v3

    if-eqz v3, :cond_4

    return v0

    :cond_4
    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isLikelyTemporarilyUnmountedPath(Ljava/io/File;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v3, :cond_5

    return v0

    :cond_5
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    return v1

    :cond_7
    :goto_3
    return v0

    :cond_8
    :goto_4
    return v0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static hasManagedOpenIvDisabledMarker(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "openiv.disabled"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_1

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isManagedOpenIvMarker(Ljava/io/File;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    return v3

    :catchall_0
    move-exception v2

    :cond_1
    nop

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isManagedOpenIvMarker(Ljava/io/File;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_2

    return v3

    :catchall_1
    move-exception p0

    :cond_2
    nop

    return v1
.end method

.method private static hasRpf7Magic(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x4

    new-array v1, v0, [B

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v3, v1, v2, v0}, Ljava/io/FileInputStream;->read([BII)I

    move-result p0

    if-ne p0, v0, :cond_0

    aget-byte p0, v1, v2

    const/16 v0, 0x37

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    aget-byte v0, v1, p0

    const/16 v4, 0x46

    if-ne v0, v4, :cond_0

    const/4 v0, 0x2

    aget-byte v0, v1, v0

    const/16 v4, 0x50

    if-ne v0, v4, :cond_0

    const/4 v0, 0x3

    aget-byte v0, v1, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v1, 0x52

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    move p0, v2

    :goto_0
    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return p0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    return v2
.end method

.method private static hashPathHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/zip/CRC32;->update([B)V

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%08x"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static invalidateDlcSyncCache(Landroid/content/Context;)V
    .locals 3

    const-string v0, "d4t_dlclist_sync_sig_v2"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v1, "launcher"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    nop

    return-void
.end method

.method private static isDefaultAppGameDirLocal(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 7

    const-string v0, "game"

    const/4 v1, 0x0

    if-eqz p0, :cond_6

    if-eqz p1, :cond_6

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_2

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_4

    move v4, v1

    :goto_0
    array-length v5, v2

    if-ge v4, v5, :cond_4

    aget-object v5, v2, v4

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v5, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_2
    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v5, :cond_3

    return v3

    :cond_3
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :catchall_0
    move-exception v2

    :cond_4
    nop

    :try_start_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p0, :cond_5

    return v3

    :catchall_1
    move-exception p0

    :cond_5
    nop

    return v1

    :cond_6
    :goto_2
    return v1
.end method

.method private static isDirOrHasDlcSubdir(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v3, "update/x64/dlcpacks"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/io/File;

    const-string v3, "update/android/dlcpacks"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/io/File;

    const-string v3, "x64/dlcpacks"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/io/File;

    const-string v3, "android/dlcpacks"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    new-instance v1, Ljava/io/File;

    const-string v3, "dlcpacks"

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move v0, v2

    :cond_3
    return v0
.end method

.method private static isDlcPackPresentOnDisk(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
    .locals 17

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    const/4 v2, 0x0

    if-eqz v0, :cond_9

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto/16 :goto_3

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "update/android/dlcpacks/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "/dlc.rpf"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "update/x64/dlcpacks/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    filled-new-array {v3, v6}, [Ljava/lang/String;

    move-result-object v3

    move v6, v2

    :goto_0
    const-wide/16 v8, 0x20

    const/4 v10, 0x1

    const/4 v11, 0x2

    if-ge v6, v11, :cond_2

    aget-object v11, v3, v6

    invoke-static {v0, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_1

    invoke-virtual {v11}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_1

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v11

    cmp-long v8, v11, v8

    if-ltz v8, :cond_1

    return v10

    :cond_1
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v3, p0

    invoke-static {v3, v0}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    if-eqz v0, :cond_8

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "android/dlcpacks/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "x64/dlcpacks/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlcpacks/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v15

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    filled-new-array/range {v11 .. v16}, [Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move v3, v2

    :goto_2
    const/4 v5, 0x6

    if-ge v3, v5, :cond_7

    aget-object v5, v1, v3

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_5

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_5
    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v5

    cmp-long v5, v5, v8

    if-ltz v5, :cond_6

    return v10

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_7
    goto :goto_1

    :cond_8
    return v2

    :cond_9
    :goto_3
    return v2
.end method

.method static isFolderCompletelyStashed(Ljava/io/File;Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->parseStateRoot(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v1, "folders"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->findFolderEntry(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string p1, "1"

    const-string v1, "complete"

    const-string v2, "0"

    invoke-virtual {p0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0

    :catchall_0
    move-exception p0

    return v0

    :cond_4
    :goto_1
    return v0
.end method

.method public static isInstalledFilePresentOrStashed(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    const-string v4, ".d4t_mods_disabled"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3

    return v2

    :cond_3
    return v0

    :cond_4
    :goto_0
    return v0
.end method

.method public static isLaunchSyncDirty(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result v1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getStateFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_1

    move v4, v3

    goto :goto_0

    :cond_1
    move v4, v0

    :goto_0
    if-eqz v1, :cond_6

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isUserPlacedOpenIvDisabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->hasManagedOpenIvDisabledMarker(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v3

    :cond_3
    if-eqz v4, :cond_4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->hasActionableStateFolder(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v3

    :cond_4
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->computeDlcSyncSignature(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readSavedDlcSyncSig(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    return v3

    :cond_5
    return v0

    :cond_6
    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_7

    return v3

    :cond_7
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_8

    return v0

    :cond_8
    if-eqz v4, :cond_9

    invoke-static {v2, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isFolderCompletelyStashed(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_9

    return v0

    :cond_9
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsManifest;->manifestFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-wide/16 v4, 0x10

    cmp-long p0, v1, v4

    if-lez p0, :cond_a

    move v0, v3

    :cond_a
    return v0

    :catchall_0
    move-exception p0

    return v0
.end method

.method private static isLikelyTemporarilyUnmountedPath(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    return v2

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x5c

    const/16 v3, 0x2f

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v1, "/storage/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "/storage/emulated/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const/16 v1, 0x9

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-lez v1, :cond_2

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_2
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_5

    return v2

    :cond_3
    const-string v1, "/mnt/media_rw/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/16 v1, 0xe

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    if-lez v1, :cond_4

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_4
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_6

    return v2

    :cond_5
    nop

    :cond_6
    return v0
.end method

.method private static isManagedOpenIvMarker(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-lez v3, :cond_3

    const-wide/16 v3, 0x80

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_0

    :cond_1
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v1, "mods_disabled_by_mods_manager"

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0

    :catchall_0
    move-exception p0

    return v0

    :cond_3
    :goto_0
    return v0

    :cond_4
    :goto_1
    return v0
.end method

.method public static isModsEnabled(Landroid/content/Context;)Z
    .locals 4

    const-string v0, "d4t_mods_enabled"

    const/4 v1, 0x1

    if-nez p0, :cond_0

    return v1

    :cond_0
    :try_start_0
    const-string v2, "launcher"

    const/4 v3, 0x0

    invoke-virtual {p0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    if-eqz v2, :cond_1

    invoke-interface {v2, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return p0

    :catchall_0
    move-exception v0

    :cond_1
    nop

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result p0

    xor-int/2addr p0, v1

    return p0
.end method

.method public static isToggling()Z
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    return v0
.end method

.method public static isUserPlacedOpenIvDisabled(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "openiv.disabled"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x1

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_1

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isManagedOpenIvMarker(Ljava/io/File;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    return v3

    :catchall_0
    move-exception v2

    :cond_1
    nop

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isManagedOpenIvMarker(Ljava/io/File;)Z

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez p0, :cond_2

    return v3

    :catchall_1
    move-exception p0

    :cond_2
    nop

    return v1
.end method

.method private static isValidCustomDlcPackName(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_9

    const/16 v3, 0x40

    if-gt v1, v3, :cond_9

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x2e

    if-ne v3, v4, :cond_1

    goto :goto_3

    :cond_1
    move v3, v0

    :goto_0
    if-ge v3, v1, :cond_8

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x61

    if-lt v4, v5, :cond_2

    const/16 v5, 0x7a

    if-le v4, v5, :cond_6

    :cond_2
    const/16 v5, 0x41

    if-lt v4, v5, :cond_3

    const/16 v5, 0x5a

    if-le v4, v5, :cond_6

    :cond_3
    const/16 v5, 0x30

    if-lt v4, v5, :cond_4

    const/16 v5, 0x39

    if-le v4, v5, :cond_6

    :cond_4
    const/16 v5, 0x5f

    if-eq v4, v5, :cond_6

    const/16 v5, 0x2d

    if-ne v4, v5, :cond_5

    goto :goto_1

    :cond_5
    move v4, v0

    goto :goto_2

    :cond_6
    :goto_1
    move v4, v2

    :goto_2
    if-nez v4, :cond_7

    return v0

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    return v2

    :cond_9
    :goto_3
    return v0
.end method

.method private static loadOrInitStateRoot(Ljava/io/File;)Lorg/json/JSONObject;
    .locals 2

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->parseStateRoot(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    :cond_0
    nop

    :cond_1
    new-instance p0, Lorg/json/JSONObject;

    invoke-direct {p0}, Lorg/json/JSONObject;-><init>()V

    :try_start_1
    const-string v0, "version"

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    const-string v0, "folders"

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :goto_0
    nop

    return-object p0
.end method

.method private static logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    .locals 0

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    :try_start_0
    invoke-interface {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;->onLog(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_0
    :goto_0
    return-void
.end method

.method private static moveFileFast(Ljava/io/File;Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_5

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    :cond_2
    invoke-virtual {p0, p1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->copyFileAtomic(Ljava/io/File;Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    return v2

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v0
.end method

.method static normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    return-object p0
.end method

.method private static notifyActiveUiCallback()V
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sActiveUiCallback:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Runnable;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    :try_start_0
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :cond_1
    :goto_1
    return-void
.end method

.method public static paintToggleRow(Lcom/thegwchr/fuzzy/GtaFrontend$Row;Z)V
    .locals 2

    if-eqz p0, :cond_3

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    const-string v1, "ON"

    goto :goto_0

    :cond_1
    const-string v1, "OFF"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const p1, -0xa31e62

    goto :goto_1

    :cond_2
    const/16 p1, -0x7576

    :goto_1
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    return-void

    :cond_3
    :goto_2
    return-void
.end method

.method private static parseStateRoot(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p0, "folders"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "version"

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    const-string v3, "gameFolder"

    const-string v4, ""

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, "stashedFiles"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_1

    const-string v3, "rpfRestores"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_3

    :cond_1
    const-string v3, "complete"

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    const/4 v4, 0x1

    invoke-virtual {v0, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_2
    invoke-virtual {v2, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_3
    invoke-virtual {v1, p0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    return-object v1
.end method

.method private static persistPref(Landroid/content/Context;Z)V
    .locals 2

    :try_start_0
    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "d4t_mods_enabled"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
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

.method private static persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeTextAtomic(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private static putLeInt([BII)V
    .locals 2

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private static putLeLong([BIJ)V
    .locals 4

    const-wide v0, 0xffffffffL

    and-long v2, p2, v0

    long-to-int v2, v2

    invoke-static {p0, p1, v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->putLeInt([BII)V

    add-int/lit8 p1, p1, 0x4

    const/16 v2, 0x20

    ushr-long/2addr p2, v2

    and-long/2addr p2, v0

    long-to-int p2, p2

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->putLeInt([BII)V

    return-void
.end method

.method private static readAllBytes(Ljava/io/File;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-lez v2, :cond_5

    const-wide/32 v4, 0x4000000

    cmp-long v2, v0, v4

    if-lez v2, :cond_0

    goto :goto_5

    :cond_0
    long-to-int v0, v0

    new-array v1, v0, [B

    nop

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 p0, 0x0

    :goto_0
    if-ge p0, v0, :cond_2

    sub-int v4, v0, p0

    :try_start_1
    invoke-virtual {v2, v1, p0, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gtz v4, :cond_1

    goto :goto_1

    :cond_1
    add-int/2addr p0, v4

    goto :goto_0

    :catchall_0
    move-exception p0

    move-object v3, v2

    goto :goto_3

    :cond_2
    :goto_1
    if-ne p0, v0, :cond_3

    move-object v3, v1

    :cond_3
    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p0

    :goto_2
    return-object v3

    :catchall_2
    move-exception p0

    :goto_3
    if-eqz v3, :cond_4

    :try_start_3
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    :cond_4
    :goto_4
    throw p0

    :cond_5
    :goto_5
    return-object v3
.end method

.method private static readCStringAscii([B)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_0

    aget-byte v2, p0, v1

    if-eqz v2, :cond_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v0, v1, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v2
.end method

.method private static readLeInt([BI)I
    .locals 2

    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static readLeLong([BI)J
    .locals 4

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result p0

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x20

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static readSavedDlcSyncSig(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    :try_start_0
    const-string v1, "launcher"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    const-string v1, "d4t_dlclist_sync_sig_v2"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_0
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method private static readSlot16(Ljava/io/File;J)[B
    .locals 6

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v2, "r"

    invoke-direct {v1, p0, v2}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const-wide/16 v2, 0x10

    cmp-long p0, p1, v2

    if-ltz p0, :cond_1

    add-long/2addr v2, p1

    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    cmp-long p0, v2, v4

    if-lez p0, :cond_0

    goto :goto_1

    :cond_0
    const/16 p0, 0x10

    new-array p0, p0, [B

    invoke-virtual {v1, p1, p2}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v1, p0}, Ljava/io/RandomAccessFile;->readFully([B)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    nop

    nop

    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p1

    :goto_0
    return-object p0

    :catchall_1
    move-exception p0

    goto :goto_3

    :cond_1
    :goto_1
    nop

    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :goto_2
    return-object v0

    :catchall_3
    move-exception p0

    move-object v1, v0

    :goto_3
    nop

    if-eqz v1, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_4

    :catchall_4
    move-exception p0

    :cond_2
    :goto_4
    return-object v0
.end method

.method private static readTextFile(Ljava/io/File;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readAllBytes(Ljava/io/File;)[B

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method public static reconcileActiveDlcListIfNeeded(Landroid/content/Context;Ljava/io/File;Z)V
    .locals 1

    if-eqz p0, :cond_1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->reconcileActiveDlcListLocked(Landroid/content/Context;Ljava/io/File;Z)V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_1
    :goto_0
    return-void
.end method

.method private static reconcileActiveDlcListLocked(Landroid/content/Context;Ljava/io/File;Z)V
    .locals 9

    if-eqz p0, :cond_f

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_d

    :cond_0
    const-string v1, "ModsToggleManager"

    if-nez p1, :cond_1

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto/16 :goto_a

    :cond_1
    :goto_0
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_2

    goto/16 :goto_c

    :cond_2
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->computeDlcSyncSignature(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez p2, :cond_3

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readSavedDlcSyncSig(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    return-void

    :cond_3
    const/4 p2, 0x0

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsManifest;->loadForGameFolder(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/List;

    move-result-object v0

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz v0, :cond_9

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_9

    move v3, p2

    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;

    if-eqz v4, :cond_8

    iget-object v6, v4, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->dlcPackNames:Ljava/util/List;

    if-nez v6, :cond_4

    goto :goto_4

    :cond_4
    move v6, p2

    :goto_2
    iget-object v7, v4, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->dlcPackNames:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_8

    iget-object v7, v4, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->dlcPackNames:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_6

    goto :goto_3

    :cond_6
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-static {p0, p1, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isDlcPackPresentOnDisk(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    :cond_8
    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_9
    invoke-static {p0, p1, v2, v5}, Lcom/thegwchr/fuzzy/ModsToggleManager;->discoverCustomDlcPacksOnDisk(Landroid/content/Context;Ljava/io/File;Ljava/util/LinkedHashSet;Ljava/util/List;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_c

    const-string p2, "update/update.rpf"

    invoke-static {p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_b

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_b

    invoke-virtual {v4}, Ljava/io/File;->canWrite()Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p2, :cond_b

    nop

    :try_start_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsManifest;->backupsRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object p2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz p2, :cond_a

    :try_start_2
    invoke-static {p2, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getDlcListOrigBackupFile(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v8, p2

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object p2, v0

    move-object v2, p0

    goto :goto_7

    :cond_a
    const/4 p2, 0x0

    move-object v8, p2

    :goto_5
    const/4 v6, 0x1

    const/4 v7, 0x0

    const/4 v3, 0x0

    move-object v2, p0

    :try_start_3
    invoke-static/range {v2 .. v8}, Lcom/thegwchr/fuzzy/ModsRpf7;->patchUpdateRpfDlcList(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;ZLjava/io/File;Ljava/io/File;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_8

    :catchall_2
    move-exception v0

    goto :goto_6

    :catchall_3
    move-exception v0

    move-object v2, p0

    :goto_6
    move-object p2, v0

    :goto_7
    :try_start_4
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "reconcile base update.rpf dlclist failed: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    :cond_b
    move-object v2, p0

    :goto_8
    const/4 p0, 0x1

    invoke-static {v2, p1, v5, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->syncModsUpdateDlcList(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Z)V

    goto :goto_9

    :cond_c
    move-object v2, p0

    :goto_9
    invoke-static {v2, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->computeDlcSyncSignature(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_d

    invoke-static {v2, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->saveDlcSyncSig(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :cond_d
    goto :goto_b

    :goto_a
    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "reconcileActiveDlcListLocked failed: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_b
    return-void

    :cond_e
    :goto_c
    return-void

    :cond_f
    :goto_d
    return-void
.end method

.method static replaySingleRpfPatch(Ljava/io/File;Lorg/json/JSONObject;)Z
    .locals 13

    const-string v0, ""

    const/4 v1, 0x0

    :try_start_0
    const-string v2, "relPath"

    invoke-virtual {p1, v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "kind"

    invoke-virtual {p1, v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "snapPath"

    invoke-virtual {p1, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_c

    :cond_0
    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_d

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_b

    :cond_1
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readAllBytes(Ljava/io/File;)[B

    move-result-object p1

    if-eqz p1, :cond_c

    array-length v0, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    if-nez v0, :cond_2

    goto/16 :goto_a

    :cond_2
    nop

    const/4 v0, 0x0

    :try_start_1
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v4, "rw"

    invoke-direct {v2, p0, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    const-string p0, "header"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    const/4 v0, 0x1

    if-eqz p0, :cond_4

    array-length p0, p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    int-to-long v6, p0

    cmp-long p0, v4, v6

    if-gez p0, :cond_3

    nop

    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    return v1

    :cond_3
    const-wide/16 v3, 0x0

    :try_start_4
    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v2, p1}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_6

    nop

    nop

    :try_start_5
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :goto_1
    return v0

    :cond_4
    :try_start_6
    const-string p0, "slots"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_a

    array-length p0, p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_6

    const/4 v3, 0x4

    if-ge p0, v3, :cond_5

    nop

    :try_start_7
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :goto_2
    return v1

    :cond_5
    :try_start_8
    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result p0

    if-lez p0, :cond_9

    mul-int/lit8 v6, p0, 0x18

    add-int/2addr v6, v3

    array-length v7, p1

    if-le v6, v7, :cond_6

    goto :goto_5

    :cond_6
    move v6, v1

    :goto_3
    if-ge v6, p0, :cond_8

    mul-int/lit8 v7, v6, 0x18

    add-int/2addr v7, v3

    invoke-static {p1, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeLong([BI)J

    move-result-wide v8

    const-wide/16 v10, 0x10

    cmp-long v12, v8, v10

    if-ltz v12, :cond_7

    add-long/2addr v10, v8

    cmp-long v10, v10, v4

    if-gtz v10, :cond_7

    invoke-virtual {v2, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    add-int/lit8 v7, v7, 0x8

    const/16 v8, 0x10

    invoke-virtual {v2, p1, v7, v8}, Ljava/io/RandomAccessFile;->write([BII)V

    :cond_7
    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_8
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    nop

    nop

    :try_start_9
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p0

    :goto_4
    return v0

    :cond_9
    :goto_5
    nop

    :try_start_a
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_6

    :catchall_4
    move-exception p0

    :goto_6
    return v1

    :cond_a
    nop

    :try_start_b
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_7

    :catchall_5
    move-exception p0

    :goto_7
    goto :goto_d

    :catchall_6
    move-exception p0

    move-object v0, v2

    goto :goto_8

    :catchall_7
    move-exception p0

    :goto_8
    if-eqz v0, :cond_b

    :try_start_c
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    goto :goto_9

    :catchall_8
    move-exception p1

    :cond_b
    :goto_9
    :try_start_d
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_9

    :cond_c
    :goto_a
    return v1

    :cond_d
    :goto_b
    return v1

    :cond_e
    :goto_c
    return v1

    :catchall_9
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "replaySingleRpfPatch failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ModsToggleManager"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_d
    return v1
.end method

.method private static resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;
    .locals 2

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->accessible(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->canWrite()Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0
.end method

.method static restoreBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z
    .locals 31

    move-object/from16 v8, p1

    move-object/from16 v9, p2

    move-object/from16 v10, p3

    const-string v11, "folders"

    const-string v12, "ModsToggleManager"

    if-eqz v8, :cond_34

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1b

    :cond_0
    :try_start_0
    invoke-static {v8}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readTextFile(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_33

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const/16 v19, 0x0

    goto/16 :goto_19

    :cond_1
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->parseStateRoot(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    if-eqz v15, :cond_31

    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_2

    const/16 v19, 0x0

    goto/16 :goto_18

    :cond_2
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    nop

    nop

    nop

    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v16
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v2, ""

    if-eqz v16, :cond_3

    :try_start_1
    invoke-static/range {v16 .. v16}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    move-object v3, v0

    goto :goto_0

    :cond_3
    move-object v3, v2

    :goto_0
    nop

    const/4 v0, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x1

    :goto_1
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_2b

    invoke-virtual {v15, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_4

    move-object v13, v1

    move-object/from16 v29, v2

    move-object/from16 v22, v3

    move/from16 v25, v4

    move-object/from16 v21, v15

    const/16 v19, 0x0

    move-object/from16 v1, p0

    goto/16 :goto_16

    :cond_4
    const-string v7, "gameFolder"

    invoke-virtual {v6, v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v19
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-nez v19, :cond_5

    const/16 v19, 0x0

    :try_start_2
    new-instance v14, Ljava/io/File;

    invoke-direct {v14, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    const/16 v19, 0x0

    move-object/from16 v14, v16

    :goto_2
    if-eqz v14, :cond_6

    invoke-static {v14}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v20

    move-object/from16 v13, v20

    goto :goto_3

    :cond_6
    move-object v13, v2

    :goto_3
    const/16 v20, 0x1

    if-eqz v16, :cond_8

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-nez v21, :cond_8

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v21

    if-nez v21, :cond_7

    invoke-virtual {v3, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_8

    :cond_7
    move/from16 v13, v20

    goto :goto_4

    :cond_8
    move/from16 v13, v19

    :goto_4
    if-eqz v14, :cond_28

    invoke-virtual {v14}, Ljava/io/File;->isDirectory()Z

    move-result v21

    if-eqz v21, :cond_28

    invoke-virtual {v14}, Ljava/io/File;->canWrite()Z

    move-result v21

    if-nez v21, :cond_9

    move-object/from16 v29, v2

    move-object/from16 v22, v3

    move/from16 v25, v4

    move/from16 v28, v13

    move-object/from16 v21, v15

    move-object v13, v1

    move-object v15, v6

    move-object/from16 v1, p0

    goto/16 :goto_15

    :cond_9
    new-instance v7, Ljava/io/File;

    move-object/from16 v21, v1

    const-string v1, ".d4t_mods_disabled"

    invoke-direct {v7, v14, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    nop

    move-object/from16 v22, v3

    const-string v3, "stashedFiles"

    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_10

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v23

    add-int/lit8 v23, v23, -0x1

    move/from16 v24, v0

    move/from16 v0, v23

    move/from16 v23, v20

    :goto_5
    if-ltz v0, :cond_f

    move/from16 v25, v4

    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_a

    move/from16 v26, v0

    move-object/from16 v27, v3

    move/from16 v28, v13

    goto :goto_6

    :cond_a
    move/from16 v26, v0

    const-string v0, "modId"

    invoke-virtual {v4, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v27, v3

    const-string v3, "relPath"

    invoke-virtual {v4, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_d

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_b

    move/from16 v28, v13

    goto :goto_6

    :cond_b
    new-instance v4, Ljava/io/File;

    move/from16 v28, v13

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v7, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v4, v13, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v14, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-static {v4, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->moveFileFast(Ljava/io/File;Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_c

    add-int/lit8 v24, v24, 0x1

    goto :goto_6

    :cond_c
    move/from16 v23, v19

    goto :goto_6

    :cond_d
    move/from16 v28, v13

    :cond_e
    :goto_6
    add-int/lit8 v0, v26, -0x1

    move/from16 v4, v25

    move-object/from16 v3, v27

    move/from16 v13, v28

    goto :goto_5

    :cond_f
    move/from16 v25, v4

    move/from16 v28, v13

    goto :goto_7

    :cond_10
    move/from16 v25, v4

    move/from16 v28, v13

    move/from16 v24, v0

    move/from16 v23, v20

    :goto_7
    const-string v0, "rpfRestores"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    const-string v3, "snapPath"

    if-eqz v0, :cond_16

    :try_start_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    :goto_8
    if-ltz v4, :cond_15

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_11

    move-object/from16 v26, v0

    goto :goto_a

    :cond_11
    invoke-static {v14, v13}, Lcom/thegwchr/fuzzy/ModsToggleManager;->replaySingleRpfPatch(Ljava/io/File;Lorg/json/JSONObject;)Z

    move-result v26

    if-eqz v26, :cond_13

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v13, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v26

    if-nez v26, :cond_12

    move-object/from16 v26, v0

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v13}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_12
    move-object/from16 v26, v0

    :goto_9
    goto :goto_a

    :cond_13
    move-object/from16 v26, v0

    invoke-virtual {v13, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_14

    new-instance v13, Ljava/io/File;

    invoke-direct {v13, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_14

    move/from16 v23, v19

    :cond_14
    :goto_a
    add-int/lit8 v4, v4, -0x1

    move-object/from16 v0, v26

    goto :goto_8

    :cond_15
    move v13, v5

    goto :goto_b

    :cond_16
    move v13, v5

    :goto_b
    const-string v0, "dlclistSnap"

    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    const-string v4, "dlcPacks"

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz v4, :cond_18

    move-object/from16 v26, v6

    move/from16 v6, v19

    :goto_c
    move-object/from16 v27, v7

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_19

    invoke-virtual {v4, v6, v2}, Lorg/json/JSONArray;->optString(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v29

    if-nez v29, :cond_17

    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_17
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v7, v27

    goto :goto_c

    :cond_18
    move-object/from16 v26, v6

    move-object/from16 v27, v7

    :cond_19
    nop

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_1d

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move/from16 v6, v19

    :goto_d
    if-ltz v4, :cond_1e

    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-nez v7, :cond_1a

    goto :goto_e

    :cond_1a
    invoke-static {v14, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->replaySingleRpfPatch(Ljava/io/File;Lorg/json/JSONObject;)Z

    move-result v29

    if-eqz v29, :cond_1c

    nop

    invoke-virtual {v7, v3, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1b

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1b
    move/from16 v6, v20

    :cond_1c
    :goto_e
    add-int/lit8 v4, v4, -0x1

    goto :goto_d

    :cond_1d
    move/from16 v6, v19

    :cond_1e
    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_22

    if-eqz p0, :cond_22

    if-nez v6, :cond_21

    const-string v0, "update/update.rpf"

    invoke-static {v14, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_20

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    if-eqz v0, :cond_20

    nop

    :try_start_4
    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsManifest;->backupsRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-static {v0, v14}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getDlcListOrigBackupFile(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object v7, v0

    goto :goto_f

    :cond_1f
    const/4 v0, 0x0

    move-object v7, v0

    :goto_f
    move-object v4, v5

    const/4 v5, 0x1

    const/4 v6, 0x0

    move-object/from16 v29, v2

    const/4 v2, 0x0

    move/from16 v30, v13

    move-object/from16 v13, v21

    move-object/from16 v21, v15

    move-object/from16 v15, v26

    move-object/from16 v26, v1

    move-object/from16 v1, p0

    :try_start_5
    invoke-static/range {v1 .. v7}, Lcom/thegwchr/fuzzy/ModsRpf7;->patchUpdateRpfDlcList(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;ZLjava/io/File;Ljava/io/File;)I
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_11

    :catchall_0
    move-exception v0

    goto :goto_10

    :catchall_1
    move-exception v0

    move-object/from16 v29, v2

    move-object v4, v5

    move/from16 v30, v13

    move-object/from16 v13, v21

    move-object/from16 v21, v15

    move-object/from16 v15, v26

    move-object/from16 v26, v1

    move-object/from16 v1, p0

    :goto_10
    :try_start_6
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "dlclist fallback restore failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_11

    :cond_20
    move-object/from16 v29, v2

    move-object v4, v5

    move/from16 v30, v13

    move-object/from16 v13, v21

    move-object/from16 v21, v15

    move-object/from16 v15, v26

    move-object/from16 v26, v1

    move-object/from16 v1, p0

    goto :goto_11

    :cond_21
    move-object/from16 v29, v2

    move-object v4, v5

    move/from16 v30, v13

    move-object/from16 v13, v21

    move-object/from16 v21, v15

    move-object/from16 v15, v26

    move-object/from16 v26, v1

    move-object/from16 v1, p0

    :goto_11
    move/from16 v2, v20

    :try_start_7
    invoke-static {v1, v14, v4, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->syncModsUpdateDlcList(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Z)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    goto :goto_12

    :catchall_2
    move-exception v0

    :try_start_8
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "syncModsUpdateDlcList failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v12, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12

    :cond_22
    move-object/from16 v29, v2

    move/from16 v30, v13

    move-object/from16 v13, v21

    move-object/from16 v21, v15

    move-object/from16 v15, v26

    move-object/from16 v26, v1

    move-object/from16 v1, p0

    :goto_12
    if-eqz v23, :cond_25

    invoke-virtual/range {v26 .. v26}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_23

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_23
    goto :goto_13

    :cond_24
    invoke-static/range {v27 .. v27}, Lcom/thegwchr/fuzzy/ModsToggleManager;->deleteEmptyDirs(Ljava/io/File;)V

    add-int/lit8 v17, v17, 0x1

    move/from16 v0, v24

    move/from16 v5, v30

    goto/16 :goto_16

    :cond_25
    invoke-virtual {v13, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    if-nez v28, :cond_27

    if-nez v16, :cond_26

    goto :goto_14

    :cond_26
    move/from16 v0, v24

    move/from16 v5, v30

    goto :goto_16

    :cond_27
    :goto_14
    move/from16 v18, v19

    move/from16 v0, v24

    move/from16 v5, v30

    goto :goto_16

    :cond_28
    move-object/from16 v29, v2

    move-object/from16 v22, v3

    move/from16 v25, v4

    move/from16 v28, v13

    move-object/from16 v21, v15

    move-object v13, v1

    move-object v15, v6

    move-object/from16 v1, p0

    :goto_15
    if-nez v28, :cond_29

    invoke-static {v14}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isLikelyTemporarilyUnmountedPath(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_29

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Pruned removed game folder from toggle state: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    invoke-static {v15, v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->cleanupFolderSnaps(Lorg/json/JSONObject;Ljava/io/File;)V

    goto :goto_16

    :cond_29
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Game folder not accessible to restore stashed mods (deferred): "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v10, v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    invoke-virtual {v13, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    if-eqz v28, :cond_2a

    move/from16 v18, v19

    :cond_2a
    :goto_16
    add-int/lit8 v4, v25, 0x1

    move-object v1, v13

    move-object/from16 v15, v21

    move-object/from16 v3, v22

    move-object/from16 v2, v29

    goto/16 :goto_1

    :cond_2b
    move-object v13, v1

    const/16 v19, 0x0

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_2c

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    if-eqz v9, :cond_2d

    invoke-static {v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->deleteTree(Ljava/io/File;)V

    goto :goto_17

    :cond_2c
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "version"

    const/4 v3, 0x2

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v1, v11, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-static {v8, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    :cond_2d
    :goto_17
    if-gtz v0, :cond_2e

    if-lez v5, :cond_2f

    :cond_2e
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Restored "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " mod file(s) & "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " RPF patch(es)."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v10, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    :cond_2f
    if-nez v16, :cond_30

    if-nez v17, :cond_30

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_30

    return v19

    :cond_30
    return v18

    :cond_31
    const/16 v19, 0x0

    :goto_18
    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    if-eqz v9, :cond_32

    invoke-static {v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->deleteTree(Ljava/io/File;)V

    :cond_32
    const/16 v20, 0x1

    return v20

    :cond_33
    const/16 v19, 0x0

    :goto_19
    invoke-virtual {v8}, Ljava/io/File;->delete()Z
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    const/16 v20, 0x1

    return v20

    :catchall_3
    move-exception v0

    goto :goto_1a

    :catchall_4
    move-exception v0

    const/16 v19, 0x0

    :goto_1a
    const-string v1, "restoreBuiltInModsLocked failed"

    invoke-static {v12, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return v19

    :cond_34
    :goto_1b
    const/16 v20, 0x1

    return v20
.end method

.method private static saveDlcSyncSig(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    :try_start_0
    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "d4t_dlclist_sync_sig_v2"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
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

.method private static scanCustomDlcContainer(Ljava/io/File;ZLjava/util/LinkedHashSet;Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_9

    array-length v0, p0

    if-nez v0, :cond_1

    goto :goto_2

    :cond_1
    const/4 v0, 0x0

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_8

    aget-object v1, p0, v0

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isValidCustomDlcPackName(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    goto :goto_1

    :cond_3
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    if-eqz p1, :cond_4

    sget-object v4, Lcom/thegwchr/fuzzy/ModsToggleManager;->MODS_STRUCTURAL_DIRS:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    invoke-virtual {p2, v3}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_1

    :cond_6
    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->findValidDlcRpfInDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_7

    invoke-virtual {p2, v3}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_7
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_8
    return-void

    :cond_9
    :goto_2
    return-void

    :cond_a
    :goto_3
    return-void
.end method

.method public static setModsEnabled(Landroid/content/Context;ZLcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z
    .locals 9

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    :cond_0
    sget-object v2, Lcom/thegwchr/fuzzy/ModsToggleManager;->LOCK:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getStateFile(Landroid/content/Context;)Ljava/io/File;

    move-result-object v6

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getSnapDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v7

    const/4 v0, 0x1

    if-nez p1, :cond_7

    const-string v3, "Disabling mods (preserving all mod files)..."

    invoke-static {p2, v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v4, :cond_5

    if-eqz v6, :cond_1

    :try_start_1
    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {v6, v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isFolderCompletelyStashed(Ljava/io/File;Ljava/io/File;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_1

    move v3, v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    move-object v8, p2

    goto/16 :goto_3

    :cond_1
    move v3, v1

    :goto_0
    if-nez v3, :cond_4

    nop

    :try_start_2
    invoke-static {p0, v4, v1}, Lcom/thegwchr/fuzzy/ModsManifest;->loadForGameFolder(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/List;

    move-result-object v5

    if-eqz v5, :cond_3

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v3
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    if-nez v3, :cond_3

    move-object v3, p0

    move-object v8, p2

    :try_start_3
    invoke-static/range {v3 .. v8}, Lcom/thegwchr/fuzzy/ModsToggleManager;->stashBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "Failed to stash built-in mods cleanly; rolling back."

    invoke-static {v8, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    if-eqz v6, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {v3, v6, v7, v8}, Lcom/thegwchr/fuzzy/ModsToggleManager;->restoreBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_2
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    return v1

    :cond_3
    move-object v3, p0

    move-object v8, p2

    goto :goto_1

    :cond_4
    move-object v3, p0

    move-object v8, p2

    goto :goto_1

    :cond_5
    move-object v3, p0

    move-object v8, p2

    :cond_6
    :goto_1
    :try_start_5
    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeOpenIvDisabledMarker(Landroid/content/Context;Z)V

    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistPref(Landroid/content/Context;Z)V

    const-string p0, "Mods OFF \u2014 game will run without mods. Mod files are kept intact."

    invoke-static {v8, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    :try_start_6
    monitor-exit v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    return v0

    :cond_7
    move-object v3, p0

    move-object v8, p2

    :try_start_7
    const-string p0, "Enabling mods..."

    invoke-static {v8, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    if-eqz v6, :cond_8

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_8

    invoke-static {v3, v6, v7, v8}, Lcom/thegwchr/fuzzy/ModsToggleManager;->restoreBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z

    move-result p0

    if-nez p0, :cond_8

    const-string p0, "Could not restore all stashed mods \u2014 Mods remain OFF."

    invoke-static {v8, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :try_start_8
    monitor-exit v2
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    return v1

    :cond_8
    :try_start_9
    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeOpenIvDisabledMarker(Landroid/content/Context;Z)V

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistPref(Landroid/content/Context;Z)V

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->invalidateDlcSyncCache(Landroid/content/Context;)V

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->resolveAccessibleGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p0

    invoke-static {v3, p0, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->reconcileActiveDlcListLocked(Landroid/content/Context;Ljava/io/File;Z)V

    const-string p0, "Mods ON \u2014 all installed mods active for Story & SANDBOX."

    invoke-static {v8, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    :try_start_a
    monitor-exit v2

    return v0

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v8, p2

    :goto_2
    move-object p0, v0

    :goto_3
    const-string p2, "ModsToggleManager"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "setModsEnabled("

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ") failed"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {p0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Mods toggle error: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v8, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V

    monitor-exit v2

    return v1

    :catchall_3
    move-exception v0

    move-object p0, v0

    monitor-exit v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw p0
.end method

.method public static showModsOffGuardMessage(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->getModsOffGuardMessage(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method public static showToggleBusyMessage(Landroid/content/Context;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    const-string v0, "Updating mods state, please wait..."

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :goto_0
    nop

    return-void
.end method

.method static stashBuiltInModsLocked(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/io/File;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)Z
    .locals 29
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;",
            ">;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;",
            ")Z"
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v10, p2

    move-object/from16 v5, p3

    const-string v1, "folders"

    const/4 v11, 0x1

    if-eqz v0, :cond_30

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_30

    if-eqz v10, :cond_30

    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1a

    :cond_0
    if-eqz p4, :cond_1

    :try_start_0
    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual/range {p4 .. p4}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v13, Ljava/io/File;

    const-string v2, ".d4t_mods_disabled"

    invoke-direct {v13, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    :cond_2
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->hashPathHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsToggleManager;->loadOrInitStateRoot(Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-virtual {v6, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-nez v4, :cond_3

    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v6, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    invoke-static {v4, v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->findFolderEntry(Lorg/json/JSONArray;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v14, "complete"

    if-eqz v1, :cond_4

    :try_start_1
    const-string v7, "1"

    const-string v8, "0"

    invoke-virtual {v1, v14, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_4

    return v11

    :cond_4
    const-string v8, "dlcPacks"

    const-string v7, "stashedFiles"

    const-string v9, "dlclistSnap"

    const-string v15, "rpfRestores"

    move/from16 v16, v11

    const-string v11, "folderKey"

    const-string v12, ""

    if-nez v1, :cond_5

    :try_start_2
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v0, "gameFolder"

    invoke-virtual {v1, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v1, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const/4 v2, 0x0

    invoke-virtual {v1, v14, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v15, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v9, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v8, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v1, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v4, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    move-object v11, v1

    goto :goto_0

    :cond_5
    invoke-virtual {v1, v11, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6

    move-object v3, v0

    move-object v11, v1

    goto :goto_0

    :cond_6
    invoke-virtual {v1, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object v11, v1

    :goto_0
    invoke-static {v11, v15}, Lcom/thegwchr/fuzzy/ModsToggleManager;->ensureArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v11, v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->ensureArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v9

    invoke-static {v11, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->ensureArray(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v15

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_8

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_7

    const-string v7, "rbPath"

    invoke-virtual {v4, v7, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_7

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_8
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    const/4 v4, 0x0

    :goto_2
    invoke-virtual {v15}, Lorg/json/JSONArray;->length()I

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-object/from16 v18, v14

    const-string v14, "\u0000"

    move-object/from16 v19, v13

    const-string v13, "relPath"

    move-object/from16 v20, v9

    const-string v9, "modId"

    if-ge v4, v7, :cond_a

    :try_start_3
    invoke-virtual {v15, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_9

    invoke-virtual {v7, v9, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v13, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v2, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v14, v18

    move-object/from16 v13, v19

    move-object/from16 v9, v20

    goto :goto_2

    :cond_a
    new-instance v12, Ljava/util/LinkedHashSet;

    invoke-direct {v12}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    nop

    move v7, v4

    const/4 v4, 0x0

    const/16 v21, 0x0

    :goto_3
    move-object/from16 v22, v0

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v0

    if-ge v4, v0, :cond_15

    invoke-interface {v10, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;

    if-nez v0, :cond_b

    move-object/from16 v0, p1

    move/from16 v23, v4

    move-object/from16 v25, v9

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object v15, v1

    move-object/from16 v22, v13

    move-object v13, v2

    goto/16 :goto_9

    :cond_b
    move-object/from16 v23, v2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->dlcPackNames:Ljava/util/List;

    if-eqz v2, :cond_d

    iget-object v2, v0, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->dlcPackNames:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v24

    if-eqz v24, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v24

    check-cast v24, Ljava/lang/String;

    if-eqz v24, :cond_c

    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v25

    invoke-virtual/range {v25 .. v25}, Ljava/lang/String;->isEmpty()Z

    move-result v25

    if-nez v25, :cond_c

    move-object/from16 v25, v2

    invoke-virtual/range {v24 .. v24}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_c
    move-object/from16 v25, v2

    :goto_5
    move-object/from16 v2, v25

    goto :goto_4

    :cond_d
    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->rpfPatchRollbacks:Ljava/util/List;

    if-eqz v0, :cond_14

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_14

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_6
    if-ltz v2, :cond_13

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v24

    move-object/from16 v25, v9

    move-object/from16 v9, v24

    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_11

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v24

    if-eqz v24, :cond_e

    move-object/from16 v24, v0

    move/from16 v27, v2

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object/from16 v0, p1

    move-object v15, v1

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move/from16 v23, v4

    move v4, v7

    goto/16 :goto_7

    :cond_e
    invoke-interface {v1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v24

    if-eqz v24, :cond_f

    move-object/from16 v24, v0

    move/from16 v27, v2

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object/from16 v0, p1

    move-object v15, v1

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move/from16 v23, v4

    move v4, v7

    goto/16 :goto_7

    :cond_f
    move-object/from16 v24, v1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v26

    if-nez v26, :cond_10

    move/from16 v27, v2

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object/from16 v15, v24

    move-object/from16 v24, v0

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move-object/from16 v0, p1

    move/from16 v23, v4

    move v4, v7

    goto :goto_7

    :cond_10
    move-object/from16 v26, v23

    move/from16 v23, v4

    move v4, v7

    move-object/from16 v7, v22

    move-object/from16 v22, v13

    move-object/from16 v13, v26

    move/from16 v27, v2

    move-object/from16 v26, v15

    move-object/from16 v15, v24

    move-object/from16 v2, p4

    move-object/from16 v24, v0

    move-object/from16 v0, p1

    invoke-static/range {v0 .. v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->unwindSingleRpfPatchNonTruncating(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ILjava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object v1

    move-object/from16 v28, v7

    if-eqz v1, :cond_12

    add-int/lit8 v7, v4, 0x1

    add-int/lit8 v21, v21, 0x1

    invoke-interface {v15, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_11
    move-object/from16 v24, v0

    move/from16 v27, v2

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object/from16 v0, p1

    move-object v15, v1

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move/from16 v23, v4

    move v4, v7

    :cond_12
    :goto_7
    move v7, v4

    :goto_8
    add-int/lit8 v2, v27, -0x1

    move-object/from16 v5, p3

    move-object v1, v15

    move/from16 v4, v23

    move-object/from16 v0, v24

    move-object/from16 v9, v25

    move-object/from16 v15, v26

    move-object/from16 v23, v13

    move-object/from16 v13, v22

    move-object/from16 v22, v28

    goto/16 :goto_6

    :cond_13
    move-object/from16 v0, p1

    move-object/from16 v25, v9

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object v15, v1

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move/from16 v23, v4

    move v4, v7

    goto :goto_9

    :cond_14
    move-object/from16 v0, p1

    move-object/from16 v25, v9

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object v15, v1

    move-object/from16 v22, v13

    move-object/from16 v13, v23

    move/from16 v23, v4

    :goto_9
    add-int/lit8 v4, v23, 0x1

    move-object/from16 v5, p3

    move-object v2, v13

    move-object v1, v15

    move-object/from16 v13, v22

    move-object/from16 v9, v25

    move-object/from16 v15, v26

    move-object/from16 v0, v28

    goto/16 :goto_3

    :cond_15
    move-object/from16 v0, p1

    move-object/from16 v25, v9

    move-object/from16 v26, v15

    move-object/from16 v28, v22

    move-object/from16 v22, v13

    move-object v13, v2

    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    invoke-virtual {v12}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_19

    move-object v5, v3

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v12}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_a

    :cond_16
    invoke-virtual {v11, v8, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual/range {v20 .. v20}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_18

    if-eqz p0, :cond_18

    const-string v1, "update/update.rpf"

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_17

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_17

    move-object/from16 v4, p4

    move-object/from16 v9, p5

    move-object v1, v0

    move-object v7, v6

    move-object/from16 v8, v20

    move-object/from16 v12, v25

    move-object/from16 v0, p0

    move-object/from16 v6, p3

    invoke-static/range {v0 .. v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->stashUpdateRpfDlcListZeroBloat(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)V

    move-object v0, v1

    move-object v5, v6

    move-object v6, v7

    goto :goto_b

    :cond_17
    move-object/from16 v5, p3

    move-object/from16 v12, v25

    goto :goto_b

    :cond_18
    move-object/from16 v5, p3

    move-object/from16 v12, v25

    goto :goto_b

    :cond_19
    move-object/from16 v5, p3

    move-object/from16 v12, v25

    :goto_b
    nop

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2d

    invoke-interface {v10, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;

    if-eqz v3, :cond_2c

    iget-object v4, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->installedFiles:Ljava/util/List;

    if-eqz v4, :cond_2c

    iget-object v4, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->installedFiles:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1a

    move/from16 v20, v2

    move-object/from16 v25, v14

    move-object/from16 v14, v19

    move-object/from16 v9, v22

    move-object/from16 v8, v26

    goto/16 :goto_19

    :cond_1a
    iget-object v4, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->id:Ljava/lang/String;

    if-eqz v4, :cond_1b

    iget-object v4, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->id:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1b

    iget-object v4, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->id:Ljava/lang/String;

    goto :goto_d

    :cond_1b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mod_"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_d
    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v8, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->backups:Ljava/util/List;

    if-eqz v8, :cond_1e

    iget-object v8, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->backups:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_e
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;

    if-eqz v9, :cond_1c

    iget-object v15, v9, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;->relPath:Ljava/lang/String;

    if-eqz v15, :cond_1c

    iget-object v15, v9, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;->backupPath:Ljava/lang/String;

    if-eqz v15, :cond_1c

    iget-object v15, v9, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;->relPath:Ljava/lang/String;

    invoke-static {v15}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    move/from16 v20, v2

    new-instance v2, Ljava/io/File;

    iget-object v9, v9, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;->backupPath:Ljava/lang/String;

    invoke-direct {v2, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-interface {v7, v15, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    :cond_1c
    move/from16 v20, v2

    :goto_f
    move/from16 v2, v20

    goto :goto_e

    :cond_1d
    move/from16 v20, v2

    goto :goto_10

    :cond_1e
    move/from16 v20, v2

    :goto_10
    new-instance v2, Ljava/util/ArrayList;

    iget-object v8, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->installedFiles:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    invoke-direct {v2, v8}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8}, Ljava/util/HashSet;-><init>()V

    nop

    iget-object v9, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->installedFiles:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    const/4 v15, 0x0

    :goto_11
    if-ltz v9, :cond_26

    iget-object v10, v3, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->installedFiles:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v23

    if-nez v23, :cond_24

    invoke-interface {v8, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v23

    if-nez v23, :cond_1f

    move-object/from16 p0, v3

    move-object/from16 p4, v8

    move/from16 v24, v9

    move-object/from16 v25, v14

    move-object/from16 v14, v19

    move-object/from16 v9, v22

    move-object/from16 v8, v26

    goto/16 :goto_14

    :cond_1f
    move-object/from16 p0, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v23

    if-eqz v23, :cond_20

    move-object/from16 p4, v8

    goto :goto_12

    :cond_20
    move-object/from16 p4, v8

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v23, v8

    :goto_12
    new-instance v8, Ljava/io/File;

    move/from16 v24, v9

    new-instance v9, Ljava/io/File;

    move-object/from16 v25, v14

    move-object/from16 v14, v19

    invoke-direct {v9, v14, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v8, v9, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_22

    invoke-interface {v13, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_21

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v8, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v9, v22

    invoke-virtual {v8, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v15, v26

    invoke-virtual {v15, v8}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-interface {v13, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-object v8, v15

    move/from16 v15, v16

    goto :goto_13

    :cond_21
    move-object/from16 v9, v22

    move-object/from16 v8, v26

    :goto_13
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_22
    move-object/from16 v9, v22

    move-object/from16 v8, v26

    invoke-virtual/range {v23 .. v23}, Ljava/io/File;->isFile()Z

    move-result v19

    if-eqz v19, :cond_25

    invoke-interface {v13, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v19

    if-nez v19, :cond_23

    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v15, v12, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15, v9, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-interface {v13, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move/from16 v15, v16

    :cond_23
    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_24
    move-object/from16 p0, v3

    move-object/from16 p4, v8

    move/from16 v24, v9

    move-object/from16 v25, v14

    move-object/from16 v14, v19

    move-object/from16 v9, v22

    move-object/from16 v8, v26

    :cond_25
    :goto_14
    add-int/lit8 v3, v24, -0x1

    move-object/from16 v10, p2

    move-object/from16 v26, v8

    move-object/from16 v22, v9

    move-object/from16 v19, v14

    move-object/from16 v14, v25

    move-object/from16 v8, p4

    move v9, v3

    move-object/from16 v3, p0

    goto/16 :goto_11

    :cond_26
    move-object/from16 v25, v14

    move-object/from16 v14, v19

    move-object/from16 v9, v22

    move-object/from16 v8, v26

    if-eqz v15, :cond_27

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    :cond_27
    const/4 v3, 0x0

    :goto_15
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v3, v10, :cond_2b

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v0, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v15

    if-eqz v15, :cond_28

    :goto_16
    goto :goto_17

    :cond_28
    new-instance v15, Ljava/io/File;

    invoke-direct {v15, v0, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_16

    :goto_17
    new-instance v0, Ljava/io/File;

    move/from16 p0, v1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v14, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v1, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_29

    invoke-virtual {v15}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_29

    invoke-static {v15, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->moveFileFast(Ljava/io/File;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_29

    add-int/lit8 v1, p0, 0x1

    goto :goto_18

    :cond_29
    move/from16 v1, p0

    :goto_18
    invoke-interface {v7, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    if-eqz v10, :cond_2a

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v19

    if-eqz v19, :cond_2a

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_2a

    invoke-virtual {v15}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_2a

    invoke-static {v10, v15}, Lcom/thegwchr/fuzzy/ModsToggleManager;->copyFileAtomic(Ljava/io/File;Ljava/io/File;)Z

    :cond_2a
    add-int/lit8 v3, v3, 0x1

    move-object/from16 v0, p1

    goto :goto_15

    :cond_2b
    move/from16 p0, v1

    goto :goto_19

    :cond_2c
    move/from16 v20, v2

    move-object/from16 v25, v14

    move-object/from16 v14, v19

    move-object/from16 v9, v22

    move-object/from16 v8, v26

    :goto_19
    add-int/lit8 v2, v20, 0x1

    move-object/from16 v0, p1

    move-object/from16 v10, p2

    move-object/from16 v26, v8

    move-object/from16 v22, v9

    move-object/from16 v19, v14

    move-object/from16 v14, v25

    goto/16 :goto_c

    :cond_2d
    move/from16 v2, v16

    move-object/from16 v0, v18

    invoke-virtual {v11, v0, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    if-gtz v1, :cond_2e

    if-gtz v21, :cond_2e

    invoke-virtual/range {v28 .. v28}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-lez v0, :cond_2f

    :cond_2e
    nop

    invoke-virtual/range {v28 .. v28}, Lorg/json/JSONArray;->length()I

    move-result v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Stashed "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " mod file(s) & "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " RPF patch(es)."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    move-object/from16 v9, p5

    invoke-static {v9, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :cond_2f
    const/16 v16, 0x1

    return v16

    :catchall_0
    move-exception v0

    const-string v1, "ModsToggleManager"

    const-string v2, "stashBuiltInModsLocked failed"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/16 v17, 0x0

    return v17

    :cond_30
    :goto_1a
    const/16 v16, 0x1

    return v16
.end method

.method private static stashUpdateRpfDlcListZeroBloat(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Lorg/json/JSONObject;",
            "Lorg/json/JSONArray;",
            "Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;",
            ")V"
        }
    .end annotation

    move-object/from16 v3, p5

    move-object/from16 v7, p9

    const-string v8, ".bin"

    :try_start_0
    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsManifest;->backupsRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    move-object/from16 v1, p1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getDlcListOrigBackupFile(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getLegacyDlcListOrigBackupFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v9

    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsManifest;->modsRoot(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "mods"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_0
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "dlclist_stock_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object/from16 v0, p2

    move-object/from16 v2, p4

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->trySwapDlcListSlotInPlace(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Z

    move-result v10

    move-object v11, v1

    if-nez v10, :cond_9

    move-object/from16 v0, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object v1, v15

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->trySwapDlcListSlotInPlace(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Z

    move-result v10

    if-nez v10, :cond_9

    move-object/from16 v0, p2

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p6

    move-object/from16 v5, p7

    move-object/from16 v6, p8

    move-object v1, v9

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->trySwapDlcListSlotInPlace(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_1

    :cond_1
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    :cond_2
    new-instance v14, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tmp_dlclist_rb_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v14, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v14}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_3
    const/4 v10, 0x0

    const/4 v13, 0x0

    move-object/from16 v9, p0

    move-object/from16 v12, p3

    move-object v1, v11

    move-object/from16 v11, p2

    :try_start_1
    invoke-static/range {v9 .. v15}, Lcom/thegwchr/fuzzy/ModsRpf7;->patchUpdateRpfDlcList(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;ZLjava/io/File;Ljava/io/File;)I

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {v14}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v14}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v8, 0x20

    cmp-long v0, v4, v8

    if-ltz v0, :cond_6

    invoke-static {v14}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readAllBytes(Ljava/io/File;)[B

    move-result-object v0

    if-eqz v0, :cond_5

    array-length v4, v0

    const/16 v5, 0x20

    if-lt v4, v5, :cond_5

    const/16 v4, 0x8

    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeLong([BI)J

    move-result-wide v8

    const/16 v6, 0x10

    invoke-static {v0, v6, v5}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v10

    move-object/from16 v0, p2

    invoke-static {v0, v8, v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readSlot16(Ljava/io/File;J)[B

    move-result-object v11

    if-eqz v11, :cond_4

    new-array v5, v5, [B

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v12

    const/4 v0, 0x0

    invoke-static {v5, v0, v12, v13}, Lcom/thegwchr/fuzzy/ModsToggleManager;->putLeLong([BIJ)V

    invoke-static {v5, v4, v8, v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->putLeLong([BIJ)V

    invoke-static {v11, v0, v5, v6, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {v1, v5}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeBytesAtomic(Ljava/io/File;[B)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :cond_4
    :goto_0
    :try_start_3
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "snap_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_dlc.bin"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v8, v9, v10}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeSingleSlotSnap(Ljava/io/File;J[B)V

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "relPath"

    const-string v3, "update/update.rpf"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "kind"

    const-string v3, "slots"

    invoke-virtual {v1, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "snapPath"

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v6, p8

    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static/range {p6 .. p7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    :cond_5
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Temporarily removed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " DLC pack(s) from dlclist.xml"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :cond_6
    :try_start_4
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_7
    goto :goto_2

    :catchall_1
    move-exception v0

    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    :cond_8
    throw v0

    :cond_9
    :goto_1
    invoke-interface/range {p3 .. p3}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Temporarily disabled "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " DLC pack(s) in dlclist.xml (0-byte slot swap)"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->logMsg(Lcom/thegwchr/fuzzy/ModsToggleManager$LogCallback;Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-void

    :catchall_2
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "dlclist disable failed: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ModsToggleManager"

    invoke-static {v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_2
    return-void
.end method

.method private static syncOpenIvMarkerIfNeeded(Landroid/content/Context;Z)V
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v0

    if-eq v0, p1, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeOpenIvDisabledMarker(Landroid/content/Context;ZZ)V

    :cond_0
    return-void
.end method

.method public static syncToggleRow(Landroid/content/Context;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 2

    if-eqz p1, :cond_2

    iget-object v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    iget-object v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    sget-object v0, Lcom/thegwchr/fuzzy/ModsToggleManager;->sToggling:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    const-string v0, "..."

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object p0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    const p1, -0x4b3f2c

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isModsEnabled(Landroid/content/Context;)Z

    move-result p0

    invoke-static {p1, p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->paintToggleRow(Lcom/thegwchr/fuzzy/GtaFrontend$Row;Z)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static trySwapDlcListSlotInPlace(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Z
    .locals 22

    move-object/from16 v0, p2

    const/4 v1, 0x0

    if-eqz p1, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_16

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x20

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    move/from16 v16, v1

    goto/16 :goto_15

    :cond_0
    nop

    const/4 v2, 0x0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readAllBytes(Ljava/io/File;)[B

    move-result-object v3

    if-eqz v3, :cond_14

    array-length v6, v3

    const/16 v7, 0x20

    if-ge v6, v7, :cond_1

    goto/16 :goto_12

    :cond_1
    const/16 v6, 0x8

    invoke-static {v3, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeLong([BI)J

    move-result-wide v8

    const/16 v10, 0x10

    invoke-static {v3, v10, v7}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v3

    new-instance v7, Ljava/io/RandomAccessFile;

    const-string v11, "rw"

    move-object/from16 v12, p0

    invoke-direct {v7, v12, v11}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_d

    :try_start_1
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v11
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_c

    cmp-long v2, v11, v4

    if-gez v2, :cond_2

    nop

    :try_start_2
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    return v1

    :cond_2
    :try_start_3
    new-array v2, v10, [B

    const-wide/16 v4, 0x0

    invoke-virtual {v7, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v7, v2}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v2, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v13

    const/4 v14, 0x4

    invoke-static {v2, v14}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v15

    move-wide/from16 p0, v4

    invoke-static {v2, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v4

    const/16 v5, 0xc

    invoke-static {v2, v5}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_c

    const v14, 0x52504637

    if-ne v13, v14, :cond_13

    const/4 v13, 0x1

    if-lt v15, v13, :cond_13

    if-ge v4, v5, :cond_3

    goto/16 :goto_10

    :cond_3
    const v14, 0x4e45504f    # 8.2759366E8f

    if-eq v2, v14, :cond_4

    if-eqz v2, :cond_4

    const v14, 0xfffffff

    if-eq v2, v14, :cond_4

    nop

    :try_start_4
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    return v1

    :cond_4
    int-to-long v14, v15

    const-wide/16 v16, 0x10

    mul-long v14, v14, v16

    add-long v14, v14, v16

    move v2, v13

    move-wide/from16 v18, v14

    int-to-long v13, v4

    add-long v14, v18, v13

    cmp-long v13, v14, v11

    if-lez v13, :cond_5

    nop

    :try_start_5
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    :goto_2
    return v1

    :cond_5
    cmp-long v13, v8, v16

    if-ltz v13, :cond_12

    add-long v20, v8, v16

    cmp-long v13, v20, v18

    if-gtz v13, :cond_12

    sub-long v16, v8, v16

    const-wide/16 v20, 0xf

    and-long v16, v16, v20

    cmp-long v13, v16, p0

    if-eqz v13, :cond_6

    goto/16 :goto_e

    :cond_6
    :try_start_6
    new-array v13, v10, [B

    invoke-virtual {v7, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v7, v13}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v13, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v16

    const v17, 0xffff

    move/from16 v20, v2

    and-int v2, v16, v17

    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v16
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_c

    move/from16 v21, v10

    and-int v10, v16, v17

    if-eq v2, v10, :cond_7

    nop

    :try_start_7
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception v0

    :goto_3
    return v1

    :cond_7
    move v10, v1

    :goto_4
    move/from16 v16, v1

    ushr-int v1, v4, v10

    const/high16 v5, 0x10000

    if-le v1, v5, :cond_8

    if-ge v10, v6, :cond_8

    add-int/lit8 v10, v10, 0x1

    move/from16 v1, v16

    const/16 v5, 0xc

    goto :goto_4

    :cond_8
    int-to-long v1, v2

    shl-long/2addr v1, v10

    add-long v1, v18, v1

    cmp-long v4, v1, v18

    if-ltz v4, :cond_11

    const-wide/16 v4, 0xc

    add-long/2addr v4, v1

    cmp-long v4, v4, v14

    if-lez v4, :cond_9

    goto/16 :goto_c

    :cond_9
    const/16 v4, 0xc

    :try_start_8
    new-array v4, v4, [B

    invoke-virtual {v7, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v7, v4}, Ljava/io/RandomAccessFile;->readFully([B)V

    const-string v1, "dlclist.xml"

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readCStringAscii([B)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_c

    if-nez v1, :cond_a

    nop

    nop

    :try_start_9
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    :goto_5
    return v16

    :cond_a
    move/from16 v1, v16

    :try_start_a
    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v2

    const/4 v1, 0x4

    invoke-static {v3, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v1

    invoke-static {v3, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v4
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_c

    if-gez v1, :cond_b

    nop

    :try_start_b
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    :goto_6
    const/16 v16, 0x0

    return v16

    :cond_b
    ushr-int/lit8 v2, v2, 0x10

    and-int v2, v2, v17

    and-int/lit16 v5, v1, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v2, v5

    ushr-int/2addr v1, v6

    const v5, 0x7fffff

    and-int/2addr v1, v5

    int-to-long v5, v1

    const-wide/16 v17, 0x200

    mul-long v5, v5, v17

    const-wide v17, 0xffffffffL

    if-lez v2, :cond_c

    int-to-long v1, v2

    goto :goto_7

    :cond_c
    int-to-long v1, v4

    :goto_7
    and-long v1, v1, v17

    cmp-long v4, v5, v14

    if-ltz v4, :cond_10

    cmp-long v4, v1, p0

    if-lez v4, :cond_10

    add-long/2addr v5, v1

    cmp-long v1, v5, v11

    if-lez v1, :cond_d

    goto/16 :goto_a

    :cond_d
    :try_start_c
    invoke-static {v13, v3}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v1
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_c

    if-eqz v1, :cond_e

    nop

    :try_start_d
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    goto :goto_8

    :catchall_6
    move-exception v0

    :goto_8
    return v20

    :cond_e
    if-eqz v0, :cond_f

    :try_start_e
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_f
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "snap_"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    move-object/from16 v4, p3

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, "_dlc.bin"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, v8, v9, v13}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeSingleSlotSnap(Ljava/io/File;J[B)V

    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v2, "relPath"

    const-string v4, "update/update.rpf"

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "kind"

    const-string v4, "slots"

    invoke-virtual {v0, v2, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v2, "snapPath"

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-object/from16 v1, p6

    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static/range {p4 .. p5}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    invoke-virtual {v7, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v7, v3}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_c

    nop

    nop

    :try_start_f
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_9

    :catchall_7
    move-exception v0

    :goto_9
    return v20

    :cond_10
    :goto_a
    nop

    nop

    :try_start_10
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    goto :goto_b

    :catchall_8
    move-exception v0

    :goto_b
    const/16 v16, 0x0

    return v16

    :cond_11
    :goto_c
    nop

    :try_start_11
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    goto :goto_d

    :catchall_9
    move-exception v0

    :goto_d
    const/16 v16, 0x0

    return v16

    :cond_12
    :goto_e
    nop

    nop

    :try_start_12
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_a

    goto :goto_f

    :catchall_a
    move-exception v0

    :goto_f
    const/16 v16, 0x0

    return v16

    :cond_13
    :goto_10
    nop

    :try_start_13
    invoke-virtual {v7}, Ljava/io/RandomAccessFile;->close()V
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_b

    goto :goto_11

    :catchall_b
    move-exception v0

    :goto_11
    const/16 v16, 0x0

    return v16

    :catchall_c
    move-exception v0

    move-object v2, v7

    goto :goto_13

    :cond_14
    :goto_12
    nop

    const/16 v16, 0x0

    return v16

    :catchall_d
    move-exception v0

    :goto_13
    nop

    if-eqz v2, :cond_15

    :try_start_14
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_e

    goto :goto_14

    :catchall_e
    move-exception v0

    :cond_15
    :goto_14
    const/16 v16, 0x0

    return v16

    :cond_16
    move/from16 v16, v1

    :goto_15
    return v16
.end method

.method static unwindSingleRpfPatchNonTruncating(Ljava/io/File;Ljava/io/File;Ljava/io/File;I)Lorg/json/JSONObject;
    .locals 8

    const/4 v6, 0x0

    const/4 v7, 0x0

    const-string v3, "single"

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    invoke-static/range {v0 .. v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->unwindSingleRpfPatchNonTruncating(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ILjava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Lorg/json/JSONObject;

    move-result-object p0

    return-object p0
.end method

.method private static unwindSingleRpfPatchNonTruncating(Ljava/io/File;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ILjava/io/File;Lorg/json/JSONObject;Lorg/json/JSONArray;)Lorg/json/JSONObject;
    .locals 31

    move-object/from16 v0, p2

    move-object/from16 v1, p7

    const-string v2, "ModsToggleManager"

    const/4 v3, 0x0

    :try_start_0
    invoke-static/range {p1 .. p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readAllBytes(Ljava/io/File;)[B

    move-result-object v4

    if-eqz v4, :cond_1c

    array-length v5, v4

    const/16 v6, 0x18

    if-ge v5, v6, :cond_0

    move-object/from16 v16, v3

    goto/16 :goto_12

    :cond_0
    const/4 v5, 0x0

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v7

    const/4 v8, 0x4

    invoke-static {v4, v8}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v9

    const/16 v10, 0x8

    invoke-static {v4, v10}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeLong([BI)J

    move-result-wide v10

    const-string v12, "update/update.rpf"

    nop

    nop

    nop

    const v13, 0x31505255

    const v14, 0x32505255

    if-ne v7, v13, :cond_3

    const/4 v13, 0x1

    if-lt v9, v13, :cond_2

    array-length v13, v4

    mul-int/lit8 v15, v9, 0x18

    add-int/2addr v15, v6

    if-ge v13, v15, :cond_1

    goto :goto_0

    :cond_1
    const/4 v13, -0x1

    move-object/from16 v16, v3

    move v3, v5

    move/from16 v17, v8

    goto :goto_2

    :cond_2
    :goto_0
    return-object v3

    :cond_3
    if-ne v7, v14, :cond_1b

    array-length v13, v4

    const/16 v15, 0x20

    if-ge v13, v15, :cond_4

    return-object v3

    :cond_4
    invoke-static {v4, v6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    if-ltz v6, :cond_1a

    add-int/lit8 v13, v6, 0x1c

    add-int/lit8 v15, v13, 0x4

    move-object/from16 v16, v3

    :try_start_1
    array-length v3, v4

    if-le v15, v3, :cond_5

    goto/16 :goto_11

    :cond_5
    if-lez v6, :cond_6

    new-instance v12, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    move/from16 v17, v8

    const/16 v8, 0x1c

    invoke-direct {v12, v4, v8, v6, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_1

    :cond_6
    move/from16 v17, v8

    :goto_1
    nop

    invoke-static {v4, v13}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v3

    if-gez v3, :cond_7

    return-object v16

    :cond_7
    nop

    add-int v6, v15, v3

    mul-int/lit8 v8, v9, 0x18

    add-int/2addr v8, v6

    array-length v13, v4

    if-le v8, v13, :cond_8

    return-object v16

    :cond_8
    move v13, v15

    :goto_2
    invoke-static {v12}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    move-object/from16 v15, p0

    invoke-static {v15, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_19

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v15

    if-nez v15, :cond_9

    goto/16 :goto_10

    :cond_9
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v15

    if-nez v15, :cond_a

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_a
    new-instance v15, Ljava/io/File;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "snap_"

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move-object/from16 v14, p3

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, "_"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    move/from16 v14, p4

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v14, ".bin"

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v15, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_8

    nop

    :try_start_2
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {v5, v8, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_6

    :try_start_3
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v19
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_5

    const-string v0, "rbPath"

    const-string v8, "snapPath"

    const-string v14, "kind"

    move/from16 v21, v6

    const-string v6, "relPath"

    move-wide/from16 v22, v10

    const/16 v10, 0x10

    if-lez v9, :cond_12

    :try_start_4
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    mul-int/lit8 v7, v9, 0x18

    add-int/lit8 v7, v7, 0x4

    invoke-direct {v3, v7}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v7, 0x0

    invoke-static {v3, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeLeInt(Ljava/io/ByteArrayOutputStream;I)V

    nop

    new-array v7, v10, [B

    new-array v11, v9, [J

    new-array v13, v9, [I

    move-object/from16 v17, v11

    const/4 v10, 0x0

    const/4 v11, 0x0

    :goto_3
    if-ge v10, v9, :cond_e

    mul-int/lit8 v18, v10, 0x18

    move/from16 v24, v9

    add-int v9, v21, v18

    move-object/from16 v25, v12

    move-object/from16 v18, v13

    invoke-static {v4, v9}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeLong([BI)J

    move-result-wide v12

    const-wide/16 v26, 0x10

    cmp-long v28, v12, v26

    if-ltz v28, :cond_d

    add-long v28, v12, v26

    cmp-long v30, v28, v19

    if-gtz v30, :cond_d

    cmp-long v26, v22, v26

    if-ltz v26, :cond_c

    cmp-long v26, v28, v22

    if-gtz v26, :cond_b

    goto :goto_4

    :cond_b
    move/from16 v26, v10

    goto :goto_5

    :cond_c
    :goto_4
    invoke-virtual {v5, v12, v13}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v5, v7}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v3, v12, v13}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeLeLong(Ljava/io/ByteArrayOutputStream;J)V

    move/from16 p2, v9

    move/from16 v26, v10

    const/16 v9, 0x10

    const/4 v10, 0x0

    invoke-virtual {v3, v7, v10, v9}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    aput-wide v12, v17, v11

    add-int/lit8 v9, p2, 0x8

    aput v9, v18, v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_d
    move/from16 v26, v10

    :goto_5
    add-int/lit8 v10, v26, 0x1

    move-object/from16 v13, v18

    move/from16 v9, v24

    move-object/from16 v12, v25

    goto :goto_3

    :cond_e
    move-object/from16 v25, v12

    move-object/from16 v18, v13

    if-nez v11, :cond_f

    nop

    :try_start_5
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto :goto_6

    :catchall_0
    move-exception v0

    :goto_6
    return-object v16

    :cond_f
    :try_start_6
    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v3

    const/4 v10, 0x0

    invoke-static {v3, v10, v11}, Lcom/thegwchr/fuzzy/ModsToggleManager;->putLeInt([BII)V

    invoke-static {v15, v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeBytesAtomic(Ljava/io/File;[B)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-static/range {v25 .. v25}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "slots"

    invoke-virtual {v3, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v1, :cond_10

    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static/range {p5 .. p6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    :cond_10
    nop

    :goto_7
    if-ge v10, v11, :cond_11

    aget-wide v0, v17, v10

    invoke-virtual {v5, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    aget v0, v18, v10

    const/16 v9, 0x10

    invoke-virtual {v5, v4, v0, v9}, Ljava/io/RandomAccessFile;->write([BII)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    :cond_11
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    nop

    nop

    :try_start_7
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    :goto_8
    return-object v3

    :cond_12
    move-object/from16 v25, v12

    const v9, 0x32505255

    if-ne v7, v9, :cond_17

    if-lez v3, :cond_17

    int-to-long v9, v3

    cmp-long v7, v19, v9

    if-ltz v7, :cond_17

    const/16 v9, 0x10

    if-lt v3, v9, :cond_15

    add-int/lit8 v7, v13, 0xc

    :try_start_8
    invoke-static {v4, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->readLeInt([BI)I

    move-result v7

    const v9, 0xfefffff

    if-eq v7, v9, :cond_14

    const v9, 0xffffff9

    if-ne v7, v9, :cond_13

    goto :goto_9

    :cond_13
    move-object/from16 v12, v25

    goto :goto_b

    :cond_14
    :goto_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Refusing non-truncating encrypted header restore (0 slots) for "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    move-object/from16 v12, v25

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    nop

    nop

    :try_start_9
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    goto :goto_a

    :catchall_2
    move-exception v0

    :goto_a
    return-object v16

    :cond_15
    move-object/from16 v12, v25

    :goto_b
    :try_start_a
    new-array v7, v3, [B

    const-wide/16 v9, 0x0

    invoke-virtual {v5, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v5, v7}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-static {v15, v7}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeBytesAtomic(Ljava/io/File;[B)V

    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    invoke-static {v12}, Lcom/thegwchr/fuzzy/ModsToggleManager;->normalizeRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v6, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v6, "header"

    invoke-virtual {v7, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v15}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v8, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v7, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v1, :cond_16

    invoke-virtual {v1, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    invoke-static/range {p5 .. p6}, Lcom/thegwchr/fuzzy/ModsToggleManager;->persistStateRoot(Ljava/io/File;Lorg/json/JSONObject;)V

    :cond_16
    invoke-virtual {v5, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v5, v4, v13, v3}, Ljava/io/RandomAccessFile;->write([BII)V

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    nop

    nop

    :try_start_b
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    goto :goto_c

    :catchall_3
    move-exception v0

    :goto_c
    return-object v7

    :cond_17
    nop

    :try_start_c
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_4

    goto :goto_d

    :catchall_4
    move-exception v0

    :goto_d
    goto :goto_14

    :catchall_5
    move-exception v0

    move-object v1, v0

    goto :goto_e

    :catchall_6
    move-exception v0

    move-object v1, v0

    move-object/from16 v5, v16

    :goto_e
    if-eqz v5, :cond_18

    :try_start_d
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    goto :goto_f

    :catchall_7
    move-exception v0

    :cond_18
    :goto_f
    :try_start_e
    throw v1
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    :cond_19
    :goto_10
    return-object v16

    :catchall_8
    move-exception v0

    goto :goto_13

    :cond_1a
    move-object/from16 v16, v3

    :goto_11
    return-object v16

    :cond_1b
    move-object/from16 v16, v3

    return-object v16

    :cond_1c
    move-object/from16 v16, v3

    :goto_12
    return-object v16

    :catchall_9
    move-exception v0

    move-object/from16 v16, v3

    :goto_13
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "unwindSingleRpfPatchNonTruncating failed for "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v3, p1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, ": "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :goto_14
    return-object v16
.end method

.method private static writeBytesAtomic(Ljava/io/File;[B)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v2, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    nop

    :try_start_2
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    :cond_1
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_2

    nop

    return-void

    :cond_2
    new-instance p1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "renameTo failed for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :catchall_0
    move-exception p0

    move-object v0, v2

    goto :goto_1

    :catch_0
    move-exception p0

    move-object v0, v2

    goto :goto_0

    :catchall_1
    move-exception p0

    goto :goto_1

    :catch_1
    move-exception p0

    :goto_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    :goto_1
    if-eqz v0, :cond_3

    :try_start_4
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p1

    :cond_3
    :goto_2
    throw p0
.end method

.method private static writeLeInt(Ljava/io/ByteArrayOutputStream;I)V
    .locals 1

    and-int/lit16 v0, p1, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v0, p1, 0x8

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 v0, p1, 0x10

    and-int/lit16 v0, v0, 0xff

    invoke-virtual {p0, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    ushr-int/lit8 p1, p1, 0x18

    and-int/lit16 p1, p1, 0xff

    invoke-virtual {p0, p1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    return-void
.end method

.method private static writeLeLong(Ljava/io/ByteArrayOutputStream;J)V
    .locals 4

    const-wide v0, 0xffffffffL

    and-long v2, p1, v0

    long-to-int v2, v2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeLeInt(Ljava/io/ByteArrayOutputStream;I)V

    const/16 v2, 0x20

    ushr-long/2addr p1, v2

    and-long/2addr p1, v0

    long-to-int p1, p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeLeInt(Ljava/io/ByteArrayOutputStream;I)V

    return-void
.end method

.method private static writeOpenIvDisabledMarker(Landroid/content/Context;Z)V
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeOpenIvDisabledMarker(Landroid/content/Context;ZZ)V

    return-void
.end method

.method private static writeOpenIvDisabledMarker(Landroid/content/Context;ZZ)V
    .locals 4

    const-string v0, "mods_disabled_by_mods_manager\n"

    const-string v1, "openiv.disabled"

    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeTextAtomic(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    if-eqz p2, :cond_2

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isManagedOpenIvMarker(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_3

    :cond_2
    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    :cond_3
    :goto_0
    nop

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_6

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p1, :cond_4

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {v2, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeTextAtomic(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_6

    if-eqz p2, :cond_5

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isManagedOpenIvMarker(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_6

    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :cond_6
    :goto_1
    nop

    return-void
.end method

.method private static writeSingleSlotSnap(Ljava/io/File;J[B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/ByteArrayOutputStream;

    const/16 v1, 0x1c

    invoke-direct {v0, v1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeLeInt(Ljava/io/ByteArrayOutputStream;I)V

    invoke-static {v0, p1, p2}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeLeLong(Ljava/io/ByteArrayOutputStream;J)V

    const/4 p1, 0x0

    const/16 p2, 0x10

    invoke-virtual {v0, p3, p1, p2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeBytesAtomic(Ljava/io/File;[B)V

    return-void
.end method

.method private static writeTextAtomic(Ljava/io/File;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsToggleManager;->writeBytesAtomic(Ljava/io/File;[B)V

    return-void
.end method
