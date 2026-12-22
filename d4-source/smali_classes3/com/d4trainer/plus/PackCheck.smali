.class final Lcom/d4trainer/plus/PackCheck;
.super Ljava/lang/Object;
.source "PackCheck.java"


# static fields
.field private static final DIR:I = 0x7fffff00

.field private static final FEMALE:Ljava/lang/String; = "mpHeist4_female.rpf"


# instance fields
.field biggestBytes:J

.field biggestName:Ljava/lang/String;

.field private heistPresent:Z

.field private heistVerified:Z

.field largeBytes:J

.field largeItems:I

.field private left:I

.field private playerTable:Z

.field private required:Ljava/lang/String;

.field private tables:I


# direct methods
.method constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0xc00000

    iput v0, p0, Lcom/d4trainer/plus/PackCheck;->left:I

    const/16 v0, 0x180

    iput v0, p0, Lcom/d4trainer/plus/PackCheck;->tables:I

    const-string v0, "mpHeist4_female.rpf"

    iput-object v0, p0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    return-void
.end method

.method private static bytes(I)J
    .locals 4

    ushr-int/lit8 v0, p0, 0x1b

    and-int/lit8 v0, v0, 0x1

    ushr-int/lit8 v1, p0, 0x1a

    and-int/lit8 v1, v1, 0x1

    mul-int/lit8 v1, v1, 0x2

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0x19

    and-int/lit8 v1, v1, 0x1

    mul-int/lit8 v1, v1, 0x4

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0x18

    and-int/lit8 v1, v1, 0x1

    mul-int/lit8 v1, v1, 0x8

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0x11

    and-int/lit8 v1, v1, 0x7f

    mul-int/lit8 v1, v1, 0x10

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0xb

    and-int/lit8 v1, v1, 0x3f

    mul-int/lit8 v1, v1, 0x20

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0x7

    and-int/lit8 v1, v1, 0xf

    mul-int/lit8 v1, v1, 0x40

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x3

    mul-int/lit16 v1, v1, 0x80

    add-int/2addr v0, v1

    ushr-int/lit8 v1, p0, 0x4

    and-int/lit8 v1, v1, 0x1

    mul-int/lit16 v1, v1, 0x100

    add-int/2addr v0, v1

    int-to-long v0, v0

    const-wide/16 v2, 0x200

    and-int/lit8 p0, p0, 0xf

    shl-long/2addr v2, p0

    mul-long/2addr v0, v2

    return-wide v0
.end method

.method private static child([B[BIILjava/lang/String;)I
    .locals 5

    add-int/lit8 v0, p3, 0x8

    invoke-static {p0, v0}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v0

    add-int/lit8 p3, p3, 0xc

    invoke-static {p0, p3}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result p3

    move v1, v0

    :goto_0
    add-int v2, v0, p3

    if-ge v1, v2, :cond_1

    mul-int/lit8 v2, v1, 0x10

    invoke-static {p0, v2}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v3

    const v4, 0xffff

    and-int/2addr v3, v4

    shl-int/2addr v3, p2

    invoke-static {p1, v3}, Lcom/d4trainer/plus/PackCheck;->name([BI)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p4, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static name([BI)Ljava/lang/String;
    .locals 4

    const-string v0, ""

    if-ltz p1, :cond_4

    array-length v1, p0

    if-lt p1, v1, :cond_0

    goto :goto_2

    :cond_0
    move v1, p1

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    sub-int v2, v1, p1

    const/16 v3, 0x100

    if-ge v2, v3, :cond_1

    aget-byte v2, p0, v1

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    array-length v2, p0

    if-eq v1, v2, :cond_3

    aget-byte v2, p0, v1

    if-eqz v2, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Ljava/lang/String;

    sub-int/2addr v1, p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    :cond_3
    :goto_1
    return-object v0

    :cond_4
    :goto_2
    return-object v0
.end method

.method private players([B[BI)V
    .locals 9

    const/4 v0, 0x0

    const-string v1, "player_one"

    invoke-static {p1, p2, p3, v0, v1}, Lcom/d4trainer/plus/PackCheck;->child([B[BIILjava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_6

    add-int/lit8 v1, v0, 0x4

    invoke-static {p1, v1}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v1

    const v2, 0x7fffff00

    if-eq v1, v2, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/d4trainer/plus/PackCheck;->playerTable:Z

    add-int/lit8 v2, v0, 0x8

    invoke-static {p1, v2}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v2

    add-int/lit8 v0, v0, 0xc

    invoke-static {p1, v0}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v0

    move v3, v2

    :goto_0
    add-int v4, v2, v0

    if-ge v3, v4, :cond_5

    mul-int/lit8 v4, v3, 0x10

    add-int/lit8 v5, v4, 0x4

    invoke-static {p1, v5}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v5

    if-ltz v5, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v4, 0x8

    invoke-static {p1, v5}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v5

    invoke-static {v5}, Lcom/d4trainer/plus/PackCheck;->bytes(I)J

    move-result-wide v5

    add-int/lit8 v7, v4, 0xc

    invoke-static {p1, v7}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v7

    invoke-static {v7}, Lcom/d4trainer/plus/PackCheck;->bytes(I)J

    move-result-wide v7

    add-long/2addr v5, v7

    const-wide/32 v7, 0x1000000

    cmp-long v7, v5, v7

    if-gez v7, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p1, v4}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v4

    const v7, 0xffff

    and-int/2addr v4, v7

    shl-int/2addr v4, p3

    invoke-static {p2, v4}, Lcom/d4trainer/plus/PackCheck;->name([BI)Ljava/lang/String;

    move-result-object v4

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const-string v7, ".ydd"

    invoke-virtual {v4, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    const-string v7, ".ytd"

    invoke-virtual {v4, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_1

    :cond_3
    iget v7, p0, Lcom/d4trainer/plus/PackCheck;->largeItems:I

    add-int/2addr v7, v1

    iput v7, p0, Lcom/d4trainer/plus/PackCheck;->largeItems:I

    iget-wide v7, p0, Lcom/d4trainer/plus/PackCheck;->largeBytes:J

    add-long/2addr v7, v5

    iput-wide v7, p0, Lcom/d4trainer/plus/PackCheck;->largeBytes:J

    iget-wide v7, p0, Lcom/d4trainer/plus/PackCheck;->biggestBytes:J

    cmp-long v7, v5, v7

    if-lez v7, :cond_4

    iput-wide v5, p0, Lcom/d4trainer/plus/PackCheck;->biggestBytes:J

    iput-object v4, p0, Lcom/d4trainer/plus/PackCheck;->biggestName:Ljava/lang/String;

    :cond_4
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private table(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;IZ)Ljava/lang/String;
    .locals 42
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p2

    move-wide/from16 v10, p5

    move/from16 v12, p8

    invoke-virtual {v0}, Lcom/d4trainer/plus/PackCheck;->exhausted()Z

    move-result v1

    const/4 v13, 0x0

    if-eqz v1, :cond_0

    return-object v13

    :cond_0
    iget v1, v0, Lcom/d4trainer/plus/PackCheck;->tables:I

    const/4 v14, 0x1

    sub-int/2addr v1, v14

    iput v1, v0, Lcom/d4trainer/plus/PackCheck;->tables:I

    const-wide/16 v15, 0x10

    cmp-long v1, v10, v15

    if-gez v1, :cond_1

    return-object p7

    :cond_1
    invoke-virtual/range {p2 .. p4}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 v1, 0x10

    new-array v9, v1, [B

    invoke-virtual {v2, v9}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v3, 0x0

    invoke-static {v9, v3}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v4

    const v5, 0x52504637

    if-eq v4, v5, :cond_3

    if-nez v12, :cond_2

    move-object/from16 v13, p7

    :cond_2
    return-object v13

    :cond_3
    const/4 v4, 0x4

    invoke-static {v9, v4}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v5

    const/16 v6, 0x8

    invoke-static {v9, v6}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v7

    const/16 v8, 0xc

    invoke-static {v9, v8}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v8

    if-gtz v5, :cond_4

    return-object p7

    :cond_4
    if-lez v7, :cond_2f

    ushr-int/lit8 v17, v7, 0x1c

    if-eqz v17, :cond_5

    move-object/from16 v17, v13

    goto/16 :goto_12

    :cond_5
    move-object/from16 v17, v13

    int-to-long v13, v5

    mul-long v18, v13, v15

    add-long v18, v18, v15

    int-to-long v3, v7

    add-long v3, v18, v3

    cmp-long v18, v3, v10

    if-lez v18, :cond_6

    return-object p7

    :cond_6
    const-wide/32 v18, 0x200000

    cmp-long v18, v3, v18

    if-gtz v18, :cond_2e

    iget v6, v0, Lcom/d4trainer/plus/PackCheck;->left:I

    move/from16 v19, v1

    int-to-long v1, v6

    cmp-long v1, v3, v1

    if-lez v1, :cond_7

    goto/16 :goto_11

    :cond_7
    if-eqz v8, :cond_9

    const v1, 0x4e45504f    # 8.2759366E8f

    if-eq v8, v1, :cond_9

    const v1, 0xfffffff

    if-ne v8, v1, :cond_8

    goto :goto_0

    :cond_8
    const/4 v1, 0x0

    goto :goto_1

    :cond_9
    :goto_0
    const/4 v1, 0x1

    :goto_1
    if-nez v1, :cond_b

    if-eqz p9, :cond_a

    if-eqz p1, :cond_a

    const-wide/32 v22, 0x7fffffff

    cmp-long v2, v10, v22

    if-lez v2, :cond_b

    :cond_a
    return-object v17

    :cond_b
    iget v2, v0, Lcom/d4trainer/plus/PackCheck;->left:I

    long-to-int v6, v3

    sub-int/2addr v2, v6

    iput v2, v0, Lcom/d4trainer/plus/PackCheck;->left:I

    mul-int/lit8 v2, v5, 0x10

    new-array v5, v2, [B

    new-array v6, v7, [B

    move-wide/from16 v22, v15

    move-object/from16 v15, p2

    invoke-virtual {v15, v5}, Ljava/io/RandomAccessFile;->readFully([B)V

    invoke-virtual {v15, v6}, Ljava/io/RandomAccessFile;->readFully([B)V

    if-nez v1, :cond_c

    move-wide/from16 v24, v3

    move v4, v8

    long-to-int v8, v10

    move-object/from16 v3, p1

    move/from16 v16, v7

    const/4 v1, 0x4

    const/16 v18, 0x8

    move-object/from16 v7, p7

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptRpfTocTables(Landroid/content/Context;I[B[BLjava/lang/String;I)I

    move-result v4

    move-object v3, v7

    if-gez v4, :cond_d

    return-object v17

    :cond_c
    move-wide/from16 v24, v3

    move/from16 v16, v7

    const/4 v1, 0x4

    const/16 v18, 0x8

    move-object/from16 v3, p7

    :cond_d
    invoke-static {v5, v1}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v4

    const v7, 0x7fffff00

    if-eq v4, v7, :cond_e

    return-object v3

    :cond_e
    const/4 v4, 0x0

    :goto_2
    ushr-int v8, v16, v4

    const/high16 v1, 0x10000

    if-le v8, v1, :cond_f

    add-int/lit8 v4, v4, 0x1

    const/4 v1, 0x4

    goto :goto_2

    :cond_f
    const/4 v1, 0x0

    :goto_3
    const-string v8, "streamedpeds_players.rpf"

    if-ge v1, v2, :cond_24

    invoke-static {v5, v1}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v26

    const/16 v27, 0x2

    add-int/lit8 v7, v1, 0x4

    invoke-static {v5, v7}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v7

    move/from16 v28, v1

    add-int/lit8 v1, v28, 0x8

    invoke-static {v5, v1}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v1

    move/from16 v29, v2

    add-int/lit8 v2, v28, 0xc

    invoke-static {v5, v2}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v2

    move/from16 v30, v4

    const v4, 0x7fffff00

    if-ne v7, v4, :cond_12

    if-ltz v1, :cond_11

    if-ltz v2, :cond_11

    int-to-long v7, v1

    move-object/from16 v16, v5

    int-to-long v4, v2

    add-long/2addr v7, v4

    cmp-long v4, v7, v13

    if-gtz v4, :cond_11

    if-lez v2, :cond_10

    div-int/lit8 v4, v28, 0x10

    if-gt v1, v4, :cond_10

    add-int/2addr v1, v2

    if-ge v4, v1, :cond_10

    goto :goto_4

    :cond_10
    move-object v10, v3

    move-object v15, v6

    move-object/from16 v20, v9

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    goto/16 :goto_9

    :cond_11
    :goto_4
    return-object v3

    :cond_12
    move-object/from16 v16, v5

    ushr-int/lit8 v4, v26, 0x10

    and-int/lit16 v5, v7, 0xff

    shl-int/lit8 v5, v5, 0x10

    or-int/2addr v4, v5

    ushr-int/lit8 v5, v7, 0x8

    const v32, 0x7fffff

    and-int v5, v5, v32

    int-to-long v10, v5

    const-wide/16 v32, 0x200

    mul-long v10, v10, v32

    const-wide/16 v32, 0x0

    if-eqz v4, :cond_13

    move-wide/from16 v34, v10

    int-to-long v10, v4

    goto :goto_5

    :cond_13
    move-wide/from16 v34, v10

    if-gez v7, :cond_14

    move-wide/from16 v10, v32

    goto :goto_5

    :cond_14
    invoke-static {v1}, Ljava/lang/Integer;->toUnsignedLong(I)J

    move-result-wide v10

    :goto_5
    if-gez v7, :cond_16

    const v5, 0xffffff

    if-ne v4, v5, :cond_16

    sub-long v36, p5, v22

    cmp-long v5, v34, v36

    if-gtz v5, :cond_16

    move-wide/from16 v36, v10

    add-long v10, p3, v34

    invoke-virtual {v15, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v15, v9}, Ljava/io/RandomAccessFile;->readFully([B)V

    const/4 v5, 0x0

    invoke-static {v9, v5}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v10

    const v11, 0x37435352

    if-eq v10, v11, :cond_15

    const/4 v10, 0x7

    aget-byte v10, v9, v10

    int-to-long v10, v10

    const-wide/16 v36, 0xff

    and-long v10, v10, v36

    const/16 v20, 0xe

    aget-byte v5, v9, v20

    move-object/from16 v20, v9

    move-wide/from16 v38, v10

    int-to-long v9, v5

    and-long v9, v9, v36

    shl-long v9, v9, v18

    or-long v9, v38, v9

    const/4 v5, 0x5

    aget-byte v5, v20, v5

    move-wide/from16 v38, v9

    int-to-long v9, v5

    and-long v9, v9, v36

    shl-long v9, v9, v19

    or-long v9, v38, v9

    aget-byte v5, v20, v27

    move-wide/from16 v38, v9

    int-to-long v9, v5

    and-long v9, v9, v36

    const/16 v5, 0x18

    shl-long/2addr v9, v5

    or-long v10, v38, v9

    cmp-long v5, v10, v22

    if-gez v5, :cond_17

    return-object v3

    :cond_15
    move-object/from16 v20, v9

    goto :goto_6

    :cond_16
    move-object/from16 v20, v9

    move-wide/from16 v36, v10

    :goto_6
    move-wide/from16 v10, v36

    :cond_17
    cmp-long v5, v34, p5

    const v9, 0xffff

    if-gtz v5, :cond_22

    sub-long v36, p5, v34

    cmp-long v5, v10, v36

    if-gtz v5, :cond_22

    cmp-long v5, v10, v32

    if-eqz v5, :cond_19

    cmp-long v5, v34, v24

    if-ltz v5, :cond_18

    goto :goto_8

    :cond_18
    :goto_7
    move-object v10, v3

    move-object v15, v6

    move/from16 v12, v30

    goto/16 :goto_a

    :cond_19
    :goto_8
    if-gez v7, :cond_1a

    if-lez v4, :cond_1a

    move/from16 v5, v19

    if-ge v4, v5, :cond_1b

    goto :goto_7

    :cond_1a
    move/from16 v5, v19

    :cond_1b
    move/from16 v5, v27

    if-ge v12, v5, :cond_20

    if-ltz v7, :cond_20

    if-nez v2, :cond_20

    if-eqz v4, :cond_1c

    if-eqz v1, :cond_1c

    if-eq v4, v1, :cond_1c

    move-object v10, v3

    move-object v15, v6

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v19, 0x10

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    goto/16 :goto_9

    :cond_1c
    and-int v1, v26, v9

    shl-int v1, v1, v30

    invoke-static {v6, v1}, Lcom/d4trainer/plus/PackCheck;->name([BI)Ljava/lang/String;

    move-result-object v7

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".rpf"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1d

    move-object v10, v3

    move-object v15, v6

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v19, 0x10

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    goto/16 :goto_9

    :cond_1d
    if-eqz p9, :cond_1e

    iget-object v1, v0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1e

    move-object v10, v3

    move-object v15, v6

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v19, 0x10

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    goto :goto_9

    :cond_1e
    if-nez v12, :cond_1f

    const-string v1, "androidv.rpf"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1f

    invoke-virtual {v7, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1f

    move-object v10, v3

    move-object v15, v6

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v19, 0x10

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    goto :goto_9

    :cond_1f
    add-long v1, p3, v34

    add-int/lit8 v8, v12, 0x1

    const/4 v9, 0x0

    move-wide/from16 v40, v10

    move-object v10, v3

    move-wide v3, v1

    move-object v2, v15

    move-object v15, v6

    move-wide/from16 v5, v40

    move-object/from16 v1, p1

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v19, 0x10

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/d4trainer/plus/PackCheck;->table(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;IZ)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_21

    return-object v3

    :cond_20
    move-object v10, v3

    move-object v15, v6

    move-object/from16 v11, v16

    move/from16 v12, v30

    const/16 v19, 0x10

    const/16 v21, 0x4

    move-wide/from16 v30, v13

    const v13, 0x7fffff00

    const/4 v14, 0x0

    :cond_21
    :goto_9
    add-int/lit8 v1, v28, 0x10

    move-object v3, v10

    move-object v5, v11

    move v4, v12

    move v7, v13

    move-object v6, v15

    move-object/from16 v9, v20

    move/from16 v2, v29

    move-wide/from16 v13, v30

    move-object/from16 v15, p2

    move-wide/from16 v10, p5

    move/from16 v12, p8

    goto/16 :goto_3

    :cond_22
    move-object v10, v3

    move-object v15, v6

    move/from16 v12, v30

    :goto_a
    and-int v0, v26, v9

    shl-int/2addr v0, v12

    invoke-static {v15, v0}, Lcom/d4trainer/plus/PackCheck;->name([BI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_b

    :cond_23
    move-object v10, v0

    :goto_b
    return-object v10

    :cond_24
    move-object v10, v3

    move v12, v4

    move-object v11, v5

    move-object v15, v6

    const v13, 0x7fffff00

    const/4 v14, 0x0

    const/16 v21, 0x4

    invoke-virtual {v10, v8}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_25

    invoke-direct {v0, v11, v15, v12}, Lcom/d4trainer/plus/PackCheck;->players([B[BI)V

    :cond_25
    if-eqz p9, :cond_2d

    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/d4trainer/plus/PackCheck;->heistVerified:Z

    const-string v1, "android"

    invoke-static {v11, v15, v12, v14, v1}, Lcom/d4trainer/plus/PackCheck;->child([B[BIILjava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2c

    add-int/lit8 v2, v1, 0x4

    invoke-static {v11, v2}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v2

    if-eq v2, v13, :cond_26

    goto :goto_f

    :cond_26
    const-string v2, "models"

    const-string v3, "cdimages"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    move v3, v14

    :goto_c
    const/4 v5, 0x2

    if-ge v3, v5, :cond_29

    aget-object v4, v2, v3

    invoke-static {v11, v15, v12, v1, v4}, Lcom/d4trainer/plus/PackCheck;->child([B[BIILjava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_28

    add-int/lit8 v4, v1, 0x4

    invoke-static {v11, v4}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v4

    if-eq v4, v13, :cond_27

    goto :goto_d

    :cond_27
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_28
    :goto_d
    iget-object v0, v0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    return-object v0

    :cond_29
    iget-object v2, v0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    invoke-static {v11, v15, v12, v1, v2}, Lcom/d4trainer/plus/PackCheck;->child([B[BIILjava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_2b

    add-int/lit8 v1, v1, 0x4

    invoke-static {v11, v1}, Lcom/d4trainer/plus/PackCheck;->word([BI)I

    move-result v1

    if-ne v1, v13, :cond_2a

    goto :goto_e

    :cond_2a
    const/4 v1, 0x1

    iput-boolean v1, v0, Lcom/d4trainer/plus/PackCheck;->heistPresent:Z

    goto :goto_10

    :cond_2b
    :goto_e
    iget-object v0, v0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    return-object v0

    :cond_2c
    :goto_f
    iget-object v0, v0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    return-object v0

    :cond_2d
    :goto_10
    return-object v17

    :cond_2e
    :goto_11
    return-object v17

    :cond_2f
    move-object/from16 v17, v13

    :goto_12
    return-object v17
.end method

.method private static word([BI)I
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

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method


# virtual methods
.method exhausted()Z
    .locals 2

    iget v0, p0, Lcom/d4trainer/plus/PackCheck;->left:I

    const/16 v1, 0x20

    if-lt v0, v1, :cond_1

    iget v0, p0, Lcom/d4trainer/plus/PackCheck;->tables:I

    if-gtz v0, :cond_0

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

.method hasPlayers()Z
    .locals 1

    iget-boolean v0, p0, Lcom/d4trainer/plus/PackCheck;->playerTable:Z

    return v0
.end method

.method heavy()Z
    .locals 4

    iget-wide v0, p0, Lcom/d4trainer/plus/PackCheck;->biggestBytes:J

    const-wide/32 v2, 0x4000000

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    iget-wide v0, p0, Lcom/d4trainer/plus/PackCheck;->largeBytes:J

    const-wide/32 v2, 0x10000000

    cmp-long v0, v0, v2

    if-ltz v0, :cond_0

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

.method heistIssue(Landroid/content/Context;Ljava/lang/Iterable;)Ljava/lang/String;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Iterable<",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    const-string v0, "mpHeist4_female.rpf"

    invoke-virtual {p0, p1, p2, v0}, Lcom/d4trainer/plus/PackCheck;->requiredIssue(Landroid/content/Context;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method inspect(Landroid/content/Context;Ljava/io/File;Z)Ljava/lang/String;
    .locals 12

    invoke-virtual {p0}, Lcom/d4trainer/plus/PackCheck;->exhausted()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_1

    invoke-virtual {p2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    new-instance v4, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v4, p2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v7

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x0

    const-wide/16 v5, 0x0

    move-object v2, p0

    move-object v3, p1

    move v11, p3

    invoke-direct/range {v2 .. v11}, Lcom/d4trainer/plus/PackCheck;->table(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;IZ)Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    return-object p1

    :catchall_0
    move-exception v0

    move-object p1, v0

    :try_start_3
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object p2, v0

    :try_start_4
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception v0

    return-object v1

    :cond_1
    :goto_1
    return-object v1
.end method

.method requiredIssue(Landroid/content/Context;Ljava/lang/Iterable;Ljava/lang/String;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/Iterable<",
            "Ljava/io/File;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    iput-object p3, p0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    nop

    const/4 p3, 0x0

    iput-boolean p3, p0, Lcom/d4trainer/plus/PackCheck;->heistPresent:Z

    invoke-interface {p2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p2

    move v0, p3

    move v1, v0

    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    iput-boolean p3, p0, Lcom/d4trainer/plus/PackCheck;->heistVerified:Z

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v0, v2}, Lcom/d4trainer/plus/PackCheck;->inspect(Landroid/content/Context;Ljava/io/File;Z)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v4, p0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "\n"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    iget-boolean v0, p0, Lcom/d4trainer/plus/PackCheck;->heistVerified:Z

    if-nez v0, :cond_1

    move v1, v2

    :cond_1
    nop

    move v0, v2

    goto :goto_0

    :cond_2
    if-eqz v0, :cond_3

    if-nez v1, :cond_3

    iget-boolean p1, p0, Lcom/d4trainer/plus/PackCheck;->heistPresent:Z

    if-nez p1, :cond_3

    iget-object p1, p0, Lcom/d4trainer/plus/PackCheck;->required:Ljava/lang/String;

    goto :goto_1

    :cond_3
    const/4 p1, 0x0

    :goto_1
    return-object p1
.end method
