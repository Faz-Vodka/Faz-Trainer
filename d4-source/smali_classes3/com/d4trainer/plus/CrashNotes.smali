.class public final Lcom/d4trainer/plus/CrashNotes;
.super Ljava/lang/Object;
.source "CrashNotes.java"


# static fields
.field private static final ID:Ljava/lang/String; = "BuildId: 5043c77d059e3bbf5a7b16bd00b17c68a850a537)"

.field private static final PC:Ljava/lang/String; = "#00 pc 0000000002826604 "

.field private static final PID:Ljava/lang/String; = "===== Game process "


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static append(Ljava/lang/StringBuilder;)V
    .locals 18

    move-object/from16 v0, p0

    const-string v1, "\n===== Game process "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-gez v1, :cond_0

    return-void

    :cond_0
    const-string v2, "===== Game process "

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v1

    const/4 v3, 0x1

    add-int/2addr v2, v3

    const-string v4, " "

    invoke-virtual {v0, v4, v2}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v4

    if-le v4, v2, :cond_20

    sub-int v5, v4, v2

    const/16 v6, 0xa

    if-le v5, v6, :cond_1

    goto/16 :goto_d

    :cond_1
    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_3

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-nez v6, :cond_2

    return-void

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_3
    invoke-virtual {v0, v2, v4}, Ljava/lang/StringBuilder;->substring(II)Ljava/lang/String;

    move-result-object v2

    const-string v5, "Fatal Error: vehicle layouts contains bad entry points"

    invoke-virtual {v0, v5, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v5

    const-string v6, "Fatal Error: RPF file \'"

    invoke-virtual {v0, v6, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v6

    const-string v7, "Fatal Error: Name registrar is full"

    invoke-virtual {v0, v7, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v7

    if-gez v5, :cond_4

    const/4 v9, -0x1

    goto :goto_1

    :cond_4
    const-string v9, "Fatal signal 5 (SIGTRAP)"

    invoke-virtual {v0, v9, v5}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v9

    :goto_1
    if-ltz v9, :cond_5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "pid "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v12, " ("

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v0, v9, v11}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    move v9, v3

    goto :goto_2

    :cond_5
    const/4 v9, 0x0

    :goto_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "pid: "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    const-string v13, ","

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v1}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result v11

    :goto_3
    if-lez v11, :cond_6

    add-int/lit8 v14, v11, -0x1

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v15

    invoke-static {v15}, Ljava/lang/Character;->isLetter(C)Z

    move-result v15

    if-eqz v15, :cond_6

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v0, v11, v14}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result v11

    goto :goto_3

    :cond_6
    if-gez v11, :cond_7

    const/4 v2, -0x1

    goto :goto_4

    :cond_7
    const-string v2, "#00 pc 0000000002826604 "

    invoke-virtual {v0, v2, v11}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v2

    :goto_4
    const-string v12, "libgt61.so "

    const-string v13, "BuildId: 5043c77d059e3bbf5a7b16bd00b17c68a850a537)"

    const-string v14, "#00 pc "

    const-string v15, "Fatal signal 11 (SIGSEGV)"

    const-string v3, "libgtav.so "

    const-string v8, " pid: "

    if-ltz v2, :cond_9

    if-ge v2, v1, :cond_9

    invoke-virtual {v0, v8, v2}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result v10

    move/from16 v17, v5

    add-int/lit8 v5, v11, -0x1

    if-ne v10, v5, :cond_a

    invoke-virtual {v0, v14, v11}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v2, :cond_a

    invoke-static {v0, v2, v13}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-static {v0, v2, v3}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_8

    invoke-static {v0, v2, v12}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    :cond_8
    invoke-virtual {v0, v15, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v2

    if-ltz v2, :cond_a

    const/4 v2, 0x1

    goto :goto_5

    :cond_9
    move/from16 v17, v5

    :cond_a
    const/4 v2, 0x0

    :goto_5
    if-gez v11, :cond_b

    const/4 v5, -0x1

    goto :goto_6

    :cond_b
    invoke-virtual {v0, v14, v11}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v5

    :goto_6
    if-ltz v5, :cond_d

    if-ge v5, v1, :cond_d

    invoke-virtual {v0, v8, v5}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result v10

    add-int/lit8 v14, v11, -0x1

    if-ne v10, v14, :cond_d

    const-string v10, "#00 pc 00000000029f08e4 "

    invoke-static {v0, v5, v10}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-static {v0, v5, v13}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    invoke-static {v0, v5, v3}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_c

    invoke-static {v0, v5, v12}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    :cond_c
    invoke-virtual {v0, v15, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v10

    if-ltz v10, :cond_d

    const/4 v10, 0x1

    goto :goto_7

    :cond_d
    const/4 v10, 0x0

    :goto_7
    if-ltz v5, :cond_e

    if-ge v5, v1, :cond_e

    invoke-virtual {v0, v8, v5}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;I)I

    move-result v8

    add-int/lit8 v12, v11, -0x1

    if-ne v8, v12, :cond_e

    const-string v8, "BuildId: 46cdde8e7217738c7749f76a787b5c74c9f4ef25)"

    invoke-static {v0, v5, v8}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_e

    invoke-static {v0, v5, v3}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-virtual {v0, v15, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v3

    if-ltz v3, :cond_e

    const/4 v3, 0x1

    goto :goto_8

    :cond_e
    const/4 v3, 0x0

    :goto_8
    if-eqz v3, :cond_f

    const-string v8, "#00 pc 00000000027d4a8c "

    invoke-static {v0, v5, v8}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_f

    const-string v8, "00000000026ae7a8 "

    invoke-virtual {v0, v8, v5}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v12

    if-ltz v12, :cond_f

    invoke-virtual {v0, v8, v5}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v8

    if-ge v8, v1, :cond_f

    const/4 v1, 0x1

    goto :goto_9

    :cond_f
    const/4 v1, 0x0

    :goto_9
    if-eqz v3, :cond_10

    const-string v3, "#00 pc 0000000002a0d934 "

    invoke-static {v0, v5, v3}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_10

    const/4 v3, 0x1

    goto :goto_a

    :cond_10
    const/4 v3, 0x0

    :goto_a
    const-string v5, "\nReason: killed for low memory\n"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-ltz v5, :cond_11

    const/4 v5, 0x1

    goto :goto_b

    :cond_11
    const/4 v5, 0x0

    :goto_b
    const-string v8, "=====\n(no lines)"

    invoke-virtual {v0, v8, v4}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v4

    if-ltz v4, :cond_12

    if-gez v11, :cond_12

    const/16 v16, 0x1

    goto :goto_c

    :cond_12
    const/16 v16, 0x0

    :goto_c
    if-gez v17, :cond_13

    if-nez v2, :cond_13

    if-gez v6, :cond_13

    if-gez v7, :cond_13

    if-nez v5, :cond_13

    if-nez v16, :cond_13

    if-nez v10, :cond_13

    if-nez v1, :cond_13

    if-nez v3, :cond_13

    return-void

    :cond_13
    const-string v4, "\n===== D4 diagnostics (observations only) =====\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v5, :cond_14

    const-string v4, "Android recorded a low-memory kill. Compare Standard pool tier and a clean launch.\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_14
    if-eqz v16, :cond_15

    const-string v4, "No matching native stack or process log. RSS alone cannot identify the cause.\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_15
    if-eqz v1, :cond_16

    const-string v1, "1.73.0 Community Stats stream read failed. Check active DLC and update.rpf overrides, then test clean data. No exact file identified.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_16
    if-eqz v3, :cond_17

    const-string v1, "1.73.0 crSkeletonData destructor. Compare unmodified data and individual model packs. No specific asset identified.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_17
    if-eqz v10, :cond_18

    const-string v1, "1.61.1 crSkeletonData destructor. Compare clean launch and model packs individually. No specific asset identified.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_18
    if-ltz v17, :cond_1a

    const-string v1, "Vehicle layout validation failed. Check layout references and mounted DLC."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v9, :cond_19

    const-string v1, " SIGTRAP also recorded in game process."

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_19
    const-string v1, " OS exit reason recorded separately. Causality unverified.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1a
    if-ltz v6, :cond_1d

    const-string v1, "dismemberment.rpf"

    invoke-static {v0, v6, v1}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "Check dlcpacks/dismemberment/dlc*.rpf and the matching DLC registration. Disable incomplete packs in Mods Manager.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1b
    const-string v1, "mpHeist4_female.rpf"

    invoke-static {v0, v6, v1}, Lcom/d4trainer/plus/CrashNotes;->onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1c

    const-string v1, "Check mpHeist4/dlc*.rpf (including dlc2.rpf) and mods overrides for android/models/cdimages/mpHeist4_female.rpf.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1c
    const-string v1, "Missing DLC/game RPF file reported by CFileLoader. Verify the corresponding dlc.rpf/game data files are complete and not truncated or stripped.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1d
    if-ltz v7, :cond_1e

    const-string v1, "Asset store name registrar filled during boot (e.g. outdated 1.61.1/PC gameconfig.xml inside mods/update/update.rpf on 1.73.0 data). Ensure mods/ gameconfig matches game version.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1e
    if-eqz v2, :cond_1f

    const-string v1, "Matched 1.61.1 BuildId and PC in rage::HangDetectThread. Collect all thread stacks to identify the stall.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1f
    return-void

    :cond_20
    :goto_d
    return-void
.end method

.method private static onLine(Ljava/lang/StringBuilder;ILjava/lang/String;)Z
    .locals 1

    invoke-virtual {p0, p2, p1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p2

    const-string v0, "\n"

    invoke-virtual {p0, v0, p1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result p0

    if-ltz p2, :cond_1

    if-ltz p0, :cond_0

    if-ge p2, p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
