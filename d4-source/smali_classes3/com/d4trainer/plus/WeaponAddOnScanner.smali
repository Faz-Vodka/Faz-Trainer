.class public final Lcom/d4trainer/plus/WeaponAddOnScanner;
.super Ljava/lang/Object;
.source "WeaponAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;,
        Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;,
        Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;,
        Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;,
        Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;
    }
.end annotation


# static fields
.field private static final CONTENT_FILENAME_PAT:Ljava/util/regex/Pattern;

.field private static final CONTENT_FILETYPE_PAT:Ljava/util/regex/Pattern;

.field private static final CONTENT_ITEM_PAT:Ljava/util/regex/Pattern;

.field static final DIR_MARKER:I = 0x7fffff00

.field static final ENC_AES:I = 0xffffff9

.field static final ENC_AES_ALT:I = -0x7

.field static final ENC_MODE_AES1:I = 0x2

.field static final ENC_MODE_AES16:I = 0x3

.field static final ENC_MODE_NG:I = 0x1

.field static final ENC_MODE_OPEN:I = 0x0

.field static final ENC_NG:I = 0xfefffff

.field static final MAGIC_RPF7:I = 0x52504637

.field private static final MAIN:Landroid/os/Handler;

.field private static final MANIFEST_FILES_PAT:Ljava/util/regex/Pattern;

.field private static final MANIFEST_GAME_PAT:Ljava/util/regex/Pattern;

.field private static final MANIFEST_PACK_PAT:Ljava/util/regex/Pattern;

.field static final MAX_RPF_ENTRIES:I = 0x30d40

.field static final MAX_RPF_NAMES:I = 0x2000000

.field static final MAX_XML_BYTES:I = 0x1000000

.field private static final NAME_HASH_TAG:Ljava/util/regex/Pattern;

.field private static final NAME_TAG:Ljava/util/regex/Pattern;

.field private static final PREF_PATH_PAT:Ljava/util/regex/Pattern;

.field private static final QUOTED_STR_PAT:Ljava/util/regex/Pattern;

.field private static final SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final SCAN_LOCK:Ljava/lang/Object;

.field static final SIG_RECHECK_TTL_MS:J = 0xbb8L

.field private static final UPPER_ACRONYMS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final WEAPON_CODE_STRICT:Ljava/util/regex/Pattern;

.field private static final WEAPON_INFO_ITEM_START:Ljava/util/regex/Pattern;

.field static final XML_COMMENT_PAT:Ljava/util/regex/Pattern;

.field private static volatile sAesKey:[B

.field private static volatile sCachedWeapons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sDecryptNgMethod:Ljava/lang/reflect/Method;

.field private static volatile sLastSigCheckMs:J

.field private static volatile sLastSignature:Ljava/lang/String;

.field private static volatile sNgInitDone:Z

.field private static final sPendingCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPendingForceRescan:Z

.field private static volatile sScanning:Z

.field private static volatile sTfitBlob:[B


# direct methods
.method static bridge synthetic -$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLastSignature()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sLastSignature:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingCallbacks()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingForceRescan()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingForceRescan:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsCachedWeapons(Ljava/util/List;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sCachedWeapons:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSigCheckMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sLastSigCheckMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSignature(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sLastSignature:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingForceRescan(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingForceRescan:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsScanning(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sScanning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrunFullScanWorker(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscanAllAddOnWeapons(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->scanAllAddOnWeapons(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 88

    const-string v0, "<!--.*?-->"

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->XML_COMMENT_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<Item\\b[^>]*>(.*?)</Item>"

    const/16 v1, 0x22

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->CONTENT_ITEM_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<filename>\\s*([^<]+?)\\s*</filename>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->CONTENT_FILENAME_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<fileType>\\s*([^<\\s]+)\\s*</fileType>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->CONTENT_FILETYPE_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<Item\\b[^>]*type\\s*=\\s*[\"\']CWeaponInfo[\"\'][^>]*>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->WEAPON_INFO_ITEM_START:Ljava/util/regex/Pattern;

    const-string v0, "<Name>\\s*([^<\\s]{3,64})\\s*</Name>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->NAME_TAG:Ljava/util/regex/Pattern;

    const-string v0, "<NameHash>\\s*([^<\\s]{3,64})\\s*</NameHash>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->NAME_HASH_TAG:Ljava/util/regex/Pattern;

    const-string v0, "\\b(WEAPON_[A-Z0-9_\\-]{2,48})\\b"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->WEAPON_CODE_STRICT:Ljava/util/regex/Pattern;

    const-string v0, "\"dlcPackNames\"\\s*:\\s*\\[([^\\]]*)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->MANIFEST_PACK_PAT:Ljava/util/regex/Pattern;

    const-string v0, "\"installedFiles\"\\s*:\\s*\\[([^\\]]*)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->MANIFEST_FILES_PAT:Ljava/util/regex/Pattern;

    const-string v0, "\"gameFolder\"\\s*:\\s*\"([^\"]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->MANIFEST_GAME_PAT:Ljava/util/regex/Pattern;

    const-string v0, "<string\\s+name=\"path\"[^>]*>([^<]*)</string>"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->PREF_PATH_PAT:Ljava/util/regex/Pattern;

    const-string v0, "\"([^\"]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->QUOTED_STR_PAT:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/HashSet;

    const-string v86, "UZI"

    const-string v87, "VP9"

    const-string v1, "AK"

    const-string v2, "AKM"

    const-string v3, "AK47"

    const-string v4, "AK74"

    const-string v5, "AR"

    const-string v6, "AR15"

    const-string v7, "M4"

    const-string v8, "M4A1"

    const-string v9, "M16"

    const-string v10, "M16A4"

    const-string v11, "M249"

    const-string v12, "M60"

    const-string v13, "M9"

    const-string v14, "M1911"

    const-string v15, "MP5"

    const-string v16, "MP7"

    const-string v17, "MP9"

    const-string v18, "MP40"

    const-string v19, "SMG"

    const-string v20, "LMG"

    const-string v21, "RPG"

    const-string v22, "RPG7"

    const-string v23, "MG"

    const-string v24, "MG42"

    const-string v25, "HK"

    const-string v26, "HK416"

    const-string v27, "FN"

    const-string v28, "MK"

    const-string v29, "MK2"

    const-string v30, "MK18"

    const-string v31, "XM3"

    const-string v32, "XM8"

    const-string v33, "SCAR"

    const-string v34, "AWP"

    const-string v35, "AWM"

    const-string v36, "SVD"

    const-string v37, "USP"

    const-string v38, "UMP"

    const-string v39, "UMP45"

    const-string v40, "G36"

    const-string v41, "G36C"

    const-string v42, "AUG"

    const-string v43, "FAMAS"

    const-string v44, "SPAS"

    const-string v45, "SPAS12"

    const-string v46, "P90"

    const-string v47, "PP19"

    const-string v48, "MAC10"

    const-string v49, "TEC9"

    const-string v50, "SIG"

    const-string v51, "SKS"

    const-string v52, "VSS"

    const-string v53, "PKM"

    const-string v54, "PKP"

    const-string v55, "PDW"

    const-string v56, "EMP"

    const-string v57, "BZ"

    const-string v58, "C4"

    const-string v59, "AP"

    const-string v60, "SNS"

    const-string v61, "WM"

    const-string v62, "AA12"

    const-string v63, "ACR"

    const-string v64, "AS"

    const-string v65, "VAL"

    const-string v66, "FAL"

    const-string v67, "FNFAL"

    const-string v68, "G17"

    const-string v69, "G18"

    const-string v70, "G19"

    const-string v71, "KAC"

    const-string v72, "L85"

    const-string v73, "M14"

    const-string v74, "M24"

    const-string v75, "M82"

    const-string v76, "M870"

    const-string v77, "M1014"

    const-string v78, "P226"

    const-string v79, "P250"

    const-string v80, "QBZ"

    const-string v81, "RPK"

    const-string v82, "SA58"

    const-string v83, "SR25"

    const-string v84, "SV98"

    const-string v85, "TAR21"

    filled-new-array/range {v1 .. v87}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->UPPER_ACRONYMS:Ljava/util/Set;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->MAIN:Landroid/os/Handler;

    invoke-static {}, Lcom/d4trainer/plus/WeaponAddOnScanner;->createScannerExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sLastSignature:Ljava/lang/String;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sLastSigCheckMs:J

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sCachedWeapons:Ljava/util/List;

    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sScanning:Z

    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingForceRescan:Z

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sput-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sNgInitDone:Z

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sDecryptNgMethod:Ljava/lang/reflect/Method;

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sTfitBlob:[B

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sAesKey:[B

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addCandidateWeapon(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x40

    if-le v0, v1, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidIdentifier(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponCatalog;->isStockWeaponCode(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    return-void

    :cond_3
    const-string v0, "NULL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "DEFAULT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "NONE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "WT_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "WTD_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "WCT_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "W_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "CLIP_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "FX_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "SLOT_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "STAT_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_7

    const-string v0, "AUDIO_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    invoke-interface {p2, p0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    new-instance v0, Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->formatDisplayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    const-string p1, ""

    :goto_0
    invoke-direct {v0, v1, p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-interface {p2, p0, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_6
    return-void

    :cond_7
    :goto_1
    return-void

    :cond_8
    :goto_2
    return-void
.end method

.method private static addDlcRootsUnder(Ljava/util/Map;Ljava/io/File;Z)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;",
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

    invoke-static {p1, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-static {p0, v3, p2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    const-string v3, "x64"

    filled-new-array {v0, v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0, p2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;",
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

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;

    if-eqz v1, :cond_1

    iget-boolean v1, v1, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->isModsDir:Z

    if-nez v1, :cond_2

    if-eqz p2, :cond_2

    :cond_1
    new-instance v1, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;

    invoke-direct {v1, p1, p2}, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;-><init>(Ljava/io/File;Z)V

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-void

    :cond_3
    :goto_0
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

    goto :goto_0

    :cond_0
    invoke-static {p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void

    :cond_2
    :goto_0
    return-void
.end method

.method static canonicalPath(Ljava/io/File;)Ljava/lang/String;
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

.method public static clearPendingCallbacks()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingCallbacks:Ljava/util/List;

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

.method static collectAllDlcPacks(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p3

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static/range {p0 .. p2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectScanRoots(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;

    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->dir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    array-length v6, v5

    move v7, v4

    :goto_1
    if-ge v7, v6, :cond_a

    aget-object v8, v5, v7

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result v9

    if-nez v9, :cond_1

    goto/16 :goto_4

    :cond_1
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    iget-boolean v11, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->isModsDir:Z

    if-nez v11, :cond_2

    invoke-static {v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    goto/16 :goto_4

    :cond_2
    invoke-static {v8}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findDlcRpfFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_3

    invoke-static {v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    new-instance v10, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    iget-boolean v12, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->isModsDir:Z

    invoke-direct {v10, v11, v9, v12}, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;-><init>(Ljava/io/File;Ljava/lang/String;Z)V

    invoke-virtual {v1, v8, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4

    :cond_3
    invoke-static {v10}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isStructuralDlcContainerName(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    goto :goto_4

    :cond_4
    invoke-virtual {v8}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v8

    if-nez v8, :cond_5

    goto :goto_4

    :cond_5
    array-length v9, v8

    move v10, v4

    :goto_2
    if-ge v10, v9, :cond_9

    aget-object v11, v8, v10

    if-eqz v11, :cond_8

    invoke-virtual {v11}, Ljava/io/File;->isDirectory()Z

    move-result v12

    if-nez v12, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {v11}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    iget-boolean v14, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->isModsDir:Z

    if-nez v14, :cond_7

    invoke-static {v13}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_7

    goto :goto_3

    :cond_7
    invoke-static {v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findDlcRpfFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_8

    invoke-static {v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v1, v13}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_8

    new-instance v14, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    iget-boolean v15, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;->isModsDir:Z

    invoke-direct {v14, v11, v12, v15}, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;-><init>(Ljava/io/File;Ljava/lang/String;Z)V

    invoke-virtual {v1, v13, v14}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_3
    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    :cond_9
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    :cond_a
    goto/16 :goto_0

    :cond_b
    if-eqz v0, :cond_1b

    iget-object v2, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    invoke-virtual {v2}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1b

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/16 v6, 0x2f

    const/16 v7, 0x5c

    const-string v8, "/"

    if-eqz v5, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    if-eqz v5, :cond_d

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_c
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_d
    goto :goto_5

    :cond_e
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_11

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    if-eqz v5, :cond_10

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v7, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_f

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_f
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10
    goto :goto_6

    :cond_11
    iget-object v0, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    :goto_7
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    if-eqz v3, :cond_12

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v8

    const-wide/16 v10, 0x20

    cmp-long v5, v8, v10

    if-gez v5, :cond_13

    goto :goto_7

    :cond_13
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_14

    goto :goto_7

    :cond_14
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v7, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "/.d4t_mods_disabled/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_15

    goto :goto_7

    :cond_15
    nop

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_8
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_17

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_16

    nop

    const/4 v10, 0x1

    goto :goto_9

    :cond_16
    goto :goto_8

    :cond_17
    move v10, v4

    :goto_9
    if-nez v10, :cond_18

    goto :goto_7

    :cond_18
    const-string v10, "/mods/"

    invoke-virtual {v9, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_19

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_19

    goto :goto_7

    :cond_19
    invoke-virtual {v1, v8}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1a

    new-instance v10, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    invoke-direct {v10, v3, v5, v9}, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;-><init>(Ljava/io/File;Ljava/lang/String;Z)V

    invoke-virtual {v1, v8, v10}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1a
    goto/16 :goto_7

    :cond_1b
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method static collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-string p1, "game"

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readGameLocationDirect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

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

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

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
    invoke-static {v3, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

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

    invoke-static {v0, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V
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

.method static collectModdedUpdateRpfs(Ljava/util/List;)Ljava/util/List;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    if-nez p0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    if-eqz v1, :cond_1

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    const-string v2, "update"

    invoke-static {v1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    nop

    const-string v3, "update2.rpf"

    const/4 v4, 0x0

    if-eqz v2, :cond_3

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    goto :goto_1

    :cond_3
    move-object v5, v4

    :goto_1
    const-string v6, "update.rpf"

    if-eqz v2, :cond_4

    invoke-static {v2, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    :cond_4
    invoke-static {v1, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    filled-new-array {v5, v4, v2, v1}, [Ljava/io/File;

    move-result-object v1

    const/4 v2, 0x0

    :goto_2
    const/4 v3, 0x4

    if-ge v2, v3, :cond_6

    aget-object v3, v1, v2

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x20

    cmp-long v4, v4, v6

    if-ltz v4, :cond_5

    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v0, v4, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_6
    goto :goto_0

    :cond_7
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method static collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;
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

    invoke-static {v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V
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

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    const-string v1, "mods"

    invoke-static {p1, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    goto :goto_2

    :cond_3
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p0
.end method

.method static collectScanRoots(Landroid/content/Context;Ljava/util/List;Ljava/util/List;)Ljava/util/List;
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
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ScanRoot;",
            ">;"
        }
    .end annotation

    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addDlcRootsUnder(Ljava/util/Map;Ljava/io/File;Z)V

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addScanRoot(Ljava/util/Map;Ljava/io/File;Z)V

    goto :goto_0

    :cond_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/io/File;

    const/4 v0, 0x0

    invoke-static {p0, p2, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addDlcRootsUnder(Ljava/util/Map;Ljava/io/File;Z)V

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method

.method static computeQuickSignature(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/lang/String;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x400

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    :goto_0
    const-string v5, "oiv:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v6, 0x30

    const/16 v7, 0x31

    if-eqz v4, :cond_1

    move v8, v6

    goto :goto_1

    :cond_1
    move v8, v7

    :goto_1
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    const/16 v8, 0x7c

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    if-eqz v4, :cond_2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_2
    const-string v4, "v:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v5

    if-eqz v5, :cond_3

    move v6, v7

    :cond_3
    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const-string v4, "pref:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->getGameLocationPrefMtime(Landroid/content/Context;)J

    move-result-wide v5

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/16 v4, 0x3a

    if-eqz v1, :cond_4

    const-string v5, "mf:"

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v6, v1, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->lastModified:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v5

    iget-wide v6, v1, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->fileLength:J

    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_4
    invoke-static/range {p0 .. p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v5

    invoke-static {v0, v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/16 v10, 0x2c

    const/16 v11, 0x3d

    const/16 v12, 0x40

    if-eqz v9, :cond_b

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    const-string v13, "md:"

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v9}, Ljava/io/File;->lastModified()J

    move-result-wide v14

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    if-eqz v9, :cond_a

    const-string v13, "mc="

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    array-length v14, v9

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const/16 v14, 0x3b

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    array-length v13, v9

    const/4 v14, 0x0

    :goto_3
    if-ge v14, v13, :cond_a

    aget-object v15, v9, v14

    if-nez v15, :cond_5

    move-object/from16 v17, v9

    goto :goto_6

    :cond_5
    invoke-virtual {v15}, Ljava/io/File;->isFile()Z

    move-result v16

    if-eqz v16, :cond_8

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".meta"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_7

    const-string v4, ".xml"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    goto :goto_4

    :cond_6
    move-object/from16 v17, v9

    goto :goto_5

    :cond_7
    :goto_4
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    move-object/from16 v17, v9

    invoke-virtual {v15}, Ljava/io/File;->length()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_5

    :cond_8
    move-object/from16 v17, v9

    invoke-virtual {v15}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_9

    invoke-virtual {v15}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v8

    invoke-virtual {v3, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_6

    :cond_9
    :goto_5
    nop

    :goto_6
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v9, v17

    const/16 v4, 0x3a

    const/16 v8, 0x7c

    goto :goto_3

    :cond_a
    const/16 v4, 0x3a

    const/16 v8, 0x7c

    goto/16 :goto_2

    :cond_b
    invoke-static {v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModdedUpdateRpfs(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/io/File;

    const-string v8, "upd:"

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v7}, Ljava/io/File;->lastModified()J

    move-result-wide v13

    invoke-virtual {v8, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v7

    const/16 v4, 0x7c

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7

    :cond_c
    invoke-static {v0, v5, v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectAllDlcPacks(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    iget-object v3, v1, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->packName:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v1, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v1, v1, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_8

    :cond_d
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private static createScannerExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 8

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/d4trainer/plus/WeaponAddOnScanner$1;

    invoke-direct {v7}, Lcom/d4trainer/plus/WeaponAddOnScanner$1;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x1e

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-object v0
.end method

.method static decodePlainXml([B)Ljava/lang/String;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    array-length v1, p0

    const/16 v2, 0x8

    if-lt v1, v2, :cond_b

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePso([B)Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x0

    aget-byte v2, p0, v1

    const/16 v3, 0xff

    and-int/2addr v2, v3

    const-string v4, "<"

    const/16 v5, 0xfe

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-ne v2, v3, :cond_2

    aget-byte v2, p0, v7

    and-int/2addr v2, v3

    if-ne v2, v5, :cond_2

    new-instance v1, Ljava/lang/String;

    array-length v2, p0

    sub-int/2addr v2, v6

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v6, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object v0, p0

    :cond_1
    return-object v0

    :cond_2
    aget-byte v2, p0, v1

    const/16 v8, 0x3c

    if-ne v2, v8, :cond_3

    aget-byte v2, p0, v7

    if-nez v2, :cond_3

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_3
    aget-byte v2, p0, v1

    and-int/2addr v2, v3

    if-ne v2, v5, :cond_5

    aget-byte v2, p0, v7

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_5

    new-instance v1, Ljava/lang/String;

    array-length v2, p0

    sub-int/2addr v2, v6

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v6, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    move-object v0, p0

    :cond_4
    return-object v0

    :cond_5
    aget-byte v2, p0, v1

    if-nez v2, :cond_6

    aget-byte v2, p0, v7

    if-ne v2, v8, :cond_6

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    :cond_6
    array-length v2, p0

    const/4 v4, 0x3

    if-lt v2, v4, :cond_7

    aget-byte v2, p0, v1

    and-int/2addr v2, v3

    const/16 v5, 0xef

    if-ne v2, v5, :cond_7

    aget-byte v2, p0, v7

    and-int/2addr v2, v3

    const/16 v5, 0xbb

    if-ne v2, v5, :cond_7

    aget-byte v2, p0, v6

    and-int/2addr v2, v3

    const/16 v3, 0xbf

    if-ne v2, v3, :cond_7

    move v1, v4

    goto :goto_0

    :cond_7
    nop

    :goto_0
    move v2, v1

    :goto_1
    array-length v3, p0

    if-ge v2, v3, :cond_9

    aget-byte v3, p0, v2

    const/16 v4, 0x20

    if-eq v3, v4, :cond_8

    aget-byte v3, p0, v2

    const/16 v4, 0x9

    if-eq v3, v4, :cond_8

    aget-byte v3, p0, v2

    const/16 v4, 0xd

    if-eq v3, v4, :cond_8

    aget-byte v3, p0, v2

    const/16 v4, 0xa

    if-ne v3, v4, :cond_9

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_9
    array-length v3, p0

    if-ge v2, v3, :cond_a

    aget-byte v2, p0, v2

    if-ne v2, v8, :cond_a

    new-instance v0, Ljava/lang/String;

    array-length v2, p0

    sub-int/2addr v2, v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1, v2, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    :cond_a
    return-object v0

    :cond_b
    :goto_2
    return-object v0
.end method

.method static decryptPayloadInPlace(Landroid/content/Context;[BIILjava/lang/String;I)Z
    .locals 1

    const/4 v0, 0x1

    if-nez p3, :cond_0

    return v0

    :cond_0
    if-ne p3, v0, :cond_1

    invoke-static {p0, p1, p2, p4, p5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptNg(Landroid/content/Context;[BILjava/lang/String;I)Z

    move-result p0

    return p0

    :cond_1
    const/4 p4, 0x2

    if-ne p3, p4, :cond_2

    invoke-static {p0, p1, p2, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p0

    return p0

    :cond_2
    const/4 p4, 0x3

    if-ne p3, p4, :cond_3

    const/16 p3, 0x10

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p0

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method static decryptRpfTocTables(Landroid/content/Context;I[B[BLjava/lang/String;I)I
    .locals 5

    invoke-static {p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isOpenEncryption(I)Z

    move-result v0

    const v1, 0x7fffff00

    const/4 v2, 0x4

    const/4 v3, -0x1

    if-eqz v0, :cond_1

    invoke-static {p2, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p0

    if-ne p0, v1, :cond_0

    const/4 v3, 0x0

    :cond_0
    return v3

    :cond_1
    const v0, 0xfefffff

    const/4 v4, 0x1

    if-ne p1, v0, :cond_5

    array-length p1, p2

    invoke-static {p0, p2, p1, p4, p5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptNg(Landroid/content/Context;[BILjava/lang/String;I)Z

    move-result p1

    if-nez p1, :cond_2

    return v3

    :cond_2
    array-length p1, p3

    invoke-static {p0, p3, p1, p4, p5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptNg(Landroid/content/Context;[BILjava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_3

    return v3

    :cond_3
    invoke-static {p2, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p0

    if-ne p0, v1, :cond_4

    move v3, v4

    :cond_4
    return v3

    :cond_5
    const p4, 0xffffff9

    const/4 p5, -0x7

    if-eq p1, p4, :cond_6

    if-ne p1, p5, :cond_10

    :cond_6
    const/4 p4, 0x3

    const/16 v0, 0x10

    if-ne p1, p5, :cond_a

    array-length p1, p2

    invoke-static {p0, p2, p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p1

    if-nez p1, :cond_7

    return v3

    :cond_7
    invoke-static {p2, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p1

    if-eq p1, v1, :cond_8

    return v3

    :cond_8
    array-length p1, p3

    invoke-static {p0, p3, p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p0

    if-nez p0, :cond_9

    return v3

    :cond_9
    return p4

    :cond_a
    array-length p1, p2

    invoke-static {p0, p2, p1, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p1

    if-nez p1, :cond_b

    return v3

    :cond_b
    invoke-static {p2, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p1

    if-ne p1, v1, :cond_d

    array-length p1, p3

    invoke-static {p0, p3, p1, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p0

    if-nez p0, :cond_c

    return v3

    :cond_c
    const/4 p0, 0x2

    return p0

    :cond_d
    array-length p1, p2

    const/16 p5, 0xf

    invoke-static {p0, p2, p1, p5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p1

    if-nez p1, :cond_e

    return v3

    :cond_e
    invoke-static {p2, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result p1

    if-ne p1, v1, :cond_10

    array-length p1, p3

    invoke-static {p0, p3, p1, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptAes(Landroid/content/Context;[BII)Z

    move-result p0

    if-nez p0, :cond_f

    return v3

    :cond_f
    return p4

    :cond_10
    return v3
.end method

.method private static dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/d4trainer/plus/WeaponAddOnScanner$2;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner$2;-><init>(Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method static varargs extractContentXmlTargetsFromToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII[Ljava/lang/String;)Ljava/util/Set;
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v6, p6

    move/from16 v13, p8

    move-object/from16 v11, p11

    const/4 v0, 0x0

    if-eqz v6, :cond_7

    if-eqz p7, :cond_7

    if-lez v13, :cond_7

    if-eqz v11, :cond_7

    array-length v1, v11

    if-nez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    nop

    const/16 v1, 0x8

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    const/16 v2, 0xc

    invoke-static {v6, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    if-ltz v1, :cond_6

    if-lez v2, :cond_6

    add-int v14, v1, v2

    if-le v14, v13, :cond_1

    goto/16 :goto_3

    :cond_1
    move-object v12, v0

    move v15, v1

    :goto_0
    if-ge v15, v14, :cond_5

    mul-int/lit8 v0, v15, 0x10

    invoke-static {v6, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    add-int/lit8 v1, v0, 0x4

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    const v2, 0x7fffff00

    if-ne v1, v2, :cond_4

    add-int/lit8 v1, v0, 0x8

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    add-int/lit8 v0, v0, 0xc

    invoke-static {v6, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    if-ltz v1, :cond_3

    if-lez v0, :cond_3

    add-int/2addr v0, v1

    if-gt v0, v13, :cond_3

    move v10, v1

    :goto_1
    if-ge v10, v0, :cond_2

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v7, p7

    move/from16 v8, p9

    move/from16 v9, p10

    move/from16 v16, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v12}, Lcom/d4trainer/plus/WeaponAddOnScanner;->maybeCollectContentXmlEntry(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII[Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v12

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, p6

    move-object/from16 v11, p11

    move/from16 v0, v16

    goto :goto_1

    :cond_2
    move v10, v15

    goto :goto_2

    :cond_3
    move v10, v15

    goto :goto_2

    :cond_4
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p9

    move/from16 v9, p10

    move-object/from16 v11, p11

    move v10, v15

    invoke-static/range {v0 .. v12}, Lcom/d4trainer/plus/WeaponAddOnScanner;->maybeCollectContentXmlEntry(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII[Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v12

    :goto_2
    add-int/lit8 v15, v10, 0x1

    move-object/from16 v6, p6

    move-object/from16 v11, p11

    goto :goto_0

    :cond_5
    return-object v12

    :cond_6
    :goto_3
    return-object v0

    :cond_7
    :goto_4
    return-object v0
.end method

.method static extractWeaponsFromMetaBytes([BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_10

    array-length v0, p0

    const/16 v1, 0xc

    if-ge v0, v1, :cond_0

    goto/16 :goto_6

    :cond_0
    const/4 v0, 0x0

    aget-byte v2, p0, v0

    const/16 v3, 0x50

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x1

    if-ne v2, v3, :cond_1

    aget-byte v2, p0, v6

    const/16 v3, 0x53

    if-ne v2, v3, :cond_1

    aget-byte v2, p0, v5

    const/16 v3, 0x49

    if-ne v2, v3, :cond_1

    aget-byte v2, p0, v4

    const/16 v3, 0x4e

    if-eq v2, v3, :cond_2

    :cond_1
    aget-byte v2, p0, v0

    const/16 v3, 0x52

    if-ne v2, v3, :cond_3

    aget-byte v2, p0, v6

    const/16 v3, 0x42

    if-ne v2, v3, :cond_3

    aget-byte v2, p0, v5

    const/16 v3, 0x46

    if-ne v2, v3, :cond_3

    aget-byte v2, p0, v4

    const/16 v3, 0x30

    if-ne v2, v3, :cond_3

    :cond_2
    move v2, v6

    goto :goto_0

    :cond_3
    move v2, v0

    :goto_0
    if-eqz v2, :cond_5

    new-instance p1, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sget-object p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->WEAPON_CODE_STRICT:Ljava/util/regex/Pattern;

    invoke-virtual {p0, p1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_1
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_4

    invoke-virtual {p0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p2, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addCandidateWeapon(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    :cond_4
    return-void

    :cond_5
    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v2, v1, :cond_6

    goto/16 :goto_5

    :cond_6
    const-string v1, "<!--"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_7

    sget-object v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->XML_COMMENT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v1, ""

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_7
    nop

    sget-object v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->WEAPON_INFO_ITEM_START:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    :goto_2
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_a

    nop

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->end()I

    move-result v0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit16 v3, v0, 0x258

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    const-string v3, "<Item"

    invoke-static {p0, v3, v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->indexOfIgnoreCase(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v3

    if-le v3, v0, :cond_8

    if-ge v3, v2, :cond_8

    move v2, v3

    :cond_8
    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-virtual {v0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p2, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addCandidateWeapon(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_9
    move v0, v6

    goto :goto_2

    :cond_a
    const-string v1, "shop"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    const-string v1, "WEAPON_"

    if-eqz p1, :cond_c

    sget-object p1, Lcom/d4trainer/plus/WeaponAddOnScanner;->NAME_HASH_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p1

    :goto_3
    invoke-virtual {p1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-virtual {p1, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-static {v2, p2, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addCandidateWeapon(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_b
    goto :goto_3

    :cond_c
    if-nez v0, :cond_e

    sget-object p1, Lcom/d4trainer/plus/WeaponAddOnScanner;->NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {p1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_4
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result p1

    if-eqz p1, :cond_e

    invoke-virtual {p0, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_d

    invoke-static {p1, p2, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->addCandidateWeapon(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    :cond_d
    goto :goto_4

    :cond_e
    return-void

    :cond_f
    :goto_5
    return-void

    :cond_10
    :goto_6
    return-void
.end method

.method static findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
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

.method static findDlcRpfFile(Ljava/io/File;)Ljava/io/File;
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

.method public static formatDisplayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v0

    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "WEAPON_"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x7

    if-eqz v2, :cond_2

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v2, "GADGET_"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    :cond_3
    :goto_0
    const/16 v0, 0x2d

    const/16 v2, 0x5f

    invoke-virtual {v1, v0, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v2, "_+"

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, 0x4

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length v1, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    if-ge v4, v1, :cond_9

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_3

    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_5

    const/16 v6, 0x20

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/d4trainer/plus/WeaponAddOnScanner;->UPPER_ACRONYMS:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x3

    if-gt v7, v8, :cond_6

    invoke-static {v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->hasDigit(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    goto :goto_2

    :cond_6
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_8

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_7
    :goto_2
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_9
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-lez v0, :cond_a

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_4

    :cond_a
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_4
    return-object p0
.end method

.method public static getCachedWeapons()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sCachedWeapons:Ljava/util/List;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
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

.method private static hasDigit(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    const/16 v3, 0x39

    if-gt v2, v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static hasScannedOnce()Z
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sCachedWeapons:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static indexOfIgnoreCase(Ljava/lang/String;Ljava/lang/String;II)I
    .locals 7

    const/4 v0, -0x1

    if-eqz p0, :cond_4

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_1

    return p2

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v1, p3}, Ljava/lang/Math;->min(II)I

    move-result p3

    sub-int/2addr p3, v6

    const/4 v1, 0x0

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    move v3, p2

    :goto_0
    if-gt v3, p3, :cond_3

    const/4 v2, 0x1

    const/4 v5, 0x0

    move-object v1, p0

    move-object v4, p1

    invoke-virtual/range {v1 .. v6}, Ljava/lang/String;->regionMatches(ZILjava/lang/String;II)Z

    move-result p0

    if-eqz p0, :cond_2

    return v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    move-object p0, v1

    move-object p1, v4

    goto :goto_0

    :cond_3
    return v0

    :cond_4
    :goto_1
    return v0
.end method

.method static inspectWeaponRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/util/Map;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    :try_start_0
    new-instance v1, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v1, p1, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v4

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-wide/16 v2, 0x0

    move-object v0, p0

    move-object v7, p2

    move v8, p3

    move-object/from16 v11, p4

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;ZILjava/util/Set;Ljava/util/Map;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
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
.end method

.method static isOpenEncryption(I)Z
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

.method public static isScanning()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sScanning:Z

    return v0
.end method

.method private static isStructuralDlcContainerName(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "update"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "x64"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "android"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "common"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "data"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "dlcpacks"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "levels"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "models"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cdimages"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "backups"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "mods"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

.method static isSupportedEncryption(I)Z
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isOpenEncryption(I)Z

    move-result v0

    if-nez v0, :cond_1

    const v0, 0xfefffff

    if-eq p0, v0, :cond_1

    const v0, 0xffffff9

    if-eq p0, v0, :cond_1

    const/4 v0, -0x7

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

.method static isValidIdentifier(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2d

    if-eq v1, v2, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x1

    sub-int/2addr v1, v3

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-ne v1, v2, :cond_1

    goto :goto_3

    :cond_1
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v1, v4, :cond_8

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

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

    if-ne v4, v2, :cond_5

    goto :goto_1

    :cond_5
    move v4, v0

    goto :goto_2

    :cond_6
    :goto_1
    move v4, v3

    :goto_2
    if-nez v4, :cond_7

    return v0

    :cond_7
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    return v3

    :cond_9
    :goto_3
    return v0

    :cond_a
    :goto_4
    return v0
.end method

.method private static isValidXmlTagStartChar(I)Z
    .locals 1

    const/16 v0, 0x3f

    if-eq p0, v0, :cond_2

    const/16 v0, 0x21

    if-eq p0, v0, :cond_2

    const/16 v0, 0x5f

    if-eq p0, v0, :cond_2

    const/16 v0, 0x41

    if-lt p0, v0, :cond_0

    const/16 v0, 0x5a

    if-le p0, v0, :cond_2

    :cond_0
    const/16 v0, 0x61

    if-lt p0, v0, :cond_1

    const/16 v0, 0x7a

    if-gt p0, v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isWeaponMetaFilename(Ljava/lang/String;)Z
    .locals 3

    const-string v0, ".meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const-string v1, ".xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return v2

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

    if-nez v1, :cond_6

    const-string v1, "extratitleupdatedata.meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v1, "component"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "animation"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "archetype"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "personality"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "vehicle"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "ped"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const-string v1, "weapons.meta"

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

    const-string v1, "_weapons.meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "_weapon.meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "shop_weapon.meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "shop_weapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weaponinfo"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weapon"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v2, 0x1

    :cond_4
    return v2

    :cond_5
    :goto_0
    return v2

    :cond_6
    :goto_1
    return v2
.end method

.method static looksLikePlainXml([B)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_12

    array-length v1, p0

    const/4 v2, 0x4

    if-ge v1, v2, :cond_0

    goto/16 :goto_7

    :cond_0
    aget-byte v1, p0, v0

    const/16 v2, 0xff

    and-int/2addr v1, v2

    const/16 v3, 0xfe

    const/16 v4, 0xa

    const/16 v5, 0xd

    const/16 v6, 0x9

    const/16 v7, 0x20

    const/16 v8, 0x3c

    const/4 v9, 0x2

    const/4 v10, 0x1

    if-ne v1, v2, :cond_4

    aget-byte v1, p0, v10

    and-int/2addr v1, v2

    if-ne v1, v3, :cond_4

    move v1, v9

    :goto_0
    add-int/lit8 v3, v1, 0x1

    array-length v11, p0

    if-ge v3, v11, :cond_2

    aget-byte v11, p0, v3

    if-nez v11, :cond_2

    aget-byte v11, p0, v1

    if-eq v11, v7, :cond_1

    aget-byte v11, p0, v1

    if-eq v11, v6, :cond_1

    aget-byte v11, p0, v1

    if-eq v11, v5, :cond_1

    aget-byte v11, p0, v1

    if-ne v11, v4, :cond_2

    :cond_1
    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_2
    add-int/lit8 v4, v1, 0x3

    array-length v5, p0

    if-ge v4, v5, :cond_3

    aget-byte v5, p0, v1

    if-ne v5, v8, :cond_3

    aget-byte v3, p0, v3

    if-nez v3, :cond_3

    add-int/2addr v1, v9

    aget-byte v1, p0, v1

    and-int/2addr v1, v2

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidXmlTagStartChar(I)Z

    move-result v1

    if-eqz v1, :cond_3

    aget-byte p0, p0, v4

    if-nez p0, :cond_3

    move v0, v10

    goto :goto_1

    :cond_3
    nop

    :goto_1
    return v0

    :cond_4
    aget-byte v1, p0, v0

    const/4 v11, 0x3

    if-ne v1, v8, :cond_5

    aget-byte v1, p0, v10

    if-nez v1, :cond_5

    aget-byte v1, p0, v9

    and-int/2addr v1, v2

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidXmlTagStartChar(I)Z

    move-result v1

    if-eqz v1, :cond_5

    aget-byte v1, p0, v11

    if-nez v1, :cond_5

    return v10

    :cond_5
    aget-byte v1, p0, v0

    and-int/2addr v1, v2

    if-ne v1, v3, :cond_9

    aget-byte v1, p0, v10

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_9

    move v1, v9

    :goto_2
    add-int/lit8 v3, v1, 0x1

    array-length v11, p0

    if-ge v3, v11, :cond_7

    aget-byte v11, p0, v1

    if-nez v11, :cond_7

    aget-byte v11, p0, v3

    if-eq v11, v7, :cond_6

    aget-byte v11, p0, v3

    if-eq v11, v6, :cond_6

    aget-byte v11, p0, v3

    if-eq v11, v5, :cond_6

    aget-byte v11, p0, v3

    if-ne v11, v4, :cond_7

    :cond_6
    add-int/lit8 v1, v1, 0x2

    goto :goto_2

    :cond_7
    add-int/lit8 v4, v1, 0x3

    array-length v5, p0

    if-ge v4, v5, :cond_8

    aget-byte v5, p0, v1

    if-nez v5, :cond_8

    aget-byte v3, p0, v3

    if-ne v3, v8, :cond_8

    add-int/2addr v1, v9

    aget-byte v1, p0, v1

    if-nez v1, :cond_8

    aget-byte p0, p0, v4

    and-int/2addr p0, v2

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidXmlTagStartChar(I)Z

    move-result p0

    if-eqz p0, :cond_8

    move v0, v10

    goto :goto_3

    :cond_8
    nop

    :goto_3
    return v0

    :cond_9
    aget-byte v1, p0, v0

    if-nez v1, :cond_a

    aget-byte v1, p0, v10

    if-ne v1, v8, :cond_a

    aget-byte v1, p0, v9

    if-nez v1, :cond_a

    aget-byte v1, p0, v11

    and-int/2addr v1, v2

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidXmlTagStartChar(I)Z

    move-result v1

    if-eqz v1, :cond_a

    return v10

    :cond_a
    nop

    aget-byte v1, p0, v0

    and-int/2addr v1, v2

    const/16 v3, 0xef

    if-ne v1, v3, :cond_b

    aget-byte v1, p0, v10

    and-int/2addr v1, v2

    const/16 v3, 0xbb

    if-ne v1, v3, :cond_b

    aget-byte v1, p0, v9

    and-int/2addr v1, v2

    const/16 v3, 0xbf

    if-ne v1, v3, :cond_b

    goto :goto_4

    :cond_b
    move v11, v0

    :goto_4
    array-length v1, p0

    if-ge v11, v1, :cond_d

    aget-byte v1, p0, v11

    if-eq v1, v7, :cond_c

    aget-byte v1, p0, v11

    if-eq v1, v6, :cond_c

    aget-byte v1, p0, v11

    if-eq v1, v5, :cond_c

    aget-byte v1, p0, v11

    if-ne v1, v4, :cond_d

    :cond_c
    add-int/lit8 v11, v11, 0x1

    goto :goto_4

    :cond_d
    add-int/lit8 v1, v11, 0x1

    array-length v3, p0

    if-ge v1, v3, :cond_11

    aget-byte v3, p0, v11

    if-ne v3, v8, :cond_11

    aget-byte v1, p0, v1

    and-int/2addr v1, v2

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidXmlTagStartChar(I)Z

    move-result v1

    if-nez v1, :cond_e

    goto :goto_6

    :cond_e
    array-length v1, p0

    add-int/lit8 v3, v11, 0x20

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    nop

    :goto_5
    if-ge v11, v1, :cond_10

    aget-byte v3, p0, v11

    and-int/2addr v3, v2

    if-ge v3, v7, :cond_f

    if-eq v3, v6, :cond_f

    if-eq v3, v5, :cond_f

    if-eq v3, v4, :cond_f

    return v0

    :cond_f
    add-int/lit8 v11, v11, 0x1

    goto :goto_5

    :cond_10
    return v10

    :cond_11
    :goto_6
    return v0

    :cond_12
    :goto_7
    return v0
.end method

.method static looksLikePso([B)Z
    .locals 6

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    array-length v1, p0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_2

    aget-byte v1, p0, v0

    const/16 v2, 0x50

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-ne v1, v2, :cond_0

    aget-byte v1, p0, v5

    const/16 v2, 0x53

    if-ne v1, v2, :cond_0

    aget-byte v1, p0, v4

    const/16 v2, 0x49

    if-ne v1, v2, :cond_0

    aget-byte v1, p0, v3

    const/16 v2, 0x4e

    if-eq v1, v2, :cond_1

    :cond_0
    aget-byte v1, p0, v0

    const/16 v2, 0x52

    if-ne v1, v2, :cond_2

    aget-byte v1, p0, v5

    const/16 v2, 0x42

    if-ne v1, v2, :cond_2

    aget-byte v1, p0, v4

    const/16 v2, 0x46

    if-ne v1, v2, :cond_2

    aget-byte p0, p0, v3

    const/16 v1, 0x30

    if-ne p0, v1, :cond_2

    :cond_1
    move v0, v5

    :cond_2
    return v0
.end method

.method private static maybeCollectContentXmlEntry(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII[Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII[",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p6

    move-object/from16 v1, p12

    mul-int/lit8 v2, p10, 0x10

    invoke-static {v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v4, v2, 0x4

    invoke-static {v0, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v4

    const v5, 0x7fffff00

    if-eq v4, v5, :cond_5

    if-gez v4, :cond_0

    goto :goto_2

    :cond_0
    const v5, 0xffff

    and-int v6, v3, v5

    shl-int v6, v6, p8

    move-object/from16 v7, p7

    invoke-static {v7, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v6

    const-string v7, "content.xml"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_1

    return-object v1

    :cond_1
    ushr-int/lit8 v3, v3, 0x10

    and-int/2addr v3, v5

    and-int/lit16 v5, v4, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int v11, v3, v5

    ushr-int/lit8 v3, v4, 0x8

    const v4, 0x7fffff

    and-int/2addr v3, v4

    int-to-long v3, v3

    const-wide/16 v7, 0x200

    mul-long/2addr v3, v7

    add-long v9, p2, v3

    add-int/lit8 v3, v2, 0x8

    invoke-static {v0, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v12

    add-int/lit8 v2, v2, 0xc

    invoke-static {v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    move/from16 v16, v0

    add-long v13, p2, p4

    move-object/from16 v7, p0

    move-object/from16 v8, p1

    move/from16 v15, p9

    move-object/from16 v17, v6

    invoke-static/range {v7 .. v17}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    move-object/from16 v2, p11

    invoke-static {v0, v1, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->parseContentXmlFileTargets(Ljava/lang/String;Ljava/util/Set;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    return-object v0

    :cond_4
    :goto_1
    return-object v1

    :cond_5
    :goto_2
    return-object v1
.end method

.method static varargs parseContentXmlFileTargets(Ljava/lang/String;Ljava/util/Set;[Ljava/lang/String;)Ljava/util/Set;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;[",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    if-eqz p2, :cond_b

    array-length v0, p2

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    const-string v0, "<!--"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->XML_COMMENT_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->CONTENT_ITEM_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_a

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->CONTENT_FILETYPE_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-nez v3, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    nop

    array-length v3, p2

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    if-ge v5, v3, :cond_4

    aget-object v6, p2, v5

    if-eqz v6, :cond_3

    invoke-virtual {v6, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    nop

    move v4, v0

    goto :goto_2

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_4
    :goto_2
    if-nez v4, :cond_5

    goto :goto_0

    :cond_5
    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->CONTENT_FILENAME_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_0

    :cond_6
    invoke-virtual {v1, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_7

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    :cond_7
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "content.xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "setup2.xml"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    if-nez p1, :cond_8

    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    :cond_8
    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_9
    goto/16 :goto_0

    :cond_a
    return-object p1

    :cond_b
    :goto_3
    return-object p1
.end method

.method private static parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;ZILjava/util/Set;Ljava/util/Map;)Z
    .locals 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "ZI",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)Z"
        }
    .end annotation

    move-object/from16 v1, p1

    move-wide/from16 v4, p4

    move/from16 v14, p9

    const/4 v0, 0x5

    const/4 v12, 0x0

    if-gt v14, v0, :cond_c

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-ltz v0, :cond_c

    const-wide/16 v2, 0x20

    cmp-long v0, v4, v2

    if-gez v0, :cond_0

    move/from16 v18, v12

    goto/16 :goto_4

    :cond_0
    const/16 v0, 0x10

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {v1, v2, v12, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, v0, :cond_1

    return v12

    :cond_1
    invoke-static {v2, v12}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v8

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {v2, v7}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v16

    const v2, 0x52504637

    if-ne v0, v2, :cond_b

    const/4 v13, 0x1

    if-lt v8, v13, :cond_b

    const v0, 0x30d40

    if-gt v8, v0, :cond_b

    if-lt v6, v13, :cond_b

    const/high16 v0, 0x2000000

    if-le v6, v0, :cond_2

    move/from16 v18, v12

    goto/16 :goto_2

    :cond_2
    invoke-static/range {v16 .. v16}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isSupportedEncryption(I)Z

    move-result v0

    if-nez v0, :cond_3

    return v12

    :cond_3
    int-to-long v9, v8

    const-wide/16 v17, 0x10

    mul-long v9, v9, v17

    add-long v17, v9, v17

    int-to-long v13, v6

    add-long v17, v17, v13

    cmp-long v0, v17, v4

    if-lez v0, :cond_4

    return v12

    :cond_4
    long-to-int v0, v9

    new-array v2, v0, [B

    new-array v7, v6, [B

    invoke-static {v1, v2, v12, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v9

    if-ge v9, v0, :cond_5

    return v12

    :cond_5
    invoke-static {v1, v7, v12, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v0

    if-ge v0, v6, :cond_6

    return v12

    :cond_6
    long-to-int v0, v4

    move-object/from16 v15, p0

    move-object/from16 v19, p6

    move/from16 v20, v0

    move-object/from16 v17, v2

    move-object/from16 v18, v7

    invoke-static/range {v15 .. v20}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptRpfTocTables(Landroid/content/Context;I[B[BLjava/lang/String;I)I

    move-result v10

    if-gez v10, :cond_7

    return v12

    :cond_7
    move v9, v12

    :goto_0
    ushr-int v0, v6, v9

    const/high16 v2, 0x10000

    if-le v0, v2, :cond_8

    if-ge v9, v3, :cond_8

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_8
    nop

    if-nez p8, :cond_9

    if-nez p9, :cond_9

    const-string v0, "WEAPONINFO_FILE"

    const-string v2, "WEAPONINFO_FILE_PATCH"

    const-string v3, "WEAPON_SHOP_INFO_METADATA_FILE"

    filled-new-array {v0, v2, v3}, [Ljava/lang/String;

    move-result-object v11

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    move-object/from16 v6, v17

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->extractContentXmlTargetsFromToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v11

    if-eqz v11, :cond_a

    invoke-interface {v11}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    move-object v15, v11

    goto :goto_1

    :cond_9
    move-object/from16 v6, v17

    :cond_a
    move-object/from16 v15, p10

    :goto_1
    new-array v0, v8, [Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v13, v10

    const/4 v10, 0x0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v11, p7

    move/from16 v14, p9

    move-object/from16 v17, p11

    move-object/from16 v16, v0

    move/from16 v18, v12

    const/16 v21, 0x1

    move-object/from16 v0, p0

    move/from16 v12, p8

    :try_start_1
    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/WeaponAddOnScanner;->walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;ZIILjava/util/Set;[ZLjava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v21

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_b
    move/from16 v18, v12

    :goto_2
    return v18

    :catchall_1
    move-exception v0

    move/from16 v18, v12

    :goto_3
    return v18

    :cond_c
    move/from16 v18, v12

    :goto_4
    return v18
.end method

.method static readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B
    .locals 8

    if-lez p4, :cond_0

    move v2, p4

    goto :goto_0

    :cond_0
    move v2, p5

    :goto_0
    const/4 v6, 0x0

    if-lez v2, :cond_f

    const/high16 v7, 0x1000000

    if-gt v2, v7, :cond_f

    if-le p5, v7, :cond_1

    goto/16 :goto_4

    :cond_1
    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-ltz v0, :cond_e

    int-to-long v0, v2

    add-long/2addr v0, p2

    cmp-long v0, v0, p6

    if-lez v0, :cond_2

    goto/16 :goto_3

    :cond_2
    :try_start_0
    new-array v1, v2, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 p2, 0x0

    invoke-static {p1, v1, p2, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result p1

    if-ge p1, v2, :cond_3

    return-object v6

    :cond_3
    if-eqz p9, :cond_5

    if-eqz p8, :cond_4

    move-object v0, p0

    move v5, p5

    move/from16 v3, p8

    move-object/from16 v4, p10

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptPayloadInPlace(Landroid/content/Context;[BIILjava/lang/String;I)Z

    move-result p0

    if-nez p0, :cond_5

    return-object v6

    :cond_4
    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePlainXml([B)Z

    move-result p1

    if-nez p1, :cond_5

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePso([B)Z

    move-result p1

    if-nez p1, :cond_5

    move-object/from16 v4, p10

    invoke-static {p0, v1, v2, v4, p5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->tryDecryptNg(Landroid/content/Context;[BILjava/lang/String;I)Z

    :cond_5
    if-lez p4, :cond_d

    if-ne p4, p5, :cond_7

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePlainXml([B)Z

    move-result p0

    if-nez p0, :cond_6

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePso([B)Z

    move-result p0

    if-eqz p0, :cond_7

    :cond_6
    return-object v1

    :cond_7
    new-instance p0, Ljava/util/zip/Inflater;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Ljava/util/zip/Inflater;-><init>(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, v1}, Ljava/util/zip/Inflater;->setInput([B)V

    new-instance p1, Ljava/io/ByteArrayOutputStream;

    const/16 p3, 0x400

    invoke-static {p5, p3}, Ljava/lang/Math;->max(II)I

    move-result p3

    invoke-static {p3, v7}, Ljava/lang/Math;->min(II)I

    move-result p3

    invoke-direct {p1, p3}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p3, 0x2000

    new-array p3, p3, [B

    move p4, p2

    :goto_1
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->finished()Z

    move-result p5

    if-nez p5, :cond_9

    if-ge p4, v7, :cond_9

    invoke-virtual {p0, p3}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result p5

    if-gtz p5, :cond_8

    goto :goto_2

    :cond_8
    invoke-virtual {p1, p3, p2, p5}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr p4, p5

    goto :goto_1

    :cond_9
    :goto_2
    if-lez p4, :cond_a

    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->end()V

    return-object p1

    :catchall_0
    move-exception v0

    :cond_a
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->end()V

    nop

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePlainXml([B)Z

    move-result p0

    if-nez p0, :cond_b

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePso([B)Z

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p0, :cond_c

    :cond_b
    move-object v6, v1

    :cond_c
    return-object v6

    :cond_d
    return-object v1

    :catchall_1
    move-exception v0

    return-object v6

    :cond_e
    :goto_3
    return-object v6

    :cond_f
    :goto_4
    return-object v6
.end method

.method static readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJZLjava/lang/String;)[B
    .locals 11

    nop

    nop

    move/from16 v9, p8

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move v4, p4

    move/from16 v5, p5

    move-wide/from16 v6, p6

    move/from16 v8, p8

    move-object/from16 v10, p9

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object p0

    return-object p0
.end method

.method static readCString([BI)Ljava/lang/String;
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

.method static readFully(Ljava/io/RandomAccessFile;[BII)I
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

    invoke-static {v2, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readSmallTextFile(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->PREF_PATH_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->unescapeXml(Ljava/lang/String;)Ljava/lang/String;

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

.method static readLeInt([BI)I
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

.method static readManifestInfo(Landroid/content/Context;)Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;
    .locals 10

    new-instance v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;

    invoke-direct {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;-><init>()V

    nop

    const/4 v1, 0x0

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
    iget-wide v3, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->lastModified:J

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    xor-long/2addr v3, v5

    iput-wide v3, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->lastModified:J

    iget-wide v3, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->fileLength:J

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    add-long/2addr v3, v5

    iput-wide v3, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->fileLength:J

    const/high16 v3, 0x400000

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readSmallTextFile(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto/16 :goto_a

    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnScanner;->MANIFEST_GAME_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    :goto_3
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-virtual {v4, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_4

    iget-object v6, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->gameFolders:Ljava/util/LinkedHashSet;

    invoke-virtual {v6, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    goto :goto_3

    :cond_5
    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnScanner;->MANIFEST_PACK_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    :goto_4
    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    if-eqz v5, :cond_8

    sget-object v5, Lcom/d4trainer/plus/WeaponAddOnScanner;->QUOTED_STR_PAT:Ljava/util/regex/Pattern;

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

    invoke-static {v7}, Lcom/d4trainer/plus/WeaponAddOnScanner;->unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_6

    iget-object v8, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->dlcPackNames:Ljava/util/Set;

    invoke-interface {v8, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_6
    goto :goto_5

    :cond_7
    goto :goto_4

    :cond_8
    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnScanner;->MANIFEST_FILES_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    :goto_6
    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_d

    sget-object v4, Lcom/d4trainer/plus/WeaponAddOnScanner;->QUOTED_STR_PAT:Ljava/util/regex/Pattern;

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

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->unescapeJsonString(Ljava/lang/String;)Ljava/lang/String;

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

    iget-object v5, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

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

    iget-object v8, v0, Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;->directDlcFiles:Ljava/util/LinkedHashSet;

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

.method static readSmallBytes(Ljava/io/File;I)[B
    .locals 3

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

    :goto_0
    if-ge v1, p0, :cond_1

    sub-int v2, p0, v1

    invoke-virtual {v0, p1, v1, v2}, Ljava/io/FileInputStream;->read([BII)I

    move-result v2

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v1, v2

    goto :goto_0

    :cond_1
    :goto_1
    if-ne v1, p0, :cond_2

    goto :goto_2

    :cond_2
    invoke-static {p1, v1}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_2
    :try_start_2
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return-object p1

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    const/4 p0, 0x0

    return-object p0
.end method

.method private static readSmallTextFile(Ljava/io/File;I)Ljava/lang/String;
    .locals 1

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readSmallBytes(Ljava/io/File;I)[B

    move-result-object p0

    if-eqz p0, :cond_0

    new-instance p1, Ljava/lang/String;

    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, p0, v0}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return-object p1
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
    invoke-static {p0, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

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

.method private static runFullScanWorker(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/WeaponAddOnScanner$4;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/WeaponAddOnScanner$4;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static scanAllAddOnWeapons(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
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

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    iget-object v3, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->packName:Ljava/lang/String;

    invoke-static {p0, v5, v3, v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->inspectWeaponRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/util/Map;)V

    goto :goto_0

    :cond_2
    invoke-static {v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModdedUpdateRpfs(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {p0, v3, v5, v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->inspectWeaponRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_3
    goto :goto_1

    :cond_4
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->scanLooseWeaponMetas(Ljava/io/File;Ljava/lang/String;ILjava/util/Map;)V

    goto :goto_2

    :cond_5
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance p1, Lcom/d4trainer/plus/WeaponAddOnScanner$5;

    invoke-direct {p1}, Lcom/d4trainer/plus/WeaponAddOnScanner$5;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0
.end method

.method public static scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/WeaponAddOnScanner$ScanCallback;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p2, :cond_1

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    sget-boolean p2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sScanning:Z

    const/4 v1, 0x1

    if-eqz p2, :cond_3

    if-eqz p1, :cond_2

    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingForceRescan:Z

    :cond_2
    monitor-exit v0

    return-void

    :cond_3
    if-nez p1, :cond_5

    sget-object p1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sCachedWeapons:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sget-wide v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sLastSigCheckMs:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0xbb8

    cmp-long p1, p1, v2

    if-gez p1, :cond_4

    sget-object p0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    monitor-exit v0

    return-void

    :cond_4
    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sScanning:Z

    nop

    goto :goto_0

    :cond_5
    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sScanning:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/plus/WeaponAddOnScanner;->sPendingForceRescan:Z

    nop

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_6

    sget-object p1, Lcom/d4trainer/plus/WeaponAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/d4trainer/plus/WeaponAddOnScanner$3;

    invoke-direct {p2, p0}, Lcom/d4trainer/plus/WeaponAddOnScanner$3;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_6
    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static scanLooseWeaponMetas(Ljava/io/File;Ljava/lang/String;ILjava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v0, 0x5

    if-le p2, v0, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_8

    aget-object v2, p0, v1

    if-nez v2, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "dlcpacks"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    if-nez p2, :cond_4

    goto :goto_1

    :cond_4
    move-object v3, p1

    :goto_1
    add-int/lit8 v4, p2, 0x1

    invoke-static {v2, v3, v4, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->scanLooseWeaponMetas(Ljava/io/File;Ljava/lang/String;ILjava/util/Map;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x10

    cmp-long v3, v5, v7

    if-lez v3, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x1000000

    cmp-long v3, v5, v7

    if-gtz v3, :cond_6

    invoke-static {v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isWeaponMetaFilename(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    const/high16 v3, 0x1000000

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readSmallBytes(Ljava/io/File;I)[B

    move-result-object v2

    if-eqz v2, :cond_7

    invoke-static {v2, v4, p1, p3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->extractWeaponsFromMetaBytes([BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_3

    :cond_6
    :goto_2
    nop

    :cond_7
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    return-void

    :cond_9
    :goto_4
    return-void
.end method

.method private static shouldSkipNestedRpfForWeaponScan(Ljava/lang/String;)Z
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

    if-nez v1, :cond_1

    return v3

    :cond_1
    const-string v1, "weapons.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "weapon_camos.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "vehicles.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "vehiclemods"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_mods.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "peds.rpf"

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

    const-string v1, "stream.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "sfx"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "radio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "anim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    move v0, v3

    :cond_3
    return v0
.end method

.method static tryDecryptAes(Landroid/content/Context;[BII)Z
    .locals 9

    const/4 v1, 0x0

    if-eqz p1, :cond_7

    if-lez p2, :cond_7

    if-gtz p3, :cond_0

    goto :goto_3

    :cond_0
    and-int/lit8 p2, p2, -0x10

    const/4 v0, 0x1

    if-gtz p2, :cond_1

    return v0

    :cond_1
    :try_start_0
    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sAesKey:[B

    if-nez v2, :cond_2

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->readAesKeyFromContext(Landroid/content/Context;)[B

    move-result-object v2

    if-eqz v2, :cond_2

    sput-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sAesKey:[B

    :cond_2
    if-eqz v2, :cond_6

    array-length p0, v2

    const/16 v3, 0x20

    if-eq p0, v3, :cond_3

    goto :goto_2

    :cond_3
    const-string p0, "AES/ECB/NoPadding"

    invoke-static {p0}, Ljavax/crypto/Cipher;->getInstance(Ljava/lang/String;)Ljavax/crypto/Cipher;

    move-result-object v3

    new-instance p0, Ljavax/crypto/spec/SecretKeySpec;

    const-string v4, "AES"

    invoke-direct {p0, v2, v4}, Ljavax/crypto/spec/SecretKeySpec;-><init>([BLjava/lang/String;)V

    const/4 v2, 0x2

    invoke-virtual {v3, v2, p0}, Ljavax/crypto/Cipher;->init(ILjava/security/Key;)V

    const/high16 p0, 0x10000

    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    new-array v7, p0, [B

    move v2, v1

    :goto_0
    if-ge v2, p3, :cond_5

    move v5, v1

    :goto_1
    if-ge v5, p2, :cond_4

    sub-int v4, p2, v5

    invoke-static {p0, v4}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v8, 0x0

    move-object v4, p1

    invoke-virtual/range {v3 .. v8}, Ljavax/crypto/Cipher;->doFinal([BII[BI)I

    invoke-static {v7, v1, v4, v5, v6}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/2addr v5, v6

    move-object p1, v4

    goto :goto_1

    :cond_4
    move-object v4, p1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return v0

    :cond_6
    :goto_2
    return v1

    :catchall_0
    move-exception v0

    return v1

    :cond_7
    :goto_3
    return v1
.end method

.method static tryDecryptNg(Landroid/content/Context;[BILjava/lang/String;I)Z
    .locals 8

    const-class v0, [B

    const/4 v1, 0x0

    :try_start_0
    sget-boolean v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sNgInitDone:Z

    const/4 v3, 0x1

    if-nez v2, :cond_0

    sput-boolean v3, Lcom/d4trainer/plus/WeaponAddOnScanner;->sNgInitDone:Z

    const-string v2, "com.thegwchr.fuzzy.ModsRpf7"

    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v2

    const-string v4, "decryptNgInPlace"

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    const-class v6, Ljava/lang/String;

    sget-object v7, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    filled-new-array {v0, v5, v6, v7, v0}, [Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Method;->setAccessible(Z)V

    sput-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sDecryptNgMethod:Ljava/lang/reflect/Method;

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/WeaponAddOnScanner;->sDecryptNgMethod:Ljava/lang/reflect/Method;

    if-nez v0, :cond_1

    return v1

    :cond_1
    sget-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sTfitBlob:[B

    if-nez v2, :cond_2

    if-eqz p0, :cond_2

    invoke-static {p0}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->readFromContext(Landroid/content/Context;)[B

    move-result-object v2

    if-eqz v2, :cond_2

    sput-object v2, Lcom/d4trainer/plus/WeaponAddOnScanner;->sTfitBlob:[B

    :cond_2
    if-nez v2, :cond_3

    return v1

    :cond_3
    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    filled-new-array {p1, p0, p3, p2, v2}, [Ljava/lang/Object;

    move-result-object p0

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p0}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v3

    :catchall_0
    move-exception p0

    return v1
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

.method private static walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;ZIILjava/util/Set;[ZLjava/util/Map;)V
    .locals 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII",
            "Ljava/lang/String;",
            "ZII",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;[Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$AddOnWeapon;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v0, p10

    if-ltz v0, :cond_15

    if-ge v0, v8, :cond_15

    aget-boolean v1, p16, v0

    if-eqz v1, :cond_0

    goto/16 :goto_7

    :cond_0
    const/16 v18, 0x1

    aput-boolean v18, p16, v0

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v1, v0, 0x4

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    add-int/lit8 v2, v0, 0x8

    invoke-static {v6, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    add-int/lit8 v0, v0, 0xc

    invoke-static {v6, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const v3, 0x7fffff00

    if-eq v1, v3, :cond_1

    return-void

    :cond_1
    nop

    nop

    if-ltz v2, :cond_14

    if-lez v0, :cond_14

    add-int/2addr v0, v2

    if-le v0, v8, :cond_2

    goto/16 :goto_6

    :cond_2
    move v10, v2

    :goto_0
    if-ge v10, v0, :cond_13

    mul-int/lit8 v1, v10, 0x10

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    add-int/lit8 v4, v1, 0x4

    invoke-static {v6, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v4

    add-int/lit8 v5, v1, 0x8

    invoke-static {v6, v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v5

    add-int/lit8 v1, v1, 0xc

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    const v9, 0xffff

    if-ne v4, v3, :cond_4

    and-int v1, v2, v9

    shl-int v1, v1, p9

    invoke-static {v7, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    if-eqz p12, :cond_3

    invoke-static {v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    move-object/from16 v15, p15

    move-object/from16 v11, p17

    move/from16 v30, v0

    move/from16 v31, v3

    move-object v12, v7

    move v13, v10

    move-object/from16 v7, p11

    goto/16 :goto_5

    :cond_3
    move-object/from16 v1, p1

    move-wide/from16 v4, p4

    move/from16 v9, p9

    move-object/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move-object/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move/from16 v30, v0

    move/from16 v31, v3

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/WeaponAddOnScanner;->walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/lang/String;ZIILjava/util/Set;[ZLjava/util/Map;)V

    move-object v12, v7

    move v13, v10

    move-object/from16 v7, p11

    move-object/from16 v11, p17

    goto/16 :goto_5

    :cond_4
    move/from16 v30, v0

    move/from16 v31, v3

    move-object v12, v7

    move v13, v10

    if-gez v4, :cond_5

    move-object/from16 v7, p11

    move-object/from16 v15, p15

    move-object/from16 v11, p17

    goto/16 :goto_5

    :cond_5
    and-int v0, v2, v9

    shl-int v0, v0, p9

    invoke-static {v12, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_6

    move-object/from16 v7, p11

    move-object/from16 v15, p15

    move-object/from16 v11, p17

    goto/16 :goto_5

    :cond_6
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    ushr-int/lit8 v2, v2, 0x10

    and-int/2addr v2, v9

    and-int/lit16 v3, v4, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int/2addr v2, v3

    ushr-int/lit8 v3, v4, 0x8

    const v4, 0x7fffff

    and-int/2addr v3, v4

    int-to-long v3, v3

    const-wide/16 v7, 0x200

    mul-long/2addr v3, v7

    add-long v21, p2, v3

    nop

    const/4 v3, 0x0

    if-eqz v1, :cond_7

    move/from16 v28, v18

    goto :goto_1

    :cond_7
    move/from16 v28, v3

    :goto_1
    const-string v1, ".rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_e

    if-nez p12, :cond_d

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->shouldSkipNestedRpfForWeaponScan(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    move-object/from16 v7, p11

    move-object/from16 v15, p15

    goto :goto_3

    :cond_8
    int-to-long v0, v5

    const-wide v7, 0xffffffffL

    and-long/2addr v0, v7

    int-to-long v9, v2

    and-long/2addr v7, v9

    const-wide/16 v9, 0x20

    cmp-long v4, v0, v9

    if-lez v4, :cond_9

    goto :goto_2

    :cond_9
    move-wide v0, v7

    :goto_2
    if-eqz v2, :cond_a

    if-ne v2, v5, :cond_b

    :cond_a
    move/from16 v3, v18

    :cond_b
    if-nez v28, :cond_c

    if-eqz v3, :cond_c

    cmp-long v2, v0, v9

    if-lez v2, :cond_c

    add-long v2, v21, v0

    add-long v4, p2, p4

    cmp-long v2, v2, v4

    if-gtz v2, :cond_c

    add-int/lit8 v9, p14, 0x1

    const/4 v8, 0x0

    move-object/from16 v7, p11

    move-object/from16 v10, p15

    move-object/from16 v11, p17

    move-wide v4, v0

    move-wide/from16 v2, v21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Ljava/lang/String;ZILjava/util/Set;Ljava/util/Map;)Z

    move-object v15, v10

    goto :goto_5

    :cond_c
    move-object/from16 v15, p15

    move-object/from16 v7, p11

    move-object/from16 v11, p17

    goto :goto_5

    :cond_d
    move-object/from16 v15, p15

    move-object/from16 v7, p11

    :goto_3
    move-object/from16 v11, p17

    goto :goto_5

    :cond_e
    move-object/from16 v15, p15

    if-eqz v15, :cond_f

    invoke-interface {v15, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    move/from16 v3, v18

    :cond_f
    if-nez v3, :cond_11

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isWeaponMetaFilename(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_4

    :cond_10
    move-object/from16 v7, p11

    move-object/from16 v11, p17

    goto :goto_5

    :cond_11
    :goto_4
    add-long v25, p2, p4

    move-object/from16 v19, p0

    move-object/from16 v20, p1

    move/from16 v27, p13

    move/from16 v23, v2

    move/from16 v24, v5

    move-object/from16 v29, v6

    invoke-static/range {v19 .. v29}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_12

    move-object/from16 v7, p11

    move-object/from16 v11, p17

    invoke-static {v1, v0, v7, v11}, Lcom/d4trainer/plus/WeaponAddOnScanner;->extractWeaponsFromMetaBytes([BLjava/lang/String;Ljava/lang/String;Ljava/util/Map;)V

    goto :goto_5

    :cond_12
    move-object/from16 v7, p11

    move-object/from16 v11, p17

    :goto_5
    add-int/lit8 v10, v13, 0x1

    move-object/from16 v6, p6

    move/from16 v8, p8

    move-object v7, v12

    move/from16 v0, v30

    move/from16 v3, v31

    goto/16 :goto_0

    :cond_13
    return-void

    :cond_14
    :goto_6
    return-void

    :cond_15
    :goto_7
    return-void
.end method
