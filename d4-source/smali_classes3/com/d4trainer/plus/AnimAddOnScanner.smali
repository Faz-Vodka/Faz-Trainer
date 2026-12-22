.class public final Lcom/d4trainer/plus/AnimAddOnScanner;
.super Ljava/lang/Object;
.source "AnimAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;,
        Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;,
        Lcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;
    }
.end annotation


# static fields
.field private static final CLIP_SET_DICT_PAT:Ljava/util/regex/Pattern;

.field private static final CLIP_SET_NAME_PAT:Ljava/util/regex/Pattern;

.field private static final DIR_MARKER:I = 0x7fffff00

.field private static final EXCLUDED_CLIP_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final EXCLUDED_DICT_PREFIXES:[Ljava/lang/String;

.field private static final MAGIC_RPF7:I = 0x52504637

.field private static final MAGIC_RSC7:I = 0x37435352

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAX_CLIPS_PER_DICT:I = 0x40

.field private static final MAX_RPF_ENTRIES:I = 0x30d40

.field private static final MAX_RPF_NAMES:I = 0x2000000

.field private static final MAX_TOTAL_DETECTED:I = 0x258

.field private static final MAX_YCD_COMP_BYTES:I = 0x600000

.field private static final MAX_YCD_INFLATE_BYTES:I = 0x80000

.field private static final SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final SCAN_LOCK:Ljava/lang/Object;

.field private static final SIG_RECHECK_TTL_MS:J = 0xbb8L

.field private static final STOCK_VANILLA_DICT_EXACT:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final STOCK_VANILLA_DICT_PREFIXES:[Ljava/lang/String;

.field private static volatile sCachedAnims:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastSigCheckMs:J

.field private static volatile sLastSignature:Ljava/lang/String;

.field private static final sPendingCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPendingForceRescan:Z

.field private static volatile sScanning:Z


# direct methods
.method static bridge synthetic -$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLastSignature()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sLastSignature:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingCallbacks()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingForceRescan()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingForceRescan:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsCachedAnims(Ljava/util/List;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/AnimAddOnScanner;->sCachedAnims:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSigCheckMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/AnimAddOnScanner;->sLastSigCheckMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSignature(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/AnimAddOnScanner;->sLastSignature:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingForceRescan(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingForceRescan:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsScanning(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/AnimAddOnScanner;->sScanning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smcomputeAnimSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnScanner;->computeAnimSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smdispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnScanner;->dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrunFullScanWorker(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscanAllAddOnAnims(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/AnimAddOnScanner;->scanAllAddOnAnims(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 34

    const-string v32, "fm_"

    const-string v33, "heist_"

    const-string v1, "veh@"

    const-string v2, "anim@veh"

    const-string v3, "weapons@"

    const-string v4, "w_"

    const-string v5, "facials@"

    const-string v6, "cutscene@"

    const-string v7, "camera@"

    const-string v8, "first_person@"

    const-string v9, "ragdoll@"

    const-string v10, "cloth@"

    const-string v11, "creatures@"

    const-string v12, "animals@"

    const-string v13, "script_"

    const-string v14, "prop_"

    const-string v15, "v_"

    const-string v16, "p_"

    const-string v17, "cs_"

    const-string v18, "csb_"

    const-string v19, "ig_"

    const-string v20, "a_c_"

    const-string v21, "mp_m_freemode"

    const-string v22, "mp_f_freemode"

    const-string v23, "melee@holster"

    const-string v24, "cover@"

    const-string v25, "physics@"

    const-string v26, "move_m@injured"

    const-string v27, "move_f@injured"

    const-string v28, "switch@"

    const-string v29, "re@"

    const-string v30, "rcm"

    const-string v31, "miss"

    filled-new-array/range {v1 .. v33}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->EXCLUDED_DICT_PREFIXES:[Ljava/lang/String;

    const-string v25, "move_ped_"

    const-string v26, "melee@"

    const-string v1, "amb@world_human_"

    const-string v2, "amb@code_human_"

    const-string v3, "amb@medic@"

    const-string v4, "amb@prop_human_"

    const-string v5, "anim@mp_player_int"

    const-string v6, "anim@heists@"

    const-string v7, "anim@amb@"

    const-string v8, "friends@"

    const-string v9, "timetable@"

    const-string v10, "mini@"

    const-string v11, "random@"

    const-string v12, "special_ped@"

    const-string v13, "move_clown@"

    const-string v14, "gestures@"

    const-string v15, "combat@"

    const-string v16, "get_up@"

    const-string v17, "swimming@"

    const-string v18, "climbing@"

    const-string v19, "parachuting@"

    const-string v20, "skydive@"

    const-string v21, "dead@"

    const-string v22, "move_m@"

    const-string v23, "move_f@"

    const-string v24, "move_p_m_"

    filled-new-array/range {v1 .. v26}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->STOCK_VANILLA_DICT_PREFIXES:[Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    const-string v9, "missfbi1"

    const-string v10, "missfbi3_sniping"

    const-string v1, "dead"

    const-string v2, "ped"

    const-string v3, "core"

    const-string v4, "mp_common"

    const-string v5, "mp_arresting"

    const-string v6, "mp_ped_interaction"

    const-string v7, "mp_player_int_upperwank"

    const-string v8, "mp_suicide"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->STOCK_VANILLA_DICT_EXACT:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v12, "intro_cam"

    const-string v13, "outro_cam"

    const-string v1, "null"

    const-string v2, "none"

    const-string v3, "default"

    const-string v4, "empty"

    const-string v5, "dummy"

    const-string v6, "test"

    const-string v7, "facial"

    const-string v8, "camera"

    const-string v9, "clip"

    const-string v10, "base_camera"

    const-string v11, "cam"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->EXCLUDED_CLIP_NAMES:Ljava/util/Set;

    const-string v0, "<ClipDictionaryName>\\s*([^<\\s]{2,120})\\s*</ClipDictionaryName>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->CLIP_SET_DICT_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<ClipName>\\s*([^<\\s]{2,96})\\s*</ClipName>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->CLIP_SET_NAME_PAT:Ljava/util/regex/Pattern;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->MAIN:Landroid/os/Handler;

    sget-object v0, Lcom/d4trainer/plus/ModScanQueue;->WORKER:Ljava/util/concurrent/ExecutorService;

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sLastSignature:Ljava/lang/String;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sLastSigCheckMs:J

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sCachedAnims:Ljava/util/List;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sScanning:Z

    sput-boolean v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingForceRescan:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addClip(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")Z"
        }
    .end annotation

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    new-instance v1, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    invoke-static {p1, p2}, Lcom/d4trainer/plus/AnimAddOnScanner;->formatDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez p3, :cond_1

    const-string p3, ""

    :cond_1
    invoke-direct {v1, v2, p1, p2, p3}, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p0, 0x1

    return p0
.end method

.method private static appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V
    .locals 2

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 v0, 0x40

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const/16 p1, 0x3b

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static calcRsc7SegmentSize(I)J
    .locals 11

    and-int/lit8 v0, p0, 0xf

    const-wide/16 v1, 0x2000

    shl-long v0, v1, v0

    nop

    ushr-int/lit8 v2, p0, 0x4

    const/4 v3, 0x1

    and-int/2addr v2, v3

    int-to-long v4, v2

    const/4 v2, 0x4

    shl-long v6, v0, v2

    mul-long/2addr v4, v6

    const-wide/16 v6, 0x0

    add-long/2addr v4, v6

    ushr-int/lit8 v2, p0, 0x5

    const/4 v6, 0x3

    and-int/2addr v2, v6

    int-to-long v7, v2

    shl-long v9, v0, v6

    mul-long/2addr v7, v9

    add-long/2addr v4, v7

    ushr-int/lit8 v2, p0, 0x7

    and-int/lit8 v2, v2, 0xf

    int-to-long v6, v2

    const/4 v2, 0x2

    shl-long v8, v0, v2

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    ushr-int/lit8 v6, p0, 0xb

    and-int/lit8 v6, v6, 0x3f

    int-to-long v6, v6

    shl-long v8, v0, v3

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    ushr-int/lit8 v6, p0, 0x11

    and-int/lit8 v6, v6, 0x7f

    int-to-long v6, v6

    mul-long/2addr v6, v0

    add-long/2addr v4, v6

    ushr-int/lit8 v6, p0, 0x18

    and-int/lit8 v6, v6, 0xf

    int-to-long v6, v6

    ushr-long v8, v0, v3

    mul-long/2addr v6, v8

    add-long/2addr v4, v6

    ushr-int/lit8 p0, p0, 0x1c

    and-int/lit8 p0, p0, 0x7

    int-to-long v6, p0

    ushr-long/2addr v0, v2

    mul-long/2addr v6, v0

    add-long/2addr v4, v6

    return-wide v4
.end method

.method private static classifyTocTree([B[BIIILjava/lang/String;Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;)V
    .locals 12

    move/from16 v0, p4

    move-object/from16 v6, p6

    if-ltz v0, :cond_17

    if-lt v0, p2, :cond_0

    goto/16 :goto_a

    :cond_0
    mul-int/lit8 v1, v0, 0x10

    invoke-static {p0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x4

    invoke-static {p0, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x8

    invoke-static {p0, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v4

    add-int/lit8 v1, v1, 0xc

    invoke-static {p0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    const v7, 0x7fffff00

    if-eq v3, v7, :cond_1

    return-void

    :cond_1
    const v8, 0xffff

    if-nez v0, :cond_2

    const-string v0, ""

    goto :goto_0

    :cond_2
    and-int v0, v2, v8

    shl-int/2addr v0, p3

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    move-object v5, v0

    goto :goto_1

    :cond_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v3, p5

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    move-object v5, v2

    :goto_1
    const-string v9, "anim"

    invoke-virtual {v0, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v10, 0x1

    if-nez v2, :cond_4

    const-string v2, "anims"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "animations"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "emotes"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    const-string v2, "dances"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    iput-boolean v10, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasExplicitAnimContainer:Z

    :cond_5
    nop

    nop

    if-ltz v4, :cond_16

    if-lez v1, :cond_16

    add-int v11, v4, v1

    if-le v11, p2, :cond_6

    goto/16 :goto_9

    :cond_6
    nop

    :goto_2
    if-ge v4, v11, :cond_15

    mul-int/lit8 v0, v4, 0x10

    invoke-static {p0, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    add-int/lit8 v0, v0, 0x4

    invoke-static {p0, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    if-ne v0, v7, :cond_7

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    invoke-static/range {v0 .. v6}, Lcom/d4trainer/plus/AnimAddOnScanner;->classifyTocTree([B[BIIILjava/lang/String;Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;)V

    goto/16 :goto_8

    :cond_7
    and-int/2addr v1, v8

    shl-int/2addr v1, p3

    invoke-static {p1, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_8

    goto/16 :goto_8

    :cond_8
    const-string v3, "vehicles.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    const-string v3, "handling.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    const-string v3, "carvariations.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    const-string v3, "carcols.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_13

    const-string v3, "_vehicles.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_13

    const-string v3, "vehicles.rpf"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_9

    goto/16 :goto_7

    :cond_9
    const-string v3, "weapons.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    const-string v3, "weaponarchetypes.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    const-string v3, "weaponcomponents.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    const-string v3, "shop_weapon.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_12

    const-string v3, "weaponinfo"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_12

    const-string v3, "weapons.rpf"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto/16 :goto_6

    :cond_a
    const-string v3, "peds.meta"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "shop_ped_apparel"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "mp_m_freemode_01"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "mp_f_freemode_01"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "peds.rpf"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "streamedpeds.rpf"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    goto/16 :goto_5

    :cond_b
    const-string v3, ".ymap"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_10

    const-string v3, ".ybn"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    goto :goto_4

    :cond_c
    const-string v3, ".ycd"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_d

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->isExcludedDictName(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_f

    iget v0, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->candidateYcdCount:I

    add-int/2addr v0, v10

    iput v0, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->candidateYcdCount:I

    goto :goto_3

    :cond_d
    const-string v3, ".rpf"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    if-ltz v0, :cond_f

    invoke-static {v1, v5}, Lcom/d4trainer/plus/AnimAddOnScanner;->isAnimRelatedRpfName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget v0, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->nestedAnimRpfCount:I

    add-int/2addr v0, v10

    iput v0, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->nestedAnimRpfCount:I

    invoke-virtual {v1, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "clip"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "emote"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_e

    const-string v0, "dance"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    :cond_e
    iput-boolean v10, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasExplicitAnimContainer:Z

    goto :goto_8

    :cond_f
    :goto_3
    goto :goto_8

    :cond_10
    :goto_4
    iput-boolean v10, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasMapMlo:Z

    goto :goto_8

    :cond_11
    :goto_5
    iput-boolean v10, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasPedClothingMeta:Z

    goto :goto_8

    :cond_12
    :goto_6
    iput-boolean v10, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasWeaponMeta:Z

    goto :goto_8

    :cond_13
    :goto_7
    iput-boolean v10, v6, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasVehicleMeta:Z

    :cond_14
    :goto_8
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_2

    :cond_15
    return-void

    :cond_16
    :goto_9
    return-void

    :cond_17
    :goto_a
    return-void
.end method

.method public static clearPendingCallbacks()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static computeAnimSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;
    .locals 4

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->computeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit16 v2, v2, 0x80

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "|an:"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "anim"

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V

    const-string v2, "anims"

    invoke-static {p1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V

    const-string v2, "animations"

    invoke-static {p1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V

    const-string v2, "stream"

    invoke-static {p1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V

    const-string v2, "x64"

    invoke-static {p1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-static {v2, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V

    :cond_2
    const-string v2, "android"

    invoke-static {p1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/d4trainer/plus/AnimAddOnScanner;->appendDirQuickSig(Ljava/lang/StringBuilder;Ljava/io/File;)V

    :cond_3
    goto :goto_0

    :cond_4
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/d4trainer/plus/AnimAddOnScanner$1;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/AnimAddOnScanner$1;-><init>(Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static estimateRsc7UncompSize(II)I
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnScanner;->calcRsc7SegmentSize(I)J

    move-result-wide v0

    invoke-static {p1}, Lcom/d4trainer/plus/AnimAddOnScanner;->calcRsc7SegmentSize(I)J

    move-result-wide p0

    add-long/2addr v0, p0

    const-wide/16 p0, 0x0

    cmp-long p0, v0, p0

    if-lez p0, :cond_0

    const-wide/32 p0, 0x7fffffff

    cmp-long p0, v0, p0

    if-gtz p0, :cond_0

    long-to-int p0, v0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method static extractClipsFromClipSetsXml([BLjava/lang/String;Ljava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_8

    array-length v0, p0

    const/16 v1, 0x18

    if-lt v0, v1, :cond_8

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v1, 0x258

    if-lt v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    new-instance v0, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 p0, 0x3c

    invoke-virtual {v0, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-gez p0, :cond_1

    return-void

    :cond_1
    sget-object p0, Lcom/d4trainer/plus/AnimAddOnScanner;->CLIP_SET_DICT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-nez v2, :cond_2

    return-void

    :cond_2
    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    invoke-static {p0, v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->isExcludedDictName(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_3

    return-void

    :cond_3
    sget-object v4, Lcom/d4trainer/plus/AnimAddOnScanner;->CLIP_SET_NAME_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    nop

    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_7

    const/16 v4, 0x40

    if-ge v3, v4, :cond_7

    invoke-interface {p2}, Ljava/util/Map;->size()I

    move-result v4

    if-ge v4, v1, :cond_7

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/d4trainer/plus/AnimAddOnScanner;->isValidClipName(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_0

    :cond_4
    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "|"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-interface {p2, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_6

    new-instance v6, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;

    invoke-static {p0, v4}, Lcom/d4trainer/plus/AnimAddOnScanner;->formatDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz p1, :cond_5

    move-object v8, p1

    goto :goto_1

    :cond_5
    const-string v8, ""

    :goto_1
    invoke-direct {v6, v7, p0, v4, v8}, Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    :cond_6
    goto :goto_0

    :cond_7
    return-void

    :cond_8
    :goto_2
    return-void
.end method

.method static extractClipsFromYcdBytes([BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)I
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)I"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    if-eqz v0, :cond_11

    array-length v5, v0

    const/16 v6, 0x10

    if-lt v5, v6, :cond_11

    if-eqz v1, :cond_11

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    goto/16 :goto_8

    :cond_0
    nop

    array-length v5, v0

    const/16 v7, 0x34

    const/16 v8, 0x258

    const/16 v9, 0x40

    if-lt v5, v7, :cond_8

    const/16 v7, 0x30

    invoke-static {v0, v7}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v7

    const v10, 0xffff

    and-int/2addr v10, v7

    ushr-int/lit8 v6, v7, 0x10

    mul-int/lit8 v7, v10, 0x8

    const/16 v11, 0x28

    invoke-static {v0, v11, v7}, Lcom/d4trainer/plus/AnimAddOnScanner;->systemOffset([BII)I

    move-result v7

    if-ltz v7, :cond_8

    if-lez v6, :cond_8

    nop

    const/16 v11, 0x100

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    :goto_0
    if-ge v12, v10, :cond_7

    if-ge v13, v11, :cond_7

    mul-int/lit8 v15, v12, 0x8

    add-int/2addr v15, v7

    const/16 v4, 0x18

    invoke-static {v0, v15, v4}, Lcom/d4trainer/plus/AnimAddOnScanner;->systemOffset([BII)I

    move-result v15

    :goto_1
    if-ltz v15, :cond_6

    if-ge v13, v11, :cond_6

    if-ge v14, v9, :cond_5

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v9

    if-lt v9, v8, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v13, v13, 0x1

    add-int/lit8 v9, v15, 0x8

    const/16 v8, 0x24

    invoke-static {v0, v9, v8}, Lcom/d4trainer/plus/AnimAddOnScanner;->systemOffset([BII)I

    move-result v8

    if-ltz v8, :cond_2

    invoke-static {v0, v8}, Lcom/d4trainer/plus/AnimAddOnScanner;->readClipName([BI)Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    :goto_2
    if-eqz v8, :cond_3

    invoke-static {v3, v1, v8, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->addClip(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    add-int/lit8 v14, v14, 0x1

    :cond_3
    add-int/lit8 v8, v15, 0x10

    invoke-static {v0, v8, v4}, Lcom/d4trainer/plus/AnimAddOnScanner;->systemOffset([BII)I

    move-result v8

    if-ne v8, v15, :cond_4

    goto :goto_4

    :cond_4
    nop

    move v15, v8

    const/16 v8, 0x258

    const/16 v9, 0x40

    goto :goto_1

    :cond_5
    :goto_3
    return v14

    :cond_6
    :goto_4
    add-int/lit8 v12, v12, 0x1

    const/16 v8, 0x258

    const/16 v9, 0x40

    goto :goto_0

    :cond_7
    if-ne v13, v6, :cond_9

    if-ne v14, v6, :cond_9

    return v14

    :cond_8
    const/4 v14, 0x0

    :cond_9
    const/4 v4, 0x5

    :goto_5
    if-ge v4, v5, :cond_10

    const/16 v6, 0x40

    if-ge v14, v6, :cond_10

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v7

    const/16 v8, 0x258

    if-ge v7, v8, :cond_10

    aget-byte v7, v0, v4

    if-nez v7, :cond_f

    add-int/lit8 v7, v4, -0x1

    aget-byte v7, v0, v7

    const/16 v9, 0x70

    if-ne v7, v9, :cond_f

    add-int/lit8 v7, v4, -0x2

    aget-byte v7, v0, v7

    const/16 v9, 0x69

    if-ne v7, v9, :cond_f

    add-int/lit8 v7, v4, -0x3

    aget-byte v7, v0, v7

    const/16 v9, 0x6c

    if-ne v7, v9, :cond_f

    add-int/lit8 v7, v4, -0x4

    aget-byte v7, v0, v7

    const/16 v9, 0x63

    if-ne v7, v9, :cond_f

    add-int/lit8 v7, v4, -0x5

    aget-byte v9, v0, v7

    const/16 v10, 0x2e

    if-ne v9, v10, :cond_f

    nop

    nop

    add-int/lit16 v9, v7, -0xa0

    const/4 v10, 0x0

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    move v10, v7

    :goto_6
    if-le v10, v9, :cond_b

    add-int/lit8 v11, v10, -0x1

    aget-byte v11, v0, v11

    and-int/lit16 v11, v11, 0xff

    const/16 v12, 0x20

    if-lt v11, v12, :cond_b

    const/16 v12, 0x7e

    if-le v11, v12, :cond_a

    goto :goto_7

    :cond_a
    add-int/lit8 v10, v10, -0x1

    goto :goto_6

    :cond_b
    :goto_7
    if-le v7, v10, :cond_f

    new-instance v9, Ljava/lang/String;

    sub-int/2addr v7, v10

    sget-object v11, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v9, v0, v10, v7, v11}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    const/16 v7, 0x2f

    invoke-virtual {v9, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    if-ltz v7, :cond_c

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v9, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    :cond_c
    const/16 v7, 0x5c

    invoke-virtual {v9, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    if-ltz v7, :cond_d

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v9, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    :cond_d
    const/16 v7, 0x3a

    invoke-virtual {v9, v7}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    if-ltz v7, :cond_e

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v9, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    :cond_e
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/d4trainer/plus/AnimAddOnScanner;->isValidClipName(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-static {v3, v1, v7, v2}, Lcom/d4trainer/plus/AnimAddOnScanner;->addClip(Ljava/util/Map;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f

    add-int/lit8 v14, v14, 0x1

    :cond_f
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_5

    :cond_10
    return v14

    :cond_11
    :goto_8
    const/16 v16, 0x0

    return v16
.end method

.method public static formatDisplayName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const-string v0, ""

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v0

    :goto_0
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "base"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/16 v4, 0x40

    const/4 v5, 0x1

    if-nez v3, :cond_1

    const-string v3, "idle"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "loop"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "anim"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "clip"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "play"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "action"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "pose"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "dance"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x3

    if-gt v2, v3, :cond_4

    :cond_1
    if-eqz p0, :cond_2

    goto :goto_1

    :cond_2
    move-object p0, v0

    :goto_1
    invoke-virtual {p0, v4}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-ltz v2, :cond_3

    add-int/2addr v2, v5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_3
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v2, "_"

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :cond_4
    const/16 p0, 0x5f

    invoke-virtual {v1, v4, p0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2d

    invoke-virtual {v2, v3, p0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2e

    invoke-virtual {v2, v3, p0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v2, "_+"

    invoke-virtual {p0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x6

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    move v3, v1

    :goto_2
    array-length v4, p0

    if-ge v3, v4, :cond_8

    aget-object v4, p0, v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_3

    :cond_5
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_6

    const/16 v6, 0x20

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_6
    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-le v6, v5, :cond_7

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_7
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_8
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_9

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_4

    :cond_9
    if-eqz p1, :cond_a

    goto :goto_4

    :cond_a
    move-object p1, v0

    :goto_4
    return-object p1
.end method

.method public static getCachedAnims()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sCachedAnims:Ljava/util/List;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method public static hasScannedOnce()Z
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sCachedAnims:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static inflateRawDeflateBounded([BIII)[B
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_4

    if-ltz p1, :cond_4

    if-lez p2, :cond_4

    add-int v1, p1, p2

    array-length v2, p0

    if-le v1, v2, :cond_0

    goto :goto_2

    :cond_0
    new-instance v1, Ljava/util/zip/Inflater;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/zip/Inflater;-><init>(Z)V

    :try_start_0
    invoke-virtual {v1, p0, p1, p2}, Ljava/util/zip/Inflater;->setInput([BII)V

    new-instance p0, Ljava/io/ByteArrayOutputStream;

    mul-int/lit8 p2, p2, 0x2

    const/16 p1, 0x1000

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {p0, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p1, 0x2000

    new-array p2, p1, [B

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->finished()Z

    move-result v4

    if-nez v4, :cond_2

    if-ge v3, p3, :cond_2

    sub-int v4, p3, v3

    invoke-static {p1, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-virtual {v1, p2, v2, v4}, Ljava/util/zip/Inflater;->inflate([BII)I

    move-result v4

    if-gtz v4, :cond_1

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->needsDictionary()Z

    goto :goto_1

    :cond_1
    invoke-virtual {p0, p2, v2, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr v3, v4

    goto :goto_0

    :cond_2
    :goto_1
    if-lez v3, :cond_3

    invoke-virtual {p0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    return-object v0

    :catchall_0
    move-exception p0

    nop

    invoke-virtual {v1}, Ljava/util/zip/Inflater;->end()V

    return-object v0

    :cond_4
    :goto_2
    return-object v0
.end method

.method private static inspectAnimDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x20

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v2, p1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide v5

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const/4 v9, 0x0

    const/4 v10, 0x1

    const-wide/16 v3, 0x0

    move-object v1, p0

    move-object v8, p2

    move-object v11, p3

    invoke-static/range {v1 .. v11}, Lcom/d4trainer/plus/AnimAddOnScanner;->inspectRpfAtOffset(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;IZLjava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v0

    :goto_1
    return-void

    :cond_1
    :goto_2
    return-void
.end method

.method private static inspectRpfAtOffset(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;IZLjava/util/Map;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "IZ",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p1

    const/4 v0, 0x3

    move/from16 v14, p8

    if-gt v14, v0, :cond_c

    const-wide/16 v2, 0x20

    cmp-long v0, p4, v2

    if-ltz v0, :cond_c

    invoke-interface/range {p10 .. p10}, Ljava/util/Map;->size()I

    move-result v0

    const/16 v2, 0x258

    if-lt v0, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v0, 0x10

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v3, 0x0

    invoke-static {v1, v2, v3, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v6

    if-ge v6, v0, :cond_1

    return-void

    :cond_1
    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const/4 v6, 0x4

    invoke-static {v2, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v8

    const/16 v6, 0x8

    invoke-static {v2, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {v2, v7}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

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

    goto/16 :goto_1

    :cond_2
    invoke-static/range {v16 .. v16}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isSupportedEncryption(I)Z

    move-result v7

    if-nez v7, :cond_3

    return-void

    :cond_3
    shr-int/lit8 v7, v6, 0x1c

    and-int/lit8 v9, v7, 0xf

    const v7, 0xfffffff

    and-int/2addr v6, v7

    if-lt v6, v0, :cond_a

    if-le v6, v2, :cond_4

    goto/16 :goto_0

    :cond_4
    int-to-long v10, v8

    const-wide/16 v12, 0x10

    mul-long/2addr v10, v12

    add-long/2addr v12, v10

    int-to-long v3, v6

    add-long/2addr v12, v3

    cmp-long v2, v12, p4

    if-lez v2, :cond_5

    return-void

    :cond_5
    long-to-int v2, v10

    new-array v7, v2, [B

    new-array v3, v6, [B

    const/4 v0, 0x0

    invoke-static {v1, v7, v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v4

    if-ge v4, v2, :cond_6

    return-void

    :cond_6
    invoke-static {v1, v3, v0, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v0

    if-ge v0, v6, :cond_7

    return-void

    :cond_7
    const-wide/32 v4, 0x7fffffff

    move-wide/from16 v10, p4

    invoke-static {v10, v11, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v0, v4

    move-object/from16 v15, p0

    move-object/from16 v19, p6

    move/from16 v20, v0

    move-object/from16 v18, v3

    move-object/from16 v17, v7

    invoke-static/range {v15 .. v20}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptRpfTocTables(Landroid/content/Context;I[B[BLjava/lang/String;I)I

    move-result v0

    move-object/from16 v6, v17

    move-object/from16 v7, v18

    if-gez v0, :cond_8

    return-void

    :cond_8
    if-eqz p9, :cond_9

    new-instance v13, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;

    invoke-direct {v13}, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;-><init>()V

    const-string v12, ""

    const/4 v11, 0x0

    move v10, v9

    move v9, v8

    move-object v8, v7

    move-object v7, v6

    invoke-static/range {v7 .. v13}, Lcom/d4trainer/plus/AnimAddOnScanner;->classifyTocTree([B[BIIILjava/lang/String;Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;)V

    move-object v7, v8

    move v8, v9

    move v9, v10

    invoke-static {v13}, Lcom/d4trainer/plus/AnimAddOnScanner;->isAcceptedAnimationPack(Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;)Z

    move-result v2

    if-nez v2, :cond_9

    return-void

    :cond_9
    const-string v11, ""

    const/4 v10, 0x0

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v13, p7

    move-object/from16 v15, p10

    move v12, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v15}, Lcom/d4trainer/plus/AnimAddOnScanner;->walkAnimTocDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;ILjava/lang/String;ILjava/util/Map;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_a
    :goto_0
    return-void

    :cond_b
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    :goto_2
    nop

    return-void

    :cond_c
    :goto_3
    return-void
.end method

.method static isAcceptedAnimationPack(Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    iget v1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->candidateYcdCount:I

    if-gtz v1, :cond_1

    iget v1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->nestedAnimRpfCount:I

    if-gtz v1, :cond_1

    return v0

    :cond_1
    iget-boolean v1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasVehicleMeta:Z

    if-nez v1, :cond_5

    iget-boolean v1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasWeaponMeta:Z

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    iget-boolean v1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasPedClothingMeta:Z

    if-nez v1, :cond_3

    iget-boolean v1, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasMapMlo:Z

    if-eqz v1, :cond_4

    :cond_3
    iget-boolean p0, p0, Lcom/d4trainer/plus/AnimAddOnScanner$PackProfile;->hasExplicitAnimContainer:Z

    if-nez p0, :cond_4

    return v0

    :cond_4
    const/4 p0, 0x1

    return p0

    :cond_5
    :goto_0
    return v0
.end method

.method private static isAnimRelatedRpfName(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    const-string v0, "vehicle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_3

    const-string v0, "weapon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "pedprop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "peds.rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "streamedpeds.rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "componentpeds.rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "sfx"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "radio"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "texture"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "map"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "mlo"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "interior"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "props"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "anim"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "clip"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "emote"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "dance"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "pose"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "stream.rpf"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "ingame.rpf"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    const-string v2, "dlc.rpf"

    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    const-string p0, "/anim"

    invoke-virtual {p1, p0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v1, 0x1

    :cond_2
    return v1

    :cond_3
    :goto_0
    return v1
.end method

.method static isExcludedDictName(Ljava/lang/String;Z)Z
    .locals 4

    const/4 v0, 0x1

    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_c

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x78

    if-le v1, v2, :cond_0

    goto/16 :goto_5

    :cond_0
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/d4trainer/plus/AnimAddOnScanner;->EXCLUDED_DICT_PREFIXES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    sget-object v3, Lcom/d4trainer/plus/AnimAddOnScanner;->EXCLUDED_DICT_PREFIXES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    return v0

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    if-nez p1, :cond_5

    sget-object p1, Lcom/d4trainer/plus/AnimAddOnScanner;->STOCK_VANILLA_DICT_EXACT:Ljava/util/Set;

    invoke-interface {p1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    return v0

    :cond_3
    move p1, v1

    :goto_1
    sget-object v2, Lcom/d4trainer/plus/AnimAddOnScanner;->STOCK_VANILLA_DICT_PREFIXES:[Ljava/lang/String;

    array-length v2, v2

    if-ge p1, v2, :cond_5

    sget-object v2, Lcom/d4trainer/plus/AnimAddOnScanner;->STOCK_VANILLA_DICT_PREFIXES:[Ljava/lang/String;

    aget-object v2, v2, p1

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_4

    return v0

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_5
    move p1, v1

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge p1, v2, :cond_b

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x61

    if-lt v2, v3, :cond_6

    const/16 v3, 0x7a

    if-le v2, v3, :cond_9

    :cond_6
    const/16 v3, 0x30

    if-lt v2, v3, :cond_7

    const/16 v3, 0x39

    if-le v2, v3, :cond_9

    :cond_7
    const/16 v3, 0x5f

    if-eq v2, v3, :cond_9

    const/16 v3, 0x2d

    if-eq v2, v3, :cond_9

    const/16 v3, 0x40

    if-eq v2, v3, :cond_9

    const/16 v3, 0x2e

    if-ne v2, v3, :cond_8

    goto :goto_3

    :cond_8
    move v2, v1

    goto :goto_4

    :cond_9
    :goto_3
    move v2, v0

    :goto_4
    if-nez v2, :cond_a

    return v0

    :cond_a
    add-int/lit8 p1, p1, 0x1

    goto :goto_2

    :cond_b
    return v1

    :cond_c
    :goto_5
    return v0
.end method

.method public static isScanning()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/AnimAddOnScanner;->sScanning:Z

    return v0
.end method

.method static isValidClipName(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x50

    if-le v1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/d4trainer/plus/AnimAddOnScanner;->EXCLUDED_CLIP_NAMES:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return v0

    :cond_1
    const-string v2, "facial_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "camera_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "cam_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "prop_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "veh_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "w_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "v_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "p_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "cs_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    nop

    move v1, v0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v1, v3, :cond_8

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x61

    if-lt v3, v4, :cond_3

    const/16 v4, 0x7a

    if-le v3, v4, :cond_4

    :cond_3
    const/16 v4, 0x41

    if-lt v3, v4, :cond_5

    const/16 v4, 0x5a

    if-gt v3, v4, :cond_5

    :cond_4
    const/4 v2, 0x1

    goto :goto_1

    :cond_5
    const/16 v4, 0x30

    if-lt v3, v4, :cond_6

    const/16 v4, 0x39

    if-le v3, v4, :cond_7

    :cond_6
    const/16 v4, 0x5f

    if-eq v3, v4, :cond_7

    const/16 v4, 0x2d

    if-eq v3, v4, :cond_7

    const/16 v4, 0x40

    if-eq v3, v4, :cond_7

    return v0

    :cond_7
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    return v2

    :cond_9
    :goto_2
    return v0

    :cond_a
    :goto_3
    return v0
.end method

.method private static readAndInflateYcdEntry(Landroid/content/Context;Ljava/io/RandomAccessFile;JJIIIZILjava/lang/String;)[B
    .locals 9

    const-wide/16 v1, 0x0

    cmp-long v1, p2, v1

    const/4 v2, 0x0

    if-ltz v1, :cond_f

    cmp-long v1, p2, p4

    if-ltz v1, :cond_0

    goto/16 :goto_6

    :cond_0
    nop

    const/4 v1, 0x0

    const/16 v3, 0x10

    if-eqz p9, :cond_3

    const v4, 0xffffff

    if-ne p6, v4, :cond_3

    const-wide/16 v4, 0x10

    add-long/2addr v4, p2

    cmp-long v0, v4, p4

    if-lez v0, :cond_1

    return-object v2

    :cond_1
    :try_start_0
    new-array v0, v3, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {p1, v0, v1, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v4

    if-ge v4, v3, :cond_2

    return-object v2

    :cond_2
    const/4 v4, 0x7

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    const/16 v5, 0xe

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/lit8 v5, v5, 0x8

    or-int/2addr v4, v5

    const/4 v5, 0x5

    aget-byte v5, v0, v5

    and-int/lit16 v5, v5, 0xff

    shl-int/2addr v5, v3

    or-int/2addr v4, v5

    const/4 v5, 0x2

    aget-byte v0, v0, v5

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    or-int/2addr v0, v4

    goto :goto_0

    :catchall_0
    move-exception v0

    goto/16 :goto_4

    :cond_3
    if-nez p9, :cond_4

    if-gtz p6, :cond_4

    move/from16 v0, p7

    goto :goto_0

    :cond_4
    move v0, p6

    :goto_0
    if-le v0, v3, :cond_e

    const/high16 v4, 0x600000

    if-gt v0, v4, :cond_e

    int-to-long v4, v0

    add-long/2addr v4, p2

    cmp-long v4, v4, p4

    if-lez v4, :cond_5

    goto/16 :goto_5

    :cond_5
    new-array v4, v0, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {p1, v4, v1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result p1

    if-ge p1, v0, :cond_6

    return-object v2

    :cond_6
    if-eqz p9, :cond_7

    :goto_1
    goto :goto_2

    :cond_7
    invoke-static {v4, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p1

    const p2, 0x37435352

    if-ne p1, p2, :cond_8

    goto :goto_1

    :cond_8
    move v3, v1

    :goto_2
    sub-int v5, v0, v3

    const/4 p1, 0x4

    if-gt v5, p1, :cond_9

    return-object v2

    :cond_9
    const/high16 v6, 0x80000

    if-nez p10, :cond_a

    invoke-static {v4, v3, v5, v6}, Lcom/d4trainer/plus/AnimAddOnScanner;->inflateRawDeflateBounded([BIII)[B

    move-result-object p0

    return-object p0

    :cond_a
    invoke-static {v4, v3, v0}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object p2

    if-eqz p9, :cond_b

    invoke-static/range {p7 .. p8}, Lcom/d4trainer/plus/AnimAddOnScanner;->estimateRsc7UncompSize(II)I

    move-result p1

    goto :goto_3

    :cond_b
    move/from16 p1, p7

    :goto_3
    array-length p3, p2

    move p6, p1

    move/from16 p4, p10

    move-object/from16 p5, p11

    move-object p1, p0

    invoke-static/range {p1 .. p6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptPayloadInPlace(Landroid/content/Context;[BIILjava/lang/String;I)Z

    move-result p3

    move p1, p4

    move v7, p6

    if-eqz p3, :cond_c

    array-length p3, p2

    invoke-static {p2, v1, p3, v6}, Lcom/d4trainer/plus/AnimAddOnScanner;->inflateRawDeflateBounded([BIII)[B

    move-result-object p3

    if-eqz p3, :cond_c

    array-length v8, p3

    if-lez v8, :cond_c

    return-object p3

    :cond_c
    const/4 p3, 0x1

    if-ne p1, p3, :cond_d

    if-eq v7, v0, :cond_d

    invoke-static {v4, v3, p2, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length p3, p2

    move p4, p1

    move-object/from16 p5, p11

    move p6, v0

    move-object p1, p0

    invoke-static/range {p1 .. p6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptPayloadInPlace(Landroid/content/Context;[BIILjava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_d

    array-length p0, p2

    invoke-static {p2, v1, p0, v6}, Lcom/d4trainer/plus/AnimAddOnScanner;->inflateRawDeflateBounded([BIII)[B

    move-result-object p0

    if-eqz p0, :cond_d

    array-length p1, p0

    if-lez p1, :cond_d

    return-object p0

    :cond_d
    invoke-static {v4, v3, v5, v6}, Lcom/d4trainer/plus/AnimAddOnScanner;->inflateRawDeflateBounded([BIII)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :goto_4
    return-object v2

    :cond_e
    :goto_5
    return-object v2

    :cond_f
    :goto_6
    return-object v2
.end method

.method private static readClipName([BI)Ljava/lang/String;
    .locals 9

    add-int/lit8 v0, p1, 0x20

    invoke-static {p0, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const v1, 0xffff

    and-int/2addr v0, v1

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-lt v0, v1, :cond_a

    const/16 v1, 0xa0

    if-le v0, v1, :cond_0

    goto :goto_3

    :cond_0
    add-int/lit8 p1, p1, 0x18

    add-int/lit8 v1, v0, 0x1

    invoke-static {p0, p1, v1}, Lcom/d4trainer/plus/AnimAddOnScanner;->systemOffset([BII)I

    move-result p1

    if-ltz p1, :cond_9

    add-int/2addr v0, p1

    aget-byte v1, p0, v0

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    nop

    nop

    move v1, p1

    :goto_0
    if-ge p1, v0, :cond_6

    aget-byte v3, p0, p1

    and-int/lit16 v3, v3, 0xff

    const/16 v4, 0x20

    if-lt v3, v4, :cond_5

    const/16 v4, 0x7e

    if-le v3, v4, :cond_2

    goto :goto_1

    :cond_2
    const/16 v4, 0x2f

    if-eq v3, v4, :cond_3

    const/16 v4, 0x5c

    if-eq v3, v4, :cond_3

    const/16 v4, 0x3a

    if-ne v3, v4, :cond_4

    :cond_3
    add-int/lit8 v1, p1, 0x1

    :cond_4
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_5
    :goto_1
    return-object v2

    :cond_6
    new-instance v3, Ljava/lang/String;

    sub-int/2addr v0, v1

    sget-object p1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, p0, v1, v0, p1}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    const/4 p1, 0x5

    if-lt p0, p1, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 v5, p0, -0x5

    const/4 v7, 0x0

    const/4 v8, 0x5

    const/4 v4, 0x1

    const-string v6, ".clip"

    invoke-virtual/range {v3 .. v8}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p0

    sub-int/2addr p0, p1

    const/4 p1, 0x0

    invoke-virtual {v3, p1, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    :cond_7
    invoke-static {v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->isValidClipName(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    move-object v2, v3

    :cond_8
    return-object v2

    :cond_9
    :goto_2
    return-object v2

    :cond_a
    :goto_3
    return-object v2
.end method

.method private static runFullScanWorker(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/AnimAddOnScanner$3;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/AnimAddOnScanner$3;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static scanAllAddOnAnims(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    :cond_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-static {p0, v3, v4, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectAllDlcPacks(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v5, 0x258

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v6

    if-lt v6, v5, :cond_1

    goto :goto_1

    :cond_1
    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->packName:Ljava/lang/String;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_0

    :cond_2
    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    iget-object v3, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->packName:Ljava/lang/String;

    invoke-static {p0, v5, v3, v1}, Lcom/d4trainer/plus/AnimAddOnScanner;->inspectAnimDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_0

    :cond_4
    :goto_1
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->size()I

    move-result v4

    if-lt v4, v5, :cond_5

    goto :goto_3

    :cond_5
    invoke-static {p0, v3, v0, v2, v1}, Lcom/d4trainer/plus/AnimAddOnScanner;->scanLooseModsAnimDir(Landroid/content/Context;Ljava/io/File;ILjava/util/Set;Ljava/util/Map;)V

    goto :goto_2

    :cond_6
    :goto_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance p1, Lcom/d4trainer/plus/AnimAddOnScanner$4;

    invoke-direct {p1}, Lcom/d4trainer/plus/AnimAddOnScanner$4;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0
.end method

.method public static scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/AnimAddOnScanner$ScanCallback;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p2, :cond_1

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    sget-boolean p2, Lcom/d4trainer/plus/AnimAddOnScanner;->sScanning:Z

    const/4 v1, 0x1

    if-eqz p2, :cond_3

    if-eqz p1, :cond_2

    sput-boolean v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingForceRescan:Z

    :cond_2
    monitor-exit v0

    return-void

    :cond_3
    if-nez p1, :cond_5

    sget-object p1, Lcom/d4trainer/plus/AnimAddOnScanner;->sCachedAnims:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sget-wide v2, Lcom/d4trainer/plus/AnimAddOnScanner;->sLastSigCheckMs:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0xbb8

    cmp-long p1, p1, v2

    if-gez p1, :cond_4

    sget-object p0, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    monitor-exit v0

    return-void

    :cond_4
    sput-boolean v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sScanning:Z

    nop

    goto :goto_0

    :cond_5
    sput-boolean v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sScanning:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/plus/AnimAddOnScanner;->sPendingForceRescan:Z

    nop

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_6

    sget-object p1, Lcom/d4trainer/plus/AnimAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/d4trainer/plus/AnimAddOnScanner$2;

    invoke-direct {p2, p0}, Lcom/d4trainer/plus/AnimAddOnScanner$2;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_6
    invoke-static {p0}, Lcom/d4trainer/plus/AnimAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static scanLooseModsAnimDir(Landroid/content/Context;Ljava/io/File;ILjava/util/Set;Ljava/util/Map;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    if-eqz p1, :cond_d

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_d

    const/4 v4, 0x4

    if-gt v1, v4, :cond_d

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v5

    const/16 v6, 0x258

    if-lt v5, v6, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_1

    return-void

    :cond_1
    const/4 v7, 0x0

    move v8, v7

    :goto_0
    array-length v9, v5

    if-ge v8, v9, :cond_c

    invoke-interface {v3}, Ljava/util/Map;->size()I

    move-result v9

    if-ge v9, v6, :cond_c

    aget-object v9, v5, v8

    if-nez v9, :cond_2

    goto/16 :goto_4

    :cond_2
    invoke-virtual {v9}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v12

    if-eqz v12, :cond_4

    const-string v10, "backups"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, ".d4t_mods_disabled"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "dlcpacks"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "audio"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "sfx"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "vehicles"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "weapons"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "peds"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "maps"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_b

    const-string v10, "textures"

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    goto/16 :goto_4

    :cond_3
    add-int/lit8 v10, v1, 0x1

    invoke-static {v0, v9, v10, v2, v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->scanLooseModsAnimDir(Landroid/content/Context;Ljava/io/File;ILjava/util/Set;Ljava/util/Map;)V

    goto/16 :goto_4

    :cond_4
    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    const-wide/16 v14, 0x20

    cmp-long v12, v12, v14

    if-gez v12, :cond_5

    goto/16 :goto_4

    :cond_5
    const-string v12, ".ycd"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-virtual {v9}, Ljava/io/File;->length()J

    move-result-wide v12

    const-wide/32 v14, 0x600000

    cmp-long v12, v12, v14

    if-gtz v12, :cond_9

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v10

    sub-int/2addr v10, v4

    invoke-virtual {v11, v7, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v7}, Lcom/d4trainer/plus/AnimAddOnScanner;->isExcludedDictName(Ljava/lang/String;Z)Z

    move-result v11

    if-eqz v11, :cond_6

    goto/16 :goto_4

    :cond_6
    const/high16 v11, 0x600000

    invoke-static {v9, v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readSmallBytes(Ljava/io/File;I)[B

    move-result-object v9

    if-eqz v9, :cond_a

    array-length v11, v9

    const/16 v12, 0x10

    if-le v11, v12, :cond_a

    invoke-static {v9, v7}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v11

    const v13, 0x37435352

    if-ne v11, v13, :cond_7

    goto :goto_1

    :cond_7
    move v12, v7

    :goto_1
    array-length v11, v9

    sub-int/2addr v11, v12

    const/high16 v13, 0x80000

    invoke-static {v9, v12, v11, v13}, Lcom/d4trainer/plus/AnimAddOnScanner;->inflateRawDeflateBounded([BIII)[B

    move-result-object v9

    if-eqz v9, :cond_a

    array-length v11, v9

    if-lez v11, :cond_a

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_8

    const-string v11, "mods"

    goto :goto_2

    :cond_8
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    :goto_2
    invoke-static {v9, v10, v11, v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->extractClipsFromYcdBytes([BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)I

    goto :goto_3

    :cond_9
    const-string v12, ".rpf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_a

    const-string v12, "dlc.rpf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_a

    const-string v12, "update.rpf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b

    const-string v12, "update2.rpf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v11, v12}, Lcom/d4trainer/plus/AnimAddOnScanner;->isAnimRelatedRpfName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-static {v9}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v2, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_b

    invoke-static {v10}, Lcom/d4trainer/plus/AnimAddOnScanner;->stripExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v0, v9, v10, v3}, Lcom/d4trainer/plus/AnimAddOnScanner;->inspectAnimDlcRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_4

    :cond_a
    :goto_3
    nop

    :cond_b
    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    :cond_c
    return-void

    :cond_d
    :goto_5
    return-void
.end method

.method private static stripExtension(Ljava/lang/String;)Ljava/lang/String;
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

.method private static systemOffset([BII)I
    .locals 4

    const/4 v0, -0x1

    if-ltz p1, :cond_4

    array-length v1, p0

    add-int/lit8 v1, v1, -0x8

    if-gt p1, v1, :cond_4

    if-gtz p2, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    ushr-int/lit8 v2, v1, 0x1c

    const/4 v3, 0x5

    if-ne v2, v3, :cond_3

    add-int/lit8 p1, p1, 0x4

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const p1, 0xfffffff

    and-int/2addr p1, v1

    array-length p0, p0

    sub-int/2addr p0, p2

    if-gt p1, p0, :cond_2

    move v0, p1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0

    :cond_4
    :goto_1
    return v0
.end method

.method private static walkAnimTocDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;ILjava/lang/String;ILjava/util/Map;)V
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII",
            "Ljava/lang/String;",
            "I",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/AnimAddOnScanner$AddOnAnim;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v0, p10

    if-ltz v0, :cond_15

    if-ge v0, v8, :cond_15

    invoke-interface/range {p15 .. p15}, Ljava/util/Map;->size()I

    move-result v1

    const/16 v2, 0x258

    if-lt v1, v2, :cond_0

    goto/16 :goto_9

    :cond_0
    mul-int/lit8 v1, v0, 0x10

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x4

    invoke-static {v6, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x8

    invoke-static {v6, v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v5

    add-int/lit8 v1, v1, 0xc

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    const v9, 0x7fffff00

    if-eq v4, v9, :cond_1

    return-void

    :cond_1
    const v16, 0xffff

    if-nez v0, :cond_2

    const-string v0, ""

    goto :goto_0

    :cond_2
    and-int v0, v3, v16

    shl-int v0, v0, p9

    invoke-static {v7, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-virtual/range {p11 .. p11}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v4, p11

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    move-object v11, v0

    nop

    nop

    if-ltz v5, :cond_14

    if-lez v1, :cond_14

    add-int v0, v5, v1

    if-le v0, v8, :cond_4

    goto/16 :goto_8

    :cond_4
    move v10, v5

    :goto_2
    if-ge v10, v0, :cond_13

    invoke-interface/range {p15 .. p15}, Ljava/util/Map;->size()I

    move-result v1

    if-ge v1, v2, :cond_13

    mul-int/lit8 v1, v10, 0x10

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v4, v1, 0x4

    invoke-static {v6, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x8

    invoke-static {v6, v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v5

    add-int/lit8 v1, v1, 0xc

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v25

    if-ne v4, v9, :cond_5

    move-object/from16 v1, p1

    move-wide/from16 v4, p4

    move/from16 v12, p12

    move-object/from16 v13, p13

    move/from16 v14, p14

    move-object/from16 v15, p15

    move/from16 v29, v0

    move/from16 v31, v2

    move/from16 v30, v9

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    move/from16 v9, p9

    invoke-static/range {v0 .. v15}, Lcom/d4trainer/plus/AnimAddOnScanner;->walkAnimTocDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;ILjava/lang/String;ILjava/util/Map;)V

    move v13, v10

    move-object v12, v11

    move-object v11, v7

    move-object/from16 v6, p13

    move-object/from16 v10, p15

    goto/16 :goto_7

    :cond_5
    move/from16 v29, v0

    move/from16 v31, v2

    move/from16 v30, v9

    move v13, v10

    move-object v12, v11

    move-object v11, v7

    and-int v0, v3, v16

    shl-int v0, v0, p9

    invoke-static {v11, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    move-object/from16 v6, p13

    move-object/from16 v10, p15

    goto/16 :goto_7

    :cond_6
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez v4, :cond_7

    move/from16 v26, v2

    goto :goto_3

    :cond_7
    move/from16 v26, v1

    :goto_3
    const-wide/16 v7, 0x200

    const v9, 0x7fffff

    if-nez v26, :cond_d

    const-string v10, ".rpf"

    invoke-virtual {v0, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-static {v0, v12}, Lcom/d4trainer/plus/AnimAddOnScanner;->isAnimRelatedRpfName(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    move-object/from16 v6, p13

    move-object/from16 v10, p15

    goto/16 :goto_7

    :cond_8
    ushr-int/lit8 v0, v3, 0x10

    and-int v0, v0, v16

    and-int/lit16 v1, v4, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    ushr-int/lit8 v1, v4, 0x8

    and-int/2addr v1, v9

    int-to-long v1, v1

    mul-long/2addr v1, v7

    add-long v2, p2, v1

    if-lez v5, :cond_9

    int-to-long v7, v5

    goto :goto_4

    :cond_9
    int-to-long v7, v0

    :goto_4
    if-eqz v0, :cond_b

    if-ne v0, v5, :cond_a

    goto :goto_5

    :cond_a
    move-object/from16 v6, p13

    move-object/from16 v10, p15

    goto/16 :goto_7

    :cond_b
    :goto_5
    if-nez v25, :cond_c

    const-wide/16 v0, 0x20

    cmp-long v0, v7, v0

    if-ltz v0, :cond_c

    add-long v0, v2, v7

    add-long v4, p2, p4

    cmp-long v0, v0, v4

    if-gtz v0, :cond_c

    move-wide v4, v7

    add-int/lit8 v8, p14, 0x1

    const/4 v9, 0x0

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p13

    move-object/from16 v10, p15

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/AnimAddOnScanner;->inspectRpfAtOffset(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;IZLjava/util/Map;)V

    move-object v6, v7

    goto/16 :goto_7

    :cond_c
    move-object/from16 v6, p13

    move-object/from16 v10, p15

    goto/16 :goto_7

    :cond_d
    move-object/from16 v10, p15

    move-object/from16 v27, v6

    move-object/from16 v6, p13

    const-string v14, ".ycd"

    invoke-virtual {v0, v14}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/d4trainer/plus/AnimAddOnScanner;->isExcludedDictName(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_e

    goto/16 :goto_7

    :cond_e
    ushr-int/lit8 v1, v3, 0x10

    and-int v1, v1, v16

    and-int/lit16 v2, v4, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int v23, v1, v2

    ushr-int/lit8 v1, v4, 0x8

    and-int/2addr v1, v9

    int-to-long v1, v1

    mul-long/2addr v1, v7

    add-long v19, p2, v1

    add-long v21, p2, p4

    move-object/from16 v17, p0

    move-object/from16 v18, p1

    move/from16 v24, v5

    move-object/from16 v28, v27

    move/from16 v27, p12

    invoke-static/range {v17 .. v28}, Lcom/d4trainer/plus/AnimAddOnScanner;->readAndInflateYcdEntry(Landroid/content/Context;Ljava/io/RandomAccessFile;JJIIIZILjava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_12

    array-length v2, v1

    if-lez v2, :cond_12

    invoke-static {v1, v0, v6, v10}, Lcom/d4trainer/plus/AnimAddOnScanner;->extractClipsFromYcdBytes([BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)I

    goto :goto_7

    :cond_f
    move/from16 v22, v5

    if-nez v26, :cond_12

    const-string v5, "clip_sets.xml"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    const-string v5, "_clip_sets.xml"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_12

    :cond_10
    ushr-int/lit8 v0, v3, 0x10

    and-int v0, v0, v16

    and-int/lit16 v3, v4, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int v21, v0, v3

    ushr-int/lit8 v0, v4, 0x8

    and-int/2addr v0, v9

    int-to-long v3, v0

    mul-long/2addr v3, v7

    add-long v19, p2, v3

    add-long v23, p2, p4

    if-eqz v25, :cond_11

    move/from16 v26, v2

    goto :goto_6

    :cond_11
    move/from16 v26, v1

    :goto_6
    move-object/from16 v17, p0

    move-object/from16 v18, p1

    move/from16 v25, p12

    invoke-static/range {v17 .. v27}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-static {v0, v6, v10}, Lcom/d4trainer/plus/AnimAddOnScanner;->extractClipsFromClipSetsXml([BLjava/lang/String;Ljava/util/Map;)V

    :cond_12
    :goto_7
    add-int/lit8 v0, v13, 0x1

    move-object/from16 v6, p6

    move/from16 v8, p8

    move v10, v0

    move-object v7, v11

    move-object v11, v12

    move/from16 v0, v29

    move/from16 v9, v30

    move/from16 v2, v31

    goto/16 :goto_2

    :cond_13
    return-void

    :cond_14
    :goto_8
    return-void

    :cond_15
    :goto_9
    return-void
.end method
