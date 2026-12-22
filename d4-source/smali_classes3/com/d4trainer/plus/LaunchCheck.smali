.class public final Lcom/d4trainer/plus/LaunchCheck;
.super Ljava/lang/Object;
.source "LaunchCheck.java"


# static fields
.field private static final HEAVY:Ljava/lang/String; = "d4tLargePlayerAssets"

.field private static final PATHS:[Ljava/lang/String;

.field private static final checking:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private static launchingHeavy:Z


# instance fields
.field private activeMods:Z

.field private player:Lcom/d4trainer/plus/PackCheck;


# direct methods
.method static constructor <clinit>()V
    .locals 5

    const-string v0, "x64/dlcpacks"

    const-string v1, "dlcpacks"

    const-string v2, "update/android/dlcpacks"

    const-string v3, "update/x64/dlcpacks"

    const-string v4, "android/dlcpacks"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/LaunchCheck;->PATHS:[Ljava/lang/String;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/LaunchCheck;->checking:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static afterSync(Landroid/app/Activity;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 1

    new-instance v0, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, p1}, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda1;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method public static applyProfile(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "d4tLargePlayerAssets"

    sget-boolean v1, Lcom/d4trainer/plus/LaunchCheck;->launchingHeavy:Z

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    return-void
.end method

.method private static describe(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 6

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {p1, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    new-instance p1, Ljava/io/File;

    invoke-direct {p1, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method static heavy(Landroid/content/Context;)Z
    .locals 2

    instance-of v0, p0, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p0

    const-string v0, "d4tLargePlayerAssets"

    invoke-virtual {p0, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    :goto_0
    return v1
.end method

.method private inspect(Landroid/content/Context;)Ljava/lang/String;
    .locals 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->resolveGameDir(Landroid/content/Context;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_23

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_0

    const/16 v16, 0x0

    goto/16 :goto_14

    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v1}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v5

    invoke-static {v1, v2, v5}, Lcom/thegwchr/fuzzy/ModMethods;->addRoots(Landroid/content/Context;Ljava/io/File;Ljava/util/ArrayList;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_0
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    iput-boolean v5, v0, Lcom/d4trainer/plus/LaunchCheck;->activeMods:Z

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x0

    if-eqz v5, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    const-string v7, "androidv.rpf"

    invoke-static {v5, v7}, Lcom/d4trainer/plus/LaunchCheck;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_1

    :cond_2
    new-instance v2, Lcom/d4trainer/plus/PackCheck;

    invoke-direct {v2}, Lcom/d4trainer/plus/PackCheck;-><init>()V

    iput-object v2, v0, Lcom/d4trainer/plus/LaunchCheck;->player:Lcom/d4trainer/plus/PackCheck;

    iget-object v0, v0, Lcom/d4trainer/plus/LaunchCheck;->player:Lcom/d4trainer/plus/PackCheck;

    invoke-virtual {v0, v1, v5, v6}, Lcom/d4trainer/plus/PackCheck;->inspect(Landroid/content/Context;Ljava/io/File;Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v5, v0}, Lcom/d4trainer/plus/LaunchCheck;->describe(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_3
    new-instance v0, Lcom/d4trainer/plus/PackCheck;

    invoke-direct {v0}, Lcom/d4trainer/plus/PackCheck;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/LinkedHashMap;

    invoke-direct {v5}, Ljava/util/LinkedHashMap;-><init>()V

    nop

    nop

    new-instance v7, Ljava/util/LinkedHashMap;

    invoke-direct {v7}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    :goto_2
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    const-string v12, "mpheist4"

    const-string v13, "dismemberment"

    if-eqz v11, :cond_12

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/io/File;

    sget-object v14, Lcom/d4trainer/plus/LaunchCheck;->PATHS:[Ljava/lang/String;

    array-length v15, v14

    move v3, v6

    const/16 v16, 0x0

    :goto_3
    if-ge v3, v15, :cond_11

    aget-object v6, v14, v3

    nop

    move/from16 p0, v3

    const-string v3, "/"

    invoke-virtual {v6, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    array-length v6, v3

    move-object/from16 v17, v3

    move-object/from16 v18, v4

    move-object v4, v11

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v6, :cond_5

    move/from16 v19, v3

    aget-object v3, v17, v19

    invoke-static {v4, v3}, Lcom/d4trainer/plus/LaunchCheck;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_5

    :cond_4
    add-int/lit8 v3, v19, 0x1

    goto :goto_4

    :cond_5
    :goto_5
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-nez v3, :cond_6

    move-object/from16 v17, v2

    move-object/from16 v19, v8

    goto/16 :goto_e

    :cond_6
    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v4, v13}, Lcom/d4trainer/plus/LaunchCheck;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v6

    move-object/from16 v17, v2

    const-string v2, "dlc[0-9]*\\.rpf"

    if-eqz v6, :cond_b

    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_a

    move-object/from16 v19, v8

    array-length v8, v6

    move-object/from16 v20, v6

    const/4 v6, 0x0

    :goto_6
    if-ge v6, v8, :cond_9

    move/from16 v21, v6

    aget-object v6, v20, v21

    move/from16 v22, v8

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v23

    if-nez v23, :cond_7

    move-object/from16 v23, v9

    goto :goto_7

    :cond_7
    if-nez v10, :cond_8

    move-object v10, v3

    :cond_8
    move-object/from16 v23, v9

    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v3, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7, v8, v9}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_7
    add-int/lit8 v6, v21, 0x1

    move/from16 v8, v22

    move-object/from16 v9, v23

    goto :goto_6

    :cond_9
    :goto_8
    move-object/from16 v23, v9

    goto :goto_9

    :cond_a
    move-object/from16 v19, v8

    goto :goto_8

    :cond_b
    move-object/from16 v19, v8

    move-object/from16 v23, v9

    :goto_9
    invoke-static {v4, v12}, Lcom/d4trainer/plus/LaunchCheck;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_c

    goto :goto_a

    :cond_c
    invoke-virtual {v3}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_d

    :goto_a
    move-object/from16 v9, v23

    goto :goto_e

    :cond_d
    if-nez v23, :cond_e

    move-object v9, v3

    goto :goto_b

    :cond_e
    move-object/from16 v9, v23

    :goto_b
    array-length v6, v4

    const/4 v8, 0x0

    :goto_c
    if-ge v8, v6, :cond_10

    move-object/from16 v20, v4

    aget-object v4, v20, v8

    move/from16 v21, v6

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v22

    if-eqz v22, :cond_f

    move-object/from16 v22, v2

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5, v6, v2}, Ljava/util/LinkedHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_d

    :cond_f
    move-object/from16 v22, v2

    :goto_d
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v4, v20

    move/from16 v6, v21

    move-object/from16 v2, v22

    goto :goto_c

    :cond_10
    :goto_e
    add-int/lit8 v3, p0, 0x1

    move-object/from16 v2, v17

    move-object/from16 v4, v18

    move-object/from16 v8, v19

    const/4 v6, 0x0

    goto/16 :goto_3

    :cond_11
    move-object/from16 v17, v2

    move-object/from16 v18, v4

    move-object/from16 v19, v8

    move-object/from16 v23, v9

    const/4 v6, 0x0

    goto/16 :goto_2

    :cond_12
    move-object/from16 v17, v2

    move-object/from16 v18, v4

    const/16 v16, 0x0

    const-string v2, "\n"

    const-string v3, "dlc.rpf"

    if-eqz v9, :cond_14

    invoke-virtual {v5, v3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_13

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v9, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_13
    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-virtual {v0, v1, v4}, Lcom/d4trainer/plus/PackCheck;->heistIssue(Landroid/content/Context;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_14

    invoke-virtual {v9}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_14
    if-eqz v10, :cond_16

    invoke-virtual {v7, v3}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_15

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v10, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_15
    invoke-virtual {v7}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v4

    const-string v5, "dismemberment.rpf"

    invoke-virtual {v0, v1, v4, v5}, Lcom/d4trainer/plus/PackCheck;->requiredIssue(Landroid/content/Context;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_16

    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_16
    invoke-virtual/range {v18 .. v18}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_f
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_19

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    const-string v5, "update.rpf"

    const-string v6, "x64v.rpf"

    const-string v7, "update/update.rpf"

    filled-new-array {v7, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x0

    :goto_10
    const/4 v7, 0x3

    if-ge v6, v7, :cond_18

    aget-object v7, v5, v6

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v7, 0x0

    invoke-virtual {v0, v1, v8, v7}, Lcom/d4trainer/plus/PackCheck;->inspect(Landroid/content/Context;Ljava/io/File;Z)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_17

    invoke-static {v8, v9}, Lcom/d4trainer/plus/LaunchCheck;->describe(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_17
    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    :cond_18
    goto :goto_f

    :cond_19
    invoke-virtual/range {v17 .. v17}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_22

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1a

    goto :goto_11

    :cond_1a
    array-length v6, v5

    const/4 v7, 0x0

    :goto_12
    if-ge v7, v6, :cond_21

    aget-object v8, v5, v7

    invoke-virtual {v0}, Lcom/d4trainer/plus/PackCheck;->exhausted()Z

    move-result v9

    if-eqz v9, :cond_1b

    return-object v16

    :cond_1b
    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "."

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1f

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1f

    invoke-virtual {v9, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_1f

    const-string v10, ".disabled"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_1e

    invoke-static {v9}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1c

    const/4 v9, 0x0

    goto :goto_13

    :cond_1c
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_1d

    const/4 v9, 0x0

    goto :goto_13

    :cond_1d
    invoke-static {v9, v3}, Lcom/d4trainer/plus/LaunchCheck;->find(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    const/4 v9, 0x0

    invoke-virtual {v0, v1, v8, v9}, Lcom/d4trainer/plus/PackCheck;->inspect(Landroid/content/Context;Ljava/io/File;Z)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_20

    invoke-static {v8, v10}, Lcom/d4trainer/plus/LaunchCheck;->describe(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_1e
    const/4 v9, 0x0

    goto :goto_13

    :cond_1f
    const/4 v9, 0x0

    :cond_20
    :goto_13
    add-int/lit8 v7, v7, 0x1

    goto :goto_12

    :cond_21
    const/4 v9, 0x0

    goto :goto_11

    :cond_22
    return-object v16

    :cond_23
    const/16 v16, 0x0

    :goto_14
    return-object v16
.end method

.method static synthetic lambda$afterSync$0(Lcom/d4trainer/plus/LaunchCheck;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/d4trainer/plus/LaunchCheck;->start(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$afterSync$1(Landroid/app/Activity;Ljava/lang/String;Lcom/d4trainer/plus/LaunchCheck;Ljava/lang/Runnable;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/LaunchCheck;->checking:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    :cond_0
    if-eqz p1, :cond_1

    new-instance v0, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda2;

    invoke-direct {v0, p2, p3}, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda2;-><init>(Lcom/d4trainer/plus/LaunchCheck;Ljava/lang/Runnable;)V

    invoke-static {p0, p1, v0}, Lcom/d4trainer/plus/LaunchCheck;->warn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V

    goto :goto_0

    :cond_1
    invoke-direct {p2, p3}, Lcom/d4trainer/plus/LaunchCheck;->start(Ljava/lang/Runnable;)V

    :goto_0
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method static synthetic lambda$afterSync$2(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 6

    const-string v0, "d4HeavyLast"

    new-instance v1, Lcom/d4trainer/plus/LaunchCheck;

    invoke-direct {v1}, Lcom/d4trainer/plus/LaunchCheck;-><init>()V

    :try_start_0
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/d4trainer/plus/LaunchCheck;->inspect(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/LinkageError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v2

    const/4 v2, 0x0

    :goto_0
    :try_start_1
    const-string v3, "launcher"

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    iget-boolean v5, v1, Lcom/d4trainer/plus/LaunchCheck;->activeMods:Z

    if-nez v5, :cond_1

    iget-object v5, v1, Lcom/d4trainer/plus/LaunchCheck;->player:Lcom/d4trainer/plus/PackCheck;

    if-eqz v5, :cond_0

    iget-object v5, v1, Lcom/d4trainer/plus/LaunchCheck;->player:Lcom/d4trainer/plus/PackCheck;

    invoke-virtual {v5}, Lcom/d4trainer/plus/PackCheck;->heavy()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    move v5, v4

    goto :goto_2

    :cond_1
    :goto_1
    const/4 v5, 0x1

    :goto_2
    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eq v4, v5, :cond_2

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v0, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_3

    :catch_1
    move-exception v0

    :cond_2
    :goto_3
    nop

    nop

    new-instance v0, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, v2, v1, p1}, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda4;-><init>(Landroid/app/Activity;Ljava/lang/String;Lcom/d4trainer/plus/LaunchCheck;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic lambda$afterSync$3(Landroid/app/Activity;Ljava/lang/Runnable;)V
    .locals 3

    sget-object v0, Lcom/d4trainer/plus/LaunchCheck;->checking:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->compareAndSet(ZZ)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;Ljava/lang/Runnable;)V

    const-string p0, "D4-pack-check"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    sget-object p0, Lcom/d4trainer/plus/LaunchCheck;->checking:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void
.end method

.method static synthetic lambda$warn$4(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private start(Ljava/lang/Runnable;)V
    .locals 2

    iget-object v0, p0, Lcom/d4trainer/plus/LaunchCheck;->player:Lcom/d4trainer/plus/PackCheck;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/d4trainer/plus/LaunchCheck;->player:Lcom/d4trainer/plus/PackCheck;

    invoke-virtual {v0}, Lcom/d4trainer/plus/PackCheck;->heavy()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    sput-boolean v0, Lcom/d4trainer/plus/LaunchCheck;->launchingHeavy:Z

    :try_start_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    sput-boolean v1, Lcom/d4trainer/plus/LaunchCheck;->launchingHeavy:Z

    return-void

    :catchall_0
    move-exception p1

    sput-boolean v1, Lcom/d4trainer/plus/LaunchCheck;->launchingHeavy:Z

    throw p1
.end method

.method private static warn(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 5

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isIndonesian()Z

    move-result v0

    invoke-static {}, Lcom/d4trainer/plus/D4TLocale;->isSpanish()Z

    move-result v1

    if-eqz v0, :cond_0

    const-string v2, "Periksa data game"

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    const-string v2, "Revisa los datos del juego"

    goto :goto_0

    :cond_1
    const-string v2, "Check game data"

    invoke-static {v2}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    if-eqz v0, :cond_2

    const-string v3, "Arsip tidak lengkap atau rusak. Nonaktifkan mod terkait atau pulihkan data yang sesuai dengan versi game. Melanjutkan bisa menyebabkan crash."

    goto :goto_1

    :cond_2
    if-eqz v1, :cond_3

    const-string v3, "El archivo est\u00e1 incompleto o da\u00f1ado. Desactiva el mod o restaura los datos de esta versi\u00f3n. El juego podr\u00eda cerrarse si contin\u00faas."

    goto :goto_1

    :cond_3
    const-string v3, "Incomplete or damaged archive. Disable the related mod or restore matching game data. Continuing may crash the game."

    invoke-static {v3}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-direct {v4, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\n\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    const/high16 p1, 0x1040000

    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    if-eqz v0, :cond_4

    const-string p1, "Tetap lanjutkan"

    goto :goto_2

    :cond_4
    if-eqz v1, :cond_5

    const-string p1, "Continuar"

    goto :goto_2

    :cond_5
    const-string p1, "Continue anyway"

    invoke-static {p1}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    new-instance v0, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda3;

    invoke-direct {v0, p2}, Lcom/d4trainer/plus/LaunchCheck$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method
