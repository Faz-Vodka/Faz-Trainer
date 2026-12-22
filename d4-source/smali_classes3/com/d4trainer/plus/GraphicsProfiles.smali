.class public final Lcom/d4trainer/plus/GraphicsProfiles;
.super Ljava/lang/Object;
.source "GraphicsProfiles.java"


# static fields
.field private static final DISTANCE:[Ljava/lang/String;

.field private static final EDGE:[I

.field private static final FIELDS:[Ljava/lang/String;

.field private static final IDS:[Ljava/lang/String;

.field private static final KEY:Ljava/lang/String; = "graphicsPreset"

.field private static final LOD:[Ljava/lang/String;

.field private static final MIB:J = 0x100000L

.field private static final SETTINGS:[[Ljava/lang/String;

.field private static final TEXTURE:[Ljava/lang/String;

.field private static volatile benchmarkDir:Ljava/io/File;

.field private static cachedAuto:I

.field private static cachedDisplay:Ljava/lang/String;

.field private static cachedFile:Ljava/io/File;

.field private static cachedLength:J

.field private static cachedMtime:J

.field private static cachedScore:D

.field private static volatile lastScore:D


# direct methods
.method static constructor <clinit>()V
    .locals 24

    const-string v7, "fidelity"

    const-string v8, "maximum"

    const-string v0, ""

    const-string v1, "d4_auto"

    const-string v2, "endurance"

    const-string v3, "d4_saver"

    const-string v4, "performance"

    const-string v5, "d4_balanced"

    const-string v6, "clarity"

    filled-new-array/range {v0 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->IDS:[Ljava/lang/String;

    const/16 v0, 0x8

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->EDGE:[I

    const-string v7, "1.25"

    const-string v8, "1.5"

    const-string v1, ""

    const-string v2, "0.5"

    const-string v3, "0.5"

    const-string v4, "0.65"

    const-string v5, "0.8"

    const-string v6, "1.0"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->LOD:[Ljava/lang/String;

    const-string v7, "2"

    const-string v8, "2"

    const-string v1, ""

    const-string v2, "0"

    const-string v3, "0"

    const-string v4, "0"

    const-string v5, "1"

    const-string v6, "1"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->TEXTURE:[Ljava/lang/String;

    const-string v14, "fxaa"

    const-string v15, "aniso"

    const-string v1, "shadows"

    const-string v2, "softShadows"

    const-string v3, "hiresShadows"

    const-string v4, "longShadows"

    const-string v5, "shadowDistance"

    const-string v6, "ssao"

    const-string v7, "fog"

    const-string v8, "reflections"

    const-string v9, "grass"

    const-string v10, "particles"

    const-string v11, "water"

    const-string v12, "postfx"

    const-string v13, "motionBlur"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->FIELDS:[Ljava/lang/String;

    const-string v14, "0"

    const-string v15, "0"

    const-string v1, "0"

    const-string v2, "0"

    const-string v3, "0"

    const-string v4, "0"

    const-string v5, "1"

    const-string v6, "0"

    const-string v7, "0"

    const-string v8, "0"

    const-string v9, "0"

    const-string v10, "0"

    const-string v11, "0"

    const-string v12, "0"

    const-string v13, "0"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v17

    const-string v13, "0"

    const-string v14, "2"

    const-string v0, "0"

    const-string v1, "0"

    const-string v2, "0"

    const-string v3, "0"

    const-string v4, "1"

    const-string v5, "0"

    const-string v6, "0"

    const-string v7, "0"

    const-string v8, "0"

    const-string v9, "0"

    const-string v10, "0"

    const-string v11, "0"

    const-string v12, "0"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v18

    const-string v13, "1"

    const-string v14, "4"

    const-string v0, "0"

    const-string v1, "0"

    const-string v2, "0"

    const-string v3, "0"

    const-string v4, "1"

    const-string v5, "0"

    const-string v6, "0"

    const-string v7, "0"

    const-string v8, "0"

    const-string v9, "1"

    const-string v10, "1"

    const-string v11, "1"

    const-string v12, "0"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v19

    const-string v13, "1"

    const-string v14, "4"

    const-string v0, "1"

    const-string v1, "1"

    const-string v2, "0"

    const-string v3, "0"

    const-string v4, "1"

    const-string v5, "1"

    const-string v6, "1"

    const-string v7, "1"

    const-string v8, "1"

    const-string v9, "1"

    const-string v10, "1"

    const-string v11, "1"

    const-string v12, "0"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v20

    const-string v13, "1"

    const-string v14, "8"

    const-string v0, "1"

    const-string v1, "1"

    const-string v2, "0"

    const-string v3, "0"

    const-string v4, "1"

    const-string v5, "1"

    const-string v6, "1"

    const-string v7, "2"

    const-string v8, "1"

    const-string v9, "2"

    const-string v10, "1"

    const-string v11, "2"

    const-string v12, "0"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v21

    const-string v13, "1"

    const-string v14, "8"

    const-string v0, "2"

    const-string v1, "2"

    const-string v2, "1"

    const-string v3, "1"

    const-string v4, "1.5"

    const-string v5, "2"

    const-string v6, "1"

    const-string v7, "2"

    const-string v8, "2"

    const-string v9, "2"

    const-string v10, "1"

    const-string v11, "2"

    const-string v12, "0.25"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v22

    const-string v13, "1"

    const-string v14, "16"

    const-string v0, "3"

    const-string v1, "3"

    const-string v2, "1"

    const-string v3, "1"

    const-string v4, "2"

    const-string v5, "3"

    const-string v6, "1"

    const-string v7, "3"

    const-string v8, "3"

    const-string v9, "3"

    const-string v10, "1"

    const-string v11, "3"

    const-string v12, "0.5"

    filled-new-array/range {v0 .. v14}, [Ljava/lang/String;

    move-result-object v23

    const/16 v16, 0x0

    filled-new-array/range {v16 .. v23}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->SETTINGS:[[Ljava/lang/String;

    const-string v7, ";distanceScaling:0.75;extendedDistance:0.25"

    const-string v8, ";distanceScaling:1;extendedDistance:0.5"

    const-string v1, ""

    const-string v2, ""

    const-string v3, ""

    const-string v4, ""

    const-string v5, ""

    const-string v6, ";distanceScaling:0.5;extendedDistance:0"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->DISTANCE:[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x0
        0x168
        0x1b0
        0x21c
        0x258
        0x2d0
        0x384
        0x7fffffff
    .end array-data
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static appendEffects(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .locals 2

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GraphicsProfiles;->tier(Landroid/content/Context;Landroid/content/SharedPreferences;)I

    move-result p0

    const-string p1, "-androidQuality"

    invoke-static {p3, p1}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    const/4 v0, 0x1

    if-nez p1, :cond_0

    const-string p1, "-androidGfx"

    invoke-static {p3, p1}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    move p1, v0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    const-string v1, "-globalLOD"

    invoke-static {p3, v1}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    xor-int/2addr p3, v0

    invoke-static {p2, p0, p1, p3}, Lcom/d4trainer/plus/GraphicsProfiles;->effects(Ljava/lang/StringBuilder;IZZ)V

    return-void
.end method

.method public static appendTexture(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/StringBuilder;Ljava/lang/String;Z)V
    .locals 2

    const-string v0, "-textureQuality"

    invoke-static {p3, v0}, Lcom/d4trainer/plus/CustomGraphicsHelper;->hasCliFlag(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_0

    return-void

    :cond_0
    const-string p3, "textureQuality"

    const-string v0, ""

    invoke-interface {p1, p3, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string v1, "quality"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GraphicsProfiles;->tier(Landroid/content/Context;Landroid/content/SharedPreferences;)I

    move-result p0

    invoke-static {p3, v0, p0, p4}, Lcom/d4trainer/plus/GraphicsProfiles;->textureFor(Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, " -textureQuality="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    return-void
.end method

.method static declared-synchronized benchmark(Ljava/io/File;)D
    .locals 21

    const-class v1, Lcom/d4trainer/plus/GraphicsProfiles;

    monitor-enter v1

    const-wide/16 v2, 0x0

    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    if-nez v0, :cond_0

    monitor-exit v1

    return-wide v2

    :cond_0
    :try_start_1
    array-length v4, v0

    const/4 v5, 0x0

    const/4 v6, 0x0

    move v7, v5

    :goto_0
    if-ge v7, v4, :cond_3

    aget-object v8, v0, v7

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "Benchmark-"

    invoke-virtual {v9, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_2

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_2

    if-eqz v6, :cond_1

    invoke-virtual {v8}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    cmp-long v9, v9, v11

    if-lez v9, :cond_2

    :cond_1
    move-object v6, v8

    :cond_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    :cond_3
    if-eqz v6, :cond_e

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/32 v9, 0x40000

    cmp-long v0, v7, v9

    if-lez v0, :cond_4

    move-wide/from16 v16, v2

    goto/16 :goto_7

    :cond_4
    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-virtual {v6}, Ljava/io/File;->length()J

    move-result-wide v9

    sget-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedFile:Ljava/io/File;

    invoke-virtual {v6, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    sget-wide v11, Lcom/d4trainer/plus/GraphicsProfiles;->cachedMtime:J

    cmp-long v0, v11, v7

    if-nez v0, :cond_5

    sget-wide v11, Lcom/d4trainer/plus/GraphicsProfiles;->cachedLength:J

    cmp-long v0, v11, v9

    if-nez v0, :cond_5

    sget-wide v2, Lcom/d4trainer/plus/GraphicsProfiles;->cachedScore:D
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    monitor-exit v1

    return-wide v2

    :cond_5
    :try_start_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v4, Ljava/io/BufferedReader;

    new-instance v11, Ljava/io/InputStreamReader;

    new-instance v12, Ljava/io/FileInputStream;

    invoke-direct {v12, v6}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const-string v13, "UTF-8"

    invoke-direct {v11, v12, v13}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v11}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    move-wide v12, v2

    move v11, v5

    :goto_1
    :try_start_3
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_c

    const-string v15, "Frames Per Second"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-eqz v15, :cond_6

    const/4 v5, 0x1

    goto :goto_1

    :cond_6
    if-nez v5, :cond_7

    move-wide/from16 v16, v2

    goto :goto_2

    :cond_7
    const-string v15, "Pass"

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v15

    if-nez v15, :cond_8

    move-wide/from16 v16, v2

    goto :goto_3

    :cond_8
    const-string v15, ","
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-wide/from16 v16, v2

    const/4 v2, 0x5

    :try_start_4
    invoke-virtual {v14, v15, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v14, 0x4

    if-ge v3, v14, :cond_9

    :goto_2
    move-wide/from16 v2, v16

    goto :goto_1

    :cond_9
    const/4 v3, 0x3

    aget-object v2, v2, v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v2

    cmpl-double v14, v2, v16

    if-lez v14, :cond_b

    const-wide v14, 0x407f400000000000L    # 500.0

    cmpg-double v14, v2, v14

    if-gtz v14, :cond_b

    if-lez v11, :cond_a

    const-string v14, " / "

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v15, "%.1f"

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v18

    move-wide/from16 v19, v2

    filled-new-array/range {v18 .. v18}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v14, v15, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-double v12, v12, v19

    add-int/lit8 v11, v11, 0x1

    const/16 v2, 0x20

    if-ne v11, v2, :cond_b

    goto :goto_3

    :cond_b
    move-wide/from16 v2, v16

    goto :goto_1

    :cond_c
    move-wide/from16 v16, v2

    :goto_3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedDisplay:Ljava/lang/String;

    sput-object v6, Lcom/d4trainer/plus/GraphicsProfiles;->cachedFile:Ljava/io/File;

    sput-wide v7, Lcom/d4trainer/plus/GraphicsProfiles;->cachedMtime:J

    sput-wide v9, Lcom/d4trainer/plus/GraphicsProfiles;->cachedLength:J

    if-lez v11, :cond_d

    int-to-double v2, v11

    div-double/2addr v12, v2

    goto :goto_4

    :cond_d
    move-wide/from16 v12, v16

    :goto_4
    sput-wide v12, Lcom/d4trainer/plus/GraphicsProfiles;->cachedScore:D
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    :try_start_5
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    monitor-exit v1

    return-wide v12

    :catchall_0
    move-exception v0

    goto :goto_5

    :catchall_1
    move-exception v0

    move-wide/from16 v16, v2

    :goto_5
    move-object v2, v0

    :try_start_6
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v0

    :try_start_7
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw v2
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_0
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :catch_0
    move-exception v0

    goto :goto_8

    :cond_e
    move-wide/from16 v16, v2

    :goto_7
    monitor-exit v1

    return-wide v16

    :catchall_3
    move-exception v0

    :try_start_8
    monitor-exit v1
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_3

    throw v0

    :catch_1
    move-exception v0

    move-wide/from16 v16, v2

    :goto_8
    monitor-exit v1

    return-wide v16
.end method

.method public static defaultTexture(Landroid/content/Context;Ljava/lang/String;Z)I
    .locals 0

    if-nez p2, :cond_1

    const-string p0, "lowest"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x2

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x0

    :goto_1
    return p0
.end method

.method static effects(Ljava/lang/StringBuilder;IZZ)V
    .locals 2

    if-lez p1, :cond_4

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    const-string p2, " -androidGfx="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p2, 0x0

    :goto_0
    sget-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->FIELDS:[Ljava/lang/String;

    array-length v0, v0

    if-ge p2, v0, :cond_2

    if-lez p2, :cond_1

    const/16 v0, 0x3b

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->FIELDS:[Ljava/lang/String;

    aget-object v0, v0, p2

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const/16 v1, 0x3a

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/d4trainer/plus/GraphicsProfiles;->SETTINGS:[[Ljava/lang/String;

    aget-object v1, v1, p1

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_2
    sget-object p2, Lcom/d4trainer/plus/GraphicsProfiles;->DISTANCE:[Ljava/lang/String;

    aget-object p2, p2, p1

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v0, ";popDensity:1;popVariety:0.8"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p3, :cond_3

    const-string p2, " -globalLOD="

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p2, Lcom/d4trainer/plus/GraphicsProfiles;->LOD:[Ljava/lang/String;

    aget-object p1, p2, p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static fps(Landroid/app/Activity;Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 0

    const-string p0, "60"

    return-object p0
.end method

.method public static fpsLabels(Ljava/lang/String;)[Ljava/lang/String;
    .locals 6

    const-string v3, "90"

    const-string v4, "120"

    const-string v0, "30"

    const-string v1, "45"

    const-string v2, "60"

    move-object v5, p0

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static fpsValues()[Ljava/lang/String;
    .locals 6

    const-string v4, "120"

    const-string v5, "off"

    const-string v0, "30"

    const-string v1, "45"

    const-string v2, ""

    const-string v3, "90"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static help(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->help(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static id(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    sget-object v2, Lcom/d4trainer/plus/GraphicsProfiles;->IDS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    sget-object v2, Lcom/d4trainer/plus/GraphicsProfiles;->IDS:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    if-ne v1, v0, :cond_0

    const/4 p0, -0x1

    goto :goto_1

    :cond_0
    add-int/lit8 p0, v1, -0x1

    :goto_1
    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method public static init(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/io/File;)V
    .locals 5

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherText;->init(Landroid/content/SharedPreferences;)V

    const-string p0, "quality"

    const-string v0, ""

    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "fpsTarget"

    invoke-interface {p1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "60"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    if-eqz v1, :cond_2

    const-string v2, "d4_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static {v1}, Lcom/d4trainer/plus/GraphicsProfiles;->id(Ljava/lang/String;)I

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, p0, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "graphicsPreset"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_1

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    sget-object p0, Lcom/d4trainer/plus/GraphicsProfiles;->benchmarkDir:Ljava/io/File;

    if-eqz p0, :cond_3

    sget-object p0, Lcom/d4trainer/plus/GraphicsProfiles;->benchmarkDir:Ljava/io/File;

    invoke-virtual {p0, p2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    :cond_3
    const-wide/16 p0, 0x0

    sput-wide p0, Lcom/d4trainer/plus/GraphicsProfiles;->lastScore:D

    :cond_4
    sput-object p2, Lcom/d4trainer/plus/GraphicsProfiles;->benchmarkDir:Ljava/io/File;

    const/4 p0, 0x0

    sput p0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedAuto:I

    if-eqz p2, :cond_5

    :try_start_0
    invoke-static {}, Ljava/util/concurrent/ForkJoinPool;->commonPool()Ljava/util/concurrent/ForkJoinPool;

    move-result-object p0

    new-instance p1, Lcom/d4trainer/plus/GraphicsProfiles$$ExternalSyntheticLambda0;

    invoke-direct {p1, p2}, Lcom/d4trainer/plus/GraphicsProfiles$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;)V

    invoke-virtual {p0, p1}, Ljava/util/concurrent/ForkJoinPool;->execute(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p0

    :goto_0
    nop

    :cond_5
    return-void
.end method

.method public static labels([Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    const-string v0, "LOWEST"

    invoke-static {v0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    aput-object v0, p0, v1

    return-object p0
.end method

.method static synthetic lambda$init$0(Ljava/io/File;)V
    .locals 3

    invoke-static {p0}, Lcom/d4trainer/plus/GraphicsProfiles;->benchmark(Ljava/io/File;)D

    move-result-wide v0

    sget-object v2, Lcom/d4trainer/plus/GraphicsProfiles;->benchmarkDir:Ljava/io/File;

    if-ne p0, v2, :cond_0

    sput-wide v0, Lcom/d4trainer/plus/GraphicsProfiles;->lastScore:D

    :cond_0
    return-void
.end method

.method public static declared-synchronized lastResult(Ljava/io/File;)Ljava/lang/String;
    .locals 5

    const-class v0, Lcom/d4trainer/plus/GraphicsProfiles;

    monitor-enter v0

    :try_start_0
    invoke-static {p0}, Lcom/d4trainer/plus/GraphicsProfiles;->benchmark(Ljava/io/File;)D

    move-result-wide v1

    sput-wide v1, Lcom/d4trainer/plus/GraphicsProfiles;->lastScore:D

    sget-wide v1, Lcom/d4trainer/plus/GraphicsProfiles;->lastScore:D

    const-wide/16 v3, 0x0

    cmpl-double p0, v1, v3

    if-lez p0, :cond_0

    sget-object p0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedDisplay:Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    monitor-exit v0

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static managed(Landroid/content/SharedPreferences;)Z
    .locals 2

    const-string v0, "graphicsPreset"

    const-string v1, ""

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/d4trainer/plus/GraphicsProfiles;->id(Ljava/lang/String;)I

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static presets()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->IDS:[Ljava/lang/String;

    invoke-virtual {v0}, [Ljava/lang/String;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    return-object v0
.end method

.method public static profileLabel(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GraphicsProfiles;->tier(Landroid/content/Context;Landroid/content/SharedPreferences;)I

    move-result p0

    add-int/lit8 p0, p0, 0x1

    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->preset(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static recommend(JJIZIDZJ)I
    .locals 13

    move/from16 v0, p4

    move/from16 v1, p6

    const/4 v2, 0x1

    if-nez p5, :cond_11

    const-wide/16 v3, 0xdac

    cmp-long v3, p0, v3

    if-ltz v3, :cond_11

    const-wide/16 v3, 0x480

    cmp-long v3, p2, v3

    if-gez v3, :cond_0

    goto/16 :goto_5

    :cond_0
    const-wide/16 v3, 0x157c

    cmp-long v3, p0, v3

    const/4 v4, 0x5

    const/4 v5, 0x6

    const/4 v6, 0x2

    const/4 v7, 0x3

    const/4 v8, 0x4

    if-ltz v3, :cond_7

    if-gt v0, v8, :cond_1

    goto :goto_2

    :cond_1
    const-wide/16 v9, 0x1d4c

    cmp-long v3, p0, v9

    if-ltz v3, :cond_6

    if-ge v0, v5, :cond_2

    goto :goto_1

    :cond_2
    const-wide/16 v9, 0x251c

    cmp-long v3, p0, v9

    if-ltz v3, :cond_5

    const/16 v3, 0x8

    if-ge v0, v3, :cond_3

    goto :goto_0

    :cond_3
    const-wide/16 v9, 0x2cec

    cmp-long p0, p0, v9

    if-gez p0, :cond_4

    move p0, v4

    goto :goto_3

    :cond_4
    move p0, v5

    goto :goto_3

    :cond_5
    :goto_0
    move p0, v8

    goto :goto_3

    :cond_6
    :goto_1
    move p0, v7

    goto :goto_3

    :cond_7
    :goto_2
    move p0, v6

    :goto_3
    if-ne v1, v2, :cond_8

    invoke-static {p0, v7}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_8
    if-nez v1, :cond_9

    const-wide v9, 0x4046800000000000L    # 45.0

    cmpg-double p1, p7, v9

    if-gez p1, :cond_9

    invoke-static {p0, v8}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_9
    const-wide/16 v9, 0x800

    cmp-long p1, p2, v9

    const-wide/16 v9, 0x1000

    if-gez p1, :cond_a

    invoke-static {p0, v6}, Ljava/lang/Math;->min(II)I

    move-result p0

    goto :goto_4

    :cond_a
    const-wide/16 v11, 0xc00

    cmp-long p1, p2, v11

    if-gez p1, :cond_b

    invoke-static {p0, v7}, Ljava/lang/Math;->min(II)I

    move-result p0

    goto :goto_4

    :cond_b
    cmp-long p1, p2, v9

    if-gez p1, :cond_c

    invoke-static {p0, v8}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_c
    :goto_4
    const-wide/16 v11, 0x0

    cmpl-double p1, p7, v11

    if-lez p1, :cond_d

    const-wide/high16 v11, 0x4039000000000000L    # 25.0

    cmpg-double p1, p7, v11

    if-gez p1, :cond_d

    add-int/lit8 p0, p0, -0x1

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    :cond_d
    if-eqz p9, :cond_f

    cmp-long p1, p2, v9

    if-gez p1, :cond_e

    move v4, v7

    :cond_e
    invoke-static {p0, v4}, Ljava/lang/Math;->min(II)I

    move-result p0

    :cond_f
    if-ne p0, v5, :cond_10

    if-lt v1, v6, :cond_10

    const-wide/high16 v0, 0x404e000000000000L    # 60.0

    cmpl-double p1, p7, v0

    if-ltz p1, :cond_10

    const-wide/16 v0, 0x1800

    cmp-long p1, p2, v0

    if-ltz p1, :cond_10

    const-wide/32 v0, 0x2932e0

    cmp-long p1, p10, v0

    if-gtz p1, :cond_10

    const/4 p0, 0x7

    :cond_10
    return p0

    :cond_11
    :goto_5
    return v2
.end method

.method public static refreshAuto()V
    .locals 1

    const/4 v0, 0x0

    sput v0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedAuto:I

    return-void
.end method

.method public static resolution(Landroid/app/Activity;Landroid/content/SharedPreferences;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GraphicsProfiles;->tier(Landroid/content/Context;Landroid/content/SharedPreferences;)I

    move-result p1

    if-nez p1, :cond_0

    return-object p2

    :cond_0
    :try_start_0
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    invoke-virtual {p0}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p0

    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealSize(Landroid/graphics/Point;)V

    iget p0, v0, Landroid/graphics/Point;->x:I

    iget v1, v0, Landroid/graphics/Point;->y:I

    invoke-static {p0, v1}, Ljava/lang/Math;->max(II)I

    move-result p0

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v0, v0, Landroid/graphics/Point;->y:I

    invoke-static {v1, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {p0, v0, p1, p2}, Lcom/d4trainer/plus/GraphicsProfiles;->size(IIILjava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    move-exception p0

    return-object p2
.end method

.method public static resolutionLabel(Ljava/lang/String;Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 1

    invoke-static {p1}, Lcom/d4trainer/plus/GraphicsProfiles;->managed(Landroid/content/SharedPreferences;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Recommended"

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " ("

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, ")"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    goto :goto_0

    :cond_0
    const-string p1, "DEFAULT"

    invoke-static {p1}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, "  "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static scales(II)[[I
    .locals 12

    const/4 v0, 0x1

    const/4 v1, 0x3

    filled-new-array {v0, v1}, [I

    move-result-object v2

    const/16 v3, 0xb

    const/16 v4, 0x1e

    filled-new-array {v3, v4}, [I

    move-result-object v3

    const/4 v4, 0x2

    const/4 v5, 0x5

    move v6, v4

    filled-new-array {v6, v5}, [I

    move-result-object v4

    move v7, v5

    filled-new-array {v0, v6}, [I

    move-result-object v5

    move v8, v6

    filled-new-array {v1, v7}, [I

    move-result-object v6

    filled-new-array {v8, v1}, [I

    move-result-object v8

    const/4 v11, 0x4

    filled-new-array {v1, v11}, [I

    move-result-object v1

    const/4 v9, 0x6

    filled-new-array {v7, v9}, [I

    move-result-object v9

    filled-new-array {v0, v0}, [I

    move-result-object v10

    move-object v7, v8

    move-object v8, v1

    filled-new-array/range {v2 .. v10}, [[I

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v11, :cond_1

    aget-object v4, v1, v3

    aget v4, v4, v2

    mul-int/2addr v4, p0

    aget-object v5, v1, v3

    aget v5, v5, v0

    div-int/2addr v4, v5

    const/16 v5, 0x140

    if-lt v4, v5, :cond_0

    aget-object v4, v1, v3

    aget v4, v4, v2

    mul-int/2addr v4, p1

    aget-object v5, v1, v3

    aget v5, v5, v0

    div-int/2addr v4, v5

    const/16 v5, 0xb4

    if-ge v4, v5, :cond_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    const/16 p0, 0x9

    invoke-static {v1, v3, p0}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [[I

    return-object p0
.end method

.method static size(IIILjava/lang/String;)Ljava/lang/String;
    .locals 6

    if-lez p2, :cond_3

    sget-object v0, Lcom/d4trainer/plus/GraphicsProfiles;->EDGE:[I

    array-length v0, v0

    if-ge p2, v0, :cond_3

    const/16 v0, 0x140

    if-lt p0, v0, :cond_3

    const/16 v1, 0xb4

    if-ge p1, v1, :cond_0

    goto :goto_1

    :cond_0
    sget-object v2, Lcom/d4trainer/plus/GraphicsProfiles;->EDGE:[I

    aget p2, v2, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    and-int/lit8 p2, p2, -0x2

    int-to-long v2, p0

    int-to-long v4, p2

    mul-long/2addr v2, v4

    int-to-long p0, p1

    div-long/2addr v2, p0

    long-to-int p0, v2

    and-int/lit8 p0, p0, -0x2

    if-lt p0, v0, :cond_2

    if-ge p2, v1, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "x"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :cond_2
    :goto_0
    return-object p3

    :cond_3
    :goto_1
    return-object p3
.end method

.method public static textureFor(Ljava/lang/String;Ljava/lang/String;IZ)Ljava/lang/String;
    .locals 1

    if-lez p2, :cond_0

    sget-object p0, Lcom/d4trainer/plus/GraphicsProfiles;->TEXTURE:[Ljava/lang/String;

    aget-object p0, p0, p2

    return-object p0

    :cond_0
    const-string p2, "0"

    invoke-virtual {p2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "1"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "2"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    if-nez p3, :cond_3

    const-string p0, "lowest"

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const-string p2, ""

    :cond_3
    :goto_0
    return-object p2

    :cond_4
    :goto_1
    return-object p0
.end method

.method public static textureLabel(Landroid/content/Context;Landroid/content/SharedPreferences;)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/GraphicsProfiles;->tier(Landroid/content/Context;Landroid/content/SharedPreferences;)I

    move-result p0

    const/4 p1, 0x3

    if-gt p0, p1, :cond_0

    const-string p0, "NORMAL"

    goto :goto_0

    :cond_0
    const/4 p1, 0x5

    if-gt p0, p1, :cond_1

    const-string p0, "HIGH"

    goto :goto_0

    :cond_1
    const-string p0, "VERY HIGH"

    :goto_0
    invoke-static {p0}, Lcom/d4trainer/plus/LauncherText;->word(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static tier(Landroid/content/Context;Landroid/content/SharedPreferences;)I
    .locals 21

    move-object/from16 v0, p1

    const-string v1, "graphicsPreset"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/d4trainer/plus/GraphicsProfiles;->id(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_0

    return v1

    :cond_0
    sget v1, Lcom/d4trainer/plus/GraphicsProfiles;->cachedAuto:I

    if-eqz v1, :cond_1

    sget v0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedAuto:I

    return v0

    :cond_1
    const/4 v1, 0x2

    :try_start_0
    const-string v2, "activity"

    move-object/from16 v3, p0

    invoke-virtual {v3, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    if-nez v2, :cond_2

    return v1

    :cond_2
    new-instance v4, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v4}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    invoke-virtual {v2, v4}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    invoke-virtual {v2}, Landroid/app/ActivityManager;->getDeviceConfigurationInfo()Landroid/content/pm/ConfigurationInfo;

    move-result-object v5

    iget v5, v5, Landroid/content/pm/ConfigurationInfo;->reqGlEsVersion:I

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v5, :cond_3

    move v5, v7

    goto :goto_0

    :cond_3
    const v8, 0x30002

    if-ge v5, v8, :cond_4

    move v5, v6

    goto :goto_0

    :cond_4
    move v5, v1

    :goto_0
    sget v8, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v9, 0x1f

    if-lt v8, v9, :cond_6

    sget-object v8, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    if-eqz v8, :cond_6

    sget-object v8, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "mt67"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_5

    const-string v9, "sm4"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_6

    :cond_5
    move v15, v6

    goto :goto_1

    :cond_6
    move v15, v5

    :goto_1
    iget-wide v8, v4, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide/32 v10, 0x100000

    div-long/2addr v8, v10

    iget-wide v12, v4, Landroid/app/ActivityManager$MemoryInfo;->availMem:J

    div-long v11, v12, v10

    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/Runtime;->availableProcessors()I

    move-result v13

    invoke-virtual {v2}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v2

    if-nez v2, :cond_8

    iget-boolean v2, v4, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    if-eqz v2, :cond_7

    goto :goto_2

    :cond_7
    move v14, v7

    goto :goto_3

    :cond_8
    :goto_2
    move v14, v6

    :goto_3
    sget-wide v16, Lcom/d4trainer/plus/GraphicsProfiles;->lastScore:D

    const-string v2, "d4HeavyLast"

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v18

    iget v0, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-long v4, v0

    iget v0, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-long v2, v0

    mul-long v19, v4, v2

    move-wide v9, v8

    invoke-static/range {v9 .. v20}, Lcom/d4trainer/plus/GraphicsProfiles;->recommend(JJIZIDZJ)I

    move-result v0

    sput v0, Lcom/d4trainer/plus/GraphicsProfiles;->cachedAuto:I
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    move-exception v0

    return v1
.end method

.method public static values()[Ljava/lang/String;
    .locals 5

    const-string v0, "ultra"

    const-string v1, "custom"

    const-string v2, "lowest"

    const-string v3, "low"

    const-string v4, ""

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
