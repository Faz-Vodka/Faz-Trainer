.class public final Lcom/d4trainer/plus/GameVersionDetector;
.super Ljava/lang/Object;
.source "GameVersionDetector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/GameVersionDetector$DetectResult;
    }
.end annotation


# static fields
.field private static final BASE_161_ANCHOR_DLCS:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final DLCPACKS_CANDIDATES:[[Ljava/lang/String;

.field public static final ENV_DATA_VER:Ljava/lang/String; = "GTAV_DATA_VERSION"

.field private static final FULL_BADGE_161:Ljava/lang/String; = "App v2.6 \u2022 Data: 1.61.1"

.field private static final FULL_BADGE_173:Ljava/lang/String; = "App v2.6 \u2022 Data: 1.73.0"

.field private static final FULL_BADGE_SAFE:Ljava/lang/String; = "App v2.6 \u2022 Data: Safe 1.61.1"

.field private static final HDR_BADGE_161:Ljava/lang/String; = "2.6 \u2022 1.61.1"

.field private static final HDR_BADGE_173:Ljava/lang/String; = "2.6 \u2022 1.73.0"

.field private static final HDR_BADGE_SAFE:Ljava/lang/String; = "2.6 \u2022 Safe 1.61.1"

.field public static final INTENT_EXTRA_DATA_VER:Ljava/lang/String; = "d4t_data_ver"

.field private static final MAGIC_RPF7_LE:I = 0x52504637

.field private static final OVERRIDE_FILE_NAME:Ljava/lang/String; = "d4t_ver_override.txt"

.field private static final POST_161_OFFICIAL_DLCS:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PREF_GAME_LOC:Ljava/lang/String; = "game-location"

.field private static final PREF_KEY_PATH:Ljava/lang/String; = "path"

.field public static final PREF_KEY_VER_OVR:Ljava/lang/String; = "gameDataVersion"

.field public static final PREF_LAUNCHER:Ljava/lang/String; = "launcher"

.field private static final STATE_FILE_NAME:Ljava/lang/String; = "d4t_data_version.state"

.field private static final STATE_SCHEMA_TAG:Ljava/lang/String; = "v4_script_veto"

.field private static final TAG:Ljava/lang/String; = "D4GameVer"

.field private static final UPD2_RPF_173_MIN_ENT:I = 0x479

.field private static final UPD_RPF_173_MIN_ENT:I = 0x5e2

.field public static final VERSION_1_61_1:I = 0x1

.field public static final VERSION_1_73_0:I = 0x2

.field public static final VERSION_UNKNOWN:I = 0x0

.field public static final VER_MASK_161:I = 0x1

.field public static final VER_MASK_173:I = 0x2

.field public static final VER_MASK_BOTH:I = 0x3

.field private static volatile sCachedGameDir:Ljava/lang/String;

.field private static volatile sCachedReason:Ljava/lang/String;

.field private static volatile sCachedVersion:I

.field private static volatile sHasExplicitDetection:Z

.field private static volatile sLastResumeProbeMs:J

.field private static volatile sLastWrittenDir:Ljava/lang/String;

.field private static volatile sLastWrittenVer:I

.field private static volatile sStateFileMtime:J


# direct methods
.method static bridge synthetic -$$Nest$sfgetsCachedVersion()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return v0
.end method

.method static constructor <clinit>()V
    .locals 25

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/GameVersionDetector;->POST_161_OFFICIAL_DLCS:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/GameVersionDetector;->BASE_161_ANCHOR_DLCS:Ljava/util/HashSet;

    const-string v23, "patch2025_02"

    const-string v24, "patch2025_02_g9ec"

    const-string v1, "mp2023_01"

    const-string v2, "mp2023_01_g9ec"

    const-string v3, "mp2023_02"

    const-string v4, "mp2023_02_g9ec"

    const-string v5, "mp2024_01"

    const-string v6, "mp2024_01_g9ec"

    const-string v7, "mp2024_02"

    const-string v8, "mp2024_02_g9ec"

    const-string v9, "mp2025_01"

    const-string v10, "mp2025_01_g9ec"

    const-string v11, "mp2025_02"

    const-string v12, "mp2025_02_g9ec"

    const-string v13, "patch2023_01"

    const-string v14, "patch2023_01_g9ec"

    const-string v15, "patch2023_02"

    const-string v16, "patch2023_02_g9ec"

    const-string v17, "patch2024_01"

    const-string v18, "patch2024_01_g9ec"

    const-string v19, "patch2024_02"

    const-string v20, "patch2024_02_g9ec"

    const-string v21, "patch2025_01"

    const-string v22, "patch2025_01_g9ec"

    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/16 v3, 0x18

    if-ge v2, v3, :cond_0

    aget-object v3, v0, v2

    sget-object v4, Lcom/d4trainer/plus/GameVersionDetector;->POST_161_OFFICIAL_DLCS:Ljava/util/HashSet;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    const-string v11, "patchday26ng"

    const-string v12, "patchday25ng"

    const-string v3, "mpsum2"

    const-string v4, "mpsum2_g9ec"

    const-string v5, "mpsecurity"

    const-string v6, "mptuner"

    const-string v7, "mpheist4"

    const-string v8, "mpsum"

    const-string v9, "mpvinewood"

    const-string v10, "patchday27ng"

    filled-new-array/range {v3 .. v12}, [Ljava/lang/String;

    move-result-object v0

    move v2, v1

    :goto_1
    const/16 v3, 0xa

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    sget-object v4, Lcom/d4trainer/plus/GameVersionDetector;->BASE_161_ANCHOR_DLCS:Ljava/util/HashSet;

    invoke-virtual {v4, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    const-string v0, "update"

    const-string v2, "x64"

    const-string v3, "dlcpacks"

    filled-new-array {v0, v2, v3}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "android"

    filled-new-array {v0, v5, v3}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v5, v3}, [Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v0, v2, v5, v3}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GameVersionDetector;->DLCPACKS_CANDIDATES:[[Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const-string v2, ""

    sput-object v2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    sput-object v2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    sput-boolean v1, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/GameVersionDetector;->sLastResumeProbeMs:J

    sput v0, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenVer:I

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenDir:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static buildGameLaunchIntent(Landroid/content/Context;)Landroid/content/Intent;
    .locals 3

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/GameVersionDetector;->detectAndPersist(Landroid/content/Context;Ljava/io/File;Z)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-class v1, Lcom/thegwchr/fuzzy/GTAVNativeActivity;

    goto :goto_0

    :cond_0
    const-class v1, Lcom/d4trainer/plus/GTAVNativeActivity161;

    :goto_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "d4t_data_ver"

    invoke-virtual {v2, p0, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object v2
.end method

.method public static checkStateFileChanged(Landroid/content/Context;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "d4t_data_version.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    sget-wide v4, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    cmp-long p0, v2, v4

    if-nez p0, :cond_2

    sget p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    if-ltz p0, :cond_2

    return v0

    :cond_2
    sget p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v4, 0x0

    invoke-static {v1, v4}, Lcom/d4trainer/plus/GameVersionDetector;->readStateFileDirect(Ljava/io/File;Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_4

    sput-wide v2, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    sput v1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v2, 0x1

    sput-boolean v2, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    if-ltz p0, :cond_3

    if-eq v1, p0, :cond_3

    move v0, v2

    :cond_3
    return v0

    :cond_4
    return v0
.end method

.method public static detectAndPersist(Landroid/content/Context;Ljava/io/File;Z)I
    .locals 9

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, ""

    :goto_1
    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getManualOverride(Landroid/content/Context;)I

    move-result v1

    const-string v2, " | dir="

    const-string v3, "D4GameVer"

    const/4 v4, 0x1

    if-eq v1, v4, :cond_5

    const/4 v5, 0x2

    if-ne v1, v5, :cond_3

    goto/16 :goto_2

    :cond_3
    if-nez p2, :cond_4

    sget-boolean p2, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    if-eqz p2, :cond_4

    sget p2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    if-ltz p2, :cond_4

    sget-object p2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4

    sget p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return p0

    :cond_4
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v5

    invoke-static {p1}, Lcom/d4trainer/plus/GameVersionDetector;->runMultiSignalDetection(Ljava/io/File;)Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    move-result-object p1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v5

    const-wide/32 v5, 0xf4240

    div-long/2addr v7, v5

    iget p2, p1, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->version:I

    sput p2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    sput-object v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    iget-object p2, p1, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->summary:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, " ("

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "ms)"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    sput-object p2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    sput-boolean v4, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    iget p2, p1, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->version:I

    sget-object v1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    invoke-static {p0, p2, v0, v1}, Lcom/d4trainer/plus/GameVersionDetector;->writeStateFileAtomic(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    iget p0, p1, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->version:I

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->versionToLabel(I)Ljava/lang/String;

    move-result-object p0

    sget-object p2, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Detected data version="

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " | "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget p0, p1, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;->version:I

    return p0

    :cond_5
    :goto_2
    sput v1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    sput-object v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->versionToLabel(I)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "manual-"

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    sput-boolean v4, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    sget-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    invoke-static {p0, v1, v0, p1}, Lcom/d4trainer/plus/GameVersionDetector;->writeStateFileAtomic(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->versionToLabel(I)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Manual data version override="

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v3, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v1
.end method

.method private static findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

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

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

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

.method public static getActiveVersionMask(Landroid/content/Context;)I
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->is173(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x2

    goto :goto_0

    :cond_0
    const/4 p0, 0x1

    :goto_0
    return p0
.end method

.method public static getBodyguardLibName()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "d4bodyguard"

    goto :goto_0

    :cond_0
    const-string v0, "d4bodyguard161"

    :goto_0
    return-object v0
.end method

.method public static getCachedVersion()I
    .locals 1

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return v0
.end method

.method private static getCachedVersionOrSafe()I
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    :goto_0
    return v1
.end method

.method public static getDetectedVersion(Landroid/content/Context;)I
    .locals 5

    if-eqz p0, :cond_5

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "d4t_data_version.state"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    sget-wide v3, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    sget v3, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    if-gez v3, :cond_0

    goto :goto_0

    :cond_0
    sget p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return p0

    :cond_1
    :goto_0
    const/4 v3, 0x0

    invoke-static {v0, v3}, Lcom/d4trainer/plus/GameVersionDetector;->readStateFileDirect(Ljava/io/File;Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_2

    sput-wide v1, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    sput v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 p0, 0x1

    sput-boolean p0, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    return v0

    :cond_2
    nop

    :cond_3
    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    if-ltz v0, :cond_4

    sget p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return p0

    :cond_4
    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/GameVersionDetector;->detectAndPersist(Landroid/content/Context;Ljava/io/File;Z)I

    move-result p0

    return p0

    :cond_5
    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getCachedVersionOrSafe()I

    move-result p0

    return p0
.end method

.method public static getDiagnosticSummary()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    return-object v0
.end method

.method public static getEngineApkEntry(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getEngineLibName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "lib/arm64-v8a/lib"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".so"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getEngineLibName(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getCachedVersion()I

    move-result p0

    :goto_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "gtav"

    goto :goto_1

    :cond_1
    const-string p0, "gt61"

    :goto_1
    return-object p0
.end method

.method public static getEnvVersionString(Landroid/content/Context;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->is173(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, "1.73.0"

    goto :goto_0

    :cond_0
    const-string p0, "1.61.1"

    :goto_0
    return-object p0
.end method

.method public static getFastCachedOrStateVersion(Landroid/content/Context;)I
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    if-ltz v0, :cond_0

    sget p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return p0

    :cond_0
    if-eqz p0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v1, "d4t_data_version.state"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 p0, 0x0

    invoke-static {v0, p0}, Lcom/d4trainer/plus/GameVersionDetector;->readStateFileDirect(Ljava/io/File;Ljava/lang/String;)I

    move-result p0

    if-ltz p0, :cond_1

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    sput-wide v0, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    sput p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method public static getHeaderBadgeCached()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "2.6 \u2022 1.73.0"

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "2.6 \u2022 1.61.1"

    return-object v0

    :cond_1
    const-string v0, "2.6 \u2022 Safe 1.61.1"

    return-object v0
.end method

.method public static getManualOverride(Landroid/content/Context;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    :try_start_0
    const-string v1, "launcher"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v2, "gameDataVersion"

    const-string v3, ""

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->parseManualOverride(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_1

    return v1

    :catchall_0
    move-exception v1

    :cond_1
    nop

    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "d4t_ver_override.txt"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_3

    new-instance p0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/FileReader;

    invoke-direct {v2, v1}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {p0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->parseManualOverride(Ljava/lang/String;)I

    move-result v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v1, :cond_2

    :try_start_3
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V

    return v1

    :cond_2
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {p0}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_0

    :catchall_2
    move-exception p0

    :try_start_5
    invoke-virtual {v1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception p0

    :cond_3
    :goto_1
    nop

    return v0
.end method

.method public static getShortDataLabel(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const-string p0, "1.73.0"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "1.61.1"

    return-object p0

    :cond_1
    const-string p0, "Safe 1.61.1"

    return-object p0
.end method

.method public static getStatusBadgeText(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getShortDataLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "App v2.6 \u2022 Data: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getStatusBadgeTextCached()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "App v2.6 \u2022 Data: 1.73.0"

    return-object v0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    const-string v0, "App v2.6 \u2022 Data: 1.61.1"

    return-object v0

    :cond_1
    const-string v0, "App v2.6 \u2022 Data: Safe 1.61.1"

    return-object v0
.end method

.method public static getTrainerLibName()Ljava/lang/String;
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const-string v0, "d4trainer"

    goto :goto_0

    :cond_0
    const-string v0, "d4trainer161"

    :goto_0
    return-object v0
.end method

.method private static hasValidRpf7Magic(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x10

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto :goto_2

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 p0, 0x4

    :try_start_1
    new-array v2, p0, [B

    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v3, p0, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v0

    :cond_1
    :try_start_3
    invoke-static {v2, v0}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const v2, 0x52504637

    if-ne p0, v2, :cond_2

    const/4 p0, 0x1

    goto :goto_0

    :cond_2
    move p0, v0

    :goto_0
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return p0

    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    return v0

    :cond_3
    :goto_2
    return v0
.end method

.method public static initForGameProcess(Landroid/app/Activity;Ljava/lang/String;)I
    .locals 5

    if-nez p0, :cond_0

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getCachedVersionOrSafe()I

    move-result p0

    return p0

    :cond_0
    instance-of v0, p0, Lcom/d4trainer/plus/GTAVNativeActivity161;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    :goto_0
    nop

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_3
    const-string p1, ""

    :cond_4
    :goto_1
    sput v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    sput-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    if-ne v0, v1, :cond_5

    const-string p1, "activity-161"

    goto :goto_2

    :cond_5
    const-string p1, "activity-173"

    :goto_2
    sput-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    sput-boolean v1, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    sget-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    sget-object v1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    invoke-static {p0, v0, p1, v1}, Lcom/d4trainer/plus/GameVersionDetector;->writeStateFileAtomic(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v0}, Lcom/d4trainer/plus/GameVersionDetector;->versionToLabel(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getEngineLibName(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getTrainerLibName()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->getBodyguardLibName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "initForGameProcess -> "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, " (engine="

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", trainer="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ", bg="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "D4GameVer"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static is161(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static is173(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static is173Cached()Z
    .locals 2

    sget v0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static onGameFolderChanged(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v0

    :goto_0
    const/4 p1, 0x1

    invoke-static {p0, v0, p1}, Lcom/d4trainer/plus/GameVersionDetector;->detectAndPersist(Landroid/content/Context;Ljava/io/File;Z)I

    invoke-static {}, Lcom/d4trainer/plus/PedCatalog;->resetVersionCache()V

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherUiTheme;->refreshDataVersionBadge(Landroid/content/Context;)V

    return-void
.end method

.method public static onLauncherResumeAsync(Landroid/content/Context;)V
    .locals 6

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/d4trainer/plus/GameVersionDetector;->sLastResumeProbeMs:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x7d0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    return-void

    :cond_1
    sput-wide v0, Lcom/d4trainer/plus/GameVersionDetector;->sLastResumeProbeMs:J

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/d4trainer/plus/GameVersionDetector$1;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/GameVersionDetector$1;-><init>(Landroid/content/Context;)V

    const-string p0, "d4t-ver-probe"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setPriority(I)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static onManualVersionOptionChanged(Landroid/content/Context;Ljava/lang/String;)V
    .locals 3

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    const-string v2, "d4t_ver_override.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const-string p1, ""

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/io/FileOutputStream;

    invoke-direct {v1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception p1

    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p1

    :cond_3
    :goto_2
    nop

    const/4 p1, -0x1

    sput p1, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenVer:I

    const/4 p1, 0x0

    sput-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenDir:Ljava/lang/String;

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/GameVersionDetector;->detectAndPersist(Landroid/content/Context;Ljava/io/File;Z)I

    invoke-static {}, Lcom/d4trainer/plus/PedCatalog;->resetVersionCache()V

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherUiTheme;->refreshDataVersionBadge(Landroid/content/Context;)V

    return-void
.end method

.method public static parseManualOverride(Ljava/lang/String;)I
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const-string v1, "1.61.1"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "161"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "1.73.0"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "173"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    const/4 p0, 0x2

    return p0

    :cond_4
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method private static probeUnencryptedUpdateRpfNames(Ljava/io/File;)I
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_1b

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_1b

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x40

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto/16 :goto_b

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 p0, 0x10

    :try_start_1
    new-array v2, p0, [B

    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v3, p0, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v0

    :cond_1
    :try_start_3
    invoke-static {v2, v0}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const v3, 0x52504637

    if-eq p0, v3, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return v0

    :cond_2
    const/4 p0, 0x4

    :try_start_5
    invoke-static {v2, p0}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result p0

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result v3

    const/16 v4, 0xc

    invoke-static {v2, v4}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result v2

    const v4, 0x4e45504f    # 8.2759366E8f

    const/4 v5, 0x1

    if-eq v2, v4, :cond_4

    if-eqz v2, :cond_4

    const v4, 0xfffffff

    if-ne v2, v4, :cond_3

    goto :goto_0

    :cond_3
    move v2, v0

    goto :goto_1

    :cond_4
    :goto_0
    move v2, v5

    :goto_1
    if-eqz v2, :cond_1a

    if-lez p0, :cond_1a

    const v2, 0x493e0

    if-gt p0, v2, :cond_1a

    if-lez v3, :cond_1a

    const/high16 v2, 0x200000

    if-le v3, v2, :cond_5

    goto/16 :goto_8

    :cond_5
    int-to-long v6, p0

    const-wide/16 v8, 0x10

    mul-long/2addr v6, v8

    nop

    :goto_2
    const-wide/16 v8, 0x0

    cmp-long p0, v6, v8

    if-lez p0, :cond_7

    invoke-virtual {v1, v6, v7}, Ljava/io/FileInputStream;->skip(J)J

    move-result-wide v10
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    cmp-long p0, v10, v8

    if-gtz p0, :cond_6

    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    return v0

    :cond_6
    sub-long/2addr v6, v10

    goto :goto_2

    :cond_7
    const/high16 p0, 0x80000

    :try_start_7
    invoke-static {v3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    new-array v2, p0, [B

    move v3, v0

    :goto_3
    if-ge v3, p0, :cond_9

    sub-int v4, p0, v3

    invoke-virtual {v1, v2, v3, v4}, Ljava/io/FileInputStream;->read([BII)I

    move-result v4
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-gtz v4, :cond_8

    goto :goto_4

    :cond_8
    add-int/2addr v3, v4

    goto :goto_3

    :cond_9
    :goto_4
    if-gtz v3, :cond_a

    :try_start_8
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    return v0

    :cond_a
    :try_start_9
    new-instance p0, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {p0, v2, v0, v3, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    nop

    const-string v2, "mp2023_01"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_c

    const-string v2, "patch2023_01"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_b

    goto :goto_5

    :cond_b
    move v2, v0

    goto :goto_6

    :cond_c
    :goto_5
    move v2, v5

    :goto_6
    const-string v3, "mp2023_02"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_d

    const-string v3, "patch2023_02"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_e

    :cond_d
    add-int/lit8 v2, v2, 0x1

    :cond_e
    const-string v3, "mp2024_01"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_f

    const-string v3, "patch2024_01"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_10

    :cond_f
    add-int/lit8 v2, v2, 0x1

    :cond_10
    const-string v3, "mp2024_02"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_11

    const-string v3, "patch2024_02"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_12

    :cond_11
    add-int/lit8 v2, v2, 0x1

    :cond_12
    const-string v3, "mp2025_01"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_13

    const-string v3, "patch2025_01"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_14

    :cond_13
    add-int/lit8 v2, v2, 0x1

    :cond_14
    const-string v3, "mp2025_02"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_15

    const-string v3, "patch2025_02"

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_0

    if-eqz v3, :cond_16

    :cond_15
    add-int/lit8 v2, v2, 0x1

    :cond_16
    const/4 v3, 0x2

    if-lt v2, v3, :cond_17

    :try_start_a
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    return v3

    :cond_17
    :try_start_b
    const-string v2, "mpsum2"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "patchday27ng"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_19

    const-string v2, "mpsecurity"

    invoke-virtual {p0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_0

    if-eqz p0, :cond_18

    goto :goto_7

    :cond_18
    :try_start_c
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    goto :goto_a

    :cond_19
    :goto_7
    nop

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V

    return v5

    :cond_1a
    :goto_8
    nop

    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    return v0

    :catchall_0
    move-exception p0

    :try_start_d
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_1

    goto :goto_9

    :catchall_1
    move-exception v1

    :try_start_e
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_9
    throw p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_2

    :catchall_2
    move-exception p0

    :goto_a
    return v0

    :cond_1b
    :goto_b
    return v0
.end method

.method private static probeVersionTextManifest(Ljava/io/File;)I
    .locals 8

    const-string v0, "version.txt"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "update"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "build.txt"

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "version.ini"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, v0, v2, v3}, [[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_7

    aget-object v3, v0, v2

    invoke-static {p0, v3}, Lcom/d4trainer/plus/GameVersionDetector;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_6

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v4

    const-wide/16 v6, 0x4000

    cmp-long v4, v4, v6

    if-lez v4, :cond_0

    goto/16 :goto_5

    :cond_0
    :try_start_0
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v5, Ljava/io/FileReader;

    invoke-direct {v5, v3}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v4, v5}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    move v3, v1

    :goto_1
    :try_start_1
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    add-int/lit8 v6, v3, 0x1

    const/16 v7, 0x28

    if-ge v3, v7, :cond_5

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "1.73"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "3889"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "3717"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "3504"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "3407"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_3

    :cond_1
    const-string v5, "1.61"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, "2699"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_2

    goto :goto_2

    :cond_2
    move v3, v6

    goto :goto_1

    :cond_3
    :goto_2
    nop

    :try_start_2
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    const/4 p0, 0x1

    return p0

    :cond_4
    :goto_3
    nop

    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V

    const/4 p0, 0x2

    return p0

    :cond_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_5

    :catchall_0
    move-exception v3

    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception v3

    :cond_6
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_0

    :cond_7
    return v1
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

.method private static readRpf7EntryCount(Ljava/io/File;)I
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x10

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/16 p0, 0x8

    :try_start_1
    new-array v2, p0, [B

    invoke-virtual {v1, v2}, Ljava/io/FileInputStream;->read([B)I

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eq v3, p0, :cond_1

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    return v0

    :cond_1
    :try_start_3
    invoke-static {v2, v0}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const v3, 0x52504637

    if-eq p0, v3, :cond_2

    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return v0

    :cond_2
    const/4 p0, 0x4

    :try_start_5
    invoke-static {v2, p0}, Lcom/d4trainer/plus/GameVersionDetector;->readLeInt([BI)I

    move-result p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :try_start_6
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    return p0

    :catchall_0
    move-exception p0

    :try_start_7
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_8
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    :catchall_2
    move-exception p0

    return v0

    :cond_3
    :goto_1
    return v0
.end method

.method private static readStateFileDirect(Ljava/io/File;Ljava/lang/String;)I
    .locals 7

    const/4 v0, -0x1

    :try_start_0
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v2, v3, p0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v4

    if-eqz p0, :cond_6

    const-string v5, "v4_script_veto"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const-string v6, ""

    if-eqz v4, :cond_0

    :try_start_2
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p0, :cond_2

    const/4 v4, 0x1

    if-eq p0, v4, :cond_2

    const/4 v4, 0x2

    if-eq p0, v4, :cond_2

    :try_start_3
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return v0

    :cond_2
    if-eqz p1, :cond_3

    :try_start_4
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez p1, :cond_3

    nop

    :try_start_5
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return v0

    :cond_3
    if-eqz v2, :cond_4

    :try_start_6
    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_4
    move-object p1, v6

    :goto_1
    sput-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    :cond_5
    sput-object v6, Lcom/d4trainer/plus/GameVersionDetector;->sCachedReason:Ljava/lang/String;

    sput p0, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenVer:I

    sget-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedGameDir:Ljava/lang/String;

    sput-object p1, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenDir:Ljava/lang/String;
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    nop

    :try_start_7
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    return p0

    :cond_6
    :goto_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    return v0

    :catchall_0
    move-exception p0

    :try_start_8
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception p1

    :try_start_9
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    :catchall_2
    move-exception p0

    return v0
.end method

.method private static readStateFileIfValid(Landroid/content/Context;Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    const-string v2, "d4t_data_version.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-nez p0, :cond_1

    return v0

    :cond_1
    invoke-static {v1, p1}, Lcom/d4trainer/plus/GameVersionDetector;->readStateFileDirect(Ljava/io/File;Ljava/lang/String;)I

    move-result p0

    const/4 p1, 0x1

    if-eq p0, p1, :cond_3

    const/4 v2, 0x2

    if-ne p0, v2, :cond_2

    goto :goto_0

    :cond_2
    return v0

    :cond_3
    :goto_0
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    sput-wide v0, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    sput p0, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    sput-boolean p1, Lcom/d4trainer/plus/GameVersionDetector;->sHasExplicitDetection:Z

    return p0
.end method

.method public static refreshFromStateFile(Landroid/content/Context;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget v1, Lcom/d4trainer/plus/GameVersionDetector;->sCachedVersion:I

    const-wide/16 v2, -0x1

    sput-wide v2, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    if-ltz v1, :cond_1

    if-eq p0, v1, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private static resolveFirstExisting(Ljava/io/File;[[Ljava/lang/String;)Ljava/io/File;
    .locals 4

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p1, v1

    invoke-static {p0, v2}, Lcom/d4trainer/plus/GameVersionDetector;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method public static resolveGameDir(Landroid/content/Context;)Ljava/io/File;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    :try_start_0
    const-string v0, "game-location"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    if-eqz v0, :cond_1

    :try_start_1
    const-string v2, "path"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    :cond_2
    nop

    :try_start_2
    const-string v0, "game"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v0, :cond_3

    return-object v0

    :catchall_1
    move-exception v0

    :cond_3
    nop

    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/storage/emulated/0/Android/data/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "/files/game"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

.method private static resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;
    .locals 5

    nop

    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    aget-object v2, p1, v1

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_2

    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    move-object p0, v3

    goto :goto_1

    :cond_1
    invoke-static {p0, v2}, Lcom/d4trainer/plus/GameVersionDetector;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    :goto_2
    const/4 p0, 0x0

    return-object p0

    :cond_3
    return-object p0
.end method

.method private static runMultiSignalDetection(Ljava/io/File;)Lcom/d4trainer/plus/GameVersionDetector$DetectResult;
    .locals 26

    move-object/from16 v0, p0

    if-eqz v0, :cond_2c

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_15

    :cond_0
    const-string v2, "update"

    const-string v3, "update.rpf"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3}, [[Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/d4trainer/plus/GameVersionDetector;->resolveFirstExisting(Ljava/io/File;[[Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    const-string v4, "update2.rpf"

    filled-new-array {v2, v4}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v4}, [[Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Lcom/d4trainer/plus/GameVersionDetector;->resolveFirstExisting(Ljava/io/File;[[Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-static {v3}, Lcom/d4trainer/plus/GameVersionDetector;->readRpf7EntryCount(Ljava/io/File;)I

    move-result v4

    invoke-static {v2}, Lcom/d4trainer/plus/GameVersionDetector;->readRpf7EntryCount(Ljava/io/File;)I

    move-result v2

    const/4 v5, 0x1

    if-lez v4, :cond_1

    move v6, v5

    goto :goto_0

    :cond_1
    const/4 v6, 0x0

    :goto_0
    if-lez v2, :cond_2

    move v7, v5

    goto :goto_1

    :cond_2
    const/4 v7, 0x0

    :goto_1
    const/16 v8, 0x5e2

    if-lt v4, v8, :cond_3

    move v8, v5

    goto :goto_2

    :cond_3
    const/4 v8, 0x0

    :goto_2
    const/16 v9, 0x479

    if-lt v2, v9, :cond_4

    move v10, v5

    goto :goto_3

    :cond_4
    const/4 v10, 0x0

    :goto_3
    if-eqz v7, :cond_5

    if-ge v2, v9, :cond_5

    move v9, v5

    goto :goto_4

    :cond_5
    const/4 v9, 0x0

    :goto_4
    const-string v11, ",upd2Ent="

    if-eqz v9, :cond_6

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-upd2-161|updEnt="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v5, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_6
    const/4 v9, 0x2

    if-eqz v8, :cond_7

    if-eqz v10, :cond_7

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-dual-173|updEnt="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v9, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_7
    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12}, Ljava/util/HashSet;-><init>()V

    new-instance v13, Ljava/util/HashSet;

    invoke-direct {v13}, Ljava/util/HashSet;-><init>()V

    sget-object v14, Lcom/d4trainer/plus/GameVersionDetector;->DLCPACKS_CANDIDATES:[[Ljava/lang/String;

    array-length v15, v14

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v15, :cond_12

    aget-object v9, v14, v1

    invoke-static {v0, v9}, Lcom/d4trainer/plus/GameVersionDetector;->resolvePathIgnoreCase(Ljava/io/File;[Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    if-eqz v9, :cond_11

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v16

    if-nez v16, :cond_8

    move/from16 v17, v1

    move-object/from16 v19, v3

    goto/16 :goto_9

    :cond_8
    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9

    if-nez v9, :cond_9

    move/from16 v17, v1

    move-object/from16 v19, v3

    goto/16 :goto_9

    :cond_9
    array-length v5, v9

    move/from16 v17, v1

    const/4 v1, 0x0

    :goto_6
    if-ge v1, v5, :cond_10

    move/from16 v18, v1

    aget-object v1, v9, v18

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v19

    if-nez v19, :cond_a

    move-object/from16 v19, v3

    move/from16 v20, v5

    goto :goto_8

    :cond_a
    move-object/from16 v19, v3

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    move/from16 v20, v5

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Lcom/d4trainer/plus/GameVersionDetector;->POST_161_OFFICIAL_DLCS:Ljava/util/HashSet;

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_b

    move/from16 v21, v5

    sget-object v5, Lcom/d4trainer/plus/GameVersionDetector;->BASE_161_ANCHOR_DLCS:Ljava/util/HashSet;

    invoke-virtual {v5, v3}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    const/4 v5, 0x1

    goto :goto_7

    :cond_b
    move/from16 v21, v5

    :cond_c
    const/4 v5, 0x0

    :goto_7
    if-nez v21, :cond_d

    if-nez v5, :cond_d

    goto :goto_8

    :cond_d
    const-string v5, "dlc.rpf"

    invoke-static {v1, v5}, Lcom/d4trainer/plus/GameVersionDetector;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_f

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_f

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v22

    const-wide/16 v24, 0x1000

    cmp-long v5, v22, v24

    if-ltz v5, :cond_f

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->hasValidRpf7Magic(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_f

    if-eqz v21, :cond_e

    invoke-virtual {v12, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {v12}, Ljava/util/HashSet;->size()I

    move-result v1

    const/4 v5, 0x3

    if-lt v1, v5, :cond_f

    goto :goto_a

    :cond_e
    const/4 v5, 0x3

    invoke-virtual {v13}, Ljava/util/HashSet;->size()I

    move-result v1

    if-ge v1, v5, :cond_f

    invoke-virtual {v13, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_f
    :goto_8
    add-int/lit8 v1, v18, 0x1

    move-object/from16 v3, v19

    move/from16 v5, v20

    goto :goto_6

    :cond_10
    move-object/from16 v19, v3

    goto :goto_9

    :cond_11
    move/from16 v17, v1

    move-object/from16 v19, v3

    :goto_9
    add-int/lit8 v1, v17, 0x1

    move-object/from16 v3, v19

    const/4 v5, 0x1

    const/4 v9, 0x2

    goto/16 :goto_5

    :cond_12
    move-object/from16 v19, v3

    :goto_a
    invoke-virtual {v12}, Ljava/util/HashSet;->size()I

    move-result v1

    invoke-virtual {v13}, Ljava/util/HashSet;->size()I

    move-result v3

    invoke-static {v0}, Lcom/d4trainer/plus/GameVersionDetector;->probeVersionTextManifest(Ljava/io/File;)I

    move-result v5

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "post161="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, ",base161="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v12, ",updEnt="

    invoke-virtual {v9, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v4, ",mf="

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x3

    if-lt v1, v4, :cond_13

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S1>=3|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_13
    const/4 v4, 0x2

    if-ne v1, v4, :cond_15

    if-nez v10, :cond_14

    if-eqz v8, :cond_15

    :cond_14
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S1+S2-173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_15
    if-lez v3, :cond_19

    if-eqz v10, :cond_16

    if-nez v6, :cond_16

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-upd2-173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_16
    if-eqz v8, :cond_17

    if-nez v7, :cond_17

    invoke-static/range {v19 .. v19}, Lcom/d4trainer/plus/GameVersionDetector;->probeUnencryptedUpdateRpfNames(Ljava/io/File;)I

    move-result v0

    const/4 v4, 0x2

    if-ne v0, v4, :cond_17

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-rpfnames-173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_17
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    if-lez v1, :cond_18

    const-string v1, "S1-backport-161|"

    goto :goto_b

    :cond_18
    const-string v1, "S1+S2-161|"

    :goto_b
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_19
    if-eqz v10, :cond_1c

    if-eqz v6, :cond_1b

    if-eqz v8, :cond_1a

    goto :goto_c

    :cond_1a
    const/4 v4, 0x2

    goto :goto_d

    :cond_1b
    :goto_c
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-nodlc-173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_1c
    const/4 v4, 0x2

    :goto_d
    if-eqz v8, :cond_22

    invoke-static/range {v19 .. v19}, Lcom/d4trainer/plus/GameVersionDetector;->probeUnencryptedUpdateRpfNames(Ljava/io/File;)I

    move-result v1

    if-eq v1, v4, :cond_21

    if-ne v5, v4, :cond_1d

    goto :goto_f

    :cond_1d
    const/4 v3, 0x1

    if-eq v1, v3, :cond_20

    if-ne v5, v3, :cond_1e

    goto :goto_e

    :cond_1e
    if-nez v7, :cond_1f

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-encupd-173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_1f
    const/4 v4, 0x2

    goto :goto_10

    :cond_20
    :goto_e
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-upd-161|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_21
    :goto_f
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-upd-173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v4, 0x2

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_22
    :goto_10
    if-ne v5, v4, :cond_23

    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-mf173|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_23
    if-nez v6, :cond_25

    if-eqz v7, :cond_24

    goto :goto_11

    :cond_24
    const/4 v1, 0x0

    goto :goto_12

    :cond_25
    :goto_11
    const/4 v1, 0x1

    :goto_12
    if-nez v1, :cond_29

    const-string v1, "common.rpf"

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v1}, [[Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/d4trainer/plus/GameVersionDetector;->resolveFirstExisting(Ljava/io/File;[[Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    const-string v3, "x64a.rpf"

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "androida.rpf"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [[Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lcom/d4trainer/plus/GameVersionDetector;->resolveFirstExisting(Ljava/io/File;[[Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v1, :cond_26

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->hasValidRpf7Magic(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_27

    :cond_26
    if-eqz v0, :cond_28

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_28

    :cond_27
    const/4 v0, 0x1

    goto :goto_13

    :cond_28
    const/4 v0, 0x0

    :goto_13
    move v1, v0

    :cond_29
    if-nez v1, :cond_2b

    const/4 v3, 0x1

    if-ne v5, v3, :cond_2a

    goto :goto_14

    :cond_2a
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "fallback-safe|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_2b
    :goto_14
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "S2-core-161|"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0

    :cond_2c
    :goto_15
    new-instance v0, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;

    const-string v1, "no-game-dir"

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lcom/d4trainer/plus/GameVersionDetector$DetectResult;-><init>(ILjava/lang/String;)V

    return-object v0
.end method

.method public static versionOptionLabels()[Ljava/lang/String;
    .locals 3

    const-string v0, "1.61.1"

    const-string v1, "1.73.0"

    const-string v2, "AUTO"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static versionOptionValues()[Ljava/lang/String;
    .locals 3

    const-string v0, "1.61.1"

    const-string v1, "1.73.0"

    const-string v2, ""

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static versionToLabel(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const-string p0, "1.73.0"

    return-object p0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    const-string p0, "1.61.1"

    return-object p0

    :cond_1
    const-string p0, "UNKNOWN (Safe 1.61.1)"

    return-object p0
.end method

.method private static writeStateFileAtomic(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V
    .locals 5

    const-string v0, "\n"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    new-instance v1, Ljava/io/File;

    const-string v2, "d4t_data_version.state"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    const-string v2, ""

    if-eqz p2, :cond_2

    goto :goto_0

    :cond_2
    move-object p2, v2

    :goto_0
    :try_start_1
    sget v3, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenVer:I

    if-ne v3, p1, :cond_3

    sget-object v3, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenDir:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    :cond_3
    new-instance v3, Ljava/io/File;

    const-string v4, "d4t_data_version.state.tmp"

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    nop

    if-eqz p3, :cond_4

    goto :goto_1

    :cond_4
    move-object p3, v2

    :goto_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p3, "\nv4_script_veto\n"

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    :try_start_2
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v3, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p3

    if-nez p3, :cond_5

    new-instance p3, Ljava/io/FileOutputStream;

    invoke-direct {p3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    :try_start_4
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/io/FileOutputStream;->write([B)V

    invoke-virtual {p3}, Ljava/io/FileOutputStream;->flush()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v3}, Ljava/io/File;->delete()Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    goto :goto_3

    :catchall_0
    move-exception p0

    :try_start_6
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p1

    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0

    :cond_5
    :goto_3
    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    sput-wide v0, Lcom/d4trainer/plus/GameVersionDetector;->sStateFileMtime:J

    sput p1, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenVer:I

    sput-object p2, Lcom/d4trainer/plus/GameVersionDetector;->sLastWrittenDir:Ljava/lang/String;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_5

    :catchall_2
    move-exception p0

    :try_start_8
    invoke-virtual {p3}, Ljava/io/FileOutputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception p1

    :try_start_9
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_4

    :catchall_4
    move-exception p0

    :goto_5
    nop

    return-void
.end method
