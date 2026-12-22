.class final Lcom/thegwchr/fuzzy/ModMirror;
.super Ljava/lang/Object;
.source "ModMirror.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/ModMirror$Group;
    }
.end annotation


# static fields
.field static final UPDATE:Ljava/lang/String; = "update/update.rpf"


# instance fields
.field private cachedNames:I

.field private final expected:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final index:Ljava/io/File;

.field final journal:Ljava/io/File;

.field private final listings:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field final mods:Ljava/io/File;

.field private final moves:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field final store:Ljava/io/File;

.field final vault:Lcom/thegwchr/fuzzy/ModVault;


# direct methods
.method constructor <init>(Lcom/thegwchr/fuzzy/ModVault;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->moves:Ljava/util/List;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->listings:Ljava/util/Map;

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->expected:Ljava/util/Map;

    iput-object p1, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    new-instance v1, Lcom/thegwchr/fuzzy/ModMirror$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/ModMirror$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {v0, v1}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    array-length v2, v0

    if-gt v2, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Ambiguous mods folders"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    array-length v2, v0

    if-ne v2, v1, :cond_2

    new-instance v1, Ljava/io/File;

    iget-object v2, p1, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    const/4 v3, 0x0

    aget-object v0, v0, v3

    invoke-direct {v1, v2, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_2
    new-instance v1, Ljava/io/File;

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    const-string v2, "mods"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    iput-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    const-string v2, ".d4-separated"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->store:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    iget-object v1, p1, Lcom/thegwchr/fuzzy/ModVault;->root:Ljava/io/File;

    const-string v2, "mirror.properties"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModVault;->root:Ljava/io/File;

    const-string v1, "moving"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    return-void
.end method

.method private checkEndpoint(Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/ModMirror;->roots()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->store:Ljava/io/File;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModVault;->root:Ljava/io/File;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    :cond_1
    new-instance p1, Ljava/io/IOException;

    const-string v0, "Invalid mod transaction path"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private collect(Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;Z)Lcom/thegwchr/fuzzy/ModMirror$Group;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Lcom/thegwchr/fuzzy/ModMirror$Group;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/thegwchr/fuzzy/ModMirror$Group;-><init>(Lcom/thegwchr/fuzzy/ModMirror-IA;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModVault;->packs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-eq v2, p2, :cond_1

    invoke-virtual {v2}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    :goto_1
    iget-object v4, v2, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    iget-object v4, v2, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {v0, v2, v3, p1}, Lcom/thegwchr/fuzzy/ModMirror$Group;->include(Lcom/thegwchr/fuzzy/ModVault$Pack;ILjava/lang/String;)V

    goto :goto_2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    :goto_2
    goto :goto_0

    :cond_2
    if-eqz p3, :cond_3

    iget-object p3, p2, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {p3, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p3

    invoke-virtual {v0, p2, p3, p1}, Lcom/thegwchr/fuzzy/ModMirror$Group;->include(Lcom/thegwchr/fuzzy/ModVault$Pack;ILjava/lang/String;)V

    :cond_3
    return-object v0
.end method

.method private commit(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    nop

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->moves:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/io/File;

    aget-object v6, v4, v2

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/ModMirror;->checkEndpoint(Ljava/io/File;)V

    aget-object v6, v4, v5

    invoke-direct {p0, v6}, Lcom/thegwchr/fuzzy/ModMirror;->checkEndpoint(Ljava/io/File;)V

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "s"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aget-object v7, v4, v2

    invoke-virtual {v7}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v6, v7}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "d"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v6, v4}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_0
    const-string v1, "count"

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v1, Ljava/io/File;

    const-string v3, "journal"

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModMirror;->save(Ljava/util/Properties;Ljava/io/File;)V

    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModMirror;->expected:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v3, v0}, Lcom/thegwchr/fuzzy/ModMirror;->verify(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_1

    :cond_1
    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-static {v1, p1}, Lcom/thegwchr/fuzzy/ModMirror;->rename(Ljava/io/File;Ljava/io/File;)V

    :try_start_0
    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModMirror;->moves:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, [Ljava/io/File;

    aget-object v0, p2, v2

    aget-object p2, p2, v5

    invoke-static {v0, p2}, Lcom/thegwchr/fuzzy/ModMirror;->rename(Ljava/io/File;Ljava/io/File;)V

    goto :goto_2

    :cond_2
    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p1

    invoke-static {p1}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/ModMirror;->recover()V

    return-void

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Lcom/thegwchr/fuzzy/ModMirror;->recover()V

    throw p1
.end method

.method private compose(Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;ZZLjava/util/Properties;Ljava/io/File;Lcom/thegwchr/fuzzy/ModVault$Editor;[BLjava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v3, p1

    move-object/from16 v1, p2

    move/from16 v2, p4

    move-object/from16 v8, p5

    move-object/from16 v5, p6

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v3, v8}, Lcom/thegwchr/fuzzy/ModMirror;->livePath(Ljava/lang/String;Ljava/util/Properties;)Ljava/io/File;

    move-result-object v10

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v0, Lcom/thegwchr/fuzzy/ModMirror;->expected:Ljava/util/Map;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModMirror;->stamp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v4, v10, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    invoke-direct/range {p0 .. p3}, Lcom/thegwchr/fuzzy/ModMirror;->collect(Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;Z)Lcom/thegwchr/fuzzy/ModMirror$Group;

    move-result-object v4

    invoke-direct {v0, v3, v1, v2}, Lcom/thegwchr/fuzzy/ModMirror;->collect(Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;Z)Lcom/thegwchr/fuzzy/ModMirror$Group;

    move-result-object v6

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v7

    if-eqz v7, :cond_1

    return-void

    :cond_1
    if-eqz v2, :cond_3

    iget-object v7, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/ModVault;->claimed:Ljava/util/Set;

    invoke-interface {v7, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_0

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Direct mod conflict: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_0
    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v7

    const/4 v11, 0x0

    if-eqz v7, :cond_6

    const-string v7, "update/android/dlcpacks/"

    invoke-virtual {v9, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    const-string v7, "/dlc.rpf"

    invoke-virtual {v9, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v7, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    invoke-static {v7, v9}, Lcom/thegwchr/fuzzy/ModMirror;->findIgnoreCaseFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_6

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v7

    const-string v12, "dlc.rpf"

    invoke-virtual {v12}, Ljava/lang/String;->length()I

    move-result v12

    sub-int/2addr v7, v12

    invoke-virtual {v9, v11, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    iget-object v12, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v12, v12, Lcom/thegwchr/fuzzy/ModVault;->packs:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_1
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_6

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-eq v13, v1, :cond_5

    invoke-virtual {v13}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v14

    if-eqz v14, :cond_5

    iget-object v14, v13, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v14}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_2
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    invoke-static {v15}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v15, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_4

    goto :goto_2

    :cond_4
    new-instance v0, Ljava/io/IOException;

    invoke-virtual {v13}, Lcom/thegwchr/fuzzy/ModVault$Pack;->name()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DLC still needed by "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5
    goto :goto_1

    :cond_6
    const-string v7, "base/"

    if-nez v2, :cond_8

    iget-object v12, v4, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-ne v12, v1, :cond_8

    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->edited()Z

    move-result v12

    if-eqz v12, :cond_8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v8, v12}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Remove the dependent patches first: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_3
    if-eqz v2, :cond_a

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v12

    if-nez v12, :cond_a

    iget-object v12, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-eq v12, v1, :cond_9

    goto :goto_4

    :cond_9
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot replace an archive with active patches: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    :goto_4
    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->edited()Z

    move-result v12

    if-eqz v12, :cond_c

    iget-object v12, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->dlcs:Ljava/util/Set;

    invoke-interface {v12}, Ljava/util/Set;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_c

    iget-object v12, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->changes:Ljava/util/Map;

    const-string v13, "common/data/dlclist.xml"

    invoke-interface {v12, v13}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_b

    goto :goto_5

    :cond_b
    new-instance v0, Ljava/io/IOException;

    const-string v1, "DLC registration conflicts with a full dlclist.xml replacement"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_c
    :goto_5
    iget-object v12, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->changes:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_f

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    const-string v14, ".rpf/"

    invoke-virtual {v13, v14}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v15

    :goto_7
    if-ltz v15, :cond_e

    iget-object v11, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->changes:Ljava/util/Map;

    add-int/lit8 v2, v15, 0x4

    move-object/from16 v16, v12

    const/4 v12, 0x0

    invoke-virtual {v13, v12, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v11, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_d

    add-int/lit8 v15, v15, 0x5

    invoke-virtual {v13, v14, v15}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v15

    move/from16 v2, p4

    move v11, v12

    move-object/from16 v12, v16

    goto :goto_7

    :cond_d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Conflicting nested archive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    move-object/from16 v16, v12

    move v12, v11

    move/from16 v2, p4

    move-object/from16 v12, v16

    goto :goto_6

    :cond_f
    move v12, v11

    invoke-virtual {v8, v9}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v11

    if-nez v11, :cond_10

    invoke-static {v10, v2}, Lcom/thegwchr/fuzzy/ModMirror;->verify(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_8

    :cond_10
    if-nez v2, :cond_26

    :goto_8
    new-instance v2, Ljava/io/File;

    iget-object v11, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v11, v11, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    invoke-direct {v2, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "source/"

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lcom/thegwchr/fuzzy/ModVault;->safe(Ljava/lang/String;)V

    invoke-static {v11}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_25

    new-instance v14, Ljava/io/File;

    iget-object v15, v0, Lcom/thegwchr/fuzzy/ModMirror;->store:Ljava/io/File;

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v12

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-direct {v14, v15, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_11

    invoke-virtual {v8, v7}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v14, v12}, Lcom/thegwchr/fuzzy/ModMirror;->verify(Ljava/io/File;Ljava/lang/String;)V

    iget-object v12, v0, Lcom/thegwchr/fuzzy/ModMirror;->expected:Ljava/util/Map;

    invoke-virtual {v8, v7}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-interface {v12, v14, v15}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_11
    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v12

    if-eqz v12, :cond_13

    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v12

    if-eqz v12, :cond_13

    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->edited()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_12

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModVault;->validateRpf(Ljava/io/File;)V

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModMirror;->stamp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v7, v2}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    invoke-direct {v0, v10, v14}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    move-object v2, v10

    goto :goto_9

    :cond_12
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "OpenIV conflict: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    if-eqz v11, :cond_14

    move-object v2, v14

    :cond_14
    :goto_9
    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v12

    if-nez v12, :cond_16

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->edited()Z

    move-result v12

    if-nez v12, :cond_15

    new-instance v12, Ljava/io/File;

    iget-object v15, v4, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    invoke-virtual {v0, v15}, Lcom/thegwchr/fuzzy/ModMirror;->parked(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/io/File;

    move-result-object v15

    invoke-direct {v12, v15, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v10, v12}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    move-object/from16 v16, v2

    goto :goto_a

    :cond_15
    new-instance v12, Ljava/io/File;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v16, v2

    const-string v2, "old/"

    invoke-virtual {v15, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v12, v5, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v10, v12}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    goto :goto_a

    :cond_16
    move-object/from16 v16, v2

    :goto_a
    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v2

    const-string v12, "live/"

    if-eqz v2, :cond_18

    invoke-virtual {v8, v9}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v11, :cond_17

    invoke-direct {v0, v14, v10}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    invoke-virtual {v8, v7}, Ljava/util/Properties;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_17
    return-void

    :cond_18
    iget-object v2, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-eqz v2, :cond_1c

    iget-object v2, v4, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget-object v7, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-ne v2, v7, :cond_19

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->edited()Z

    move-result v2

    if-nez v2, :cond_19

    move-object v2, v10

    goto :goto_b

    :cond_19
    new-instance v2, Ljava/io/File;

    iget-object v7, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    invoke-virtual {v0, v7}, Lcom/thegwchr/fuzzy/ModMirror;->parked(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/io/File;

    move-result-object v7

    invoke-direct {v2, v7, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_b
    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    const/4 v11, 0x0

    :goto_c
    iget-object v7, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v11, v7, :cond_1a

    iget-object v7, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v7, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1a

    add-int/lit8 v11, v11, 0x1

    goto :goto_c

    :cond_1a
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_1b

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v13

    invoke-static {v13, v14}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    iget-object v13, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    iget-object v13, v13, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "size."

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v14

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v13, v11}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v7, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1b

    goto :goto_d

    :cond_1b
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing replacement: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1c
    move-object/from16 v2, v16

    :goto_d
    nop

    if-eqz p4, :cond_1d

    invoke-virtual {v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;->empty()Z

    move-result v4

    if-nez v4, :cond_1d

    iget-object v4, v6, Lcom/thegwchr/fuzzy/ModMirror$Group;->whole:Lcom/thegwchr/fuzzy/ModVault$Pack;

    if-eq v4, v1, :cond_1d

    nop

    new-instance v2, Lcom/thegwchr/fuzzy/ModMirror$Group;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Lcom/thegwchr/fuzzy/ModMirror$Group;-><init>(Lcom/thegwchr/fuzzy/ModMirror-IA;)V

    iget-object v4, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v4

    invoke-virtual {v2, v1, v4, v3}, Lcom/thegwchr/fuzzy/ModMirror$Group;->include(Lcom/thegwchr/fuzzy/ModVault$Pack;ILjava/lang/String;)V

    move-object v11, v2

    move-object v2, v10

    goto :goto_e

    :cond_1d
    move-object v11, v6

    :goto_e
    nop

    invoke-virtual {v6}, Lcom/thegwchr/fuzzy/ModMirror$Group;->edited()Z

    move-result v1

    if-eqz v1, :cond_23

    if-eqz p7, :cond_22

    new-instance v1, Ljava/io/File;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v4, v4, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    invoke-direct {v1, v4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1e

    new-instance v2, Ljava/io/File;

    iget-object v1, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    iget-object v4, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {v4, v3}, Lcom/thegwchr/fuzzy/ModVault;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_1e
    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    iget-object v1, v0, Lcom/thegwchr/fuzzy/ModMirror;->expected:Ljava/util/Map;

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModMirror;->stamp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v14, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "new/"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v14, v5, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v15

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    new-instance v13, Ljava/io/FileInputStream;

    invoke-direct {v13, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-wide/16 v17, -0x1

    move-object/from16 v19, p8

    move-object/from16 v20, p9

    :try_start_0
    invoke-static/range {v13 .. v20}, Lcom/thegwchr/fuzzy/ModVault;->copy(Ljava/io/InputStream;Ljava/io/File;JJ[BLjava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v13}, Ljava/io/InputStream;->close()V

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v17

    cmp-long v1, v15, v17

    if-nez v1, :cond_21

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    cmp-long v1, v6, v1

    if-nez v1, :cond_21

    iget-object v1, v11, Lcom/thegwchr/fuzzy/ModMirror$Group;->changes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1f

    iget-object v4, v11, Lcom/thegwchr/fuzzy/ModMirror$Group;->changes:Ljava/util/Map;

    const/4 v7, 0x0

    move-object/from16 v1, p7

    move-object/from16 v6, p9

    move-object v2, v14

    invoke-static/range {v1 .. v7}, Lcom/thegwchr/fuzzy/ModVault;->edit(Lcom/thegwchr/fuzzy/ModVault$Editor;Ljava/io/File;Ljava/lang/String;Ljava/util/Map;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;I)V

    goto :goto_f

    :cond_1f
    move-object/from16 v1, p7

    :goto_f
    iget-object v2, v11, Lcom/thegwchr/fuzzy/ModMirror$Group;->dlcs:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_20

    invoke-static/range {p9 .. p9}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-static {v14}, Lcom/thegwchr/fuzzy/ModVault;->validateRpf(Ljava/io/File;)V

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v11, Lcom/thegwchr/fuzzy/ModMirror$Group;->dlcs:Ljava/util/Set;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-interface {v1, v14, v2}, Lcom/thegwchr/fuzzy/ModVault$Editor;->register(Ljava/io/File;Ljava/util/List;)V

    invoke-static {v14}, Lcom/thegwchr/fuzzy/ModVault;->validateRpf(Ljava/io/File;)V

    :cond_20
    move-object v2, v14

    goto :goto_11

    :cond_21
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Changed archive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    invoke-virtual {v13}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_10

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_10
    throw v1

    :cond_22
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF editor unavailable"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_23
    :goto_11
    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    array-length v1, v1

    const/16 v3, 0x200

    if-ge v1, v3, :cond_24

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModMirror;->stamp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v9, v1}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v8, v1, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    invoke-direct {v0, v2, v10}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    return-void

    :cond_24
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Path too long"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_25
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid mod source"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_26
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Refresh Mods Manager: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static findIgnoreCaseFile(Ljava/io/File;Ljava/lang/String;)Z
    .locals 6

    nop

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p1, v2

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_2

    new-instance v4, Lcom/thegwchr/fuzzy/ModMirror$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lcom/thegwchr/fuzzy/ModMirror$$ExternalSyntheticLambda0;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v4}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1

    array-length v4, v3

    const/4 v5, 0x1

    if-eq v4, v5, :cond_0

    goto :goto_1

    :cond_0
    new-instance v4, Ljava/io/File;

    aget-object v3, v3, v1

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p0, v4

    goto :goto_2

    :cond_1
    :goto_1
    return v1

    :cond_2
    move-object p0, v4

    :goto_2
    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v3

    invoke-static {v3}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v1

    :cond_3
    nop

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    return p0
.end method

.method private hasDlc(Ljava/lang/String;)Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "update/android/dlcpacks/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "/dlc.rpf"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/ModMirror;->findIgnoreCaseFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-static {v0, p1}, Lcom/thegwchr/fuzzy/ModMirror;->findIgnoreCaseFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    :goto_1
    return p1
.end method

.method static id(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/lang/String;
    .locals 2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v0, ".pending-"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$findIgnoreCaseFile$1(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    invoke-virtual {p2, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$new$0(Ljava/io/File;Ljava/lang/String;)Z
    .locals 0

    const-string p0, "mods"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$prepare$2(Ljava/lang/String;)Ljava/util/Map;
    .locals 0

    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    return-object p0
.end method

.method private livePath(Ljava/lang/String;Ljava/util/Properties;)Ljava/io/File;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/thegwchr/fuzzy/ModMirror;->existing(Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "live/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    const/4 v1, 0x1

    invoke-direct {p0, v0, p1, v1}, Lcom/thegwchr/fuzzy/ModMirror;->locate(Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v0

    :goto_0
    if-eqz p2, :cond_2

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    :cond_1
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Managed mod moved or missing: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2
    :goto_1
    return-object v0
.end method

.method private static load(Ljava/io/File;)Ljava/util/Properties;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/Properties;

    invoke-direct {v0}, Ljava/util/Properties;-><init>()V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/io/BufferedInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    :try_start_0
    invoke-virtual {v0, v1}, Ljava/util/Properties;->load(Ljava/io/InputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    goto :goto_1

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0

    :cond_0
    :goto_1
    return-object v0
.end method

.method private locate(Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;
    .locals 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    nop

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_b

    aget-object v4, v0, v3

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_1

    if-nez p3, :cond_0

    return-object v6

    :cond_0
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object p1, v5

    goto/16 :goto_4

    :cond_1
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_a

    iget-object v5, p0, Lcom/thegwchr/fuzzy/ModMirror;->listings:Ljava/util/Map;

    invoke-interface {v5, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    if-nez v5, :cond_6

    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_5

    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    array-length v8, v5

    move v9, v2

    :goto_1
    if-ge v9, v8, :cond_3

    aget-object v10, v5, v9

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModVault;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v7, v11, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_2

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModVault;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, ""

    invoke-interface {v7, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_3
    iget-object v8, p0, Lcom/thegwchr/fuzzy/ModMirror;->listings:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->size()I

    move-result v8

    const/16 v9, 0x80

    if-ge v8, v9, :cond_4

    iget v8, p0, Lcom/thegwchr/fuzzy/ModMirror;->cachedNames:I

    array-length v9, v5

    add-int/2addr v8, v9

    const/16 v9, 0x2000

    if-gt v8, v9, :cond_4

    iget-object v8, p0, Lcom/thegwchr/fuzzy/ModMirror;->listings:Ljava/util/Map;

    invoke-interface {v8, p1, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget v8, p0, Lcom/thegwchr/fuzzy/ModMirror;->cachedNames:I

    array-length v5, v5

    add-int/2addr v8, v5

    iput v8, p0, Lcom/thegwchr/fuzzy/ModMirror;->cachedNames:I

    :cond_4
    move-object v5, v7

    goto :goto_2

    :cond_5
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Cannot inspect "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_6
    :goto_2
    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModVault;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v5, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_8

    if-nez p3, :cond_7

    return-object v6

    :cond_7
    goto :goto_3

    :cond_8
    move-object v4, v5

    :goto_3
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_9

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    move-object p1, v5

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_9
    new-instance p1, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Ambiguous mod path: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_a
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Not a folder: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_b
    if-eqz p3, :cond_c

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_d

    :cond_c
    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result p2

    if-eqz p2, :cond_e

    :cond_d
    return-object p1

    :cond_e
    new-instance p2, Ljava/io/IOException;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Invalid mod file: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method private static mkdir(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Cannot create "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    :goto_0
    return-void
.end method

.method private move(Ljava/io/File;Ljava/io/File;)V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->moves:Ljava/util/List;

    filled-new-array {p1, p2}, [Ljava/io/File;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method static patch(Lcom/thegwchr/fuzzy/ModVault$Pack;I)Z
    .locals 2

    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "patch."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static plain(Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->isSymbolicLink(Ljava/nio/file/Path;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Unsafe mod path: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static rename(Ljava/io/File;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModMirror;->mkdir(Ljava/io/File;)V

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModVault;->moveLocal(Ljava/io/File;Ljava/io/File;Z)V

    return-void

    :cond_0
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Refusing to overwrite: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private resetListings()V
    .locals 1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->listings:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, 0x0

    iput v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->cachedNames:I

    return-void
.end method

.method private roots()Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModVault;->external:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "mods"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    iget-object v3, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v3, v3, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Invalid mods root"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    return-object v0
.end method

.method static save(Ljava/util/Properties;Ljava/io/File;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 p1, 0x0

    :try_start_0
    invoke-virtual {p0, v0, p1}, Ljava/util/Properties;->store(Ljava/io/OutputStream;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p0

    invoke-virtual {p0}, Ljava/io/FileDescriptor;->sync()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method static shared(Lcom/thegwchr/fuzzy/ModVault$Pack;)Z
    .locals 1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    const-string v0, "mirror"

    invoke-virtual {p0, v0}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static stamp(Ljava/io/File;)Ljava/lang/String;
    .locals 4

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    invoke-virtual {p0}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static verify(Ljava/io/File;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModMirror;->stamp(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    :cond_0
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Mod file changed outside Mods Manager: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method change(Lcom/thegwchr/fuzzy/ModVault$Pack;ZZZLcom/thegwchr/fuzzy/ModVault$Editor;Ljava/util/concurrent/atomic/AtomicBoolean;[B)V
    .locals 14
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move/from16 v5, p3

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->problem:Ljava/lang/String;

    if-nez v0, :cond_c

    const/4 v0, 0x0

    if-nez p2, :cond_0

    invoke-virtual {p1}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    if-nez p2, :cond_1

    if-nez p4, :cond_1

    if-ne v4, v5, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->moves:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/ModMirror;->resetListings()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->expected:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->mods:Ljava/io/File;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->store:Ljava/io/File;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModMirror;->plain(Ljava/io/File;)V

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/io/File;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModMirror;->store:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ".work-"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v7, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v11, Ljava/io/File;

    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v2, v2, Lcom/thegwchr/fuzzy/ModVault;->root:Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v11, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v12, Ljava/io/File;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModVault;->root:Ljava/io/File;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->id(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, ".removed-"

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v12, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v11}, Lcom/thegwchr/fuzzy/ModMirror;->mkdir(Ljava/io/File;)V

    :try_start_0
    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModMirror;->mkdir(Ljava/io/File;)V

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModMirror;->load(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v6

    if-nez v4, :cond_2

    if-eqz v5, :cond_3

    :cond_2
    iget-object v1, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :goto_1
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/lang/String;

    invoke-static/range {p6 .. p6}, Lcom/thegwchr/fuzzy/ModVault;->check(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    move-object v1, p0

    move-object v3, p1

    move-object/from16 v8, p5

    move-object/from16 v10, p6

    move-object/from16 v9, p7

    invoke-direct/range {v1 .. v10}, Lcom/thegwchr/fuzzy/ModMirror;->compose(Ljava/lang/String;Lcom/thegwchr/fuzzy/ModVault$Pack;ZZLjava/util/Properties;Ljava/io/File;Lcom/thegwchr/fuzzy/ModVault$Editor;[BLjava/util/concurrent/atomic/AtomicBoolean;)V

    move/from16 v5, p3

    goto :goto_1

    :cond_3
    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    new-instance v4, Ljava/io/File;

    const-string v5, "previous"

    invoke-direct {v4, v11, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v2, v4}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    :cond_4
    invoke-virtual {v6}, Ljava/util/Properties;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    new-instance v2, Ljava/io/File;

    const-string v4, "next"

    invoke-direct {v2, v11, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v6, v2}, Lcom/thegwchr/fuzzy/ModMirror;->save(Ljava/util/Properties;Ljava/io/File;)V

    iget-object v4, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    invoke-direct {p0, v2, v4}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    :cond_5
    if-eqz p2, :cond_6

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v4, v4, Lcom/thegwchr/fuzzy/ModVault;->root:Ljava/io/File;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->id(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v0, v2}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    goto :goto_2

    :cond_6
    if-eqz p4, :cond_7

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    invoke-direct {p0, v0, v12}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_7
    const-string v2, "disabled"

    if-eqz p3, :cond_8

    :try_start_1
    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->disabled:Ljava/io/File;

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v11, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {p0, v0, v4}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    goto :goto_2

    :cond_8
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v11, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v2

    new-array v0, v0, [Ljava/nio/file/attribute/FileAttribute;

    invoke-static {v2, v0}, Ljava/nio/file/Files;->createFile(Ljava/nio/file/Path;[Ljava/nio/file/attribute/FileAttribute;)Ljava/nio/file/Path;

    iget-object v0, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->disabled:Ljava/io/File;

    invoke-direct {p0, v4, v0}, Lcom/thegwchr/fuzzy/ModMirror;->move(Ljava/io/File;Ljava/io/File;)V

    :goto_2
    move-object/from16 v10, p6

    invoke-direct {p0, v11, v10}, Lcom/thegwchr/fuzzy/ModMirror;->commit(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    if-eqz p4, :cond_9

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v0, v0, Lcom/thegwchr/fuzzy/ModVault;->packs:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    invoke-virtual/range {p0 .. p1}, Lcom/thegwchr/fuzzy/ModMirror;->parked(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModVault;->erase(Ljava/io/File;)V

    invoke-virtual/range {p0 .. p1}, Lcom/thegwchr/fuzzy/ModMirror;->parked(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_9

    invoke-static {v12}, Lcom/thegwchr/fuzzy/ModVault;->erase(Ljava/io/File;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_9
    invoke-direct {p0}, Lcom/thegwchr/fuzzy/ModMirror;->resetListings()V

    iget-object p1, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModVault;->erase(Ljava/io/File;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_a

    invoke-static {v11}, Lcom/thegwchr/fuzzy/ModVault;->erase(Ljava/io/File;)V

    :cond_a
    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/ModMirror;->resetListings()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModVault;->erase(Ljava/io/File;)V

    invoke-virtual {v7}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-static {v11}, Lcom/thegwchr/fuzzy/ModVault;->erase(Ljava/io/File;)V

    :cond_b
    throw p1

    :cond_c
    new-instance v0, Ljava/io/IOException;

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->problem:Ljava/lang/String;

    invoke-direct {v0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method excludeDlcs(Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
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

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModMirror;->load(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Properties;->stringPropertyNames()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const-string v2, "update/android/dlcpacks/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "/dlc.rpf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x3

    aget-object v1, v1, v2

    invoke-interface {p1, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    goto :goto_0

    :cond_1
    return-void
.end method

.method existing(Ljava/lang/String;)Ljava/io/File;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModVault;->safe(Ljava/lang/String;)V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v1, "update/update.rpf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x7

    if-nez v1, :cond_0

    const-string v1, "update/update2.rpf"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    const-string v1, "android"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "x64"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    const-string v1, "update/android/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/16 v1, 0xf

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "update/x64/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "update/64/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v3, "update/android/dlcpacks/"

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "x64/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_3
    nop

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/ModMirror;->roots()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_5
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const/4 v5, 0x0

    invoke-direct {p0, v2, v4, v5}, Lcom/thegwchr/fuzzy/ModMirror;->locate(Ljava/io/File;Ljava/lang/String;Z)Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_5

    invoke-virtual {v4, v1}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_0

    :cond_6
    if-nez v1, :cond_7

    nop

    move-object v1, v4

    goto :goto_0

    :cond_7
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Multiple active copies: "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " and "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_8
    return-object v1
.end method

.method ownsUpdate()Z
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModMirror;->load(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v0

    const-string v1, "update/update.rpf"

    invoke-virtual {v0, v1}, Ljava/util/Properties;->containsKey(Ljava/lang/Object;)Z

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

.method parked(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/io/File;
    .locals 2

    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModMirror;->store:Ljava/io/File;

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModMirror;->id(Lcom/thegwchr/fuzzy/ModVault$Pack;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method prepare(Lcom/thegwchr/fuzzy/ModVault$Pack;Lcom/thegwchr/fuzzy/ModVault$Plan;[BLjava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/ModMirror;->resetListings()V

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    const-string v4, "mirror"

    const-string v5, "2"

    invoke-virtual {v3, v4, v5}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v4, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x3

    const-string v7, "/"

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v8, "update/android/dlcpacks/[^/]+/dlc\\.rpf"

    invoke-virtual {v5, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    iget-object v8, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v8, v8, Lcom/thegwchr/fuzzy/ModVault;->game:Ljava/io/File;

    invoke-static {v8, v5}, Lcom/thegwchr/fuzzy/ModMirror;->findIgnoreCaseFile(Ljava/io/File;Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v5, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5

    aget-object v5, v5, v6

    invoke-interface {v3, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    goto :goto_0

    :cond_1
    iget-object v4, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "update/android/dlcpacks/[^/]+/dlc[0-9]+\\.rpf"

    invoke-virtual {v8, v9}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v8, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    aget-object v8, v8, v6

    invoke-interface {v3, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_3

    invoke-direct {v0, v8}, Lcom/thegwchr/fuzzy/ModMirror;->hasDlc(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    goto :goto_2

    :cond_2
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing main dlc.rpf: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    :goto_2
    goto :goto_1

    :cond_4
    iget-object v4, v2, Lcom/thegwchr/fuzzy/ModVault$Plan;->dlc:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModVault;->lower(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_6

    invoke-direct {v0, v6}, Lcom/thegwchr/fuzzy/ModMirror;->hasDlc(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_5

    goto :goto_4

    :cond_5
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Missing DLC archive: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    :goto_4
    goto :goto_3

    :cond_7
    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_8

    iget-object v4, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    const-string v5, "dlc"

    invoke-static {v7, v3}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v5, v3}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v3, v2, Lcom/thegwchr/fuzzy/ModVault$Plan;->patches:Ljava/util/Map;

    new-instance v4, Lcom/thegwchr/fuzzy/ModMirror$$ExternalSyntheticLambda1;

    invoke-direct {v4}, Lcom/thegwchr/fuzzy/ModMirror$$ExternalSyntheticLambda1;-><init>()V

    const-string v5, "update/update.rpf"

    invoke-interface {v3, v5, v4}, Ljava/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    :cond_8
    nop

    iget-object v2, v2, Lcom/thegwchr/fuzzy/ModVault$Plan;->patches:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_13

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/thegwchr/fuzzy/ModMirror;->existing(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    if-nez v7, :cond_9

    iget-object v7, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    invoke-virtual {v7, v6}, Lcom/thegwchr/fuzzy/ModVault;->resolve(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_6

    :cond_9
    move-object v7, v6

    :goto_6
    iget-object v8, v0, Lcom/thegwchr/fuzzy/ModMirror;->vault:Lcom/thegwchr/fuzzy/ModVault;

    iget-object v8, v8, Lcom/thegwchr/fuzzy/ModVault;->packs:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_7
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/thegwchr/fuzzy/ModVault$Pack;

    invoke-virtual {v9}, Lcom/thegwchr/fuzzy/ModVault$Pack;->enabled()Z

    move-result v10

    if-eqz v10, :cond_b

    iget-object v9, v9, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :cond_a
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_a

    move-object v7, v10

    :cond_b
    goto :goto_7

    :cond_c
    iget-object v8, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_d

    goto :goto_8

    :cond_d
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Whole archive and patch in the same package: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    iget-object v6, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/16 v8, 0x1000

    if-ge v6, v8, :cond_12

    iget-object v6, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    iget-object v9, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {v9, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v9, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "path."

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10, v7}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v7, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "patch."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    invoke-interface {v10}, Ljava/util/Map;->size()I

    move-result v10

    invoke-static {v10}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v7, v9, v10}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    nop

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    move v7, v3

    :goto_9
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_11

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    new-instance v12, Ljava/io/File;

    iget-object v11, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "item-"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "-"

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-direct {v12, v11, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    add-int/lit8 v4, v4, 0x1

    if-gt v4, v8, :cond_10

    invoke-virtual {v10}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v11

    new-instance v13, Ljava/io/File;

    iget-object v14, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->dir:Ljava/io/File;

    const-string v15, "work"

    invoke-direct {v13, v14, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_f

    invoke-static {v10, v12}, Lcom/thegwchr/fuzzy/ModMirror;->rename(Ljava/io/File;Ljava/io/File;)V

    goto :goto_a

    :cond_f
    new-instance v11, Ljava/io/FileInputStream;

    invoke-direct {v11, v10}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :try_start_0
    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v15, -0x1

    move-object/from16 v17, p3

    move-object/from16 v18, p4

    invoke-static/range {v11 .. v18}, Lcom/thegwchr/fuzzy/ModVault;->copy(Ljava/io/InputStream;Ljava/io/File;JJ[BLjava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v11}, Ljava/io/InputStream;->close()V

    :goto_a
    iget-object v10, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v13, "entry."

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, "."

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v10, v11, v9}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    iget-object v9, v1, Lcom/thegwchr/fuzzy/ModVault$Pack;->meta:Ljava/util/Properties;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "length."

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v11

    invoke-static {v11, v12}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v10, v11}, Ljava/util/Properties;->setProperty(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_9

    :catchall_0
    move-exception v0

    move-object v1, v0

    :try_start_1
    invoke-virtual {v11}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_b

    :catchall_1
    move-exception v0

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v1

    :cond_10
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Too many patches"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_11
    goto/16 :goto_5

    :cond_12
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Conflicting or excessive archive targets: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    return-void
.end method

.method recover()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModMirror;->load(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v0

    const-string v1, "count"

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_2

    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "s"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "d"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v2}, Lcom/thegwchr/fuzzy/ModMirror;->checkEndpoint(Ljava/io/File;)V

    invoke-direct {p0, v3}, Lcom/thegwchr/fuzzy/ModMirror;->checkEndpoint(Ljava/io/File;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {v3, v2}, Lcom/thegwchr/fuzzy/ModMirror;->rename(Ljava/io/File;Ljava/io/File;)V

    :cond_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->journal:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v0

    invoke-static {v0}, Ljava/nio/file/Files;->delete(Ljava/nio/file/Path;)V

    return-void
.end method

.method validate(Lcom/thegwchr/fuzzy/ModVault$Pack;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-direct {p0}, Lcom/thegwchr/fuzzy/ModMirror;->resetListings()V

    iget-object v0, p0, Lcom/thegwchr/fuzzy/ModMirror;->index:Ljava/io/File;

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModMirror;->load(Ljava/io/File;)Ljava/util/Properties;

    move-result-object v0

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModVault$Pack;->paths:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1, v0}, Lcom/thegwchr/fuzzy/ModMirror;->livePath(Ljava/lang/String;Ljava/util/Properties;)Ljava/io/File;

    move-result-object v2

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModVault;->key(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Properties;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lcom/thegwchr/fuzzy/ModMirror;->verify(Ljava/io/File;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    return-void
.end method
