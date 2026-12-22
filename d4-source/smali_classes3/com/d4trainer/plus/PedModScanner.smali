.class public final Lcom/d4trainer/plus/PedModScanner;
.super Ljava/lang/Object;
.source "PedModScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/PedModScanner$PedModPack;,
        Lcom/d4trainer/plus/PedModScanner$ManifestInfo;,
        Lcom/d4trainer/plus/PedModScanner$ScanRoot;,
        Lcom/d4trainer/plus/PedModScanner$PedInspectResult;
    }
.end annotation


# static fields
.field private static final DIR_MARKER:I = 0x7fffff00

.field public static final DYNAMIC_ITEM_PREFIX:Ljava/lang/String; = "ext_pm_"

.field public static final DYNAMIC_PACK_PREFIX:Ljava/lang/String; = "ped_mod_pack_"

.field private static final IGNORED_DIR_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final INIT_DATAS_BLOCK:Ljava/util/regex/Pattern;

.field private static final MAGIC_RPF7:I = 0x52504637

.field private static final MAIN:Landroid/os/Handler;

.field private static final MANIFEST_FILES_PAT:Ljava/util/regex/Pattern;

.field private static final MANIFEST_GAME_PAT:Ljava/util/regex/Pattern;

.field private static final MANIFEST_PACK_PAT:Ljava/util/regex/Pattern;

.field private static final MAX_RPF_ENTRIES:I = 0x30d40

.field private static final MAX_RPF_NAMES:I = 0x2000000

.field private static final MAX_XML_BYTES:I = 0x800000

.field private static final PED_LEAF_PREFIXES:[Ljava/lang/String;

.field private static final PED_NAME_TAG:Ljava/util/regex/Pattern;

.field private static final PREF_PATH_PAT:Ljava/util/regex/Pattern;

.field private static final QUOTED_STR_PAT:Ljava/util/regex/Pattern;

.field private static final SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final SCAN_LOCK:Ljava/lang/Object;

.field private static final SIG_RECHECK_TTL_MS:J = 0xbb8L

.field public static final SUBMENU_ID:Ljava/lang/String; = "player_model_mods"

.field private static final XML_COMMENT:Ljava/util/regex/Pattern;

.field private static volatile sCachedPacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/PedModScanner$PedModPack;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastLang:I

.field private static volatile sLastSigCheckMs:J

.field private static volatile sLastSignature:Ljava/lang/String;

.field private static volatile sPendingForceRescan:Z

.field private static sPendingHostRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lc/v;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sScanning:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetMAIN()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->MAIN:Landroid/os/Handler;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->SCAN_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLastSignature()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->sLastSignature:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingForceRescan()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/PedModScanner;->sPendingForceRescan:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingHostRef()Ljava/lang/ref/WeakReference;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->sPendingHostRef:Ljava/lang/ref/WeakReference;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfputsCachedPacks(Ljava/util/List;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/PedModScanner;->sCachedPacks:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSigCheckMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/PedModScanner;->sLastSigCheckMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSignature(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/PedModScanner;->sLastSignature:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingForceRescan(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/PedModScanner;->sPendingForceRescan:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingHostRef(Ljava/lang/ref/WeakReference;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/PedModScanner;->sPendingHostRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsScanning(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyModModel(Lc/v;Ljava/lang/String;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->applyModModel(Lc/v;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smapplyPacksToMenu(Lc/v;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->applyPacksToMenu(Lc/v;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smcomputeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->computeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smisValidModelName(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->isValidModelName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smreadManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/PedModScanner$ManifestInfo;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->readManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/PedModScanner$ManifestInfo;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smrunFullPedScanWorker(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->runFullPedScanWorker(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscanAllPedDlcPacks(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->scanAllPedDlcPacks(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 25

    const-string v0, "<!--.*?-->"

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->XML_COMMENT:Ljava/util/regex/Pattern;

    const-string v0, "<InitDatas\\b[^>]*>(.*?)</InitDatas>"

    const/16 v1, 0x22

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->INIT_DATAS_BLOCK:Ljava/util/regex/Pattern;

    const-string v0, "<(?:Name|ModelName)>\\s*([^<\\s]{2,64})\\s*</(?:Name|ModelName)>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->PED_NAME_TAG:Ljava/util/regex/Pattern;

    const-string v0, "\"dlcPackNames\"\\s*:\\s*\\[([^\\]]*)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->MANIFEST_PACK_PAT:Ljava/util/regex/Pattern;

    const-string v0, "\"installedFiles\"\\s*:\\s*\\[([^\\]]*)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->MANIFEST_FILES_PAT:Ljava/util/regex/Pattern;

    const-string v0, "\"gameFolder\"\\s*:\\s*\"([^\"]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->MANIFEST_GAME_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<string\\s+name=\"path\"[^>]*>([^<]*)</string>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->PREF_PATH_PAT:Ljava/util/regex/Pattern;

    const-string v0, "\"([^\"]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->QUOTED_STR_PAT:Ljava/util/regex/Pattern;

    const-string v23, "p_lfoot_"

    const-string v24, "p_rfoot_"

    const-string v1, "head_"

    const-string v2, "berd_"

    const-string v3, "hair_"

    const-string v4, "uppr_"

    const-string v5, "lowr_"

    const-string v6, "hand_"

    const-string v7, "feet_"

    const-string v8, "teef_"

    const-string v9, "accs_"

    const-string v10, "task_"

    const-string v11, "decl_"

    const-string v12, "jbib_"

    const-string v13, "p_head_"

    const-string v14, "p_eyes_"

    const-string v15, "p_ears_"

    const-string v16, "p_mouth_"

    const-string v17, "p_lhand_"

    const-string v18, "p_rhand_"

    const-string v19, "p_lwrist_"

    const-string v20, "p_rwrist_"

    const-string v21, "p_lhip_"

    const-string v22, "p_hip_"

    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->PED_LEAF_PREFIXES:[Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    const-string v12, "levels"

    const-string v13, "gta5"

    const-string v1, "peds"

    const-string v2, "streamedpeds"

    const-string v3, "componentpeds"

    const-string v4, "pedprops"

    const-string v5, "stream"

    const-string v6, "x64"

    const-string v7, "android"

    const-string v8, "common"

    const-string v9, "data"

    const-string v10, "models"

    const-string v11, "cdimages"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->IGNORED_DIR_NAMES:Ljava/util/Set;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/d4trainer/plus/ModScanQueue;->WORKER:Ljava/util/concurrent/ExecutorService;

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->SCAN_LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->sLastSignature:Ljava/lang/String;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/PedModScanner;->sLastSigCheckMs:J

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->sCachedPacks:Ljava/util/List;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    sput-boolean v1, Lcom/d4trainer/plus/PedModScanner;->sPendingForceRescan:Z

    sput v1, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    sput-object v0, Lcom/d4trainer/plus/PedModScanner;->sPendingHostRef:Ljava/lang/ref/WeakReference;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x3

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " > "

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Le/b;->e:Ljava/lang/String;

    sget-object p2, Le/j;->a:Le/j;

    invoke-virtual {v0, p2}, Le/b;->a(Le/j;)V

    iput-object p4, v0, Le/b;->h:Ljava/lang/String;

    iput-object p5, v0, Le/b;->i:Ljava/lang/String;

    iget-object p2, p0, Lc/v;->e:Le/i;

    new-instance p3, Le/d;

    invoke-direct {p3, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {p2, p3}, Le/i;->h(Le/d;)V

    iget-object p0, p0, Lc/v;->f:Lc/G;

    invoke-virtual {p0, p1, p6}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    return-void
.end method

.method private static addDlcRootsUnder(Ljava/util/Map;Ljava/io/File;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/PedModScanner$ScanRoot;",
            ">;",
            "Ljava/io/File;",
            "Z)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "update"

    const-string v1, "android"

    const-string v2, "dlcpacks"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lcom/d4trainer/plus/PedModScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-static {p0, v3, p2}, Lcom/d4trainer/plus/PedModScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    const-string v3, "x64"

    filled-new-array {v0, v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/PedModScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/d4trainer/plus/PedModScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/PedModScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/d4trainer/plus/PedModScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/PedModScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/d4trainer/plus/PedModScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/PedModScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/PedModScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static addInfo(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Le/b;

    const/16 v1, 0xa

    invoke-direct {v0, p1, p2, p3, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Le/b;->e:Ljava/lang/String;

    sget-object p1, Le/j;->a:Le/j;

    invoke-virtual {v0, p1}, Le/b;->a(Le/j;)V

    const-string p1, ""

    if-eqz p5, :cond_1

    goto :goto_0

    :cond_1
    move-object p5, p1

    :goto_0
    iput-object p5, v0, Le/b;->h:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p5, "mods "

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, v0, Le/b;->i:Ljava/lang/String;

    if-eqz p4, :cond_2

    goto :goto_1

    :cond_2
    move-object p4, p1

    :goto_1
    iput-object p4, v0, Le/b;->w:Ljava/lang/String;

    iget-object p0, p0, Lc/v;->e:Le/i;

    new-instance p1, Le/d;

    invoke-direct {p1, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {p0, p1}, Le/i;->h(Le/d;)V

    return-void
.end method

.method private static addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/PedModScanner$ScanRoot;",
            ">;",
            "Ljava/io/File;",
            "Z)V"
        }
    .end annotation

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/plus/PedModScanner$ScanRoot;

    if-eqz v1, :cond_1

    iget-boolean v1, v1, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    if-nez v1, :cond_2

    if-eqz p2, :cond_2

    :cond_1
    new-instance v1, Lcom/d4trainer/plus/PedModScanner$ScanRoot;

    invoke-direct {v1, p1, p2}, Lcom/d4trainer/plus/PedModScanner$ScanRoot;-><init>(Ljava/io/File;Z)V

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static addSubLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Le/b;

    const/4 v1, 0x1

    invoke-direct {v0, p1, p2, p4, v1}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iput-object p3, v0, Le/b;->f:Ljava/lang/String;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " > "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v0, Le/b;->e:Ljava/lang/String;

    sget-object p1, Le/j;->a:Le/j;

    invoke-virtual {v0, p1}, Le/b;->a(Le/j;)V

    iput-object p5, v0, Le/b;->h:Ljava/lang/String;

    iput-object p6, v0, Le/b;->i:Ljava/lang/String;

    iget-object p0, p0, Lc/v;->e:Le/i;

    new-instance p1, Le/d;

    invoke-direct {p1, v0}, Le/d;-><init>(Le/b;)V

    invoke-virtual {p0, p1}, Le/i;->h(Le/d;)V

    return-void
.end method

.method private static addUniqueDir(Ljava/util/Map;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static applyModModel(Lc/v;Ljava/lang/String;)V
    .locals 2

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_player_set_model:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/PedModScanner$6;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/PedModScanner$6;-><init>(Lc/v;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-static {v0, p0, v1}, Lcom/d4trainer/plus/D4ExtClient;->execAsync(Ljava/lang/String;ZLcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static applyPacksToMenu(Lc/v;Ljava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lc/v;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/PedModScanner$PedModPack;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    if-eqz v0, :cond_7

    iget-object v1, v0, Lc/v;->e:Le/i;

    if-eqz v1, :cond_7

    iget-object v1, v0, Lc/v;->f:Lc/G;

    if-nez v1, :cond_0

    goto/16 :goto_6

    :cond_0
    iget-object v1, v0, Lc/v;->e:Le/i;

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->clearDynamicEntries(Le/i;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    sput v1, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    if-eqz p1, :cond_6

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_4

    :cond_1
    nop

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    move v1, v8

    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v9, v2

    check-cast v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;

    const/4 v10, 0x1

    add-int/lit8 v11, v1, 0x1

    iget-object v1, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " (dlc.rpf)"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iget-object v1, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->modelNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "mod dlc rpf ped skin "

    const-string v4, "  \u2022  "

    const-string v12, " "

    if-gt v1, v10, :cond_3

    if-ne v1, v10, :cond_2

    iget-object v1, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->modelNames:Ljava/util/List;

    invoke-interface {v1, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_1

    :cond_2
    iget-object v1, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    :goto_1
    const-string v5, "Model"

    invoke-static {v5}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->relPath:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v10, ": "

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ext_pm_p_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    new-instance v6, Lcom/d4trainer/plus/PedModScanner$3;

    invoke-direct {v6, v0, v1}, Lcom/d4trainer/plus/PedModScanner$3;-><init>(Lc/v;Ljava/lang/String;)V

    move-object v1, v5

    move-object v5, v2

    const-string v2, "player_model_mods"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    goto/16 :goto_3

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ped_mod_pack_"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lc/v;->e:Le/i;

    iget-object v6, v6, Le/i;->a:Ljava/util/LinkedHashMap;

    new-instance v13, Le/l;

    const-string v14, "player_model_mods"

    invoke-direct {v13, v5, v3, v14}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v6, v5, v13}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v6, "character models"

    invoke-static {v6}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v13, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->relPath:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "ext_pm_l_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v2, "player_model_mods"

    move-object/from16 v16, v5

    move-object v5, v1

    move-object v1, v4

    move-object v4, v3

    move-object/from16 v3, v16

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->addSubLink(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v2, v3

    iget-object v1, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->modelNames:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    move v1, v8

    :goto_2
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    add-int/lit8 v14, v1, 0x1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "ext_pm_m_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, "_"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "Apply character model from"

    invoke-static {v4}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "/dlc.rpf"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v5, v9, Lcom/d4trainer/plus/PedModScanner$PedModPack;->packName:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "mod ped skin "

    invoke-virtual {v6, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Lcom/d4trainer/plus/PedModScanner$4;

    invoke-direct {v6, v0, v3}, Lcom/d4trainer/plus/PedModScanner$4;-><init>(Lc/v;Ljava/lang/String;)V

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    move-object/from16 v0, p0

    move v1, v14

    goto :goto_2

    :cond_4
    :goto_3
    move-object/from16 v0, p0

    move v1, v11

    goto/16 :goto_0

    :cond_5
    move-object/from16 v0, p0

    goto :goto_5

    :cond_6
    :goto_4
    nop

    const-string v0, "No character/skin dlc.rpf mods found"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v0, "Install character or skin dlc.rpf mods via Launcher Mods Manager or mods/ folder."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v1, "ext_pm_empty"

    const-string v2, "player_model_mods"

    const-string v4, ""

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/PedModScanner;->addInfo(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_5
    nop

    const-string v1, "Refresh Mods List"

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v1, "Rescan dlc.rpf folders for newly installed character & skin mods."

    invoke-static {v1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcom/d4trainer/plus/PedModScanner$5;

    invoke-direct {v6, v0}, Lcom/d4trainer/plus/PedModScanner$5;-><init>(Lc/v;)V

    const-string v1, "ext_pm_refresh"

    const-string v2, "player_model_mods"

    const-string v5, "refresh rescan mods dlc rpf"

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->addAction(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Le/a;)V

    iget-object v0, v0, Lc/v;->e:Le/i;

    const/4 v1, 0x0

    iput-object v1, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_7
    :goto_6
    return-void
.end method

.method private static canonicalPath(Ljava/io/File;)Ljava/lang/String;
    .locals 1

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

.method private static clearDynamicEntries(Le/i;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v0, "player_model_mods"

    invoke-virtual {p0, v0}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_3

    iget-object v1, v0, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v1, :cond_3

    iget-object v1, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/d;

    if-eqz v2, :cond_1

    iget-object v3, v2, Le/d;->a:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v2, v2, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    goto :goto_0

    :cond_2
    iget-object v0, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    :cond_3
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_4

    const-string v3, "ped_mod_pack_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    goto :goto_1

    :cond_5
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Le/i;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le/l;

    if-eqz v1, :cond_7

    iget-object v2, v1, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v2, :cond_7

    iget-object v1, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/d;

    if-eqz v2, :cond_6

    iget-object v3, v2, Le/d;->a:Ljava/lang/String;

    if-eqz v3, :cond_6

    iget-object v3, p0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v2, v2, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    goto :goto_3

    :cond_7
    goto :goto_2

    :cond_8
    return-void
.end method

.method public static clearPendingCallbacks()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    sput-object v1, Lcom/d4trainer/plus/PedModScanner;->sPendingHostRef:Ljava/lang/ref/WeakReference;

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/PedModScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-string p1, "game"

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->readGameLocationDirect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0, v2}, Lcom/d4trainer/plus/PedModScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0

    :cond_0
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/PedModScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v1

    :catchall_0
    move-exception v1

    :cond_1
    nop

    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_5

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_5

    aget-object v3, p0, v2

    if-nez v3, :cond_2

    goto :goto_3

    :cond_2
    invoke-static {v3, p1}, Lcom/d4trainer/plus/PedModScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_3

    :goto_1
    goto :goto_2

    :cond_3
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v3, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :goto_2
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-static {v0, v4}, Lcom/d4trainer/plus/PedModScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_4

    :cond_4
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :catchall_1
    move-exception p0

    :cond_5
    :goto_4
    nop

    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, ""

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :goto_0
    :try_start_0
    invoke-static {p0, v1}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Lcom/d4trainer/plus/PedModScanner;->isDisabledStashPath(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {v0, v2}, Lcom/d4trainer/plus/PedModScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_1
    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_2
    nop

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    const-string v1, "mods"

    invoke-static {p1, v1}, Lcom/d4trainer/plus/PedModScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-static {p1}, Lcom/d4trainer/plus/PedModScanner;->isDisabledStashPath(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {v0, p1}, Lcom/d4trainer/plus/PedModScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    :cond_3
    goto :goto_2

    :cond_4
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method private static collectScanRoots(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/PedModScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/PedModScanner$ScanRoot;",
            ">;"
        }
    .end annotation

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/PedModScanner;->collectScanRoots(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static collectScanRoots(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/PedModScanner$ScanRoot;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->isDisabledStashPath(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/PedModScanner;->addDlcRootsUnder(Ljava/util/Map;Ljava/io/File;Z)V

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/PedModScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    const/4 v0, 0x0

    invoke-static {p0, p2, v0}, Lcom/d4trainer/plus/PedModScanner;->addDlcRootsUnder(Ljava/util/Map;Ljava/io/File;Z)V

    goto :goto_1

    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method private static computeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p1

    new-instance v1, Ljava/lang/StringBuilder;

    const/16 v2, 0x200

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    if-eqz p0, :cond_0

    invoke-static/range {p0 .. p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const-string v4, "oiv:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0x30

    const/16 v6, 0x31

    if-eqz v3, :cond_1

    move v7, v5

    goto :goto_1

    :cond_1
    move v7, v6

    :goto_1
    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v7, 0x7c

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v3, "v:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v4

    if-eqz v4, :cond_3

    move v5, v6

    :cond_3
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v3, "pref:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static/range {p0 .. p0}, Lcom/d4trainer/plus/PedModScanner;->getGameLocationPrefMtime(Landroid/content/Context;)J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v3, 0x3a

    if-eqz v0, :cond_4

    const-string v4, "mf:"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->lastModified:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    iget-wide v5, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->fileLength:J

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    if-eqz v0, :cond_5

    iget-object v4, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->dlcPackNames:Ljava/util/Set;

    goto :goto_2

    :cond_5
    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    :goto_2
    invoke-static/range {p0 .. p1}, Lcom/d4trainer/plus/PedModScanner;->collectScanRoots(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/d4trainer/plus/PedModScanner$ScanRoot;

    iget-object v5, v4, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->dir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-object v6, v4, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->dir:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v5, v4, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->dir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_11

    array-length v6, v5

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const/16 v8, 0x3b

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    array-length v6, v5

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v6, :cond_11

    aget-object v9, v5, v8

    if-eqz v9, :cond_10

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v10

    if-nez v10, :cond_6

    goto/16 :goto_7

    :cond_6
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, ".d4t_mods_disabled"

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    goto/16 :goto_7

    :cond_7
    iget-boolean v12, v4, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    if-nez v12, :cond_8

    invoke-static {v10}, Lcom/d4trainer/plus/PedModScanner;->isStockPackName(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_8

    goto/16 :goto_7

    :cond_8
    invoke-static {v9}, Lcom/d4trainer/plus/PedModScanner;->findDlcRpfFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v12

    const/16 v13, 0x2c

    const/16 v14, 0x40

    const/16 v15, 0x3d

    if-eqz v12, :cond_9

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto/16 :goto_7

    :cond_9
    sget-object v12, Lcom/d4trainer/plus/PedModScanner;->IGNORED_DIR_NAMES:Ljava/util/Set;

    invoke-interface {v12, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_10

    const-string v12, "update"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_10

    const-string v12, "dlcpacks"

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_a

    goto/16 :goto_7

    :cond_a
    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    if-eqz v9, :cond_10

    array-length v12, v9

    const/4 v2, 0x0

    :goto_5
    if-ge v2, v12, :cond_10

    aget-object v16, v9, v2

    if-eqz v16, :cond_f

    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->isDirectory()Z

    move-result v17

    if-nez v17, :cond_b

    move v7, v13

    goto :goto_6

    :cond_b
    invoke-virtual/range {v16 .. v16}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_c

    move v7, v13

    goto :goto_6

    :cond_c
    iget-boolean v7, v4, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    if-nez v7, :cond_d

    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->isStockPackName(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_d

    move v7, v13

    goto :goto_6

    :cond_d
    invoke-static/range {v16 .. v16}, Lcom/d4trainer/plus/PedModScanner;->findDlcRpfFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_e

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const/16 v14, 0x2f

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v13, 0x40

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-virtual {v3, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const/16 v7, 0x2c

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_e
    move v7, v13

    goto :goto_6

    :cond_f
    move v7, v13

    :goto_6
    add-int/lit8 v2, v2, 0x1

    move v13, v7

    const/16 v3, 0x3a

    const/16 v7, 0x7c

    const/16 v14, 0x40

    goto :goto_5

    :cond_10
    :goto_7
    add-int/lit8 v8, v8, 0x1

    const/16 v3, 0x3a

    const/16 v7, 0x7c

    goto/16 :goto_4

    :cond_11
    const/16 v3, 0x3a

    const/16 v7, 0x7c

    goto/16 :goto_3

    :cond_12
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static extractPedNamesFromScope(Ljava/lang/String;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->PED_NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "null"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "none"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const-string v2, "default"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->isNonPedIdentifierPrefix(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    iget-object v1, p1, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->metaModels:Ljava/util/LinkedHashMap;

    invoke-virtual {p1, v1, v0}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    :cond_0
    goto :goto_0

    :cond_1
    return-void
.end method

.method private static extractPedNamesFromXml(Ljava/lang/String;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "<!--"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/PedModScanner;->XML_COMMENT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->isPedModelInfoXml(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    return v0

    :cond_2
    sget-object v2, Lcom/d4trainer/plus/PedModScanner;->INIT_DATAS_BLOCK:Ljava/util/regex/Pattern;

    invoke-virtual {v2, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    nop

    :goto_0
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_3

    nop

    invoke-virtual {v2, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/d4trainer/plus/PedModScanner;->extractPedNamesFromScope(Ljava/lang/String;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)V

    move v0, v4

    goto :goto_0

    :cond_3
    if-nez v0, :cond_5

    const-string v0, "<initdatas"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_4

    return v4

    :cond_4
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->extractPedNamesFromScope(Ljava/lang/String;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)V

    :cond_5
    return v4

    :cond_6
    :goto_1
    return v0
.end method

.method private static findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p0, v2

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-object v3

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v0

    :cond_5
    :goto_1
    return-object v0
.end method

.method private static findDlcRpfFile(Ljava/io/File;)Ljava/io/File;
    .locals 9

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

    const-wide/16 v4, 0x20

    if-eqz v3, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v6

    cmp-long v3, v6, v4

    if-ltz v3, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_2

    return-object v0

    :cond_2
    array-length v1, p0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v6, p0, v3

    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    cmp-long v7, v7, v4

    if-ltz v7, :cond_3

    return-object v6

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    return-object v0

    :cond_5
    :goto_1
    return-object v0
.end method

.method private static getGameLocationPrefMtime(Landroid/content/Context;)J
    .locals 2

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    if-eqz v0, :cond_0

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    new-instance p0, Ljava/io/File;

    const-string v1, "shared_prefs/game-location.xml"

    invoke-direct {p0, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-wide v0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private static inspectAndRegisterPack(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/PedModScanner$PedModPack;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0, p1, p3, p4}, Lcom/d4trainer/plus/PedModScanner;->inspectDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Lcom/d4trainer/plus/PedModScanner$PedInspectResult;

    move-result-object p0

    if-eqz p0, :cond_2

    iget-boolean p4, p0, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->isPedMod:Z

    if-eqz p4, :cond_2

    new-instance p4, Ljava/util/ArrayList;

    iget-object p0, p0, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {p4, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sget-object p0, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;

    invoke-static {p4, p0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0, p5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p5}, Ljava/lang/String;->length()I

    move-result p5

    invoke-virtual {p0, p5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string p5, "/"

    invoke-virtual {p0, p5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p5

    if-nez p5, :cond_0

    const-string p5, "\\"

    invoke-virtual {p0, p5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_1

    :cond_0
    const/4 p5, 0x1

    invoke-virtual {p0, p5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    new-instance p5, Lcom/d4trainer/plus/PedModScanner$PedModPack;

    invoke-direct {p5, p2, p0, p1, p4}, Lcom/d4trainer/plus/PedModScanner$PedModPack;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    invoke-interface {p6, p3, p5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void
.end method

.method static inspectDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Lcom/d4trainer/plus/PedModScanner$PedInspectResult;
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, p2, v0}, Lcom/d4trainer/plus/PedModScanner;->inspectDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Lcom/d4trainer/plus/PedModScanner$PedInspectResult;

    move-result-object p0

    return-object p0
.end method

.method static inspectDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Lcom/d4trainer/plus/PedModScanner$PedInspectResult;
    .locals 11

    new-instance v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;

    invoke-direct {v10}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;-><init>()V

    if-nez p3, :cond_0

    invoke-static {p2}, Lcom/d4trainer/plus/PedModScanner;->isStockPackName(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-object v10

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string p3, "r"

    invoke-direct {v1, p1, p3}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    const/4 v8, 0x0

    const/4 v9, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/PedModScanner;->parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;ZILcom/d4trainer/plus/PedModScanner$PedInspectResult;)Z

    move-result p0

    const/4 p1, 0x1

    if-nez p0, :cond_2

    invoke-static {p2}, Lcom/d4trainer/plus/PedModScanner;->looksLikePedPackName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    iput-boolean p1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->isPedMod:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    nop

    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    return-object v10

    :cond_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    nop

    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->ymtBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    iput-boolean p1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    :cond_3
    goto :goto_0

    :cond_4
    iget-boolean p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasVehicleOrWeaponSignal:Z

    if-nez p0, :cond_6

    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yddBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p2}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    iput-boolean p1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    :cond_5
    goto :goto_1

    :cond_6
    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->metaModels:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_2

    :cond_7
    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->streamedDirModels:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->pedRpfModels:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_4

    :cond_9
    iget-boolean p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    if-eqz p0, :cond_d

    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_d

    iget-boolean p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasVehicleOrWeaponSignal:Z

    if-nez p0, :cond_d

    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->ymtBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_a

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_5

    :cond_a
    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_c

    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yddBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map$Entry;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_b

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-interface {p2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    :cond_b
    goto :goto_6

    :cond_c
    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_d

    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_7
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, p3, p2}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_7

    :cond_d
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    iget-object p2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_8
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/lang/String;

    invoke-static {p3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockPedModelName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-interface {p0, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_e
    goto :goto_8

    :cond_f
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_10

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object p3, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p3, p2}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_10
    iget-object p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->models:Ljava/util/LinkedHashMap;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_12

    iget-boolean p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    if-nez p0, :cond_11

    iget-boolean p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasVehicleOrWeaponSignal:Z

    if-nez p0, :cond_13

    :cond_11
    iput-boolean p1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->isPedMod:Z

    goto :goto_a

    :cond_12
    const/4 p0, 0x0

    iput-boolean p0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->isPedMod:Z

    :cond_13
    :goto_a
    return-object v10

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    const/4 p0, 0x0

    return-object p0
.end method

.method static inspectDlcRpf(Ljava/io/File;Ljava/lang/String;)Lcom/d4trainer/plus/PedModScanner$PedInspectResult;
    .locals 2

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-static {v0, p0, p1, v1}, Lcom/d4trainer/plus/PedModScanner;->inspectDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Z)Lcom/d4trainer/plus/PedModScanner$PedInspectResult;

    move-result-object p0

    return-object p0
.end method

.method private static isCandidateModelBase(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-lt v0, v1, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->isValidModelName(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_1

    return v2

    :cond_1
    const-string p0, "_p"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "_hi"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "+hi"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "_lod"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "_l1"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "_l2"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_6

    const-string p0, "_l3"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    const-string p0, "peds"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    const-string p0, "pedpersonality"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {p1}, Lcom/d4trainer/plus/PedModScanner;->isNonPedIdentifierPrefix(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    invoke-static {p1}, Lcom/d4trainer/plus/PedModScanner;->isPedComponentBase(Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_5
    :goto_0
    return v2

    :cond_6
    :goto_1
    return v2

    :cond_7
    :goto_2
    return v2
.end method

.method private static isDisabledStashPath(Ljava/io/File;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "/.d4t_mods_disabled/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, "/.d4t_mods_disabled"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method private static isNonPedIdentifierPrefix(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "w_ar_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_pi_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_sr_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_sg_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_sb_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_mg_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_me_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_lr_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_ex_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_am_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "w_at_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "weapon_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "component_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "gadget_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "unholster_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "loadout_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "pickup_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "slot_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "tint_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "prop_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "hei_prop_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "xm_prop_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_res_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_ind_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_ilev_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_ret_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_corp_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_med_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_serv_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_club_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "v_misc_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "clip_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "anim_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "move_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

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

.method private static isOpenEncryption(I)Z
    .locals 1

    if-eqz p0, :cond_1

    const v0, 0xfffffff

    if-eq p0, v0, :cond_1

    const v0, 0x4e45504f    # 8.2759366E8f

    if-ne p0, v0, :cond_0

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

.method private static isPedComponentBase(Ljava/lang/String;)Z
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->PED_LEAF_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static isPedComponentLeaf(Ljava/lang/String;)Z
    .locals 1

    const-string v0, ".ydd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".ytd"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".yld"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->isPedComponentBase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isPedModelInfoXml(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v1, "<cpedmodelinfo__personalitydatalist"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<cweapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<cvehicle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<chandling"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<cpedinventoryloadout"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<cpickup"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<weaponshopitem"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<shoppedapparel"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<cpedfirstperson"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "<cclipset"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "<cpedmodelinfo__initdatalist"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    const-string v1, "<initdatas"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "<pedtype"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<movementclipset"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<isstreamedgfx"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<propsname"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<pedcapsulename"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<clipdictionaryname"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<defaultunarmedweapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<decisionmakername"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "<expressionsetname"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    move v0, v2

    goto :goto_0

    :cond_4
    nop

    :goto_0
    return v0

    :cond_5
    :goto_1
    return v0

    :cond_6
    :goto_2
    return v0
.end method

.method private static isPedModelMetaFilename(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    const-string v1, ".meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, ".xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const-string v1, "content.xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "setup2.xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "dlclist.xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v1, "personality"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "health"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "bounds"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "accuracy"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "perception"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "brawl"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "damage"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "overlay"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "firstperson"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "first_person"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "apparel"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "shop_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "cloth"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "iksetting"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "task"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "motion"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "nav"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "weapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "anim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "clip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "voice"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "combat"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "relation"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "layout"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "scenario"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "dispatch"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ambient"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "vehicle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "handling"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "loadout"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "pickup"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "tattoo"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "prop"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "expression"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "creature"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->isStrictPedsMetaFilename(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "ped.meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "ped.xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "_ped.meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "_ped.xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "pedmodelinfo"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "addonped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v0, 0x1

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v0

    :cond_6
    :goto_1
    return v0

    :cond_7
    :goto_2
    return v0
.end method

.method private static isPedModelRpfName(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    const-string v1, ".rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v1, "anim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "clip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "weapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "vehicle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "car"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "prop"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "sound"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "voice"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "moped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "torpedo"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "expedition"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "pedestal"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "biped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "peds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "ped.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "addonpeds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "streamedpeds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "componentpeds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "cutscenepeds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "peds_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "ped_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_peds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_ped.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "streamedped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "componentped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "addonped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    :goto_0
    return v0

    :cond_5
    :goto_1
    return v0
.end method

.method private static isStockPackName(Ljava/lang/String;)Z
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static isStrictPedsMetaFilename(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "peds.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "peds.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "addonpeds.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "addonpeds.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "pedmodelinfo.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "peds_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "_peds.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "_peds.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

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

.method private static isSystemYmtName(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "peds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "pedpersonality"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "pop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "scenario"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "dispatch"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "ambient"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "car"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "veh"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "weapon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "_shop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "creaturemetadata"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "relationships"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method private static isValidModelName(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_7

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x61

    if-lt v2, v4, :cond_1

    const/16 v4, 0x7a

    if-le v2, v4, :cond_5

    :cond_1
    const/16 v4, 0x41

    if-lt v2, v4, :cond_2

    const/16 v4, 0x5a

    if-le v2, v4, :cond_5

    :cond_2
    const/16 v4, 0x30

    if-lt v2, v4, :cond_3

    const/16 v4, 0x39

    if-le v2, v4, :cond_5

    :cond_3
    const/16 v4, 0x5f

    if-eq v2, v4, :cond_5

    const/16 v4, 0x2d

    if-ne v2, v4, :cond_4

    goto :goto_1

    :cond_4
    move v3, v0

    :cond_5
    :goto_1
    if-nez v3, :cond_6

    return v0

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_7
    return v3

    :cond_8
    :goto_2
    return v0
.end method

.method private static looksLikePedPackName(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v1, "weapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "gun"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "rifle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "pistol"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "sniper"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "car"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "veh"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "moped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "torpedo"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "expedition"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "charger"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "chariot"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "anim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "sound"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    const-string v1, "addonpeds"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "peds"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "custompeds"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "ped_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "peds_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_ped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_peds"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "addonped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pedpack"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pedmod"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "pedskin"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "charskin"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0

    :cond_4
    :goto_0
    return v0

    :cond_5
    :goto_1
    return v0
.end method

.method public static onLanguageChanged(Lc/v;)V
    .locals 3

    if-eqz p0, :cond_4

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_4

    iget-object v0, p0, Lc/v;->f:Lc/G;

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v0

    sget-object v1, Lcom/d4trainer/plus/PedModScanner;->sCachedPacks:Ljava/util/List;

    if-eqz v1, :cond_1

    sget v1, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    if-eq v1, v0, :cond_3

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->sCachedPacks:Ljava/util/List;

    invoke-static {p0, v0}, Lcom/d4trainer/plus/PedModScanner;->applyPacksToMenu(Lc/v;Ljava/util/List;)V

    goto :goto_0

    :cond_1
    sget-boolean v1, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    if-eqz v1, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->showScanningPlaceholder(Lc/v;)V

    goto :goto_0

    :cond_2
    iget-object v1, p0, Lc/v;->e:Le/i;

    const-string v2, "player_model_mods"

    invoke-virtual {v1, v2}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v1

    if-eqz v1, :cond_3

    iget-object v2, v1, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v2, :cond_3

    iget-object v1, v1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    sget v1, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    if-eq v1, v0, :cond_3

    iget-object p0, p0, Lc/v;->e:Le/i;

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->clearDynamicEntries(Le/i;)V

    sput v0, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    :cond_3
    :goto_0
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private static parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;ZILcom/d4trainer/plus/PedModScanner$PedInspectResult;)Z
    .locals 21

    move-object/from16 v1, p1

    move/from16 v14, p9

    move-object/from16 v12, p10

    const/4 v0, 0x5

    const/4 v13, 0x0

    if-gt v14, v0, :cond_c

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-ltz v0, :cond_c

    const-wide/16 v2, 0x20

    cmp-long v0, p4, v2

    if-gez v0, :cond_0

    move/from16 v18, v13

    goto/16 :goto_4

    :cond_0
    const/16 v0, 0x10

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {v1, v2, v13, v0}, Lcom/d4trainer/plus/PedModScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, v0, :cond_1

    return v13

    :cond_1
    invoke-static {v2, v13}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v8

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {v2, v7}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v16

    const v2, 0x52504637

    if-ne v0, v2, :cond_b

    const/4 v0, 0x1

    if-lt v8, v0, :cond_b

    const v2, 0x30d40

    if-gt v8, v2, :cond_b

    if-lt v6, v0, :cond_b

    const/high16 v2, 0x2000000

    if-le v6, v2, :cond_2

    move/from16 v18, v13

    goto/16 :goto_2

    :cond_2
    invoke-static/range {v16 .. v16}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isSupportedEncryption(I)Z

    move-result v2

    if-nez v2, :cond_3

    return v13

    :cond_3
    int-to-long v9, v8

    const-wide/16 v17, 0x10

    mul-long v9, v9, v17

    add-long v17, v9, v17

    int-to-long v3, v6

    add-long v17, v17, v3

    cmp-long v3, v17, p4

    if-lez v3, :cond_4

    return v13

    :cond_4
    long-to-int v3, v9

    new-array v4, v3, [B

    new-array v7, v6, [B

    invoke-static {v1, v4, v13, v3}, Lcom/d4trainer/plus/PedModScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v5

    if-ge v5, v3, :cond_5

    return v13

    :cond_5
    invoke-static {v1, v7, v13, v6}, Lcom/d4trainer/plus/PedModScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, v6, :cond_6

    return v13

    :cond_6
    move-wide/from16 v9, p4

    long-to-int v3, v9

    move-object/from16 v15, p0

    move-object/from16 v19, p6

    move/from16 v20, v3

    move-object/from16 v17, v4

    move-object/from16 v18, v7

    invoke-static/range {v15 .. v20}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptRpfTocTables(Landroid/content/Context;I[B[BLjava/lang/String;I)I

    move-result v3

    if-gez v3, :cond_7

    return v13

    :cond_7
    move v9, v13

    :goto_0
    ushr-int v4, v6, v9

    const/high16 v5, 0x10000

    if-le v4, v5, :cond_8

    const/16 v2, 0x8

    if-ge v9, v2, :cond_8

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_8
    if-nez v14, :cond_9

    const-string v2, "PED_METADATA_FILE"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v11

    move-wide/from16 v4, p4

    move v15, v0

    move v10, v3

    move-object/from16 v6, v17

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->extractContentXmlTargetsFromToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v11

    if-eqz v11, :cond_a

    invoke-interface {v11}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    iput-object v11, v12, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->contentPedMetaTargets:Ljava/util/Set;

    iput-boolean v15, v12, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    goto :goto_1

    :cond_9
    move v15, v0

    move v10, v3

    move-object/from16 v6, v17

    :cond_a
    :goto_1
    move v0, v15

    new-instance v15, Ljava/util/BitSet;

    invoke-direct {v15, v8}, Ljava/util/BitSet;-><init>(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v12, v10

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v11, p7

    move-object/from16 v16, p10

    move/from16 v17, v0

    move/from16 v18, v13

    move-object/from16 v0, p0

    move/from16 v13, p8

    :try_start_1
    invoke-static/range {v0 .. v16}, Lcom/d4trainer/plus/PedModScanner;->walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;IZILjava/util/BitSet;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v17

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_b
    move/from16 v18, v13

    :goto_2
    return v18

    :catchall_1
    move-exception v0

    move/from16 v18, v13

    :goto_3
    return v18

    :cond_c
    move/from16 v18, v13

    :goto_4
    return v18
.end method

.method public static populateSubmenuAsync(Lc/v;Z)V
    .locals 6

    if-eqz p0, :cond_8

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    if-nez v0, :cond_0

    goto/16 :goto_1

    :cond_0
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-virtual {v0}, Lcom/d4trainer/overlay/TrainerOverlayService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez p1, :cond_5

    sget-object v4, Lcom/d4trainer/plus/PedModScanner;->sCachedPacks:Ljava/util/List;

    if-eqz v4, :cond_5

    iget-object p1, p0, Lc/v;->e:Le/i;

    const-string v4, "player_model_mods"

    invoke-virtual {p1, v4}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object p1

    if-eqz p1, :cond_1

    iget-object v4, p1, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v4, :cond_1

    iget-object p1, p1, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    sget p1, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    if-eq p1, v1, :cond_2

    :cond_1
    sget-object p1, Lcom/d4trainer/plus/PedModScanner;->sCachedPacks:Ljava/util/List;

    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedModScanner;->applyPacksToMenu(Lc/v;Ljava/util/List;)V

    :cond_2
    sget-object v1, Lcom/d4trainer/plus/PedModScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    new-instance p1, Ljava/lang/ref/WeakReference;

    invoke-direct {p1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object p1, Lcom/d4trainer/plus/PedModScanner;->sPendingHostRef:Ljava/lang/ref/WeakReference;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p0

    sget-boolean v4, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    if-nez v4, :cond_3

    sget-wide v4, Lcom/d4trainer/plus/PedModScanner;->sLastSigCheckMs:J

    sub-long/2addr p0, v4

    const-wide/16 v4, 0xbb8

    cmp-long p0, p0, v4

    if-ltz p0, :cond_3

    sput-boolean v3, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    move v2, v3

    goto :goto_0

    :cond_3
    nop

    :goto_0
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_4

    sget-object p0, Lcom/d4trainer/plus/PedModScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance p1, Lcom/d4trainer/plus/PedModScanner$1;

    invoke-direct {p1, v0}, Lcom/d4trainer/plus/PedModScanner$1;-><init>(Landroid/content/Context;)V

    invoke-interface {p0, p1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_4
    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_5
    sget-object v1, Lcom/d4trainer/plus/PedModScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v1

    :try_start_2
    new-instance v4, Ljava/lang/ref/WeakReference;

    invoke-direct {v4, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v4, Lcom/d4trainer/plus/PedModScanner;->sPendingHostRef:Ljava/lang/ref/WeakReference;

    sget-boolean v4, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    if-eqz v4, :cond_7

    if-eqz p1, :cond_6

    sput-boolean v3, Lcom/d4trainer/plus/PedModScanner;->sPendingForceRescan:Z

    :cond_6
    monitor-exit v1

    return-void

    :cond_7
    sput-boolean v3, Lcom/d4trainer/plus/PedModScanner;->sScanning:Z

    sput-boolean v2, Lcom/d4trainer/plus/PedModScanner;->sPendingForceRescan:Z

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    invoke-static {p0}, Lcom/d4trainer/plus/PedModScanner;->showScanningPlaceholder(Lc/v;)V

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->runFullPedScanWorker(Landroid/content/Context;)V

    return-void

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0

    :cond_8
    :goto_1
    return-void
.end method

.method private static readCString([BI)Ljava/lang/String;
    .locals 3

    if-ltz p1, :cond_2

    array-length v0, p0

    if-lt p1, v0, :cond_0

    goto :goto_1

    :cond_0
    move v0, p1

    :goto_0
    array-length v1, p0

    if-ge v0, v1, :cond_1

    aget-byte v1, p0, v0

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/String;

    sub-int/2addr v0, p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    :cond_2
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static readFully(Ljava/io/RandomAccessFile;[BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    add-int v1, p2, v0

    sub-int v2, p3, v0

    invoke-virtual {p0, p1, v1, v2}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v1

    if-gtz v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private static readGameLocationDirect(Landroid/content/Context;)Ljava/lang/String;
    .locals 7

    const-string v0, ""

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    if-eqz v1, :cond_0

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v2

    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    :goto_0
    if-eqz v1, :cond_1

    new-instance v2, Ljava/io/File;

    const-string v3, "shared_prefs/game-location.xml"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-lez v1, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x10000

    cmp-long v1, v3, v5

    if-gtz v1, :cond_1

    const/high16 v1, 0x10000

    invoke-static {v2, v1}, Lcom/d4trainer/plus/PedModScanner;->readSmallTextFile(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v2, Lcom/d4trainer/plus/PedModScanner;->PREF_PATH_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->unescapeXml(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_1

    return-object v1

    :catchall_0
    move-exception v1

    :cond_1
    nop

    :try_start_1
    const-string v1, "game-location"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz p0, :cond_2

    const-string v1, "path"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    move-object p0, v0

    :goto_1
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-object p0

    :catchall_1
    move-exception p0

    :cond_3
    nop

    return-object v0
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

.method private static readManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/PedModScanner$ManifestInfo;
    .locals 10

    new-instance v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;-><init>(Lcom/d4trainer/plus/PedModScanner-IA;)V

    nop

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v2

    move-object v2, v1

    :goto_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "mods/manifest.json"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v4, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v6, "mods_manifest.json"

    invoke-direct {v4, p0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz v2, :cond_0

    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    move-object p0, v1

    :goto_1
    if-eqz v2, :cond_1

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    filled-new-array {v3, v4, p0, v1}, [Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    :goto_2
    const/4 v2, 0x4

    if-ge v1, v2, :cond_e

    aget-object v2, p0, v1

    if-eqz v2, :cond_d

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_d

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v5, 0x400000

    cmp-long v3, v3, v5

    if-lez v3, :cond_2

    goto/16 :goto_a

    :cond_2
    iget-wide v3, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->lastModified:J

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    xor-long/2addr v3, v5

    iput-wide v3, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->lastModified:J

    iget-wide v3, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->fileLength:J

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v3, v5

    iput-wide v3, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->fileLength:J

    const/high16 v3, 0x400000

    invoke-static {v2, v3}, Lcom/d4trainer/plus/PedModScanner;->readSmallTextFile(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto/16 :goto_a

    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Lcom/d4trainer/plus/PedModScanner;->MANIFEST_GAME_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    :goto_3
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/d4trainer/plus/PedModScanner;->unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    iget-object v6, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->gameFolders:Ljava/util/LinkedHashSet;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    goto :goto_3

    :cond_5
    sget-object v4, Lcom/d4trainer/plus/PedModScanner;->MANIFEST_PACK_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    :goto_4
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_8

    sget-object v5, Lcom/d4trainer/plus/PedModScanner;->QUOTED_STR_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v5

    :goto_5
    invoke-virtual {v5}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_7

    invoke-virtual {v5, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/d4trainer/plus/PedModScanner;->unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    iget-object v8, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->dlcPackNames:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_6
    goto :goto_5

    :cond_7
    goto :goto_4

    :cond_8
    sget-object v4, Lcom/d4trainer/plus/PedModScanner;->MANIFEST_FILES_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    :goto_6
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_d

    sget-object v4, Lcom/d4trainer/plus/PedModScanner;->QUOTED_STR_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    :goto_7
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_c

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/d4trainer/plus/PedModScanner;->unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "dlc.rpf"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isAbsolute()Z

    move-result v8

    if-eqz v8, :cond_9

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_9

    iget-object v5, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_9
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_a

    iget-object v8, v0, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    invoke-virtual {v8, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_a
    goto :goto_8

    :cond_b
    :goto_9
    goto :goto_7

    :cond_c
    goto :goto_6

    :cond_d
    :goto_a
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_2

    :cond_e
    return-object v0
.end method

.method private static readSmallTextFile(Ljava/io/File;I)Ljava/lang/String;
    .locals 4

    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    int-to-long p0, p1

    invoke-static {v1, v2, p0, p1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    new-array p1, p0, [B

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, p0, :cond_1

    sub-int v3, p0, v2

    invoke-virtual {v0, p1, v2, v3}, Ljava/io/FileInputStream;->read([BII)I

    move-result v3

    if-gtz v3, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v2, v3

    goto :goto_0

    :cond_1
    :goto_1
    new-instance p0, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p0, p1, v1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static varargs resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;
    .locals 5

    nop

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x0

    if-ge v1, v0, :cond_3

    aget-object v3, p1, v1

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_2

    :cond_0
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object p0, v2

    goto :goto_1

    :cond_1
    invoke-static {p0, v3}, Lcom/d4trainer/plus/PedModScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    return-object v2

    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_3

    :cond_4
    move-object p0, v2

    :goto_3
    return-object p0
.end method

.method private static runFullPedScanWorker(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/PedModScanner$2;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/PedModScanner$2;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static scanAllPedDlcPacks(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/PedModScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/PedModScanner$PedModPack;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v7, p1

    const/4 v8, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v8}, Ljava/util/ArrayList;-><init>(I)V

    return-object v0

    :cond_0
    invoke-static/range {p0 .. p1}, Lcom/d4trainer/plus/PedModScanner;->collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/PedModScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v9

    invoke-static {v0, v9}, Lcom/d4trainer/plus/PedModScanner;->collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v10

    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, ""

    goto :goto_0

    :cond_1
    invoke-interface {v9, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    :goto_0
    move-object v5, v1

    new-instance v6, Ljava/util/LinkedHashMap;

    invoke-direct {v6}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {v0, v9, v10}, Lcom/d4trainer/plus/PedModScanner;->collectScanRoots(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_11

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v12, v1

    check-cast v12, Lcom/d4trainer/plus/PedModScanner$ScanRoot;

    iget-object v1, v12, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->dir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v13

    if-nez v13, :cond_2

    goto :goto_1

    :cond_2
    array-length v14, v13

    move v15, v8

    :goto_2
    if-ge v15, v14, :cond_10

    aget-object v1, v13, v15

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_5

    :cond_3
    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".d4t_mods_disabled"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_4

    goto/16 :goto_5

    :cond_4
    iget-boolean v8, v12, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    if-nez v8, :cond_5

    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->isStockPackName(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    goto/16 :goto_5

    :cond_5
    move-object v8, v1

    invoke-static {v8}, Lcom/d4trainer/plus/PedModScanner;->findDlcRpfFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-interface {v6, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    iget-boolean v4, v12, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->inspectAndRegisterPack(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_5

    :cond_6
    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->IGNORED_DIR_NAMES:Ljava/util/Set;

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "update"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, "dlcpacks"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto/16 :goto_5

    :cond_7
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    if-nez v8, :cond_8

    goto/16 :goto_5

    :cond_8
    array-length v0, v8

    const/4 v1, 0x0

    :goto_3
    if-ge v1, v0, :cond_f

    aget-object v2, v8, v1

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_9

    move/from16 v17, v0

    move/from16 v18, v1

    move-object/from16 v19, v4

    goto :goto_4

    :cond_9
    move-object v3, v2

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    move/from16 v17, v0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_a

    move/from16 v18, v1

    move-object/from16 v19, v4

    goto :goto_4

    :cond_a
    invoke-interface {v6, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v18

    if-eqz v18, :cond_b

    move/from16 v18, v1

    move-object/from16 v19, v4

    goto :goto_4

    :cond_b
    move-object/from16 v18, v0

    iget-boolean v0, v12, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    if-nez v0, :cond_c

    invoke-static/range {v18 .. v18}, Lcom/d4trainer/plus/PedModScanner;->isStockPackName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    move/from16 v18, v1

    move-object/from16 v19, v4

    goto :goto_4

    :cond_c
    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->findDlcRpfFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_d

    move/from16 v18, v1

    move-object/from16 v19, v4

    goto :goto_4

    :cond_d
    move-object v3, v4

    iget-boolean v4, v12, Lcom/d4trainer/plus/PedModScanner$ScanRoot;->isModsDir:Z

    move-object/from16 v19, v3

    move-object/from16 v3, v18

    move/from16 v18, v1

    move-object v1, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->inspectAndRegisterPack(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/Map;)V

    goto :goto_4

    :cond_e
    move/from16 v17, v0

    move/from16 v18, v1

    move-object/from16 v19, v4

    :goto_4
    add-int/lit8 v1, v18, 0x1

    move/from16 v0, v17

    move-object/from16 v4, v19

    goto :goto_3

    :cond_f
    :goto_5
    add-int/lit8 v15, v15, 0x1

    const/4 v8, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_2

    :cond_10
    const/4 v8, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_1

    :cond_11
    if-eqz v7, :cond_21

    iget-object v0, v7, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/16 v9, 0x2f

    const/16 v11, 0x5c

    const-string v2, "/"

    if-eqz v1, :cond_14

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    if-eqz v1, :cond_13

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v11, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_12

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_12
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_13
    goto :goto_6

    :cond_14
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    if-eqz v1, :cond_16

    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v11, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_15

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_15
    invoke-virtual {v8, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_16
    goto :goto_7

    :cond_17
    iget-object v0, v7, Lcom/d4trainer/plus/PedModScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_18
    :goto_8
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Ljava/io/File;

    if-eqz v1, :cond_18

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v12, 0x20

    cmp-long v0, v2, v12

    if-gez v0, :cond_19

    goto :goto_8

    :cond_19
    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1a

    goto :goto_8

    :cond_1a
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_8

    :cond_1b
    invoke-static {v1}, Lcom/d4trainer/plus/PedModScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v11, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v4, "/.d4t_mods_disabled/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_8

    :cond_1c
    nop

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v0, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_1d

    nop

    const/4 v4, 0x1

    goto :goto_a

    :cond_1d
    goto :goto_9

    :cond_1e
    const/4 v4, 0x0

    :goto_a
    if-nez v4, :cond_1f

    goto :goto_8

    :cond_1f
    const-string v4, "/mods/"

    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_20

    invoke-static {v3}, Lcom/d4trainer/plus/PedModScanner;->isStockPackName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_20

    goto :goto_8

    :cond_20
    move-object/from16 v0, p0

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/PedModScanner;->inspectAndRegisterPack(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_8

    :cond_21
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {v6}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance v1, Lcom/d4trainer/plus/PedModScanner$7;

    invoke-direct {v1}, Lcom/d4trainer/plus/PedModScanner$7;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static shouldSkipNestedRpfForPedScan(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "dlc.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    :cond_1
    const-string v1, "/lang"

    invoke-virtual {p1, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "lang"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const-string v1, "weapons.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weapons_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weapon_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "vehicles.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "vehicles_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "vehiclemods"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "_mods.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "sfx"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "radio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "anim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "/sfx"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "/audio"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    move v0, v3

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v3
.end method

.method private static showScanningPlaceholder(Lc/v;)V
    .locals 7

    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->clearDynamicEntries(Le/i;)V

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->languageIndex()I

    move-result v0

    sput v0, Lcom/d4trainer/plus/PedModScanner;->sLastLang:I

    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v1, "player_model_mods"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    nop

    const-string v0, "Scanning dlc.rpf mods..."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v0, "Looking for installed character & skin dlc.rpf folders."

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v2, "ext_pm_scanning"

    const-string v3, "player_model_mods"

    const-string v5, ""

    move-object v1, p0

    invoke-static/range {v1 .. v6}, Lcom/d4trainer/plus/PedModScanner;->addInfo(Lc/v;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    iget-object p0, v1, Lc/v;->e:Le/i;

    const/4 v0, 0x0

    iput-object v0, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void
.end method

.method private static stripExt(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x2e

    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-lez v0, :cond_0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    const/16 v0, 0x5c

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "\\/"

    const-string v1, "/"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\\\"

    const-string v1, "\\"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\\""

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    if-nez p0, :cond_2

    const-string p0, ""

    :cond_2
    return-object p0
.end method

.method private static unescapeXml(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    const/16 v0, 0x26

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "&amp;"

    const-string v1, "&"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&lt;"

    const-string v1, "<"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&gt;"

    const-string v1, ">"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&quot;"

    const-string v1, "\""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "&apos;"

    const-string v1, "\'"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    if-nez p0, :cond_2

    const-string p0, ""

    :cond_2
    return-object p0
.end method

.method private static walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;IZILjava/util/BitSet;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)V
    .locals 35

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v0, p10

    move-object/from16 v15, p15

    if-ltz v0, :cond_28

    if-ge v0, v8, :cond_28

    invoke-virtual {v15, v0}, Ljava/util/BitSet;->get(I)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_13

    :cond_0
    invoke-virtual {v15, v0}, Ljava/util/BitSet;->set(I)V

    mul-int/lit8 v1, v0, 0x10

    invoke-static {v6, v1}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x4

    invoke-static {v6, v3}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x8

    invoke-static {v6, v4}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v4

    add-int/lit8 v1, v1, 0xc

    invoke-static {v6, v1}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v1

    const v5, 0x7fffff00

    if-eq v3, v5, :cond_1

    return-void

    :cond_1
    const v17, 0xffff

    if-nez v0, :cond_2

    const-string v0, ""

    goto :goto_0

    :cond_2
    and-int v0, v2, v17

    shl-int v0, v0, p9

    invoke-static {v7, v0}, Lcom/d4trainer/plus/PedModScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v0

    :goto_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual/range {p11 .. p11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const-string v9, "/"

    if-eqz v3, :cond_3

    move-object v11, v2

    goto :goto_1

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v10, p11

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move-object v11, v3

    :goto_1
    nop

    nop

    if-ltz v4, :cond_27

    if-lez v1, :cond_27

    add-int/2addr v1, v4

    if-le v1, v8, :cond_4

    goto/16 :goto_12

    :cond_4
    nop

    const/16 v18, 0x0

    move v10, v4

    move/from16 v3, v18

    :goto_2
    if-ge v10, v1, :cond_25

    mul-int/lit8 v12, v10, 0x10

    invoke-static {v6, v12}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v13

    add-int/lit8 v14, v12, 0x4

    invoke-static {v6, v14}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v14

    add-int/lit8 v4, v12, 0x8

    invoke-static {v6, v4}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v4

    add-int/lit8 v12, v12, 0xc

    invoke-static {v6, v12}, Lcom/d4trainer/plus/PedModScanner;->readLeInt([BI)I

    move-result v12

    if-ne v14, v5, :cond_5

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move-object/from16 v16, p16

    move-object/from16 p11, v0

    move/from16 v32, v1

    move-object/from16 v31, v2

    move/from16 v30, v3

    move/from16 v34, v5

    move-object/from16 v33, v9

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move/from16 v9, p9

    invoke-static/range {v0 .. v16}, Lcom/d4trainer/plus/PedModScanner;->walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;IZILjava/util/BitSet;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)V

    move-object/from16 v15, v16

    move/from16 v16, v10

    move-object v10, v15

    move-object v15, v11

    move-object v11, v7

    move/from16 v1, v30

    move-object/from16 v12, v33

    goto/16 :goto_10

    :cond_5
    move-object/from16 p11, v0

    move/from16 v32, v1

    move-object/from16 v31, v2

    move/from16 v30, v3

    move/from16 v34, v5

    move-object/from16 v33, v9

    move/from16 v16, v10

    move-object v15, v11

    move-object/from16 v10, p16

    move-object v11, v7

    and-int v0, v13, v17

    shl-int v0, v0, p9

    invoke-static {v11, v0}, Lcom/d4trainer/plus/PedModScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    move/from16 v1, v30

    move-object/from16 v12, v33

    goto/16 :goto_10

    :cond_6
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "vehicles.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "vehicles_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "_vehicles.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "handling.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "carcols.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "carvariations.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "weapons.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "weapons_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "_weapons.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "weaponcomponents.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "weaponarchetypes.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "weaponanimations.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "shop_weapon.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    :cond_7
    const/4 v1, 0x1

    iput-boolean v1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasVehicleOrWeaponSignal:Z

    :cond_8
    if-gez v14, :cond_9

    const/4 v1, 0x1

    goto :goto_3

    :cond_9
    move/from16 v1, v18

    :goto_3
    if-nez v1, :cond_1c

    ushr-int/lit8 v1, v13, 0x10

    and-int v1, v1, v17

    and-int/lit16 v2, v14, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    ushr-int/lit8 v2, v14, 0x8

    const v3, 0x7fffff

    and-int/2addr v2, v3

    int-to-long v2, v2

    const-wide/16 v7, 0x200

    mul-long/2addr v2, v7

    add-long v21, p2, v2

    nop

    if-eqz v12, :cond_a

    const/16 v28, 0x1

    goto :goto_4

    :cond_a
    move/from16 v28, v18

    :goto_4
    const-string v2, ".rpf"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_12

    if-nez p13, :cond_c

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->isPedModelRpfName(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_5

    :cond_b
    move/from16 v8, v18

    goto :goto_6

    :cond_c
    :goto_5
    const/4 v8, 0x1

    :goto_6
    if-nez v8, :cond_d

    invoke-static {v0, v15}, Lcom/d4trainer/plus/PedModScanner;->shouldSkipNestedRpfForPedScan(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_d

    move/from16 v1, v30

    move-object/from16 v12, v33

    goto/16 :goto_10

    :cond_d
    int-to-long v2, v4

    const-wide v12, 0xffffffffL

    and-long/2addr v2, v12

    move-wide/from16 v19, v12

    int-to-long v12, v1

    and-long v12, v12, v19

    const-wide/16 v19, 0x20

    cmp-long v5, v2, v19

    if-lez v5, :cond_e

    goto :goto_7

    :cond_e
    move-wide v2, v12

    :goto_7
    if-eqz v1, :cond_10

    if-ne v1, v4, :cond_f

    goto :goto_8

    :cond_f
    move/from16 v4, v18

    goto :goto_9

    :cond_10
    :goto_8
    const/4 v4, 0x1

    :goto_9
    if-nez v28, :cond_11

    if-eqz v4, :cond_11

    cmp-long v1, v2, v19

    if-lez v1, :cond_11

    add-long v4, v21, v2

    add-long v12, p2, p4

    cmp-long v1, v4, v12

    if-gtz v1, :cond_11

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    move-object/from16 v12, v33

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v9, p14, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide v4, v2

    move-wide/from16 v2, v21

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/PedModScanner;->parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;ZILcom/d4trainer/plus/PedModScanner$PedInspectResult;)Z

    move/from16 v1, v30

    goto/16 :goto_10

    :cond_11
    move-object/from16 v12, v33

    move/from16 v1, v30

    goto/16 :goto_10

    :cond_12
    move-object/from16 v29, v6

    move-object/from16 v12, v33

    iget-object v2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->contentPedMetaTargets:Ljava/util/Set;

    if-eqz v2, :cond_13

    iget-object v2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->contentPedMetaTargets:Ljava/util/Set;

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/4 v2, 0x1

    goto :goto_a

    :cond_13
    move/from16 v2, v18

    :goto_a
    if-nez v2, :cond_19

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->isPedModelMetaFilename(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_14

    move/from16 v23, v1

    move/from16 v24, v4

    goto/16 :goto_c

    :cond_14
    const-string v2, "content.xml"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    add-long v25, p2, p4

    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move/from16 v27, p12

    move/from16 v23, v1

    move/from16 v24, v4

    invoke-static/range {v19 .. v29}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1d

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "WEAPONINFO_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "WEAPON_METADATA_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "WEAPONCOMPONENTSINFO_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "WEAPON_ANIMATIONS_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "WEAPON_SHOP_INFO_METADATA_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "VEHICLE_METADATA_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "HANDLING_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "VEHICLE_VARIATION_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_15

    const-string v2, "CARCOLS_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_16

    :cond_15
    const/4 v2, 0x1

    iput-boolean v2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasVehicleOrWeaponSignal:Z

    :cond_16
    const-string v2, "PED_METADATA_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "PEDSTREAM_FILE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "/PEDS.META"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "\\PEDS.META"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "/PEDS.RPF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "\\PEDS.RPF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "STREAMEDPEDS.RPF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_17

    const-string v2, "COMPONENTPEDS.RPF"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1d

    :cond_17
    const/4 v1, 0x1

    iput-boolean v1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    goto :goto_d

    :cond_18
    :goto_b
    goto :goto_d

    :cond_19
    move/from16 v23, v1

    move/from16 v24, v4

    :goto_c
    add-long v25, p2, p4

    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move/from16 v27, p12

    invoke-static/range {v19 .. v29}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1a

    invoke-static {v1, v10}, Lcom/d4trainer/plus/PedModScanner;->extractPedNamesFromXml(Ljava/lang/String;Lcom/d4trainer/plus/PedModScanner$PedInspectResult;)Z

    move-result v1

    if-eqz v1, :cond_18

    const/4 v1, 0x1

    iput-boolean v1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    goto :goto_b

    :cond_1a
    if-nez v2, :cond_1b

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->isStrictPedsMetaFilename(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_18

    :cond_1b
    const/4 v1, 0x1

    iput-boolean v1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    goto :goto_b

    :cond_1c
    move-object/from16 v29, v6

    move-object/from16 v12, v33

    :cond_1d
    :goto_d
    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->isPedComponentLeaf(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1e

    move/from16 v1, v30

    add-int/lit8 v3, v1, 0x1

    const/4 v1, 0x1

    iput-boolean v1, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    goto/16 :goto_11

    :cond_1e
    move/from16 v1, v30

    const-string v2, ".yft"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1f

    const-string v3, ".ymt"

    invoke-virtual {v0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1f

    const/4 v3, 0x1

    goto :goto_e

    :cond_1f
    move/from16 v3, v18

    :goto_e
    if-nez v2, :cond_20

    if-nez v3, :cond_20

    const-string v4, ".ydd"

    invoke-virtual {v0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_20

    const/4 v4, 0x1

    goto :goto_f

    :cond_20
    move/from16 v4, v18

    :goto_f
    if-nez v2, :cond_21

    if-nez v3, :cond_21

    if-eqz v4, :cond_24

    :cond_21
    invoke-static/range {v29 .. v29}, Lcom/d4trainer/plus/PedModScanner;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/d4trainer/plus/PedModScanner;->isCandidateModelBase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_24

    if-eqz v2, :cond_22

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yftBases:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v0, v4}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    if-eqz p13, :cond_24

    const/4 v2, 0x1

    iput-boolean v2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->pedRpfModels:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v0, v4}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_10

    :cond_22
    if-eqz v3, :cond_23

    invoke-static {v0}, Lcom/d4trainer/plus/PedModScanner;->isSystemYmtName(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_24

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->ymtBases:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v0, v4}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    if-eqz p13, :cond_24

    const/4 v2, 0x1

    iput-boolean v2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->pedRpfModels:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v0, v4}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    goto :goto_10

    :cond_23
    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->yddBases:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v0, v4}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    if-eqz p13, :cond_24

    const/4 v2, 0x1

    iput-boolean v2, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->hasPedSignal:Z

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->pedRpfModels:Ljava/util/LinkedHashMap;

    invoke-virtual {v10, v0, v4}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    :cond_24
    :goto_10
    move v3, v1

    :goto_11
    add-int/lit8 v0, v16, 0x1

    move-object/from16 v6, p6

    move/from16 v8, p8

    move v10, v0

    move-object v7, v11

    move-object v9, v12

    move-object v11, v15

    move-object/from16 v2, v31

    move/from16 v1, v32

    move/from16 v5, v34

    move-object/from16 v0, p11

    move-object/from16 v15, p15

    goto/16 :goto_2

    :cond_25
    move-object/from16 v10, p16

    move-object/from16 p11, v0

    move-object/from16 v31, v2

    move v1, v3

    const/4 v2, 0x1

    if-lt v1, v2, :cond_26

    invoke-virtual/range {p11 .. p11}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    sget-object v0, Lcom/d4trainer/plus/PedModScanner;->IGNORED_DIR_NAMES:Ljava/util/Set;

    move-object/from16 v1, v31

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    const-string v0, "_p"

    invoke-virtual {v1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_26

    invoke-static/range {p11 .. p11}, Lcom/d4trainer/plus/PedModScanner;->isValidModelName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    iget-object v0, v10, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->streamedDirModels:Ljava/util/LinkedHashMap;

    move-object/from16 v1, p11

    invoke-virtual {v10, v0, v1}, Lcom/d4trainer/plus/PedModScanner$PedInspectResult;->addUnique(Ljava/util/Map;Ljava/lang/String;)V

    :cond_26
    return-void

    :cond_27
    :goto_12
    return-void

    :cond_28
    :goto_13
    return-void
.end method
