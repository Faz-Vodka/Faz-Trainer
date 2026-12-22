.class public final Lcom/thegwchr/fuzzy/ModMethods;
.super Ljava/lang/Object;
.source "ModMethods.java"


# static fields
.field private static final METHODS:[Ljava/lang/String;

.field private static final PREF:Ljava/lang/String; = "d4_separate_import"

.field private static final TITLE:Ljava/lang/String; = "Mod Installation Method"


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const-string v0, "Direct Installation"

    const-string v1, "Separate Mod Directory"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModMethods;->METHODS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static addRoots(Landroid/content/Context;Ljava/io/File;Ljava/util/ArrayList;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "D4Mods"

    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "D4Trainer/Mods"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v1, Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    invoke-direct {v1, v2, p1, p0, p2}, Lcom/thegwchr/fuzzy/ModVault;-><init>(Ljava/io/File;Ljava/io/File;ILjava/util/List;)V

    nop

    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 p1, 0x0

    move v2, p1

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v3

    iget-object v5, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    iget-object v5, v5, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-virtual {v3, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v2, v4

    goto :goto_0

    :cond_2
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v1, p1}, Lcom/thegwchr/fuzzy/ModVault;->read(Z)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/ModVault$Pack;

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModMirror;->shared(Lcom/thegwchr/fuzzy/ModVault$Pack;)Z

    move-result v5

    if-eqz v5, :cond_5

    if-nez v2, :cond_3

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    iget-object v3, v3, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    iget-object v3, v3, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    iget-object v5, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    iget-object v5, v5, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move v2, v4

    goto :goto_1

    :cond_5
    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/16 v6, 0x24

    if-lt v5, v6, :cond_6

    goto :goto_1

    :cond_6
    :try_start_1
    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, p0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v3, v5}, Lcom/thegwchr/fuzzy/ModVault;->validate(Lcom/thegwchr/fuzzy/ModVault$Pack;Ljava/util/Set;)V

    iget-object v6, v3, Lcom/thegwchr/fuzzy/ModVault$Pack;->files:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p2, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    nop

    move-object p0, v5

    goto :goto_2

    :catch_0
    move-exception v5

    :try_start_2
    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/ModVault$Pack;->name()Ljava/lang/String;

    move-result-object v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Skipped "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :goto_2
    goto :goto_1

    :cond_7
    goto :goto_3

    :catch_1
    move-exception p0

    const-string p1, "Separate mods unavailable"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_3
    return-void
.end method

.method static declared-synchronized beforeDirect(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;Ljava/util/List;Ljava/util/Map;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;",
            ">;>;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/ModMethods;->vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lcom/thegwchr/fuzzy/ModVault;->read(Z)Ljava/util/List;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0, p1, v1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->claimDirect(Landroid/content/Context;Ljava/io/File;Lcom/thegwchr/fuzzy/ModVault;Ljava/util/Set;)V

    const/4 p0, 0x0

    invoke-virtual {v1, p0}, Lcom/thegwchr/fuzzy/ModVault;->occupied(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/util/Set;

    move-result-object p0

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModVault;->safe(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModVault;->compatible(Ljava/lang/String;)V

    invoke-virtual {v1, v4, p0}, Lcom/thegwchr/fuzzy/ModVault;->available(Ljava/lang/String;Ljava/util/Set;)V

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModVault;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, ".rpf"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModVault;->validateRpf(Ljava/io/File;)V

    :cond_0
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "Invalid game path: "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-interface {p4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    invoke-virtual {v3, p2}, Lcom/thegwchr/fuzzy/ModMirror;->existing(Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    if-nez v3, :cond_5

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModVault;->safe(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    invoke-virtual {v1, p2, p0}, Lcom/thegwchr/fuzzy/ModVault;->available(Ljava/lang/String;Ljava/util/Set;)V

    :cond_3
    invoke-interface {p4, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModVault;->compatible(Ljava/lang/String;)V

    goto :goto_2

    :cond_4
    goto :goto_1

    :cond_5
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "OpenIV conflict: "

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_6
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8

    iget-object p1, v1, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/ModMirror;->ownsUpdate()Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_3

    :cond_7
    new-instance p0, Ljava/io/IOException;

    const-string p1, "DLC list managed by Separated. Use Separated for this package."

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_8
    :goto_3
    invoke-interface {p3}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "update/update.rpf"

    invoke-interface {v2, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "update/update.rpf"

    invoke-interface {p4, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    const-string p1, "update/update.rpf"

    invoke-virtual {v1, p1, p0}, Lcom/thegwchr/fuzzy/ModVault;->available(Ljava/lang/String;Ljava/util/Set;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_9
    nop

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p0

    goto :goto_4

    :catch_0
    move-exception p0

    :try_start_1
    new-instance p1, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p2, "Direct Installation"

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1

    :goto_4
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static busy()Z
    .locals 1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsEngine;->get()Lcom/thegwchr/fuzzy/ModsEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/thegwchr/fuzzy/ModsEngine;->isBusy()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsBatchInstaller;->isRunning()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsToggleManager;->isToggling()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0
.end method

.method private static cancel()Ljava/lang/String;
    .locals 3

    const-string v0, "Batal"

    const-string v1, "Cancelar"

    const-string v2, "Cancel"

    invoke-static {v2, v0, v1}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method static checkArchive(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, ".zip"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".oiv"

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    new-instance v0, Ljava/util/zip/ZipFile;

    invoke-direct {v0, p1}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result p0

    invoke-static {v0, p0}, Lcom/thegwchr/fuzzy/ModVault;->dependencies(Ljava/util/zip/ZipFile;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_2 .. :try_end_2} :catch_0

    nop

    return-void

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    :try_start_4
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    new-instance p1, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1
.end method

.method static checkBackups(Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->backups:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;

    new-instance v2, Ljava/io/File;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;->backupPath:Ljava/lang/String;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/io/IOException;

    iget-object v0, v1, Lcom/thegwchr/fuzzy/ModsManifest$BackupItem;->relPath:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing backup: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->rpfPatchRollbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModMethods;->patchTarget(Ljava/lang/String;)Ljava/lang/String;

    goto :goto_1

    :cond_2
    return-void
.end method

.method static checkEntries(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModVault;->compatible(Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private static claimDirect(Landroid/content/Context;Ljava/io/File;Lcom/thegwchr/fuzzy/ModVault;Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Lcom/thegwchr/fuzzy/ModVault;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsManifest;->loadForGameFolder(Landroid/content/Context;Ljava/io/File;Z)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->installedFiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p2, Lcom/thegwchr/fuzzy/ModVault;->claimed:Ljava/util/Set;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_0
    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->rpfPatchRollbacks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModMethods;->patchTarget(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_1
    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModsManifest$ModEntry;->dlcPackNames:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "update/update.rpf"

    invoke-interface {p3, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    goto :goto_0

    :cond_3
    iget-object p0, p2, Lcom/thegwchr/fuzzy/ModVault;->claimed:Ljava/util/Set;

    invoke-interface {p0, p3}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method private static detail(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;)V
    .locals 7

    const-string v0, "Hapus"

    const-string v1, "Desinstalar"

    const-string v2, "Uninstall"

    invoke-static {v2, v0, v1}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "Nonaktifkan"

    const-string v2, "Desactivar"

    const-string v3, "Disable"

    goto :goto_0

    :cond_0
    const-string v1, "Aktifkan"

    const-string v2, "Activar"

    const-string v3, "Enable"

    :goto_0
    invoke-static {v3, v1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x2

    goto :goto_1

    :cond_1
    const/4 v2, 0x1

    :goto_1
    iget-object v3, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->problem:Ljava/lang/String;

    const/4 v4, 0x4

    if-eqz v3, :cond_2

    iget-object v3, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->problem:Ljava/lang/String;

    goto :goto_2

    :cond_2
    iget-object v3, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    iget-object v5, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v5

    const/4 v6, 0x0

    invoke-interface {v3, v6, v5}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v3

    const-string v5, "\n"

    invoke-static {v5, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->shared(Lcom/thegwchr/fuzzy/ModVault$Pack;)Z

    move-result v5

    if-eqz v5, :cond_3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "game/mods/\n"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_3
    iget-object v5, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-le v5, v4, :cond_4

    iget-object v5, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n+"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_4
    const-string v4, "Berlaku saat game dibuka lagi dengan Mods ON."

    const-string v5, "Se aplica al reiniciar con Mods ON."

    const-string v6, "Applies on the next launch with Mods ON."

    invoke-static {v6, v4, v5}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "\n\n"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/ModVault$Pack;->name()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, p0, v5}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    invoke-virtual {v4, v3}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v3

    new-instance v4, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p1, v2}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;I)V

    invoke-virtual {v3, v1, v4}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object v1

    new-instance v2, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, p1}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda3;-><init>(Landroid/app/Activity;Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;)V

    invoke-virtual {v1, v0, v2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNeutralButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->cancel()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method static editor(Landroid/content/Context;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModVault$Editor;
    .locals 1

    new-instance v0, Lcom/thegwchr/fuzzy/ModMethods$1;

    invoke-direct {v0, p1, p0}, Lcom/thegwchr/fuzzy/ModMethods$1;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/Context;)V

    return-object v0
.end method

.method static declared-synchronized excludeSeparated(Landroid/content/Context;Ljava/io/File;Ljava/util/Set;)Z
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const-class v0, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v0

    const/4 v1, 0x1

    if-eqz p0, :cond_2

    if-eqz p1, :cond_2

    const/4 v2, 0x0

    :try_start_0
    new-instance v3, Ljava/io/File;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    const-string v5, "D4Trainer/Mods"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    :cond_0
    new-instance v3, Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v5

    invoke-direct {v3, v4, p1, v2, v5}, Lcom/thegwchr/fuzzy/ModVault;-><init>(Ljava/io/File;Ljava/io/File;ILjava/util/List;)V

    iget-object v3, v3, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    iget-object v4, v3, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    new-instance v3, Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    invoke-direct {v3, v4, p1, v2, p0}, Lcom/thegwchr/fuzzy/ModVault;-><init>(Ljava/io/File;Ljava/io/File;ILjava/util/List;)V

    iget-object v3, v3, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    invoke-virtual {v3}, Lcom/thegwchr/fuzzy/ModMirror;->recover()V

    :cond_1
    invoke-virtual {v3, p2}, Lcom/thegwchr/fuzzy/ModMirror;->excludeDlcs(Ljava/util/Set;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_1
    const-string p1, "D4Mods"

    const-string p2, "Skipping DLC reconciliation until recovery"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return v2

    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_2
    :goto_1
    monitor-exit v0

    return v1
.end method

.method static declared-synchronized explicitZip(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v1, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v1

    :try_start_0
    invoke-static {p3}, Lcom/thegwchr/fuzzy/ModVault;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, ".zip"

    invoke-virtual {v0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v2, 0x0

    if-nez v0, :cond_0

    monitor-exit v1

    return v2

    :cond_0
    :try_start_1
    new-instance v9, Ljava/util/zip/ZipFile;

    invoke-direct {v9, p2}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :try_start_2
    invoke-static {v9}, Lcom/thegwchr/fuzzy/ModVault;->explicit(Ljava/util/zip/ZipFile;)Z

    move-result p2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-nez p2, :cond_1

    :try_start_3
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    monitor-exit v1

    return v2

    :cond_1
    const/4 p2, 0x1

    :try_start_4
    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;

    move-result-object v3

    invoke-virtual {v3, p2}, Lcom/thegwchr/fuzzy/ModVault;->read(Z)Ljava/util/List;

    move-object/from16 v8, p4

    invoke-static {p0, v8}, Lcom/thegwchr/fuzzy/ModMethods;->editor(Landroid/content/Context;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModVault$Editor;

    move-result-object v11

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v10, 0x0

    move-object v4, p3

    invoke-virtual/range {v3 .. v11}, Lcom/thegwchr/fuzzy/ModVault;->install(Ljava/lang/String;Ljava/io/InputStream;JLjava/util/concurrent/atomic/AtomicBoolean;Ljava/util/zip/ZipFile;Lcom/thegwchr/fuzzy/ModVault$Plan;Lcom/thegwchr/fuzzy/ModVault$Editor;)V

    invoke-static {p3}, Lcom/thegwchr/fuzzy/ModMethods;->installed(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    nop

    :try_start_5
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    monitor-exit v1

    return p2

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_6
    invoke-virtual {v9}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_7
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catch_0
    move-exception v0

    move-object p0, v0

    :try_start_8
    invoke-static/range {p4 .. p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->checkCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    new-instance p1, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p3, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1

    :catchall_2
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p0
.end method

.method static declared-synchronized installPlan(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/util/Map;Ljava/util/List;Ljava/util/Map;Ljava/util/concurrent/atomic/AtomicBoolean;Ljava/io/File;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;",
            ">;>;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p7

    const-class v1, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v1

    const/4 v2, 0x1

    :try_start_0
    invoke-static {p0, p1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;

    move-result-object v3

    invoke-virtual {v3, v2}, Lcom/thegwchr/fuzzy/ModVault;->read(Z)Ljava/util/List;

    new-instance v10, Lcom/thegwchr/fuzzy/ModVault$Plan;

    invoke-direct {v10}, Lcom/thegwchr/fuzzy/ModVault$Plan;-><init>()V

    iget-object p1, v10, Lcom/thegwchr/fuzzy/ModVault$Plan;->dlc:Ljava/util/Set;

    move-object/from16 v2, p4

    invoke-interface {p1, v2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object p1, v10, Lcom/thegwchr/fuzzy/ModVault$Plan;->replacements:Ljava/util/Map;

    invoke-interface {p1, p3}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    invoke-interface/range {p5 .. p5}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    move-object/from16 v4, p5

    invoke-interface {v4, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map$Entry;

    invoke-static/range {p6 .. p6}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-interface {v6}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;

    iget-object v8, v7, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->file:Ljava/io/File;

    if-nez v8, :cond_0

    iget-object v8, v7, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->bytes:[B

    array-length v8, v8

    int-to-long v8, v8

    invoke-static {v0, v8, v9}, Lcom/thegwchr/fuzzy/ModVault;->space(Ljava/io/File;J)V

    const-string v8, "patch-"

    const-string v9, ".tmp"

    invoke-static {v8, v9, v0}, Ljava/io/File;->createTempFile(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)Ljava/io/File;

    move-result-object v8

    invoke-virtual {v8}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v9

    iget-object v7, v7, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->bytes:[B

    const/4 v11, 0x0

    new-array v11, v11, [Ljava/nio/file/OpenOption;

    invoke-static {v9, v7, v11}, Ljava/nio/file/Files;->write(Ljava/nio/file/Path;[B[Ljava/nio/file/OpenOption;)Ljava/nio/file/Path;

    :cond_0
    invoke-interface {v6}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v10, v2, v6, v8}, Lcom/thegwchr/fuzzy/ModVault$Plan;->patch(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V

    goto :goto_1

    :cond_1
    goto :goto_0

    :cond_2
    move-object/from16 v8, p6

    invoke-static {p0, v8}, Lcom/thegwchr/fuzzy/ModMethods;->editor(Landroid/content/Context;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModVault$Editor;

    move-result-object v11

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v9, 0x0

    move-object v4, p2

    invoke-virtual/range {v3 .. v11}, Lcom/thegwchr/fuzzy/ModVault;->install(Ljava/lang/String;Ljava/io/InputStream;JLjava/util/concurrent/atomic/AtomicBoolean;Ljava/util/zip/ZipFile;Lcom/thegwchr/fuzzy/ModVault$Plan;Lcom/thegwchr/fuzzy/ModVault$Editor;)V

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModMethods;->installed(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    nop

    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    goto :goto_2

    :catch_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    invoke-static/range {p6 .. p6}, Lcom/thegwchr/fuzzy/ModsRpf7;->checkCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    new-instance p1, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p2, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p1

    :goto_2
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static installed(Ljava/lang/String;)V
    .locals 4

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsEngine;->get()Lcom/thegwchr/fuzzy/ModsEngine;

    move-result-object v0

    const-string v1, " terpasang. Mulai ulang game."

    const-string v2, " instalado. Reinicia el juego."

    const-string v3, " installed. Restart game."

    invoke-static {v3, v1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Separated \u2192 game/mods/: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$detail$10(Landroid/app/Activity;Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;Landroid/content/DialogInterface;I)V
    .locals 1

    new-instance p3, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    const-string v0, "?"

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p4

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    invoke-direct {p3, p0, p4}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    invoke-virtual {p2}, Lcom/thegwchr/fuzzy/ModVault$Pack;->name()Ljava/lang/String;

    move-result-object p4

    invoke-virtual {p3, p4}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p3

    new-instance p4, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda5;

    invoke-direct {p4, p0, p2}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda5;-><init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;)V

    invoke-virtual {p3, p1, p4}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->cancel()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method static synthetic lambda$detail$8(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;ILandroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->manage(Landroid/app/Activity;Ljava/io/File;I)V

    return-void
.end method

.method static synthetic lambda$detail$9(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;Landroid/content/DialogInterface;I)V
    .locals 0

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    const/4 p2, 0x3

    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->manage(Landroid/app/Activity;Ljava/io/File;I)V

    return-void
.end method

.method static synthetic lambda$manage$4(Landroid/app/Activity;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-interface {p1, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/thegwchr/fuzzy/ModVault$Pack;

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModMethods;->detail(Landroid/app/Activity;Lcom/thegwchr/fuzzy/ModVault$Pack;)V

    return-void
.end method

.method static synthetic lambda$manage$5(Landroid/app/Activity;ILjava/util/List;)V
    .locals 5

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    if-eqz p1, :cond_1

    const-string v0, "Tersimpan. Mulai ulang game."

    const-string v1, "Guardado. Reinicia el juego."

    const-string v2, "Saved. Restart the game."

    invoke-static {v2, v0, v1}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModMethods;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_1
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    if-nez p1, :cond_2

    const-string p1, "Belum ada mod terpisah"

    const-string p2, "No hay mods separados"

    const-string v0, "No separate mods installed"

    invoke-static {v0, p1, p2}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModMethods;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    :cond_2
    return-void

    :cond_3
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    new-array v0, p1, [Ljava/lang/String;

    const/4 v1, 0x0

    :goto_0
    if-ge v1, p1, :cond_6

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget-object v3, v2, Lcom/thegwchr/fuzzy/ModVault$Pack;->problem:Ljava/lang/String;

    if-eqz v3, :cond_4

    const-string v3, "[!] "

    goto :goto_1

    :cond_4
    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, "[ON] "

    goto :goto_1

    :cond_5
    const-string v3, "[OFF] "

    :goto_1
    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/ModVault$Pack;->name()Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    new-instance p1, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    sget-object v1, Lcom/thegwchr/fuzzy/ModMethods;->METHODS:[Ljava/lang/String;

    const/4 v2, 0x1

    aget-object v1, v1, v2

    invoke-direct {p1, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p2}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Ljava/util/List;)V

    invoke-virtual {p1, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->cancel()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method static synthetic lambda$manage$6(Landroid/app/Activity;Ljava/lang/Exception;)V
    .locals 0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModMethods;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$manage$7(Landroid/app/Activity;ILjava/io/File;)V
    .locals 9

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->busy()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-static {v0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_0

    move v5, v4

    goto :goto_0

    :cond_0
    move v5, v3

    :goto_0
    invoke-static {v0, v2, v5}, Lcom/thegwchr/fuzzy/ModMethods;->vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;

    move-result-object v0

    if-eqz p1, :cond_1

    move v2, v4

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Lcom/thegwchr/fuzzy/ModVault;->read(Z)Ljava/util/List;

    move-result-object v2

    if-eqz p2, :cond_7

    nop

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    const/4 v6, 0x0

    :cond_2
    :goto_2
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget-object v8, v7, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    invoke-virtual {v8, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    move-object v6, v7

    goto :goto_2

    :cond_3
    if-eqz v6, :cond_6

    if-ne p1, v4, :cond_4

    move p2, v4

    goto :goto_3

    :cond_4
    move p2, v3

    :goto_3
    const/4 v5, 0x3

    if-ne p1, v5, :cond_5

    move v3, v4

    :cond_5
    invoke-virtual {v0, v6, p2, v3}, Lcom/thegwchr/fuzzy/ModVault;->change(Lcom/thegwchr/fuzzy/ModVault$Pack;ZZ)V

    goto :goto_4

    :cond_6
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Refresh Mods Manager"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_4
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    new-instance p2, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda10;

    invoke-direct {p2, p0, p1, v2}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda10;-><init>(Landroid/app/Activity;ILjava/util/List;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    :cond_8
    :try_start_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "Mods Manager busy"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p1

    new-instance p2, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda11;

    invoke-direct {p2, p0, p1}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda11;-><init>(Landroid/app/Activity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :goto_5
    return-void
.end method

.method static synthetic lambda$managedRow$3(Landroid/app/Activity;Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModMethods;->manage(Landroid/app/Activity;Ljava/io/File;I)V

    return-void
.end method

.method static synthetic lambda$methodRow$0(Landroid/app/Activity;ILcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/DialogInterface;I)V
    .locals 1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMethods;->ready(Landroid/app/Activity;)Z

    move-result p3

    if-nez p3, :cond_0

    return-void

    :cond_0
    const-string p3, "launcher"

    const/4 p4, 0x0

    invoke-virtual {p0, p3, p4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    move p4, v0

    :cond_1
    const-string p1, "d4_separate_import"

    invoke-interface {p3, p1, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    invoke-static {p0, p2}, Lcom/thegwchr/fuzzy/ModMethods;->selection(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    return-void
.end method

.method static synthetic lambda$methodRow$1(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/content/DialogInterface;I)V
    .locals 3

    if-ltz p3, :cond_2

    const/4 p2, 0x1

    if-le p3, p2, :cond_0

    goto :goto_1

    :cond_0
    if-nez p3, :cond_1

    const-string p2, "Berkas game dicadangkan sebelum diganti. Hapus mod untuk memulihkannya."

    const-string v0, "Reemplaza archivos tras crear una copia. Desinstala para restaurar."

    const-string v1, "Replaces game files after backup. Uninstall to restore."

    invoke-static {v1, p2, v0}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const-string p2, "Mod dipasang di game/mods. Mod yang cocok berbagi salinan RPF. DLC baru didaftarkan di salinan update.rpf. Berkas asli tetap utuh."

    const-string v0, "Instala en game/mods. Los mods compatibles comparten copias RPF. Los DLC se registran en la copia de update.rpf. Se conservan los originales."

    const-string v1, "Installs into game/mods. Compatible mods share RPF copies. New DLC is registered in the copy of update.rpf. Originals stay intact."

    invoke-static {v1, p2, v0}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    const-string v0, "Hanya untuk impor berikutnya. Mod lama tidak dipindahkan. Script Hook V, .NET dan skrip eksternal belum didukung."

    const-string v1, "Solo para nuevas importaciones. Los mods actuales no se mueven. Sin Script Hook V, .NET ni scripts externos."

    const-string v2, "New imports only. Existing mods stay in place. No Script Hook V, .NET or external scripts."

    invoke-static {v2, v0, v1}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v1, "\n\n"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    sget-object v1, Lcom/thegwchr/fuzzy/ModMethods;->METHODS:[Ljava/lang/String;

    aget-object v1, v1, p3

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    invoke-virtual {v0, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setMessage(Ljava/lang/CharSequence;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p2

    const-string v0, "Select"

    const-string v1, "Pilih"

    const-string v2, "Elegir"

    invoke-static {v0, v1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p3, p1}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda6;-><init>(Landroid/app/Activity;ILcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    invoke-virtual {p2, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setPositiveButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->cancel()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$methodRow$2(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;Landroid/view/View;)V
    .locals 2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMethods;->ready(Landroid/app/Activity;)Z

    move-result p2

    if-nez p2, :cond_0

    return-void

    :cond_0
    new-instance p2, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    const-string v0, "Mod Installation Method"

    invoke-direct {p2, p0, v0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;-><init>(Landroid/app/Activity;Ljava/lang/CharSequence;)V

    sget-object v0, Lcom/thegwchr/fuzzy/ModMethods;->METHODS:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v1, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda7;-><init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    invoke-virtual {p2, v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setItems([Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->cancel()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p0, p1, p2}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->setNegativeButton(Ljava/lang/String;Landroid/content/DialogInterface$OnClickListener;)Lcom/thegwchr/fuzzy/GtaFrontend$Builder;

    move-result-object p0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/GtaFrontend$Builder;->show()Lcom/thegwchr/fuzzy/GtaFrontend$Shown;

    return-void
.end method

.method static synthetic lambda$rootRpf$11(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method private static manage(Landroid/app/Activity;Ljava/io/File;I)V
    .locals 2

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMethods;->ready(Landroid/app/Activity;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Landroid/os/AsyncTask;->SERIAL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-instance v1, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p2, p1}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda9;-><init>(Landroid/app/Activity;ILjava/io/File;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static managedRow(Landroid/app/Activity;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;
    .locals 4

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v1, "Kelola mod terpisah"

    const-string v2, "Gestionar mods separados"

    const-string v3, "Manage separate mods"

    invoke-static {v3, v1, v2}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    new-instance v1, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static methodRow(Landroid/app/Activity;)Lcom/thegwchr/fuzzy/GtaFrontend$Row;
    .locals 2

    new-instance v0, Lcom/thegwchr/fuzzy/GtaFrontend$Row;

    const-string v1, "Mod Installation Method"

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;-><init>(Landroid/content/Context;Ljava/lang/CharSequence;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModMethods;->selection(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    new-instance v1, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v0}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda8;-><init>(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V

    invoke-virtual {v0, v1}, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static declared-synchronized oivMirror(Landroid/content/Context;Ljava/io/File;)Lcom/thegwchr/fuzzy/ModMirror;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v0, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v0

    if-eqz p0, :cond_1

    if-eqz p1, :cond_1

    :try_start_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMethods;->separate(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    invoke-static {p0, p1, v1}, Lcom/thegwchr/fuzzy/ModMethods;->vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;

    move-result-object p0

    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/ModMirror;->recover()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_1
    :goto_0
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0
.end method

.method static declared-synchronized ownsModsUpdate(Landroid/content/Context;Ljava/io/File;)Z
    .locals 4

    const-class v0, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v0

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance v2, Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v3

    invoke-direct {v2, p0, p1, v1, v3}, Lcom/thegwchr/fuzzy/ModVault;-><init>(Ljava/io/File;Ljava/io/File;ILjava/util/List;)V

    iget-object p0, v2, Lcom/thegwchr/fuzzy/ModVault;->mirror:Lcom/thegwchr/fuzzy/ModMirror;

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/ModMirror;->ownsUpdate()Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return p0

    :catchall_0
    move-exception p0

    goto :goto_0

    :catch_0
    move-exception p0

    :try_start_1
    const-string p1, "D4Mods"

    const-string v1, "Cannot establish update.rpf ownership"

    invoke-static {p1, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    const/4 p0, 0x1

    return p0

    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    :cond_1
    :goto_1
    monitor-exit v0

    return v1
.end method

.method private static patchTarget(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/RandomAccessFile;

    const-string v1, "r"

    invoke-direct {v0, p0, v1}, Ljava/io/RandomAccessFile;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v1

    const v2, 0x31505255

    if-ne v1, v2, :cond_0

    const-string p0, "update/update.rpf"
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    :cond_0
    const-wide/16 v2, 0x18

    :try_start_1
    invoke-virtual {v0, v2, v3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->readInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->reverseBytes(I)I

    move-result v2

    const v3, 0x32505255

    if-ne v1, v3, :cond_1

    if-lez v2, :cond_1

    const/16 v1, 0x1000

    if-gt v2, v1, :cond_1

    new-array p0, v2, [B

    invoke-virtual {v0, p0}, Ljava/io/RandomAccessFile;->readFully([B)V

    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V

    return-object p0

    :cond_1
    :try_start_2
    new-instance v1, Ljava/io/IOException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Invalid rollback: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static ready(Landroid/app/Activity;)Z
    .locals 3

    invoke-static {}, Lcom/thegwchr/fuzzy/ModMethods;->busy()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const-string v0, "Tunggu proses mod selesai"

    const-string v1, "Gestor ocupado"

    const-string v2, "Mods Manager busy"

    invoke-static {v2, v0, v1}, Lcom/thegwchr/fuzzy/ModMethods;->tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModMethods;->toast(Landroid/app/Activity;Ljava/lang/String;)V

    const/4 p0, 0x0

    return p0
.end method

.method static rootRpf(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModVault;->rootArchive(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    new-instance v0, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda0;

    invoke-direct {v0, p1}, Lcom/thegwchr/fuzzy/ModMethods$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    array-length v1, v0

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    new-instance v1, Ljava/io/File;

    const/4 v2, 0x0

    aget-object v3, v0, v2

    invoke-direct {v1, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1

    aget-object p0, v0, v2

    return-object p0

    :cond_1
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string v0, "Missing original game archive"

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
.end method

.method static declared-synchronized route(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;Ljava/util/concurrent/atomic/AtomicBoolean;JZ)Z
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-class v1, Lcom/thegwchr/fuzzy/ModMethods;

    monitor-enter v1

    :try_start_0
    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModVault;->compatible(Ljava/lang/String;)V

    if-eqz p6, :cond_5

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModVault;->standalone(Ljava/lang/String;)Z

    move-result p6

    if-nez p6, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/GameFolders;->game(Landroid/content/Context;)Ljava/io/File;

    move-result-object p6

    const/4 v0, 0x1

    invoke-static {p0, p6, v0}, Lcom/thegwchr/fuzzy/ModMethods;->vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;

    move-result-object p6

    invoke-virtual {p6, v0}, Lcom/thegwchr/fuzzy/ModVault;->read(Z)Ljava/util/List;

    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz p0, :cond_3

    const-wide/16 v2, 0x0

    cmp-long p1, p4, v2

    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const-wide/16 p4, -0x1

    :goto_0
    move-wide v4, p4

    move-object p5, p3

    move-wide p3, v4

    move-object p1, p2

    move-object p2, p0

    move-object p0, p6

    :try_start_1
    invoke-virtual/range {p0 .. p5}, Lcom/thegwchr/fuzzy/ModVault;->install(Ljava/lang/String;Ljava/io/InputStream;JLjava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p2, :cond_2

    :try_start_2
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V

    :cond_2
    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMethods;->installed(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    monitor-exit v1

    return v0

    :cond_3
    move-object p1, p2

    move-object p5, p3

    move-object p2, p0

    :try_start_3
    new-instance p0, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Cannot open "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    move-object p0, v0

    if-eqz p2, :cond_4

    :try_start_4
    invoke-virtual {p2}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    move-object p2, v0

    :try_start_5
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_4
    :goto_1
    throw p0
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catch_0
    move-exception v0

    goto :goto_3

    :cond_5
    :goto_2
    monitor-exit v1

    const/4 p0, 0x0

    return p0

    :catchall_2
    move-exception v0

    move-object p0, v0

    goto :goto_4

    :catch_1
    move-exception v0

    move-object p1, p2

    move-object p5, p3

    :goto_3
    move-object p0, v0

    :try_start_6
    invoke-static {p5}, Lcom/thegwchr/fuzzy/ModsRpf7;->checkCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    new-instance p2, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    invoke-virtual {p0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p1, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p2

    :goto_4
    monitor-exit v1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0
.end method

.method private static selection(Landroid/app/Activity;Lcom/thegwchr/fuzzy/GtaFrontend$Row;)V
    .locals 2

    iget-object v0, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    iget-object p1, p1, Lcom/thegwchr/fuzzy/GtaFrontend$Row;->value:Landroid/widget/TextView;

    sget-object v0, Lcom/thegwchr/fuzzy/ModMethods;->METHODS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMethods;->separate(Landroid/content/Context;)Z

    move-result p0

    aget-object p0, v0, p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static separate(Landroid/content/Context;)Z
    .locals 2

    const-string v0, "launcher"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "d4_separate_import"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    return p0
.end method

.method private static toast(Landroid/app/Activity;Ljava/lang/String;)V
    .locals 1

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private static tr(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isIndonesian()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result p1

    if-eqz p1, :cond_1

    move-object p1, p2

    goto :goto_0

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private static vault(Landroid/content/Context;Ljava/io/File;Z)Lcom/thegwchr/fuzzy/ModVault;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_1

    new-instance v0, Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->getDetectedVersion(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-direct {v0, v1, p1, v2, v3}, Lcom/thegwchr/fuzzy/ModVault;-><init>(Ljava/io/File;Ljava/io/File;ILjava/util/List;)V

    new-instance v1, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/ModMethods;->editor(Landroid/content/Context;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModVault$Editor;

    move-result-object v1

    iput-object v1, v0, Lcom/thegwchr/fuzzy/ModVault;->currentEditor:Lcom/thegwchr/fuzzy/ModVault$Editor;

    if-eqz p2, :cond_0

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0, p1, v0, p2}, Lcom/thegwchr/fuzzy/ModMethods;->claimDirect(Landroid/content/Context;Ljava/io/File;Lcom/thegwchr/fuzzy/ModVault;Ljava/util/Set;)V

    :cond_0
    return-object v0

    :cond_1
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Select a game folder"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method
