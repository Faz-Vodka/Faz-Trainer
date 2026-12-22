.class public final Lcom/d4trainer/plus/OpenIVModSync;
.super Ljava/lang/Object;
.source "OpenIVModSync.java"


# static fields
.field private static final DIRECT_PROBE_NAMES:[Ljava/lang/String;

.field public static final MODS_LOG_LIMIT_BYTES:J = 0x10000L

.field private static final TAG:Ljava/lang/String; = "OpenIVModSync"


# direct methods
.method static constructor <clinit>()V
    .locals 57

    const-string v55, "androidv.rpf"

    const-string v56, "androidw.rpf"

    const-string v1, "update/update.rpf"

    const-string v2, "update/update2.rpf"

    const-string v3, "update.rpf"

    const-string v4, "update2.rpf"

    const-string v5, "common.rpf"

    const-string v6, "update/x64/dlcpacks"

    const-string v7, "update/android/dlcpacks"

    const-string v8, "x64/dlcpacks"

    const-string v9, "android/dlcpacks"

    const-string v10, "dlcpacks"

    const-string v11, "x64a.rpf"

    const-string v12, "x64b.rpf"

    const-string v13, "x64c.rpf"

    const-string v14, "x64d.rpf"

    const-string v15, "x64e.rpf"

    const-string v16, "x64f.rpf"

    const-string v17, "x64g.rpf"

    const-string v18, "x64h.rpf"

    const-string v19, "x64i.rpf"

    const-string v20, "x64j.rpf"

    const-string v21, "x64k.rpf"

    const-string v22, "x64l.rpf"

    const-string v23, "x64m.rpf"

    const-string v24, "x64n.rpf"

    const-string v25, "x64o.rpf"

    const-string v26, "x64p.rpf"

    const-string v27, "x64q.rpf"

    const-string v28, "x64r.rpf"

    const-string v29, "x64s.rpf"

    const-string v30, "x64t.rpf"

    const-string v31, "x64u.rpf"

    const-string v32, "x64v.rpf"

    const-string v33, "x64w.rpf"

    const-string v34, "androida.rpf"

    const-string v35, "androidb.rpf"

    const-string v36, "androidc.rpf"

    const-string v37, "androidd.rpf"

    const-string v38, "androide.rpf"

    const-string v39, "androidf.rpf"

    const-string v40, "androidg.rpf"

    const-string v41, "androidh.rpf"

    const-string v42, "androidi.rpf"

    const-string v43, "androidj.rpf"

    const-string v44, "androidk.rpf"

    const-string v45, "androidl.rpf"

    const-string v46, "androidm.rpf"

    const-string v47, "androidn.rpf"

    const-string v48, "androido.rpf"

    const-string v49, "androidp.rpf"

    const-string v50, "androidq.rpf"

    const-string v51, "androidr.rpf"

    const-string v52, "androids.rpf"

    const-string v53, "androidt.rpf"

    const-string v54, "androidu.rpf"

    filled-new-array/range {v1 .. v56}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/OpenIVModSync;->DIRECT_PROBE_NAMES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/LinkedHashSet<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            "Z)V"
        }
    .end annotation

    if-eqz p2, :cond_d

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_0

    goto/16 :goto_6

    :cond_0
    :try_start_0
    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    nop

    :try_start_1
    invoke-virtual {p2}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    move-object v1, v0

    :goto_0
    :try_start_2
    invoke-virtual {p1, v1}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-void

    :cond_1
    invoke-virtual {p2}, Ljava/io/File;->isDirectory()Z

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_2

    if-eqz p3, :cond_3

    :cond_2
    invoke-static {p2}, Lcom/d4trainer/plus/OpenIVModSync;->hasAnyDirectModProbe(Ljava/io/File;)Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v4

    goto :goto_1

    :cond_3
    move v5, v3

    :goto_1
    if-nez v2, :cond_4

    if-nez v5, :cond_4

    return-void

    :cond_4
    if-eqz p3, :cond_5

    if-nez v5, :cond_b

    return-void

    :cond_5
    if-eqz v2, :cond_6

    invoke-virtual {p2}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object p3

    goto :goto_2

    :cond_6
    const/4 p3, 0x0

    :goto_2
    nop

    if-nez v5, :cond_8

    if-eqz p3, :cond_8

    nop

    :goto_3
    array-length v6, p3

    if-ge v3, v6, :cond_8

    aget-object v6, p3, v3

    if-eqz v6, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_7

    nop

    goto :goto_4

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    :cond_8
    move v4, v5

    :goto_4
    if-nez v4, :cond_9

    if-eqz v2, :cond_9

    if-eqz p3, :cond_9

    invoke-static {p2}, Lcom/d4trainer/plus/OpenIVModSync;->hasAnyDirectModProbe(Ljava/io/File;)Z

    move-result v4

    :cond_9
    if-nez v4, :cond_b

    if-eqz v2, :cond_a

    if-eqz p3, :cond_b

    :cond_a
    return-void

    :cond_b
    invoke-virtual {p1, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    invoke-virtual {p0, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p0

    :cond_c
    :goto_5
    nop

    return-void

    :cond_d
    :goto_6
    return-void
.end method

.method private static appendLine(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileWriter;

    const/4 v2, 0x1

    invoke-direct {v1, p0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {v1, p1}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/FileWriter;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    move-object v0, v1

    goto :goto_0

    :catchall_1
    move-exception p0

    :goto_0
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    nop

    :cond_0
    :goto_1
    return-void
.end method

.method public static appendLog(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4

    const-string v0, "mods.log"

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, p1}, Lcom/d4trainer/plus/OpenIVModSync;->appendLine(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/4 v1, 0x1

    const/4 v3, 0x0

    :try_start_1
    invoke-virtual {v2, v1, v3}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_0

    :catchall_1
    move-exception v1

    :cond_1
    :goto_0
    nop

    const/4 v1, 0x0

    :try_start_2
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v1, p1}, Lcom/d4trainer/plus/OpenIVModSync;->appendLine(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_2
    move-exception p0

    :cond_2
    :goto_1
    nop

    return-void

    :cond_3
    :goto_2
    return-void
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

.method public static collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    const-string v0, "game/mods"

    const-string v1, "game"

    new-instance v2, Ljava/util/ArrayList;

    const/4 v3, 0x4

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v4, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_0

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    invoke-static {p0, v4}, Lcom/d4trainer/plus/OpenIVModSync;->resolveActualGameDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    :goto_0
    invoke-static {v5}, Lcom/d4trainer/plus/OpenIVModSync;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    const-string v6, "mods"

    const/4 v7, 0x0

    if-eqz v5, :cond_2

    invoke-static {v5, v6}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_1

    invoke-static {v2, v3, v8, v7}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V

    goto :goto_1

    :cond_1
    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v8, v7}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V

    :cond_2
    :goto_1
    const/4 v8, 0x1

    # Always scan app-owned game/mods (and direct-probed files/mods) even when using a custom gameDir;
    # canonicalPathOf in LinkedHashSet deduplicates when gameDir is already the default app folder.
    if-eqz p0, :cond_f

    nop

    :try_start_0
    invoke-virtual {p0, v4}, Landroid/content/Context;->getExternalFilesDirs(Ljava/lang/String;)[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_8

    array-length v5, p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-lez v5, :cond_8

    move v5, v7

    move v9, v5

    :goto_4
    :try_start_1
    array-length v10, p1

    if-ge v5, v10, :cond_9

    aget-object v10, p1, v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v10, :cond_5

    goto :goto_7

    :cond_5
    nop

    :try_start_2
    invoke-static {v10, v1}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    if-eqz v9, :cond_6

    invoke-static {v9, v6}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v9

    goto :goto_5

    :cond_6
    move-object v9, v4

    :goto_5
    if-eqz v9, :cond_7

    invoke-static {v2, v3, v9, v7}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V

    goto :goto_6

    :cond_7
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v10, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v9, v7}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_6
    move v9, v8

    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :catchall_0
    move-exception p1

    move v9, v8

    goto :goto_8

    :catchall_1
    move-exception p1

    goto :goto_8

    :catchall_2
    move-exception p1

    :cond_8
    move v9, v7

    :cond_9
    :goto_8
    nop

    if-nez v9, :cond_d

    :try_start_3
    invoke-virtual {p0, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_c

    invoke-static {p1, v1}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-static {v1, v6}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    goto :goto_9

    :cond_a
    move-object v1, v4

    :goto_9
    if-eqz v1, :cond_b

    invoke-static {v2, v3, v1, v7}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V

    goto :goto_a

    :cond_b
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, v1, v7}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_a

    :catchall_3
    move-exception p1

    :cond_c
    :goto_a
    nop

    :cond_d
    :try_start_4
    invoke-virtual {p0, v4}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_e

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3, p1, v8}, Lcom/d4trainer/plus/OpenIVModSync;->addModsCandidate(Ljava/util/ArrayList;Ljava/util/LinkedHashSet;Ljava/io/File;Z)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_4

    goto :goto_b

    :catchall_4
    move-exception p0

    :cond_e
    :goto_b
    nop

    :cond_f
    return-object v2
.end method

.method public static ensureDefaultGameModsDirsOwnedByApp(Landroid/content/Context;)V
    .locals 4

    const-string v0, "mods"

    const-string v1, "game"

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v2, 0x0

    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_1

    return-void

    :cond_1
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_2

    move-object v3, p0

    goto :goto_0

    :cond_2
    invoke-virtual {v3}, Ljava/io/File;->mkdirs()Z

    :cond_3
    :goto_0
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-virtual {v3}, Ljava/io/File;->canWrite()Z

    move-result p0

    if-eqz p0, :cond_5

    invoke-static {v3, v0}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_4

    new-instance p0, Ljava/io/File;

    invoke-direct {p0, v3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :cond_5
    :goto_1
    nop

    return-void
.end method

.method private static findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    return-object v0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    array-length v3, v1

    if-ge v2, v3, :cond_5

    aget-object v3, v1, v2

    if-eqz v3, :cond_4

    aget-object v3, v1, v2

    invoke-virtual {v3, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    new-instance p1, Ljava/io/File;

    aget-object v0, v1, v2

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_5
    return-object v0
.end method

.method private static hasAnyDirectModProbe(Ljava/io/File;)Z
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    move v1, v0

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/OpenIVModSync;->DIRECT_PROBE_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    :try_start_0
    new-instance v2, Ljava/io/File;

    sget-object v3, Lcom/d4trainer/plus/OpenIVModSync;->DIRECT_PROBE_NAMES:[Ljava/lang/String;

    aget-object v3, v3, v1

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v2, :cond_1

    const/4 p0, 0x1

    return p0

    :catchall_0
    move-exception v2

    :cond_1
    nop

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method private static isDefaultAppGameDir(Landroid/content/Context;Ljava/lang/String;)Z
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
    invoke-static {v5, v0}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_2
    invoke-static {v6}, Lcom/d4trainer/plus/OpenIVModSync;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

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

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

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

.method public static isOpenIvDisabled(Landroid/content/Context;)Z
    .locals 5

    const-string v0, "openiv.disabled"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    return v1

    :cond_0
    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->reconcileOpenIvDisabled(Landroid/content/Context;)V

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

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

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

.method public static prepareForGameLaunch(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 2

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->ensureDefaultGameModsDirsOwnedByApp(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->resetModsLogIfOverLimit(Landroid/content/Context;)V

    invoke-static {p0, p1}, Lcom/d4trainer/plus/OpenIVModSync;->restoreLegacySyncedOriginalsIfAny(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->invalidateDlcSyncCache(Landroid/content/Context;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :cond_0
    :goto_0
    :try_start_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isLaunchSyncDirty(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->ensureSyncedForLaunch(Landroid/content/Context;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :cond_1
    :goto_1
    nop

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_2

    nop

    :try_start_2
    invoke-static {p0, p1}, Lcom/d4trainer/plus/OpenIVModSync;->resolveActualGameDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsToggleManager;->reconcileActiveDlcListIfNeeded(Landroid/content/Context;Ljava/io/File;Z)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception p0

    :goto_2
    nop

    :cond_2
    return v1
.end method

.method public static reconcileOpenIvDisabled(Landroid/content/Context;)V
    .locals 3

    const-string v0, "openiv.disabled"

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2

    return-void

    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_4

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_4

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result p0

    if-eqz p0, :cond_4

    const-string p0, "OpenIVModSync"

    const-string v0, "Cleared stale internal openiv.disabled marker"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return-void

    :catchall_0
    move-exception p0

    :cond_4
    :goto_1
    nop

    return-void
.end method

.method public static resetModsLogIfOverLimit(Landroid/content/Context;)V
    .locals 3

    const-string v0, "mods.log"

    if-nez p0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v1, 0x1

    invoke-static {v2, v1}, Lcom/d4trainer/plus/OpenIVModSync;->resetSingleLogIfOverLimit(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v1

    :cond_1
    :goto_0
    nop

    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {p0, v1}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_2

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 p0, 0x0

    invoke-static {v1, p0}, Lcom/d4trainer/plus/OpenIVModSync;->resetSingleLogIfOverLimit(Ljava/io/File;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    :cond_2
    :goto_1
    nop

    return-void
.end method

.method private static resetSingleLogIfOverLimit(Ljava/io/File;Z)V
    .locals 4

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x10000

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    goto :goto_3

    :cond_0
    nop

    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/io/FileWriter;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    const-string v0, "[D4Ext-OpenIV] mods.log limit (64 KB) reached \u2014 reset on new launch\n"

    invoke-virtual {v1, v0}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/FileWriter;->flush()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p1, :cond_1

    const/4 p1, 0x1

    :try_start_2
    invoke-virtual {p0, p1, v2}, Ljava/io/File;->setReadable(ZZ)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception p0

    :cond_1
    :goto_0
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V

    goto :goto_2

    :catchall_1
    move-exception p0

    move-object v0, v1

    goto :goto_1

    :catchall_2
    move-exception p0

    :goto_1
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception p0

    nop

    :cond_2
    :goto_2
    return-void

    :cond_3
    :goto_3
    return-void
.end method

.method public static resolveActualGameDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;
    .locals 3

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p0, Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    return-object p0

    :cond_0
    const/4 p1, 0x0

    if-nez p0, :cond_1

    return-object p1

    :cond_1
    :try_start_0
    const-string v0, "game-location"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ""

    if-eqz v0, :cond_2

    :try_start_1
    const-string v2, "path"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_2
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return-object v0

    :catchall_0
    move-exception v0

    :cond_3
    nop

    :try_start_2
    const-string v0, "game"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz p0, :cond_4

    return-object p0

    :catchall_1
    move-exception p0

    :cond_4
    nop

    return-object p1
.end method

.method private static restoreLegacySingle(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 6

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result p2

    const/4 v1, 0x0

    if-nez p2, :cond_0

    return v1

    :cond_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p2

    if-nez p2, :cond_1

    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_1
    new-instance p1, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".orig"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_8

    new-instance v2, Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".restore.d4tmp"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_2
    nop

    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_3

    invoke-virtual {p2, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_4

    invoke-virtual {p2}, Ljava/io/File;->delete()Z

    move-result v3

    if-nez v3, :cond_4

    return v1

    :cond_3
    move p0, v1

    :cond_4
    invoke-virtual {p1, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_6

    if-eqz p0, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_5
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    const/4 p0, 0x1

    return p0

    :cond_6
    if-eqz p0, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p0

    if-eqz p0, :cond_7

    invoke-virtual {v2, p2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    :cond_7
    goto :goto_0

    :cond_8
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    :goto_0
    return v1
.end method

.method private static restoreLegacySyncedOriginalsIfAny(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 4

    nop

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p0, p1}, Lcom/d4trainer/plus/OpenIVModSync;->resolveActualGameDir(Landroid/content/Context;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "update"

    invoke-static {p0, p1}, Lcom/d4trainer/plus/OpenIVModSync;->findChildIgnoreCase(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const-string v1, ".d4_openiv_sync.lock"

    if-eqz p1, :cond_2

    :try_start_1
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "update.rpf"

    const-string v3, ".d4_openiv_update_sync.meta"

    invoke-static {p1, v2, v3}, Lcom/d4trainer/plus/OpenIVModSync;->restoreLegacySingle(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    :cond_1
    const-string v2, "update2.rpf"

    const-string v3, ".d4_openiv_update2_sync.meta"

    invoke-static {p1, v2, v3}, Lcom/d4trainer/plus/OpenIVModSync;->restoreLegacySingle(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    :cond_2
    const-string p1, "common.rpf"

    const-string v2, ".d4_openiv_common_sync.meta"

    invoke-static {p0, p1, v2}, Lcom/d4trainer/plus/OpenIVModSync;->restoreLegacySingle(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->delete()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :cond_3
    :goto_0
    return v0

    :catchall_0
    move-exception p0

    :goto_1
    nop

    return v0
.end method
