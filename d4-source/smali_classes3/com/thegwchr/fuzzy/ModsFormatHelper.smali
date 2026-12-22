.class public final Lcom/thegwchr/fuzzy/ModsFormatHelper;
.super Ljava/lang/Object;
.source "ModsFormatHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;,
        Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;
    }
.end annotation


# static fields
.field private static final ARCHIVE_CUSTOM_PED_STEMS:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final DIR_IDENT:I = 0x7fffff00

.field private static final ENC_AES:I = 0xffffff9

.field private static final ENC_NG:I = 0xfefffff

.field private static final ENC_NONE2:I = 0xfffffff

.field private static final ENC_OPEN:I = 0x4e45504f

.field private static final MAGIC_PSIN:I = 0x4e495350

.field private static final MAGIC_RBF0:I = 0x30464252

.field private static final MAGIC_RPF7:I = 0x52504637

.field private static final MAGIC_RSC7:I = 0x37435352

.field private static final MAX_TEX_DIM:I = 0x200

.field private static final NON_PED_FOLDER_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final OIV_PART_PATTERN:Ljava/util/regex/Pattern;

.field private static final OIV_SKIP_KEYWORDS:[Ljava/lang/String;

.field private static final P_X64_BACK:Ljava/util/regex/Pattern;

.field private static final P_X64_FWD:Ljava/util/regex/Pattern;

.field private static final RPF_TOC_CACHE_MAX:I = 0x20

.field private static final STOCK_PED_ID_REGEX:Ljava/util/regex/Pattern;

.field private static final TRAILING_NUM_PATTERN:Ljava/util/regex/Pattern;

.field private static final X64_BASE_RPF:Ljava/util/regex/Pattern;

.field private static final X64_DIR_SEG:Ljava/util/regex/Pattern;

.field private static volatile sCachedAppContext:Landroid/content/Context;

.field private static volatile sCachedTfit2Blob:[B

.field private static volatile sCachedTfit2Tables:Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;

.field private static final sRpfTocCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$smextractPartNumber(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->extractPartNumber(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smleafName(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnaturalCompareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->naturalCompareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 39

    const-string v0, "(?<![A-Za-z0-9_])x64/"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->P_X64_FWD:Ljava/util/regex/Pattern;

    const-string v0, "(?<![A-Za-z0-9_])x64\\\\"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->P_X64_BACK:Ljava/util/regex/Pattern;

    const/4 v0, 0x0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedTfit2Blob:[B

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedTfit2Tables:Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;

    new-instance v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$1;

    const/high16 v2, 0x3f400000    # 0.75f

    const/4 v3, 0x1

    const/16 v4, 0x20

    invoke-direct {v0, v4, v2, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper$1;-><init>(IFZ)V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->ARCHIVE_CUSTOM_PED_STEMS:Ljava/lang/ThreadLocal;

    const-string v0, "(?i)^x64([a-w])\\.rpf$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->X64_BASE_RPF:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(^|/)x64(?=/|$)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->X64_DIR_SEG:Ljava/util/regex/Pattern;

    const-string v0, "\\b((?:a_c|a_f|a_m|cs|csb|g_f|g_m|hc|ig|mp_f|mp_g|mp_m|mp_s|s_f|s_m|u_f|u_m)_[a-z0-9_]{2,40}|player_(?:zero|one|two)(?:_p)?|p_(?:michael|franklin|trevor)_02)\\b"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->STOCK_PED_ID_REGEX:Ljava/util/regex/Pattern;

    const-string v0, "(?i)(?:^|[^a-z])(?:pt|part|disc|vol|cd)[_\\s\\-]*(\\d+)(?:$|[^\\d])|(\\d+)\\s*of\\s*(\\d+)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->OIV_PART_PATTERN:Ljava/util/regex/Pattern;

    const-string v0, "^(.*?)(\\d+)$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->TRAILING_NUM_PATTERN:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/HashSet;

    const-string v37, "preview"

    const-string v38, "oiv"

    const-string v1, "peds"

    const-string v2, "streamedpeds"

    const-string v3, "componentpeds"

    const-string v4, "pedprops"

    const-string v5, "stream"

    const-string v6, "files"

    const-string v7, "data"

    const-string v8, "models"

    const-string v9, "cdimages"

    const-string v10, "levels"

    const-string v11, "gta5"

    const-string v12, "x64"

    const-string v13, "android"

    const-string v14, "common"

    const-string v15, "update"

    const-string v16, "dlcpacks"

    const-string v17, "mods"

    const-string v18, "replace"

    const-string v19, "addon"

    const-string v20, "add-on"

    const-string v21, "add_on"

    const-string v22, "skin"

    const-string v23, "skins"

    const-string v24, "ped"

    const-string v25, "main"

    const-string v26, "default"

    const-string v27, "textures"

    const-string v28, "texture"

    const-string v29, "optional"

    const-string v30, "extra"

    const-string v31, "extras"

    const-string v32, "backup"

    const-string v33, "old"

    const-string v34, "readme"

    const-string v35, "screenshots"

    const-string v36, "images"

    filled-new-array/range {v1 .. v38}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->NON_PED_FOLDER_NAMES:Ljava/util/Set;

    const-string v19, "outdated"

    const-string v20, "deprecated"

    const-string v2, "uninstall"

    const-string v3, "uninstaller"

    const-string v4, "remove"

    const-string v5, "remover"

    const-string v6, "optional"

    const-string v7, "optionals"

    const-string v8, "old ver"

    const-string v9, "old_ver"

    const-string v10, "old version"

    const-string v11, "old_version"

    const-string v12, "/old/"

    const-string v13, "\\old\\"

    const-string v14, "legacy"

    const-string v15, "backup"

    const-string v16, "previous"

    const-string v17, "prev "

    const-string v18, "/prev/"

    filled-new-array/range {v2 .. v20}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->OIV_SKIP_KEYWORDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static adaptGtaTextBytesSafe([B)[B
    .locals 9

    if-eqz p0, :cond_18

    array-length v0, p0

    if-nez v0, :cond_0

    goto/16 :goto_7

    :cond_0
    array-length v0, p0

    const/4 v1, 0x4

    const/4 v2, 0x0

    if-lt v0, v1, :cond_2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v0

    const v3, 0x4e495350    # 8.444201E8f

    if-eq v0, v3, :cond_1

    const v3, 0x30464252

    if-eq v0, v3, :cond_1

    const v3, 0x52504637

    if-eq v0, v3, :cond_1

    const v3, 0x37435352

    if-eq v0, v3, :cond_1

    const v3, 0x4034b50

    if-ne v0, v3, :cond_2

    :cond_1
    return-object p0

    :cond_2
    array-length v0, p0

    const/4 v3, -0x1

    const/16 v4, 0xfe

    const/4 v5, -0x2

    const/16 v6, 0xff

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-lt v0, v7, :cond_5

    aget-byte v0, p0, v2

    and-int/2addr v0, v6

    if-ne v0, v6, :cond_5

    aget-byte v0, p0, v8

    and-int/2addr v0, v6

    if-ne v0, v4, :cond_5

    array-length v0, p0

    sub-int/2addr v0, v7

    and-int/2addr v0, v5

    if-gtz v0, :cond_3

    return-object p0

    :cond_3
    new-instance v1, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v7, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    return-object p0

    :cond_4
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {v0, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length v0, p0

    add-int/2addr v0, v7

    new-array v0, v0, [B

    aput-byte v3, v0, v2

    aput-byte v5, v0, v8

    array-length v1, p0

    invoke-static {p0, v2, v0, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    :cond_5
    array-length v0, p0

    if-lt v0, v7, :cond_8

    aget-byte v0, p0, v2

    and-int/2addr v0, v6

    if-ne v0, v4, :cond_8

    aget-byte v0, p0, v8

    and-int/2addr v0, v6

    if-ne v0, v6, :cond_8

    array-length v0, p0

    sub-int/2addr v0, v7

    and-int/2addr v0, v5

    if-gtz v0, :cond_6

    return-object p0

    :cond_6
    new-instance v1, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v7, v0, v4}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    return-object p0

    :cond_7
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-virtual {v0, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    array-length v0, p0

    add-int/2addr v0, v7

    new-array v0, v0, [B

    aput-byte v5, v0, v2

    aput-byte v3, v0, v8

    array-length v1, p0

    invoke-static {p0, v2, v0, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0

    :cond_8
    array-length v0, p0

    const/16 v3, 0x3c

    if-lt v0, v1, :cond_a

    array-length v0, p0

    and-int/2addr v0, v8

    if-nez v0, :cond_a

    aget-byte v0, p0, v2

    if-ne v0, v3, :cond_a

    aget-byte v0, p0, v8

    if-nez v0, :cond_a

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_0

    :cond_9
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-virtual {v1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    :goto_0
    return-object p0

    :cond_a
    array-length v0, p0

    if-lt v0, v1, :cond_c

    array-length v0, p0

    and-int/2addr v0, v8

    if-nez v0, :cond_c

    aget-byte v0, p0, v2

    if-nez v0, :cond_c

    aget-byte v0, p0, v8

    if-ne v0, v3, :cond_c

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_1

    :cond_b
    sget-object p0, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-virtual {v1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    :goto_1
    return-object p0

    :cond_c
    nop

    nop

    array-length v0, p0

    move v1, v2

    move v3, v1

    :goto_2
    if-ge v2, v0, :cond_13

    aget-byte v4, p0, v2

    and-int/2addr v4, v6

    if-nez v4, :cond_d

    return-object p0

    :cond_d
    const/16 v5, 0x9

    if-lt v4, v5, :cond_e

    const/16 v5, 0xb

    if-eq v4, v5, :cond_e

    const/16 v5, 0xe

    if-lt v4, v5, :cond_f

    const/16 v5, 0x20

    if-ge v4, v5, :cond_f

    const/16 v5, 0x1b

    if-eq v4, v5, :cond_f

    :cond_e
    move v1, v8

    :cond_f
    if-nez v3, :cond_12

    const/16 v5, 0x78

    if-eq v4, v5, :cond_10

    const/16 v5, 0x58

    if-ne v4, v5, :cond_12

    :cond_10
    add-int/lit8 v4, v2, 0x3

    if-ge v4, v0, :cond_12

    add-int/lit8 v5, v2, 0x1

    aget-byte v5, p0, v5

    const/16 v7, 0x36

    if-ne v5, v7, :cond_12

    add-int/lit8 v5, v2, 0x2

    aget-byte v5, p0, v5

    const/16 v7, 0x34

    if-ne v5, v7, :cond_12

    aget-byte v4, p0, v4

    const/16 v5, 0x2f

    if-eq v4, v5, :cond_11

    const/16 v5, 0x5c

    if-ne v4, v5, :cond_12

    :cond_11
    move v3, v8

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_13
    if-nez v1, :cond_17

    if-nez v3, :cond_14

    goto :goto_6

    :cond_14
    :try_start_0
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0}, Ljava/nio/charset/Charset;->newDecoder()Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onMalformedInput(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    sget-object v1, Ljava/nio/charset/CodingErrorAction;->REPORT:Ljava/nio/charset/CodingErrorAction;

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->onUnmappableCharacter(Ljava/nio/charset/CodingErrorAction;)Ljava/nio/charset/CharsetDecoder;

    move-result-object v0

    invoke-static {p0}, Ljava/nio/ByteBuffer;->wrap([B)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/charset/CharsetDecoder;->decode(Ljava/nio/ByteBuffer;)Ljava/nio/CharBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/nio/CharBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    :goto_3
    goto :goto_4

    :cond_15
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0
    :try_end_0
    .catch Ljava/nio/charset/CharacterCodingException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :goto_4
    return-object p0

    :catch_0
    move-exception v0

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_5

    :cond_16
    sget-object p0, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-virtual {v1, p0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    :goto_5
    return-object p0

    :cond_17
    :goto_6
    return-object p0

    :cond_18
    :goto_7
    return-object p0
.end method

.method private static adaptGtaTextString(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->P_X64_FWD:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "android/"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->P_X64_BACK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "android\\\\"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    :goto_1
    const-string v1, "./"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    :goto_2
    const-string v1, "//"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_3
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-le v1, v2, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_4
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v3, "mods/"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :goto_3
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_5
    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->X64_BASE_RPF:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-eqz v1, :cond_6

    invoke-virtual {v0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "android"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ".rpf"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_6
    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->X64_DIR_SEG:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, "$1android"

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static appendXmlEscaped(Ljava/lang/StringBuilder;Ljava/lang/String;Z)V
    .locals 3

    if-nez p1, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_5

    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x26

    if-ne v1, v2, :cond_1

    const-string v1, "&amp;"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_1
    const/16 v2, 0x3c

    if-ne v1, v2, :cond_2

    const-string v1, "&lt;"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_2
    const/16 v2, 0x3e

    if-ne v1, v2, :cond_3

    const-string v1, "&gt;"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    if-eqz p2, :cond_4

    const/16 v2, 0x22

    if-ne v1, v2, :cond_4

    const-string v1, "&quot;"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_5
    return-void
.end method

.method public static buildRpf7NameTable(Ljava/util/List;)[B
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsRpf7$Node;",
            ">;)[B"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    const/16 v2, 0x8

    if-gt v1, v2, :cond_b

    const/4 v3, 0x1

    shl-int v4, v3, v1

    sub-int/2addr v4, v3

    new-instance v5, Ljava/io/ByteArrayOutputStream;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v6

    mul-int/lit8 v6, v6, 0x14

    const/16 v7, 0x100

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v5, v6}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    new-instance v6, Ljava/util/HashMap;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    mul-int/lit8 v7, v7, 0x2

    invoke-direct {v6, v7}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_1
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v7

    and-int/2addr v7, v4

    if-eqz v7, :cond_0

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_1

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1

    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/ModsRpf7$Node;

    iput v0, v7, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->outNameOffset:I

    :cond_1
    nop

    move v7, v3

    :goto_2
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_6

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/thegwchr/fuzzy/ModsRpf7$Node;

    iget-object v9, v8, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    if-eqz v9, :cond_2

    iget-object v9, v8, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    goto :goto_3

    :cond_2
    const-string v9, ""

    :goto_3
    invoke-interface {v6, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Integer;

    if-eqz v10, :cond_3

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v9

    iput v9, v8, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->outNameOffset:I

    goto :goto_5

    :cond_3
    :goto_4
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v10

    and-int/2addr v10, v4

    if-eqz v10, :cond_4

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_4

    :cond_4
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v10

    ushr-int/2addr v10, v1

    const v11, 0xffff

    if-le v10, v11, :cond_5

    nop

    move v3, v0

    goto :goto_6

    :cond_5
    iput v10, v8, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->outNameOffset:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v6, v9, v8}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v8, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v9, v8}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/io/ByteArrayOutputStream;->write([B)V

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_6
    :goto_6
    if-nez v3, :cond_7

    goto :goto_9

    :cond_7
    :goto_7
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    and-int/lit8 v3, v3, 0xf

    if-eqz v3, :cond_8

    invoke-virtual {v5, v0}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_7

    :cond_8
    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    move v4, v0

    :goto_8
    ushr-int v6, v3, v4

    const/high16 v7, 0x10000

    if-le v6, v7, :cond_9

    if-ge v4, v2, :cond_9

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_9
    if-ne v4, v1, :cond_a

    invoke-virtual {v5}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    :cond_a
    :goto_9
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_b
    new-instance p0, Ljava/io/IOException;

    const-string v0, "RPF7 name table exceeds 16 MB limit"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static canAcceptNonRsc7Patch(Ljava/lang/String;Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isRsc7Extension(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_1

    return v2

    :cond_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isDualFormatMetaExtension(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    return v0

    :cond_2
    iget-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->file:Ljava/io/File;

    if-eqz p0, :cond_3

    iget-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->file:Ljava/io/File;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadata(Ljava/io/File;)Z

    move-result p0

    return p0

    :cond_3
    iget-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->bytes:[B

    if-eqz p0, :cond_4

    iget-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->bytes:[B

    iget-object p1, p1, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->bytes:[B

    array-length p1, p1

    const/16 v1, 0x100

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadataBytes([BI)Z

    move-result p0

    if-eqz p0, :cond_4

    move v0, v2

    :cond_4
    return v0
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

.method public static clamp7zDictSize(JJLjava/lang/String;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    nop

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    cmp-long v0, p2, p0

    if-gez v0, :cond_0

    move-wide p0, p2

    :cond_0
    nop

    const-wide/32 p2, 0x8000000

    cmp-long p2, p0, p2

    if-gtz p2, :cond_1

    const-wide/16 p2, 0x1000

    invoke-static {p2, p3, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    long-to-int p0, p0

    return p0

    :cond_1
    new-instance p2, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-wide/32 v0, 0x100000

    div-long/2addr p0, v0

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p5, " dictionary too large ("

    invoke-virtual {p3, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " MB)"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p2, p4, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p2
.end method

.method public static clearArchiveCustomPedStems()V
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->ARCHIVE_CUSTOM_PED_STEMS:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    return-void
.end method

.method public static clearRpfHeaderCache()V
    .locals 2

    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static collectAudioSfxRpfs(Ljava/io/File;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    const-string v0, "android/audio/sfx"

    const-string v1, "x64/audio/sfx"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    :goto_1
    const/4 v5, 0x2

    if-ge v4, v5, :cond_b

    aget-object v5, v0, v4

    invoke-static {p0, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_a

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_1

    goto/16 :goto_5

    :cond_1
    invoke-virtual {v5}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_2

    goto/16 :goto_5

    :cond_2
    new-instance v6, Lcom/thegwchr/fuzzy/ModsFormatHelper$3;

    invoke-direct {v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper$3;-><init>()V

    invoke-static {v5, v6}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    array-length v6, v5

    move v7, v3

    :goto_2
    if-ge v7, v6, :cond_a

    aget-object v8, v5, v7

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-nez v9, :cond_3

    goto :goto_4

    :cond_3
    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, ".rpf"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_4

    goto :goto_4

    :cond_4
    invoke-static {v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {p3, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_5

    goto :goto_4

    :cond_5
    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    add-int/lit8 v10, v10, -0x4

    invoke-virtual {v9, v3, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_6

    invoke-virtual {p1, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_8

    :cond_6
    const-string v10, "resident.rpf"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    const-string v10, "weapons_player.rpf"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    goto :goto_3

    :cond_7
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    :goto_3
    invoke-interface {v1, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    :goto_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_a
    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_1

    :cond_b
    invoke-interface {p2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    invoke-interface {p2, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method public static collectCustomPedStems(Ljava/util/List;)Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz p0, :cond_3

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    if-eqz v1, :cond_0

    iget-object v2, v1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, ".yft"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "_hi.yft"

    invoke-virtual {v1, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit8 v2, v2, -0x4

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isValidPedFolderToken(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    sget-object v2, Lcom/thegwchr/fuzzy/ModsFormatHelper;->NON_PED_FOLDER_NAMES:Ljava/util/Set;

    invoke-interface {v2, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    goto :goto_0

    :cond_3
    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->ARCHIVE_CUSTOM_PED_STEMS:Ljava/lang/ThreadLocal;

    invoke-virtual {p0, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-object v0
.end method

.method private static collectMatchingPathsInToc(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;ILjava/lang/String;Ljava/lang/String;ZLjava/util/List;I)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;",
            "I",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    move/from16 v0, p6

    if-ltz p1, :cond_a

    iget v1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->entryCount:I

    if-ge p1, v1, :cond_a

    const/16 v1, 0x20

    if-le v0, v1, :cond_0

    goto/16 :goto_6

    :cond_0
    mul-int/lit8 p1, p1, 0x10

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 v2, p1, 0x4

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    const v2, 0x7fffff00

    if-eq v1, v2, :cond_1

    return-void

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 v3, p1, 0x8

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    iget-object v3, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 p1, p1, 0xc

    invoke-static {v3, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p1, :cond_9

    add-int v6, v1, v4

    if-lez v6, :cond_9

    iget v5, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->entryCount:I

    if-lt v6, v5, :cond_2

    goto/16 :goto_5

    :cond_2
    mul-int/lit8 v5, v6, 0x10

    iget-object v7, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    invoke-static {v7, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v7

    iget-object v8, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 v5, v5, 0x4

    invoke-static {v8, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v5

    iget-object v8, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->names:[B

    const v9, 0xffff

    and-int/2addr v7, v9

    iget v9, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->nameShift:I

    shl-int/2addr v7, v9

    invoke-static {v8, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readAsciiCString([BI)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_3

    move-object v8, v7

    goto :goto_1

    :cond_3
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, "/"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_1
    const/4 v9, 0x1

    if-ne v5, v2, :cond_4

    add-int/lit8 v11, v0, 0x1

    move-object v5, p0

    move/from16 v9, p4

    move-object/from16 v10, p5

    move-object v7, v8

    move-object v8, p3

    invoke-static/range {v5 .. v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectMatchingPathsInToc(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;ILjava/lang/String;Ljava/lang/String;ZLjava/util/List;I)V

    move-object v5, p3

    goto :goto_4

    :cond_4
    const/high16 v6, -0x80000000

    and-int/2addr v5, v6

    if-eqz v5, :cond_5

    goto :goto_2

    :cond_5
    move v9, v3

    :goto_2
    if-nez p4, :cond_7

    if-nez v9, :cond_6

    goto :goto_3

    :cond_6
    move-object v5, p3

    move-object/from16 v10, p5

    goto :goto_4

    :cond_7
    :goto_3
    move-object v5, p3

    invoke-virtual {v7, p3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    move-object/from16 v10, p5

    invoke-interface {v10, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    move-object/from16 v10, p5

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_9
    :goto_5
    return-void

    :cond_a
    :goto_6
    return-void
.end method

.method public static collectModsUpdateRpfFiles(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    const-string v0, "mods"

    const-string v1, "update/update.rpf"

    if-nez p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_1

    return-object v2

    :cond_1
    :try_start_0
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v4, :cond_2

    :try_start_1
    invoke-virtual {v4}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v5

    :try_start_2
    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v6

    if-nez v6, :cond_3

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_3
    const-string v0, "update.rpf"

    if-eqz v6, :cond_5

    :try_start_3
    invoke-virtual {v6}, Ljava/io/File;->isDirectory()Z

    move-result v7

    if-nez v7, :cond_4

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-nez v7, :cond_4

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_5

    :cond_4
    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_5

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5
    const/4 v6, 0x0

    if-eqz p0, :cond_d

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v7}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    if-eqz v7, :cond_d

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_6
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_6

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_7

    goto :goto_1

    :cond_7
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v8}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9}, Ljava/io/File;->isDirectory()Z

    move-result v8

    if-nez v8, :cond_8

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v9, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_8

    new-instance v8, Ljava/io/File;

    invoke-direct {v8, v9, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v8

    if-nez v8, :cond_8

    goto :goto_1

    :cond_8
    invoke-static {v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_9

    sget-object v10, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v8, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    :cond_9
    const/4 v10, 0x1

    goto :goto_2

    :cond_a
    move v10, v6

    :goto_2
    # Always allow active mods dirs returned by OpenIVModSync.collectActiveModsDirs
    # (including app-owned Android/data/<pkg>/files/game/mods when using a custom gameDir);
    # v3 already excludes base gameDir/update/update.rpf and v5 deduplicates canonical paths.
    nop

    :cond_b
    invoke-virtual {v5, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-virtual {v4, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_c
    goto :goto_1

    :cond_d
    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/File;

    move v1, v6

    :goto_4
    const/4 v4, 0x2

    if-ge v1, v4, :cond_10

    aget-object v4, p0, v1

    invoke-static {v0, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-nez v5, :cond_e

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v4

    if-eqz v4, :cond_e

    move-object v5, v7

    :cond_e
    if-eqz v5, :cond_f

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v4
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v4, :cond_f

    :try_start_4
    invoke-virtual {v5}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v4

    :try_start_5
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    :goto_5
    invoke-virtual {v3, v4}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_10
    goto :goto_3

    :catchall_2
    move-exception p0

    :cond_11
    nop

    return-object v2
.end method

.method private static computeDownsampleStep(III)I
    .locals 3

    const/4 v0, 0x1

    move v1, v0

    :goto_0
    add-int v2, p0, v1

    sub-int/2addr v2, v0

    div-int/2addr v2, v1

    if-gt v2, p2, :cond_1

    add-int v2, p1, v1

    sub-int/2addr v2, v0

    div-int/2addr v2, v1

    if-le v2, p2, :cond_0

    goto :goto_1

    :cond_0
    return v1

    :cond_1
    :goto_1
    mul-int/lit8 v1, v1, 0x2

    goto :goto_0
.end method

.method private static computeTfit2Fingerprint([B)I
    .locals 6

    array-length v0, p0

    const v1, 0xa800

    const v2, 0x14ff0

    const/4 v3, 0x0

    const/16 v4, 0x10

    const/16 v5, 0x1000

    filled-new-array {v3, v4, v5, v1, v2}, [I

    move-result-object v1

    nop

    :goto_0
    const/4 v2, 0x5

    if-ge v3, v2, :cond_1

    aget v2, v1, v3

    add-int/lit8 v4, v2, 0x4

    array-length v5, p0

    if-gt v4, v5, :cond_0

    mul-int/lit8 v0, v0, 0x1f

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v2

    add-int/2addr v0, v2

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static copySrcRafNodeForOpenRpf(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/ModsRpf7$Node;Ljava/io/OutputStream;[BLjava/util/concurrent/atomic/AtomicBoolean;)J
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->copySrcRafNodeForOpenRpfInternal(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/ModsRpf7$Node;Ljava/io/OutputStream;[BLjava/util/concurrent/atomic/AtomicBoolean;[B)J

    move-result-wide p0

    return-wide p0
.end method

.method static copySrcRafNodeForOpenRpfInternal(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/ModsRpf7$Node;Ljava/io/OutputStream;[BLjava/util/concurrent/atomic/AtomicBoolean;[B)J
    .locals 19
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    const-wide/16 v4, 0x0

    if-eqz v0, :cond_17

    if-nez v1, :cond_0

    move-wide/from16 v17, v4

    goto/16 :goto_e

    :cond_0
    iget-wide v6, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->srcOnDiskLen:J

    cmp-long v8, v6, v4

    if-gtz v8, :cond_1

    return-wide v4

    :cond_1
    iget-wide v8, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->srcOffset:J

    invoke-virtual {v0, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    iget v8, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->type:I

    const-wide/32 v9, 0x40000

    const/4 v11, 0x1

    const-string v12, "unexpected EOF copying "

    const/16 v13, 0x10

    const/4 v14, 0x0

    if-ne v8, v11, :cond_b

    iget v8, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    const v15, 0xffffff9

    if-ne v8, v15, :cond_b

    if-eqz p5, :cond_2

    move-object/from16 v8, p5

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedAesKey()[B

    move-result-object v8

    :goto_0
    if-eqz v8, :cond_a

    invoke-static {v6, v7, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v9

    long-to-int v9, v9

    if-eqz v3, :cond_3

    array-length v10, v3

    if-gt v9, v10, :cond_3

    array-length v10, v3

    and-int/lit8 v10, v10, 0xf

    if-nez v10, :cond_3

    array-length v10, v3

    if-lt v10, v13, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v9, v9, 0xf

    and-int/lit8 v3, v9, -0x10

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-array v3, v3, [B

    :goto_1
    array-length v9, v3

    and-int/lit8 v9, v9, -0x10

    nop

    move-wide v10, v4

    :goto_2
    cmp-long v13, v6, v4

    if-lez v13, :cond_9

    invoke-static/range {p4 .. p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->checkCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    move-wide v15, v4

    int-to-long v4, v9

    cmp-long v4, v6, v4

    if-ltz v4, :cond_4

    move v4, v9

    goto :goto_3

    :cond_4
    long-to-int v4, v6

    :goto_3
    move v5, v14

    :goto_4
    if-ge v5, v4, :cond_6

    sub-int v13, v4, v5

    invoke-virtual {v0, v3, v5, v13}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v13

    if-lez v13, :cond_5

    add-int/2addr v5, v13

    goto :goto_4

    :cond_5
    new-instance v0, Ljava/io/IOException;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6
    and-int/lit8 v4, v5, -0x10

    if-lez v4, :cond_8

    invoke-static {v3, v14, v4, v8}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->decryptAes256EcbInPlace([BII[B)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_5

    :cond_7
    new-instance v0, Ljava/io/IOException;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AES-256 decryption failed copying "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_5
    invoke-virtual {v2, v3, v14, v5}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v4, v5

    sub-long/2addr v6, v4

    add-long/2addr v10, v4

    move-wide v4, v15

    goto :goto_2

    :cond_9
    return-wide v10

    :cond_a
    move-wide v15, v4

    move-wide/from16 v17, v15

    goto/16 :goto_b

    :cond_b
    move-wide v15, v4

    iget v4, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->type:I

    if-ne v4, v11, :cond_13

    iget v4, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    if-eqz v4, :cond_13

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedTfit2Blob()[B

    move-result-object v4

    if-eqz v4, :cond_12

    invoke-static {v6, v7, v9, v10}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v5, v8

    if-eqz v3, :cond_c

    array-length v8, v3

    if-gt v5, v8, :cond_c

    array-length v8, v3

    and-int/lit8 v8, v8, 0xf

    if-nez v8, :cond_c

    array-length v8, v3

    if-lt v8, v13, :cond_c

    goto :goto_6

    :cond_c
    add-int/lit8 v5, v5, 0xf

    and-int/lit8 v3, v5, -0x10

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    new-array v3, v3, [B

    :goto_6
    array-length v5, v3

    and-int/lit8 v5, v5, -0x10

    nop

    move-wide v8, v15

    :goto_7
    cmp-long v10, v6, v15

    if-lez v10, :cond_11

    invoke-static/range {p4 .. p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->checkCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    int-to-long v10, v5

    cmp-long v10, v6, v10

    if-ltz v10, :cond_d

    move v10, v5

    goto :goto_8

    :cond_d
    long-to-int v10, v6

    :goto_8
    move v11, v14

    :goto_9
    if-ge v11, v10, :cond_f

    sub-int v13, v10, v11

    invoke-virtual {v0, v3, v11, v13}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v13

    if-lez v13, :cond_e

    add-int/2addr v11, v13

    goto :goto_9

    :cond_e
    new-instance v0, Ljava/io/IOException;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_f
    and-int/lit8 v10, v11, -0x10

    if-lez v10, :cond_10

    iget-object v13, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    move-wide/from16 v17, v15

    iget v15, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->uncompressedSize:I

    invoke-static {v3, v10, v13, v15, v4}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    goto :goto_a

    :cond_10
    move-wide/from16 v17, v15

    :goto_a
    invoke-virtual {v2, v3, v14, v11}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v10, v11

    sub-long/2addr v6, v10

    add-long/2addr v8, v10

    move-wide/from16 v15, v17

    goto :goto_7

    :cond_11
    return-wide v8

    :cond_12
    move-wide/from16 v17, v15

    goto :goto_b

    :cond_13
    move-wide/from16 v17, v15

    :goto_b
    if-eqz v3, :cond_14

    array-length v4, v3

    if-lez v4, :cond_14

    goto :goto_c

    :cond_14
    const/high16 v3, 0x10000

    new-array v3, v3, [B

    :goto_c
    nop

    move-wide/from16 v4, v17

    :goto_d
    cmp-long v8, v6, v17

    if-lez v8, :cond_16

    invoke-static/range {p4 .. p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->checkCancelled(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    array-length v8, v3

    int-to-long v8, v8

    invoke-static {v8, v9, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    long-to-int v8, v8

    invoke-virtual {v0, v3, v14, v8}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v8

    if-lez v8, :cond_15

    invoke-virtual {v2, v3, v14, v8}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v8, v8

    sub-long/2addr v6, v8

    add-long/2addr v4, v8

    goto :goto_d

    :cond_15
    new-instance v0, Ljava/io/IOException;

    iget-object v1, v1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_16
    return-wide v4

    :cond_17
    move-wide/from16 v17, v4

    :goto_e
    return-wide v17
.end method

.method private static countChar(Ljava/lang/String;C)I
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    nop

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_2

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    if-ne v2, p1, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return v1
.end method

.method public static createStreamNodeForFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lcom/thegwchr/fuzzy/ModsRpf7$Node;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_7

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    cmp-long v2, v0, v2

    if-gtz v2, :cond_6

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsRpf7;->tryReadRsc7Header(Ljava/io/File;)Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;

    move-result-object v2

    const v3, 0xffffff

    if-eqz v2, :cond_1

    new-instance p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;

    const/4 v4, 0x2

    invoke-direct {p1, v4, p2}, Lcom/thegwchr/fuzzy/ModsRpf7$Node;-><init>(ILjava/lang/String;)V

    iput-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->externalFile:Ljava/io/File;

    iput-wide v0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->srcOnDiskLen:J

    const-wide/32 v4, 0xffffff

    cmp-long p0, v0, v4

    if-ltz p0, :cond_0

    goto :goto_0

    :cond_0
    long-to-int v3, v0

    :goto_0
    iput v3, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->resSize24:I

    iget p0, v2, Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;->systemFlags:I

    iput p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->systemFlags:I

    iget p0, v2, Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;->graphicsFlags:I

    iput p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->graphicsFlags:I

    return-object p1

    :cond_1
    if-eqz p2, :cond_2

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    :cond_2
    const-string v2, ""

    :goto_1
    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isDualFormatMetaExtension(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadata(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_5

    new-instance p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;

    const/4 v2, 0x1

    invoke-direct {p1, v2, p2}, Lcom/thegwchr/fuzzy/ModsRpf7$Node;-><init>(ILjava/lang/String;)V

    long-to-int p2, v0

    iput p2, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->uncompressedSize:I

    const/4 p2, 0x0

    iput p2, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    const-wide/32 v4, 0x800000

    cmp-long v2, v0, v4

    if-gtz v2, :cond_4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFileBytes(Ljava/io/File;)[B

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->rawDeflate([B)[B

    move-result-object v0

    array-length v1, v0

    array-length v2, p0

    if-ge v1, v2, :cond_3

    array-length v1, v0

    if-gt v1, v3, :cond_3

    iput-object v0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->memoryBytes:[B

    array-length p0, v0

    iput p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->compressedSize:I

    array-length p0, v0

    int-to-long v0, p0

    iput-wide v0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->srcOnDiskLen:J

    goto :goto_2

    :cond_3
    iput-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->memoryBytes:[B

    iput p2, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->compressedSize:I

    array-length p0, p0

    int-to-long v0, p0

    iput-wide v0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->srcOnDiskLen:J

    :goto_2
    goto :goto_3

    :cond_4
    iput-object p0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->externalFile:Ljava/io/File;

    iput p2, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->compressedSize:I

    iput-wide v0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->srcOnDiskLen:J

    :goto_3
    return-object p1

    :cond_5
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p2, "invalid RSC7 resource header (expected RSC7)"

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_6
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p2, "resource exceeds 2 GB RPF7 entry limit"

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_7
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p2, "truncated or empty resource file"

    invoke-direct {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
.end method

.method public static decode7zLzma2DictSize(IJLjava/lang/String;)I
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    if-gt p0, v0, :cond_1

    if-ne p0, v0, :cond_0

    const-wide v0, 0xffffffffL

    move-wide v2, v0

    goto :goto_0

    :cond_0
    and-int/lit8 v0, p0, 0x1

    or-int/lit8 v0, v0, 0x2

    int-to-long v0, v0

    div-int/lit8 p0, p0, 0x2

    add-int/lit8 p0, p0, 0xb

    shl-long/2addr v0, p0

    move-wide v2, v0

    :goto_0
    const-string v7, "LZMA2"

    move-wide v4, p1

    move-object v6, p3

    invoke-static/range {v2 .. v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->clamp7zDictSize(JJLjava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_1
    move-object v6, p3

    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p1, "invalid LZMA2 dictionary property"

    invoke-direct {p0, v6, p1}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
.end method

.method public static decodeBitmapDownsampled([BI)Landroid/graphics/Bitmap;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    array-length v1, p0

    if-nez v1, :cond_0

    goto :goto_4

    :cond_0
    if-lez p1, :cond_1

    goto :goto_0

    :cond_1
    const/16 p1, 0x200

    :goto_0
    :try_start_0
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    array-length v3, p0

    const/4 v4, 0x0

    invoke-static {p0, v4, v3, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-lez v3, :cond_5

    if-gtz v5, :cond_2

    goto :goto_3

    :cond_2
    nop

    :goto_1
    div-int v6, v3, v2

    if-gt v6, p1, :cond_4

    div-int v6, v5, v2

    if-le v6, p1, :cond_3

    goto :goto_2

    :cond_3
    iput-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object p1, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    array-length p1, p0

    invoke-static {p0, v4, p1, v1}, Landroid/graphics/BitmapFactory;->decodeByteArray([BIILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :cond_4
    :goto_2
    mul-int/lit8 v2, v2, 0x2

    goto :goto_1

    :cond_5
    :goto_3
    return-object v0

    :catchall_0
    move-exception p0

    return-object v0

    :cond_6
    :goto_4
    return-object v0
.end method

.method public static decodeDdsExtended(Ljava/lang/String;[B)Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;
    .locals 49

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    if-eqz v1, :cond_3e

    array-length v3, v1

    const/16 v4, 0x80

    if-ge v3, v4, :cond_0

    move-object/from16 v16, v2

    goto/16 :goto_29

    :cond_0
    const/4 v3, 0x0

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v5

    const v6, 0x20534444

    if-eq v5, v6, :cond_1

    return-object v2

    :cond_1
    const/16 v5, 0xc

    invoke-static {v1, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v5

    const/16 v6, 0x10

    invoke-static {v1, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v7

    if-lez v7, :cond_3d

    if-lez v5, :cond_3d

    const/16 v8, 0x2000

    if-gt v7, v8, :cond_3d

    if-le v5, v8, :cond_2

    move-object/from16 v16, v2

    goto/16 :goto_28

    :cond_2
    const/16 v8, 0x50

    invoke-static {v1, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v8

    const/16 v9, 0x54

    invoke-static {v1, v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v9

    const/16 v10, 0x58

    invoke-static {v1, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v10

    const/16 v11, 0x5c

    invoke-static {v1, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v11

    const/16 v12, 0x68

    invoke-static {v1, v12}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v12

    nop

    nop

    nop

    and-int/lit8 v13, v8, 0x4

    const/4 v14, 0x7

    const/4 v15, 0x6

    move-object/from16 v16, v2

    const/4 v2, 0x5

    move/from16 v17, v3

    const/4 v6, 0x4

    const/16 v19, 0x3

    const/16 v20, 0x2

    const/4 v3, 0x1

    if-eqz v13, :cond_12

    const v8, 0x31545844

    if-ne v9, v8, :cond_3

    move v8, v3

    move v9, v4

    move v4, v8

    goto/16 :goto_a

    :cond_3
    const v8, 0x33545844

    if-ne v9, v8, :cond_4

    move v8, v3

    move v9, v4

    move/from16 v4, v20

    goto/16 :goto_a

    :cond_4
    const v8, 0x35545844

    if-ne v9, v8, :cond_5

    move v8, v3

    move v9, v4

    move/from16 v4, v19

    goto/16 :goto_a

    :cond_5
    const v8, 0x30315844

    if-ne v9, v8, :cond_11

    array-length v8, v1

    const/16 v9, 0x94

    if-ge v8, v9, :cond_6

    return-object v16

    :cond_6
    invoke-static {v1, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v4

    nop

    const/16 v8, 0x47

    if-eq v4, v8, :cond_10

    const/16 v8, 0x48

    if-ne v4, v8, :cond_7

    goto :goto_4

    :cond_7
    const/16 v8, 0x4a

    if-eq v4, v8, :cond_f

    const/16 v8, 0x4b

    if-ne v4, v8, :cond_8

    goto :goto_3

    :cond_8
    const/16 v8, 0x4d

    if-eq v4, v8, :cond_e

    const/16 v8, 0x4e

    if-ne v4, v8, :cond_9

    goto :goto_2

    :cond_9
    const/16 v8, 0x1c

    if-eq v4, v8, :cond_d

    const/16 v8, 0x1d

    if-ne v4, v8, :cond_a

    goto :goto_1

    :cond_a
    const/16 v8, 0x57

    if-eq v4, v8, :cond_c

    const/16 v8, 0x5b

    if-ne v4, v8, :cond_b

    goto :goto_0

    :cond_b
    return-object v16

    :cond_c
    :goto_0
    move v4, v2

    goto :goto_5

    :cond_d
    :goto_1
    move v4, v6

    goto :goto_5

    :cond_e
    :goto_2
    move/from16 v4, v19

    goto :goto_5

    :cond_f
    :goto_3
    move/from16 v4, v20

    goto :goto_5

    :cond_10
    :goto_4
    move v4, v3

    :goto_5
    move v8, v3

    goto :goto_a

    :cond_11
    return-object v16

    :cond_12
    and-int/lit8 v9, v8, 0x40

    const/high16 v13, 0xff0000

    if-eqz v9, :cond_16

    const/16 v4, 0x20

    if-ne v10, v4, :cond_16

    if-ne v11, v13, :cond_13

    move v4, v2

    goto :goto_6

    :cond_13
    move v4, v6

    :goto_6
    and-int/2addr v8, v3

    if-nez v8, :cond_15

    if-eqz v12, :cond_14

    goto :goto_7

    :cond_14
    move/from16 v8, v17

    goto :goto_8

    :cond_15
    :goto_7
    move v8, v3

    :goto_8
    const/16 v9, 0x80

    goto :goto_a

    :cond_16
    if-eqz v9, :cond_3c

    const/16 v4, 0x18

    if-ne v10, v4, :cond_3c

    if-ne v11, v13, :cond_17

    move v4, v14

    goto :goto_9

    :cond_17
    move v4, v15

    :goto_9
    move v8, v3

    const/16 v9, 0x80

    :goto_a
    const/16 v10, 0x200

    invoke-static {v7, v5, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->computeDownsampleStep(III)I

    move-result v10

    add-int v11, v7, v10

    sub-int/2addr v11, v3

    div-int/2addr v11, v10

    invoke-static {v3, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    add-int v12, v5, v10

    sub-int/2addr v12, v3

    div-int/2addr v12, v10

    invoke-static {v3, v12}, Ljava/lang/Math;->max(II)I

    move-result v12

    mul-int v13, v11, v12

    mul-int/2addr v13, v6

    new-array v13, v13, [B

    const/16 v21, -0x1

    if-eq v4, v6, :cond_36

    if-ne v4, v2, :cond_18

    move v2, v4

    move v3, v7

    goto/16 :goto_23

    :cond_18
    if-eq v4, v15, :cond_31

    if-ne v4, v14, :cond_19

    move v2, v4

    move v3, v7

    goto/16 :goto_1f

    :cond_19
    add-int/lit8 v8, v7, 0x3

    div-int/2addr v8, v6

    add-int/lit8 v21, v5, 0x3

    move/from16 v22, v2

    div-int/lit8 v2, v21, 0x4

    move/from16 v23, v14

    const/16 v14, 0x8

    if-ne v4, v3, :cond_1a

    move v15, v14

    goto :goto_b

    :cond_1a
    const/16 v15, 0x10

    :goto_b
    move/from16 v24, v4

    int-to-long v3, v9

    move/from16 v25, v7

    int-to-long v6, v8

    move-wide/from16 v27, v3

    int-to-long v3, v2

    mul-long/2addr v6, v3

    int-to-long v3, v15

    mul-long/2addr v6, v3

    add-long v3, v27, v6

    array-length v6, v1

    int-to-long v6, v6

    cmp-long v3, v3, v6

    if-lez v3, :cond_1b

    return-object v16

    :cond_1b
    const/4 v3, 0x4

    new-array v4, v3, [I

    new-array v6, v3, [I

    new-array v7, v3, [I

    move-object/from16 v16, v4

    new-array v4, v3, [I

    move-object/from16 v21, v4

    new-array v4, v14, [I

    if-lt v10, v3, :cond_1c

    div-int/lit8 v26, v10, 0x4

    move/from16 v27, v26

    goto :goto_c

    :cond_1c
    const/16 v27, 0x1

    :goto_c
    if-lt v10, v3, :cond_1d

    const/4 v3, 0x4

    goto :goto_d

    :cond_1d
    move v3, v10

    :goto_d
    move/from16 v28, v14

    move/from16 v14, v17

    :goto_e
    if-ge v14, v2, :cond_30

    move/from16 v29, v2

    move/from16 v2, v17

    :goto_f
    if-ge v2, v8, :cond_2f

    mul-int v30, v14, v8

    add-int v30, v30, v2

    mul-int v30, v30, v15

    add-int v30, v9, v30

    move/from16 v31, v2

    move/from16 v2, v24

    move/from16 v24, v3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_1e

    move/from16 v3, v30

    goto :goto_10

    :cond_1e
    add-int/lit8 v3, v30, 0x8

    :goto_10
    move/from16 v32, v3

    aget-byte v3, v1, v32

    move-object/from16 v33, v4

    const/16 v4, 0xff

    and-int/2addr v3, v4

    add-int/lit8 v34, v32, 0x1

    move/from16 v35, v3

    aget-byte v3, v1, v34

    and-int/2addr v3, v4

    shl-int/lit8 v3, v3, 0x8

    or-int v3, v35, v3

    add-int/lit8 v34, v32, 0x2

    move-object/from16 v35, v6

    aget-byte v6, v1, v34

    and-int/2addr v6, v4

    add-int/lit8 v34, v32, 0x3

    move/from16 v36, v6

    aget-byte v6, v1, v34

    and-int/2addr v6, v4

    shl-int/lit8 v6, v6, 0x8

    or-int v6, v36, v6

    shr-int/lit8 v34, v3, 0xb

    move-object/from16 v36, v7

    and-int/lit8 v7, v34, 0x1f

    mul-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x1f

    aput v7, v16, v17

    shr-int/lit8 v7, v3, 0x5

    and-int/lit8 v7, v7, 0x3f

    mul-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x3f

    aput v7, v35, v17

    and-int/lit8 v7, v3, 0x1f

    mul-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x1f

    aput v7, v36, v17

    aput v4, v21, v17

    shr-int/lit8 v7, v6, 0xb

    and-int/lit8 v7, v7, 0x1f

    mul-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x1f

    const/4 v4, 0x1

    aput v7, v16, v4

    shr-int/lit8 v7, v6, 0x5

    and-int/lit8 v7, v7, 0x3f

    move/from16 v18, v4

    const/16 v4, 0xff

    mul-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x3f

    aput v7, v35, v18

    and-int/lit8 v7, v6, 0x1f

    mul-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x1f

    aput v7, v36, v18

    aput v4, v21, v18

    move/from16 v4, v18

    if-ne v2, v4, :cond_20

    if-le v3, v6, :cond_1f

    goto :goto_11

    :cond_1f
    aget v3, v16, v17

    aget v6, v16, v4

    add-int/2addr v3, v6

    div-int/lit8 v3, v3, 0x2

    aput v3, v16, v20

    aget v3, v35, v17

    aget v6, v35, v4

    add-int/2addr v3, v6

    div-int/lit8 v3, v3, 0x2

    aput v3, v35, v20

    aget v3, v36, v17

    aget v6, v36, v4

    add-int/2addr v3, v6

    div-int/lit8 v3, v3, 0x2

    aput v3, v36, v20

    const/16 v34, 0xff

    aput v34, v21, v20

    aput v17, v16, v19

    aput v17, v35, v19

    aput v17, v36, v19

    aput v17, v21, v19

    goto :goto_12

    :cond_20
    :goto_11
    aget v3, v16, v17

    mul-int/lit8 v3, v3, 0x2

    const/16 v18, 0x1

    aget v4, v16, v18

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x3

    aput v3, v16, v20

    aget v3, v35, v17

    mul-int/lit8 v3, v3, 0x2

    aget v4, v35, v18

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x3

    aput v3, v35, v20

    aget v3, v36, v17

    mul-int/lit8 v3, v3, 0x2

    aget v4, v36, v18

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x3

    aput v3, v36, v20

    const/16 v34, 0xff

    aput v34, v21, v20

    aget v3, v16, v17

    aget v4, v16, v18

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x3

    aput v3, v16, v19

    aget v3, v35, v17

    aget v4, v35, v18

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x3

    aput v3, v35, v19

    aget v3, v36, v17

    aget v4, v36, v18

    mul-int/lit8 v4, v4, 0x2

    add-int/2addr v3, v4

    div-int/lit8 v3, v3, 0x3

    aput v3, v36, v19

    const/16 v34, 0xff

    aput v34, v21, v19

    :goto_12
    add-int/lit8 v3, v32, 0x4

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v3

    nop

    move/from16 v4, v19

    if-ne v2, v4, :cond_25

    aget-byte v4, v1, v30

    const/16 v6, 0xff

    and-int/2addr v4, v6

    aput v4, v33, v17

    add-int/lit8 v4, v30, 0x1

    aget-byte v4, v1, v4

    and-int/2addr v4, v6

    const/16 v18, 0x1

    aput v4, v33, v18

    aget v4, v33, v17

    aget v6, v33, v18

    if-le v4, v6, :cond_22

    const/4 v4, 0x1

    :goto_13
    const/4 v6, 0x6

    if-gt v4, v6, :cond_21

    add-int/lit8 v6, v4, 0x1

    rsub-int/lit8 v7, v4, 0x7

    aget v32, v33, v17

    mul-int v7, v7, v32

    const/16 v18, 0x1

    aget v32, v33, v18

    mul-int v4, v4, v32

    add-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x7

    aput v7, v33, v6

    move v4, v6

    goto :goto_13

    :cond_21
    const/16 v4, 0xff

    const/4 v6, 0x6

    const/16 v18, 0x1

    goto :goto_15

    :cond_22
    const/4 v4, 0x1

    :goto_14
    const/4 v6, 0x4

    if-gt v4, v6, :cond_23

    add-int/lit8 v6, v4, 0x1

    rsub-int/lit8 v7, v4, 0x5

    aget v32, v33, v17

    mul-int v7, v7, v32

    const/16 v18, 0x1

    aget v32, v33, v18

    mul-int v4, v4, v32

    add-int/2addr v7, v4

    div-int/lit8 v7, v7, 0x5

    aput v7, v33, v6

    move v4, v6

    goto :goto_14

    :cond_23
    const/16 v18, 0x1

    const/4 v6, 0x6

    aput v17, v33, v6

    const/16 v4, 0xff

    aput v4, v33, v23

    :goto_15
    move/from16 v7, v17

    const-wide/16 v37, 0x0

    :goto_16
    if-ge v7, v6, :cond_24

    add-int/lit8 v6, v30, 0x2

    add-int/2addr v6, v7

    aget-byte v6, v1, v6

    and-int/2addr v6, v4

    move/from16 v32, v3

    int-to-long v3, v6

    mul-int/lit8 v6, v7, 0x8

    shl-long/2addr v3, v6

    or-long v37, v37, v3

    add-int/lit8 v7, v7, 0x1

    move/from16 v3, v32

    const/16 v4, 0xff

    const/4 v6, 0x6

    goto :goto_16

    :cond_24
    move/from16 v32, v3

    move-wide/from16 v6, v37

    goto :goto_17

    :cond_25
    move/from16 v32, v3

    const/16 v18, 0x1

    const-wide/16 v6, 0x0

    :goto_17
    move/from16 v3, v17

    :goto_18
    const/4 v4, 0x4

    if-ge v3, v4, :cond_2e

    mul-int/lit8 v4, v14, 0x4

    add-int/2addr v4, v3

    if-lt v4, v5, :cond_26

    move/from16 v37, v3

    move-wide/from16 v43, v6

    move/from16 v3, v25

    goto/16 :goto_1e

    :cond_26
    div-int/2addr v4, v10

    if-lt v4, v12, :cond_27

    move/from16 v37, v3

    move-wide/from16 v43, v6

    move/from16 v3, v25

    goto/16 :goto_1e

    :cond_27
    move/from16 v37, v3

    move/from16 v3, v17

    :goto_19
    move/from16 v38, v4

    const/4 v4, 0x4

    if-ge v3, v4, :cond_2d

    mul-int/lit8 v4, v31, 0x4

    add-int/2addr v4, v3

    move/from16 v39, v3

    move/from16 v3, v25

    if-lt v4, v3, :cond_28

    move-wide/from16 v43, v6

    goto/16 :goto_1d

    :cond_28
    div-int/2addr v4, v10

    if-lt v4, v11, :cond_29

    move-wide/from16 v43, v6

    goto :goto_1d

    :cond_29
    mul-int/lit8 v25, v37, 0x4

    add-int v25, v25, v39

    mul-int/lit8 v40, v25, 0x2

    ushr-int v40, v32, v40

    const/16 v19, 0x3

    and-int/lit8 v40, v40, 0x3

    aget v41, v21, v40

    move/from16 v42, v4

    move/from16 v4, v20

    if-ne v2, v4, :cond_2b

    ushr-int/lit8 v20, v25, 0x1

    add-int v20, v30, v20

    aget-byte v4, v1, v20

    move-wide/from16 v43, v6

    const/16 v6, 0xff

    and-int/2addr v4, v6

    and-int/lit8 v7, v25, 0x1

    if-nez v7, :cond_2a

    and-int/lit8 v4, v4, 0xf

    goto :goto_1a

    :cond_2a
    ushr-int/lit8 v4, v4, 0x4

    :goto_1a
    mul-int/lit8 v41, v4, 0x11

    goto :goto_1b

    :cond_2b
    move-wide/from16 v43, v6

    const/16 v6, 0xff

    const/4 v4, 0x3

    if-ne v2, v4, :cond_2c

    mul-int/lit8 v25, v25, 0x3

    ushr-long v45, v43, v25

    const-wide/16 v47, 0x7

    and-long v6, v45, v47

    long-to-int v4, v6

    aget v41, v33, v4

    move/from16 v4, v41

    goto :goto_1c

    :cond_2c
    :goto_1b
    move/from16 v4, v41

    :goto_1c
    mul-int v6, v38, v11

    add-int v6, v6, v42

    const/16 v26, 0x4

    mul-int/lit8 v6, v6, 0x4

    aget v7, v16, v40

    int-to-byte v7, v7

    aput-byte v7, v13, v6

    add-int/lit8 v7, v6, 0x1

    move/from16 v20, v6

    aget v6, v35, v40

    int-to-byte v6, v6

    aput-byte v6, v13, v7

    add-int/lit8 v6, v20, 0x2

    aget v7, v36, v40

    int-to-byte v7, v7

    aput-byte v7, v13, v6

    const/16 v19, 0x3

    add-int/lit8 v6, v20, 0x3

    int-to-byte v4, v4

    aput-byte v4, v13, v6

    :goto_1d
    add-int v4, v39, v24

    move/from16 v25, v3

    move v3, v4

    move/from16 v4, v38

    move-wide/from16 v6, v43

    const/16 v20, 0x2

    goto/16 :goto_19

    :cond_2d
    move-wide/from16 v43, v6

    move/from16 v3, v25

    :goto_1e
    add-int v4, v37, v24

    move/from16 v25, v3

    move v3, v4

    move-wide/from16 v6, v43

    const/16 v20, 0x2

    goto/16 :goto_18

    :cond_2e
    move/from16 v3, v25

    add-int v4, v31, v27

    move/from16 v3, v24

    move-object/from16 v6, v35

    move-object/from16 v7, v36

    const/16 v19, 0x3

    const/16 v20, 0x2

    move/from16 v24, v2

    move v2, v4

    move-object/from16 v4, v33

    goto/16 :goto_f

    :cond_2f
    move-object/from16 v33, v4

    move-object/from16 v35, v6

    move-object/from16 v36, v7

    move/from16 v2, v24

    const/16 v18, 0x1

    move/from16 v24, v3

    move/from16 v3, v25

    add-int v14, v14, v27

    move/from16 v3, v24

    const/16 v19, 0x3

    const/16 v20, 0x2

    move/from16 v24, v2

    move/from16 v2, v29

    goto/16 :goto_e

    :cond_30
    new-instance v1, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;

    invoke-direct {v1, v0, v11, v12, v13}, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;-><init>(Ljava/lang/String;II[B)V

    return-object v1

    :cond_31
    move v2, v4

    move v3, v7

    :goto_1f
    int-to-long v6, v9

    int-to-long v14, v3

    int-to-long v4, v5

    mul-long/2addr v14, v4

    const-wide/16 v4, 0x3

    mul-long/2addr v14, v4

    add-long/2addr v6, v14

    array-length v4, v1

    int-to-long v4, v4

    cmp-long v4, v6, v4

    if-lez v4, :cond_32

    return-object v16

    :cond_32
    move/from16 v4, v17

    :goto_20
    if-ge v4, v12, :cond_35

    mul-int v5, v4, v10

    move/from16 v6, v17

    :goto_21
    if-ge v6, v11, :cond_34

    mul-int v7, v6, v10

    mul-int v8, v5, v3

    add-int/2addr v8, v7

    const/16 v19, 0x3

    mul-int/lit8 v8, v8, 0x3

    add-int/2addr v8, v9

    mul-int v7, v4, v11

    add-int/2addr v7, v6

    const/16 v26, 0x4

    mul-int/lit8 v7, v7, 0x4

    const/4 v14, 0x6

    if-ne v2, v14, :cond_33

    aget-byte v15, v1, v8

    aput-byte v15, v13, v7

    add-int/lit8 v15, v7, 0x1

    add-int/lit8 v16, v8, 0x1

    aget-byte v16, v1, v16

    aput-byte v16, v13, v15

    add-int/lit8 v15, v7, 0x2

    add-int/lit8 v8, v8, 0x2

    aget-byte v8, v1, v8

    aput-byte v8, v13, v15

    goto :goto_22

    :cond_33
    add-int/lit8 v15, v8, 0x2

    aget-byte v15, v1, v15

    aput-byte v15, v13, v7

    add-int/lit8 v15, v7, 0x1

    add-int/lit8 v16, v8, 0x1

    aget-byte v16, v1, v16

    aput-byte v16, v13, v15

    add-int/lit8 v15, v7, 0x2

    aget-byte v8, v1, v8

    aput-byte v8, v13, v15

    :goto_22
    add-int/lit8 v7, v7, 0x3

    aput-byte v21, v13, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_21

    :cond_34
    const/4 v14, 0x6

    const/16 v19, 0x3

    add-int/lit8 v4, v4, 0x1

    goto :goto_20

    :cond_35
    new-instance v1, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;

    invoke-direct {v1, v0, v11, v12, v13}, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;-><init>(Ljava/lang/String;II[B)V

    return-object v1

    :cond_36
    move v2, v4

    move v3, v7

    :goto_23
    int-to-long v6, v9

    int-to-long v14, v3

    int-to-long v4, v5

    mul-long/2addr v14, v4

    const-wide/16 v4, 0x4

    mul-long/2addr v14, v4

    add-long/2addr v6, v14

    array-length v4, v1

    int-to-long v4, v4

    cmp-long v4, v6, v4

    if-lez v4, :cond_37

    return-object v16

    :cond_37
    move/from16 v4, v17

    :goto_24
    if-ge v4, v12, :cond_3b

    mul-int v5, v4, v10

    move/from16 v6, v17

    :goto_25
    if-ge v6, v11, :cond_3a

    mul-int v7, v6, v10

    mul-int v14, v5, v3

    add-int/2addr v14, v7

    const/4 v7, 0x4

    mul-int/2addr v14, v7

    add-int/2addr v14, v9

    mul-int v15, v4, v11

    add-int/2addr v15, v6

    mul-int/2addr v15, v7

    if-ne v2, v7, :cond_38

    aget-byte v16, v1, v14

    aput-byte v16, v13, v15

    add-int/lit8 v16, v15, 0x1

    add-int/lit8 v18, v14, 0x1

    aget-byte v18, v1, v18

    aput-byte v18, v13, v16

    add-int/lit8 v16, v15, 0x2

    add-int/lit8 v18, v14, 0x2

    aget-byte v18, v1, v18

    aput-byte v18, v13, v16

    goto :goto_26

    :cond_38
    add-int/lit8 v16, v14, 0x2

    aget-byte v16, v1, v16

    aput-byte v16, v13, v15

    add-int/lit8 v16, v15, 0x1

    add-int/lit8 v18, v14, 0x1

    aget-byte v18, v1, v18

    aput-byte v18, v13, v16

    add-int/lit8 v16, v15, 0x2

    aget-byte v18, v1, v14

    aput-byte v18, v13, v16

    :goto_26
    add-int/lit8 v15, v15, 0x3

    if-eqz v8, :cond_39

    add-int/lit8 v14, v14, 0x3

    aget-byte v14, v1, v14

    goto :goto_27

    :cond_39
    move/from16 v14, v21

    :goto_27
    aput-byte v14, v13, v15

    add-int/lit8 v6, v6, 0x1

    goto :goto_25

    :cond_3a
    const/4 v7, 0x4

    add-int/lit8 v4, v4, 0x1

    goto :goto_24

    :cond_3b
    new-instance v1, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;

    invoke-direct {v1, v0, v11, v12, v13}, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;-><init>(Ljava/lang/String;II[B)V

    return-object v1

    :cond_3c
    return-object v16

    :cond_3d
    move-object/from16 v16, v2

    :goto_28
    return-object v16

    :cond_3e
    move-object/from16 v16, v2

    :goto_29
    return-object v16
.end method

.method public static decodeTgaFixed(Ljava/lang/String;[B)Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;
    .locals 24

    move-object/from16 v0, p1

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    array-length v2, v0

    const/16 v3, 0x12

    if-ge v2, v3, :cond_0

    goto/16 :goto_e

    :cond_0
    const/4 v2, 0x0

    aget-byte v4, v0, v2

    and-int/lit16 v4, v4, 0xff

    const/4 v5, 0x1

    aget-byte v6, v0, v5

    and-int/lit16 v6, v6, 0xff

    const/4 v7, 0x2

    aget-byte v8, v0, v7

    and-int/lit16 v8, v8, 0xff

    if-eqz v6, :cond_1

    return-object v1

    :cond_1
    const/4 v6, 0x3

    if-eq v8, v7, :cond_2

    if-eq v8, v6, :cond_2

    const/16 v9, 0xa

    if-eq v8, v9, :cond_2

    const/16 v9, 0xb

    if-eq v8, v9, :cond_2

    return-object v1

    :cond_2
    const/16 v9, 0xc

    aget-byte v9, v0, v9

    and-int/lit16 v9, v9, 0xff

    const/16 v10, 0xd

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    const/16 v11, 0x8

    shl-int/2addr v10, v11

    or-int/2addr v9, v10

    const/16 v10, 0xe

    aget-byte v10, v0, v10

    and-int/lit16 v10, v10, 0xff

    const/16 v12, 0xf

    aget-byte v12, v0, v12

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v12, v11

    or-int/2addr v10, v12

    const/16 v12, 0x10

    aget-byte v12, v0, v12

    and-int/lit16 v12, v12, 0xff

    const/16 v13, 0x11

    aget-byte v13, v0, v13

    and-int/lit16 v13, v13, 0xff

    if-lez v9, :cond_16

    if-lez v10, :cond_16

    const/16 v14, 0x2000

    if-gt v9, v14, :cond_16

    if-le v10, v14, :cond_3

    goto/16 :goto_d

    :cond_3
    const/16 v14, 0x20

    if-eq v12, v11, :cond_4

    const/16 v15, 0x18

    if-eq v12, v15, :cond_4

    if-eq v12, v14, :cond_4

    return-object v1

    :cond_4
    div-int/2addr v12, v11

    add-int/2addr v4, v3

    array-length v3, v0

    if-lt v4, v3, :cond_5

    return-object v1

    :cond_5
    and-int/lit8 v3, v13, 0x20

    if-eqz v3, :cond_6

    move v3, v5

    goto :goto_0

    :cond_6
    move v3, v2

    :goto_0
    const/16 v11, 0x200

    invoke-static {v9, v10, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->computeDownsampleStep(III)I

    move-result v11

    add-int v13, v9, v11

    sub-int/2addr v13, v5

    div-int/2addr v13, v11

    invoke-static {v5, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int v14, v10, v11

    sub-int/2addr v14, v5

    div-int/2addr v14, v11

    invoke-static {v5, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    mul-int v15, v13, v14

    mul-int/lit8 v15, v15, 0x4

    new-array v15, v15, [B

    if-eq v8, v7, :cond_10

    if-ne v8, v6, :cond_7

    move/from16 v21, v3

    goto/16 :goto_7

    :cond_7
    int-to-long v6, v9

    int-to-long v8, v10

    mul-long/2addr v8, v6

    const-wide/16 v16, 0x0

    :goto_1
    cmp-long v1, v16, v8

    if-gez v1, :cond_15

    array-length v1, v0

    if-ge v4, v1, :cond_15

    add-int/lit8 v1, v4, 0x1

    aget-byte v4, v0, v4

    and-int/lit16 v4, v4, 0xff

    and-int/lit8 v18, v4, 0x7f

    add-int/lit8 v2, v18, 0x1

    and-int/lit16 v4, v4, 0x80

    const-wide/16 v19, 0x1

    if-eqz v4, :cond_c

    add-int v4, v1, v12

    array-length v5, v0

    if-le v4, v5, :cond_8

    goto/16 :goto_c

    :cond_8
    const/4 v5, 0x0

    :goto_2
    if-ge v5, v2, :cond_b

    cmp-long v21, v16, v8

    if-gez v21, :cond_b

    move/from16 v21, v3

    move/from16 v22, v4

    div-long v3, v16, v6

    long-to-int v3, v3

    move/from16 v23, v3

    rem-long v3, v16, v6

    long-to-int v3, v3

    if-eqz v21, :cond_9

    move/from16 v4, v23

    goto :goto_3

    :cond_9
    add-int/lit8 v4, v10, -0x1

    sub-int v4, v4, v23

    :goto_3
    rem-int v23, v3, v11

    if-nez v23, :cond_a

    rem-int v23, v4, v11

    if-nez v23, :cond_a

    div-int/2addr v3, v11

    div-int/2addr v4, v11

    if-ge v3, v13, :cond_a

    if-ge v4, v14, :cond_a

    mul-int/2addr v4, v13

    add-int/2addr v4, v3

    mul-int/lit8 v4, v4, 0x4

    invoke-static {v0, v1, v12, v15, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->writeTgaPixel([BII[BI)V

    :cond_a
    add-int/lit8 v5, v5, 0x1

    add-long v16, v16, v19

    move/from16 v3, v21

    move/from16 v4, v22

    goto :goto_2

    :cond_b
    move/from16 v21, v3

    move/from16 v22, v4

    move/from16 v4, v22

    goto :goto_6

    :cond_c
    move/from16 v21, v3

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v2, :cond_f

    cmp-long v4, v16, v8

    if-gez v4, :cond_f

    add-int v4, v1, v12

    array-length v5, v0

    if-gt v4, v5, :cond_f

    move v5, v2

    move/from16 v22, v3

    div-long v2, v16, v6

    long-to-int v2, v2

    move/from16 v23, v2

    rem-long v2, v16, v6

    long-to-int v2, v2

    if-eqz v21, :cond_d

    move/from16 v3, v23

    goto :goto_5

    :cond_d
    add-int/lit8 v3, v10, -0x1

    sub-int v3, v3, v23

    :goto_5
    rem-int v23, v2, v11

    if-nez v23, :cond_e

    rem-int v23, v3, v11

    if-nez v23, :cond_e

    div-int/2addr v2, v11

    div-int/2addr v3, v11

    if-ge v2, v13, :cond_e

    if-ge v3, v14, :cond_e

    mul-int/2addr v3, v13

    add-int/2addr v3, v2

    mul-int/lit8 v3, v3, 0x4

    invoke-static {v0, v1, v12, v15, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->writeTgaPixel([BII[BI)V

    :cond_e
    nop

    add-int/lit8 v3, v22, 0x1

    add-long v16, v16, v19

    move v1, v4

    move v2, v5

    goto :goto_4

    :cond_f
    move v4, v1

    :goto_6
    move/from16 v3, v21

    const/4 v2, 0x0

    const/4 v5, 0x1

    goto/16 :goto_1

    :cond_10
    move/from16 v21, v3

    :goto_7
    int-to-long v2, v4

    int-to-long v5, v9

    int-to-long v7, v10

    mul-long/2addr v5, v7

    int-to-long v7, v12

    mul-long/2addr v5, v7

    add-long/2addr v2, v5

    array-length v5, v0

    int-to-long v5, v5

    cmp-long v2, v2, v5

    if-lez v2, :cond_11

    return-object v1

    :cond_11
    const/4 v1, 0x0

    :goto_8
    if-ge v1, v14, :cond_15

    mul-int v2, v1, v11

    if-eqz v21, :cond_12

    goto :goto_9

    :cond_12
    add-int/lit8 v3, v10, -0x1

    sub-int v2, v3, v2

    :goto_9
    if-ltz v2, :cond_14

    if-lt v2, v10, :cond_13

    goto :goto_b

    :cond_13
    mul-int/2addr v2, v9

    mul-int/2addr v2, v12

    add-int/2addr v2, v4

    mul-int v3, v1, v13

    mul-int/lit8 v3, v3, 0x4

    const/4 v5, 0x0

    :goto_a
    if-ge v5, v13, :cond_14

    mul-int v6, v5, v11

    mul-int/2addr v6, v12

    add-int/2addr v6, v2

    mul-int/lit8 v7, v5, 0x4

    add-int/2addr v7, v3

    invoke-static {v0, v6, v12, v15, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->writeTgaPixel([BII[BI)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_a

    :cond_14
    :goto_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_15
    :goto_c
    new-instance v0, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v13, v14, v15}, Lcom/thegwchr/fuzzy/ModsModel3d$TextureImage;-><init>(Ljava/lang/String;II[B)V

    return-object v0

    :cond_16
    :goto_d
    return-object v1

    :cond_17
    :goto_e
    return-object v1
.end method

.method public static decryptNgBinaryPayloadIfNeeded([BLcom/thegwchr/fuzzy/ModsRpf7$Node;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p1, :cond_2

    iget v0, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedTfit2Blob()[B

    move-result-object v0

    if-eqz v0, :cond_1

    array-length p2, p0

    iget-object v1, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->name:Ljava/lang/String;

    iget p1, p1, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->uncompressedSize:I

    invoke-static {p0, p2, v1, p1, v0}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    return-void

    :cond_1
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p1, "encrypted file inside archive"

    invoke-direct {p0, p2, p1}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_2
    :goto_0
    return-void
.end method

.method public static decryptNgTablesIfNeeded(I[B[BLjava/lang/String;I)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const v0, 0xfefffff

    if-eq p0, v0, :cond_0

    return-void

    :cond_0
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedTfit2Blob()[B

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-static {p3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    array-length v0, p1

    invoke-static {p1, v0, p3, p4, p0}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    array-length p1, p2

    invoke-static {p2, p1, p3, p4, p0}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    return-void

    :cond_1
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string p1, "NG-encrypted RPF7 requires GTA V TFIT2 key"

    invoke-direct {p0, p3, p1}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
.end method

.method private static deleteRecursivelySafe(Ljava/io/File;Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_4

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_7

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_3

    :cond_1
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    move-object v3, v1

    goto :goto_0

    :cond_2
    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_5

    array-length v2, v1

    :goto_1
    if-ge v0, v2, :cond_5

    aget-object v3, v1, v0

    if-eqz v3, :cond_4

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->deleteRecursivelySafe(Ljava/io/File;Ljava/io/File;)Z

    :cond_4
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_6
    :goto_2
    return v0

    :cond_7
    :goto_3
    return v0

    :cond_8
    :goto_4
    return v0
.end method

.method private static demoteToZipName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ".oiv"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, ".zip"

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static deriveStreamResourcePath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-object v1, p0, v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x5e

    invoke-virtual {v1, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    const-string v4, "_p/"

    const/4 v5, 0x0

    const-string v6, "p_"

    const-string v7, "_p"

    if-le v3, v2, :cond_5

    add-int/lit8 v2, v3, 0x1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v8

    if-ge v2, v8, :cond_5

    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isPedComponentLeaf(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-virtual {v2, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    invoke-static {v3, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeKnownStockPedFolder(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v9

    if-eqz v9, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isValidPedFolderToken(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    if-eqz v8, :cond_2

    invoke-virtual {v3, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    return-object v2

    :cond_4
    nop

    :cond_5
    invoke-static {v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isPedComponentLeaf(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    return-object v1

    :cond_6
    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    sget-object v3, Lcom/thegwchr/fuzzy/ModsFormatHelper;->ARCHIVE_CUSTOM_PED_STEMS:Ljava/lang/ThreadLocal;

    invoke-virtual {v3}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Set;

    array-length v6, p0

    add-int/lit8 v6, v6, -0x2

    :goto_0
    if-ltz v6, :cond_c

    array-length v8, p0

    const/4 v9, 0x3

    sub-int/2addr v8, v9

    if-lt v6, v8, :cond_c

    aget-object v8, p0, v6

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_b

    sget-object v10, Lcom/thegwchr/fuzzy/ModsFormatHelper;->NON_PED_FOLDER_NAMES:Ljava/util/Set;

    invoke-interface {v10, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    goto/16 :goto_1

    :cond_7
    if-eqz v3, :cond_a

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_a

    invoke-interface {v3, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    if-eqz v2, :cond_8

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :cond_8
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    invoke-virtual {v8, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v10

    if-le v10, v9, :cond_a

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x2

    invoke-virtual {v8, v5, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_a

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_a
    invoke-static {v8, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeKnownStockPedFolder(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_b
    :goto_1
    add-int/lit8 v6, v6, -0x1

    goto/16 :goto_0

    :cond_c
    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_e

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    if-eqz v2, :cond_d

    invoke-virtual {p0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_d

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    return-object v1

    :cond_f
    :goto_2
    const-string p0, ""

    return-object p0
.end method

.method private static detectExtensionFromMagicBytes([BILjava/lang/String;)Ljava/lang/String;
    .locals 35

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    const/4 v3, 0x0

    aget-byte v4, v0, v3

    const/16 v5, 0x50

    const/4 v6, 0x5

    const/4 v7, 0x6

    const/4 v8, 0x4

    const/4 v9, 0x1

    const/4 v10, 0x3

    const/4 v11, 0x2

    if-ne v4, v5, :cond_3

    aget-byte v4, v0, v9

    const/16 v5, 0x4b

    if-ne v4, v5, :cond_3

    aget-byte v4, v0, v11

    if-ne v4, v10, :cond_0

    aget-byte v4, v0, v10

    if-eq v4, v8, :cond_1

    :cond_0
    aget-byte v4, v0, v11

    if-ne v4, v6, :cond_3

    aget-byte v4, v0, v10

    if-ne v4, v7, :cond_3

    :cond_1
    const-string v0, ".oiv."

    invoke-virtual {v2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, ".oiv"

    return-object v0

    :cond_2
    const-string v0, ".zip"

    return-object v0

    :cond_3
    const/4 v4, 0x7

    const/16 v5, 0x52

    if-lt v1, v7, :cond_4

    aget-byte v12, v0, v3

    if-ne v12, v5, :cond_4

    aget-byte v12, v0, v9

    const/16 v13, 0x61

    if-ne v12, v13, :cond_4

    aget-byte v12, v0, v11

    const/16 v13, 0x72

    if-ne v12, v13, :cond_4

    aget-byte v12, v0, v10

    const/16 v13, 0x21

    if-ne v12, v13, :cond_4

    aget-byte v12, v0, v8

    const/16 v13, 0x1a

    if-ne v12, v13, :cond_4

    aget-byte v12, v0, v6

    if-ne v12, v4, :cond_4

    const-string v0, ".rar"

    return-object v0

    :cond_4
    if-lt v1, v7, :cond_5

    aget-byte v12, v0, v3

    const/16 v13, 0x37

    if-ne v12, v13, :cond_5

    aget-byte v12, v0, v9

    const/16 v13, 0x7a

    if-ne v12, v13, :cond_5

    aget-byte v12, v0, v11

    and-int/lit16 v12, v12, 0xff

    const/16 v13, 0xbc

    if-ne v12, v13, :cond_5

    aget-byte v12, v0, v10

    and-int/lit16 v12, v12, 0xff

    const/16 v13, 0xaf

    if-ne v12, v13, :cond_5

    aget-byte v12, v0, v8

    const/16 v13, 0x27

    if-ne v12, v13, :cond_5

    aget-byte v12, v0, v6

    const/16 v13, 0x1c

    if-ne v12, v13, :cond_5

    const-string v0, ".7z"

    return-object v0

    :cond_5
    invoke-static {v0, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v12

    const v13, 0x52504637

    if-ne v12, v13, :cond_6

    const-string v0, ".rpf"

    return-object v0

    :cond_6
    const v13, 0x37435352

    const/16 v14, 0x44

    if-ne v12, v13, :cond_f

    const-string v33, ".yfd"

    const-string v34, ".ypdb"

    const-string v15, ".yft"

    const-string v16, ".ytd"

    const-string v17, ".ydr"

    const-string v18, ".ydd"

    const-string v19, ".ybn"

    const-string v20, ".ymap"

    const-string v21, ".ytyp"

    const-string v22, ".ymt"

    const-string v23, ".ycd"

    const-string v24, ".ypt"

    const-string v25, ".ynv"

    const-string v26, ".yvr"

    const-string v27, ".ywr"

    const-string v28, ".yld"

    const-string v29, ".yed"

    const-string v30, ".ymf"

    const-string v31, ".ysc"

    const-string v32, ".ynd"

    filled-new-array/range {v15 .. v34}, [Ljava/lang/String;

    move-result-object v4

    nop

    :goto_0
    const/16 v5, 0x14

    if-ge v3, v5, :cond_8

    aget-object v5, v4, v3

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_7

    return-object v5

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    const/16 v2, 0x8

    if-lt v1, v2, :cond_e

    invoke-static {v0, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v0

    const/16 v1, 0xa2

    if-ne v0, v1, :cond_9

    const-string v0, ".yft"

    return-object v0

    :cond_9
    const/16 v1, 0xd

    if-ne v0, v1, :cond_a

    const-string v0, ".ytd"

    return-object v0

    :cond_a
    const/16 v1, 0x2b

    if-ne v0, v1, :cond_b

    const-string v0, ".ybn"

    return-object v0

    :cond_b
    const/16 v1, 0x2e

    if-ne v0, v1, :cond_c

    const-string v0, ".ycd"

    return-object v0

    :cond_c
    if-ne v0, v14, :cond_d

    const-string v0, ".ypt"

    return-object v0

    :cond_d
    if-ne v0, v11, :cond_e

    const-string v0, ".ymt"

    return-object v0

    :cond_e
    const-string v0, ".ydr"

    return-object v0

    :cond_f
    const v13, 0x4e495350    # 8.444201E8f

    const-string v15, ".meta"

    if-eq v12, v13, :cond_15

    const v13, 0x30464252

    if-ne v12, v13, :cond_10

    goto :goto_1

    :cond_10
    const v13, 0x46546c67

    if-ne v12, v13, :cond_11

    const-string v0, ".glb"

    return-object v0

    :cond_11
    if-lt v1, v4, :cond_12

    aget-byte v3, v0, v3

    const/16 v4, 0x42

    if-ne v3, v4, :cond_12

    aget-byte v3, v0, v9

    const/16 v4, 0x4c

    if-ne v3, v4, :cond_12

    aget-byte v3, v0, v11

    const/16 v4, 0x45

    if-ne v3, v4, :cond_12

    aget-byte v3, v0, v10

    const/16 v9, 0x4e

    if-ne v3, v9, :cond_12

    aget-byte v3, v0, v8

    if-ne v3, v14, :cond_12

    aget-byte v3, v0, v6

    if-ne v3, v4, :cond_12

    aget-byte v3, v0, v7

    if-ne v3, v5, :cond_12

    const-string v0, ".blend"

    return-object v0

    :cond_12
    invoke-static/range {p0 .. p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPlainXmlBytes([BI)Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-virtual {v2, v15}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    return-object v15

    :cond_13
    const-string v0, ".xml"

    return-object v0

    :cond_14
    const/4 v0, 0x0

    return-object v0

    :cond_15
    :goto_1
    return-object v15
.end method

.method private static extractPartNumber(Ljava/lang/String;)I
    .locals 3

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/thegwchr/fuzzy/ModsFormatHelper;->OIV_PART_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    nop

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x2

    :goto_1
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    :try_start_0
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v1

    :cond_2
    :goto_2
    goto :goto_0

    :cond_3
    return v0
.end method

.method private static findEntryPathIndexInToc(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;I[Ljava/lang/String;ILjava/lang/StringBuilder;)I
    .locals 7

    const/4 v0, -0x1

    if-ltz p1, :cond_8

    iget v1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->entryCount:I

    if-ge p1, v1, :cond_8

    array-length v1, p2

    if-ge p3, v1, :cond_8

    const/16 v1, 0x20

    if-le p3, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    mul-int/lit8 p1, p1, 0x10

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 v2, p1, 0x4

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    ushr-int/lit8 v1, v1, 0x8

    const v2, 0x7fffff

    and-int/2addr v1, v2

    if-eq v1, v2, :cond_1

    return v0

    :cond_1
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 v2, p1, 0x8

    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    add-int/lit8 p1, p1, 0xc

    invoke-static {v2, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result p1

    aget-object v2, p2, p3

    const/4 v3, 0x0

    :goto_0
    if-ge v3, p1, :cond_7

    add-int v4, v1, v3

    if-ltz v4, :cond_7

    iget v5, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->entryCount:I

    if-lt v4, v5, :cond_2

    goto :goto_1

    :cond_2
    iget-object v5, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    mul-int/lit8 v6, v4, 0x10

    invoke-static {v5, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v5

    const v6, 0xffff

    and-int/2addr v5, v6

    iget v6, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->nameShift:I

    shl-int/2addr v5, v6

    iget-object v6, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->names:[B

    invoke-static {v6, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readAsciiCString([BI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->length()I

    move-result p1

    if-lez p1, :cond_3

    const/16 v1, 0x2f

    invoke-virtual {p4, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {p4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v1, p2

    add-int/lit8 v1, v1, -0x1

    if-ne p3, v1, :cond_4

    return v4

    :cond_4
    add-int/lit8 p3, p3, 0x1

    invoke-static {p0, v4, p2, p3, p4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findEntryPathIndexInToc(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;I[Ljava/lang/String;ILjava/lang/StringBuilder;)I

    move-result p0

    if-ltz p0, :cond_5

    return p0

    :cond_5
    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->setLength(I)V

    return v0

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    :goto_1
    return v0

    :cond_8
    :goto_2
    return v0
.end method

.method public static findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_9

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    :cond_0
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    :cond_1
    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    const-string v1, "/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    nop

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_8

    aget-object v4, p1, v3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    goto :goto_3

    :cond_2
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_3

    nop

    move-object p0, v5

    goto :goto_3

    :cond_3
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    nop

    array-length v5, p0

    move v6, v2

    :goto_1
    if-ge v6, v5, :cond_6

    aget-object v7, p0, v6

    if-eqz v7, :cond_5

    invoke-virtual {v7}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_5

    nop

    goto :goto_2

    :cond_5
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_6
    move-object v7, v0

    :goto_2
    if-nez v7, :cond_7

    return-object v0

    :cond_7
    move-object p0, v7

    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_8
    return-object p0

    :cond_9
    :goto_4
    return-object v0
.end method

.method private static findMatchingTextLine(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    const/4 v0, -0x1

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ltz v1, :cond_1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    if-ge v1, v2, :cond_1

    return v1

    :catch_0
    move-exception v1

    :cond_1
    nop

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v1, "equal"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "contains"

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x0

    :goto_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_7

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    if-eqz v1, :cond_4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    return v3

    :cond_4
    if-eqz p2, :cond_5

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_6

    return v3

    :cond_5
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->wildcardMatchIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_6

    return v3

    :cond_6
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_7
    return v0

    :cond_8
    :goto_2
    return v0
.end method

.method public static findPatchableRpfAndEntry(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)[Ljava/lang/String;
    .locals 12

    if-nez p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_10

    if-eqz p2, :cond_10

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_5

    :cond_1
    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-object v0

    :cond_2
    new-instance v1, Ljava/util/ArrayList;

    const/4 v2, 0x6

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "common/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    const/4 v4, 0x7

    invoke-virtual {p2, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    const-string v4, "android/"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    const/16 v5, 0x8

    invoke-virtual {p2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    const-string v3, ".awc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x0

    if-nez v3, :cond_7

    const-string v3, ".oac"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, ".rel"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, ".nametable"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "audio/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "sfx/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_0

    :cond_6
    move v3, v4

    goto :goto_1

    :cond_7
    :goto_0
    const/4 v3, 0x1

    :goto_1
    new-instance v5, Ljava/util/ArrayList;

    const/16 v6, 0xc

    invoke-direct {v5, v6}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    if-eqz v3, :cond_8

    invoke-static {p1, p2, v5, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectAudioSfxRpfs(Ljava/io/File;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)V

    :cond_8
    const-string v7, "androida.rpf"

    const-string v8, "x64a.rpf"

    const-string v9, "update/update2.rpf"

    const-string v10, "update/update.rpf"

    const-string v11, "common.rpf"

    filled-new-array {v9, v10, v11, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    nop

    :goto_2
    const/4 v8, 0x5

    if-ge v4, v8, :cond_a

    aget-object v8, v7, v4

    invoke-static {p1, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-static {v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_a
    if-nez v3, :cond_c

    const-string v3, ".dat"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, ".dat54"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_b

    const-string v3, ".dat151"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    :cond_b
    invoke-static {p1, p2, v5, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectAudioSfxRpfs(Ljava/io/File;Ljava/lang/String;Ljava/util/List;Ljava/util/Set;)V

    :cond_c
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {p0, v0, v2, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_d

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_d

    const-string v5, "common/data/dlclist.xml"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_d

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, v2, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {p0, v4}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    goto :goto_4

    :cond_e
    goto :goto_3

    :cond_f
    return-object v0

    :cond_10
    :goto_5
    return-object v0
.end method

.method public static findPatchableUpdateRpfEntry(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_0
    const/4 v0, 0x0

    if-eqz p1, :cond_8

    if-nez p2, :cond_1

    goto :goto_2

    :cond_1
    const-string v1, "update/update.rpf"

    invoke-static {p1, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_7

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    return-object v0

    :cond_3
    invoke-static {p0, v0, p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_5

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "common/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v1, 0x7

    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, v0, p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_4
    const-string v3, "android/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_5

    const/16 v1, 0x8

    invoke-virtual {p2, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, v0, p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_5
    :goto_0
    if-eqz v1, :cond_6

    const-string p0, "common/data/dlclist.xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_6

    return-object v0

    :cond_6
    return-object v1

    :cond_7
    :goto_1
    return-object v0

    :cond_8
    :goto_2
    return-object v0
.end method

.method private static findPathInCachedTocFlex(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 13

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x5c

    const/16 v3, 0x2f

    invoke-virtual {v1, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    const/4 v7, 0x1

    if-eqz v4, :cond_0

    invoke-virtual {v1, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    :goto_1
    const-string v4, "./"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 v4, 0x2

    invoke-virtual {v1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v8, 0x0

    if-eqz v4, :cond_2

    return-object v8

    :cond_2
    new-instance v4, Ljava/util/LinkedHashSet;

    const/4 v5, 0x4

    invoke-direct {v4, v5}, Ljava/util/LinkedHashSet;-><init>(I)V

    invoke-virtual {v4, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const-string v9, "android/"

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    const-string v11, "x64/"

    if-eqz v10, :cond_3

    const/16 v9, 0x8

    invoke-virtual {v1, v9}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_3
    invoke-virtual {v6, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-virtual {v1, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_2
    const-string v9, "/android/"

    invoke-virtual {v6, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    const-string v11, "/x64/"

    if-eqz v10, :cond_5

    const-string v10, "(?i)/android/"

    invoke-static {v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10, v11}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v10}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_5
    invoke-virtual {v6, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-eqz v10, :cond_6

    const-string v10, "(?i)/x64/"

    invoke-static {v10}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v10

    invoke-virtual {v10, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1, v9}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v1}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_6
    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v9, 0x0

    if-eqz v4, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v10

    if-ltz v10, :cond_a

    invoke-virtual {v4, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-direct {v11, v4}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-static {p0, v9, v10, v9, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findEntryPathIndexInToc(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;I[Ljava/lang/String;ILjava/lang/StringBuilder;)I

    move-result v4

    if-ltz v4, :cond_a

    iget-object v10, p0, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;->table:[B

    mul-int/lit8 v4, v4, 0x10

    add-int/2addr v4, v5

    invoke-static {v10, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v4

    const v10, 0x7fffff00

    if-ne v4, v10, :cond_7

    move v10, v7

    goto :goto_4

    :cond_7
    move v10, v9

    :goto_4
    const/high16 v12, -0x80000000

    and-int/2addr v4, v12

    if-eqz v4, :cond_8

    move v9, v7

    :cond_8
    if-nez v10, :cond_a

    if-nez p2, :cond_9

    if-nez v9, :cond_a

    :cond_9
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_a
    goto :goto_3

    :cond_b
    invoke-virtual {v6, v3}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v1

    if-ltz v1, :cond_c

    add-int/2addr v1, v7

    invoke-virtual {v6, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    :cond_c
    move-object v3, v6

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_d

    return-object v8

    :cond_d
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v5}, Ljava/util/ArrayList;-><init>(I)V

    const-string v2, ""

    const/4 v6, 0x0

    move-object v5, v1

    const/4 v1, 0x0

    move-object v0, p0

    move v4, p2

    invoke-static/range {v0 .. v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectMatchingPathsInToc(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;ILjava/lang/String;Ljava/lang/String;ZLjava/util/List;I)V

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    return-object v8

    :cond_e
    invoke-interface {v5, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    nop

    :goto_5
    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v1

    if-ge v7, v1, :cond_11

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "common/data/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_f

    if-nez v2, :cond_f

    goto :goto_6

    :cond_f
    if-ne v3, v2, :cond_10

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_10

    nop

    :goto_6
    move-object v0, v1

    :cond_10
    add-int/lit8 v7, v7, 0x1

    goto :goto_5

    :cond_11
    return-object v0
.end method

.method public static findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, p1, p2, p3, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 5

    if-nez p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_0
    const/4 v0, 0x0

    if-eqz p2, :cond_8

    if-eqz p3, :cond_8

    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto/16 :goto_0

    :cond_1
    invoke-static {p0, p1, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getOrReadRpfToc(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;

    move-result-object v1

    if-eqz v1, :cond_2

    invoke-static {v1, p3, p4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInCachedTocFlex(Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-static {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->findPathInRpf(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_3

    return-object v1

    :cond_3
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p3, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    const-string v4, "x64/"

    if-eqz v3, :cond_4

    const/16 v2, 0x8

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, p1, p2, v2, p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->findPathInRpf(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    return-object v2

    :cond_4
    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    const/4 v3, 0x4

    invoke-virtual {p3, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, p1, p2, v2, p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->findPathInRpf(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5

    return-object v2

    :cond_5
    const-string v2, "/android/"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    const-string v4, "/x64/"

    if-eqz v3, :cond_6

    invoke-virtual {p3, v2, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->findPathInRpf(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    :cond_6
    invoke-virtual {v1, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p3, v4, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p0, p1, p2, p3, p4}, Lcom/thegwchr/fuzzy/ModsRpf7;->findPathInRpf(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_7

    return-object p0

    :cond_7
    return-object v0

    :cond_8
    :goto_0
    return-object v0
.end method

.method private static findUnpackedOivRootDir(Ljava/io/File;)Ljava/io/File;
    .locals 8

    const-string v0, "assembly.xml"

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hasDirectFileIgnoreCase(Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v1, 0x0

    if-nez p0, :cond_1

    return-object v1

    :cond_1
    nop

    nop

    array-length v2, p0

    const/4 v3, 0x0

    move v4, v3

    move-object v3, v1

    :goto_0
    if-ge v4, v2, :cond_9

    aget-object v5, p0, v4

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-nez v6, :cond_2

    goto :goto_1

    :cond_2
    invoke-virtual {v5}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "."

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_8

    const-string v7, "__MACOSX"

    invoke-virtual {v7, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    goto :goto_1

    :cond_3
    invoke-static {v5, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hasDirectFileIgnoreCase(Ljava/io/File;Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isLowPriorityArchivePath(Ljava/lang/String;)Z

    move-result v6

    const-string v7, "content"

    invoke-static {v5, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hasDirectDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_6

    if-eqz v1, :cond_5

    if-nez v6, :cond_8

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isLowPriorityArchivePath(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_5
    move-object v1, v5

    goto :goto_1

    :cond_6
    if-eqz v3, :cond_7

    if-nez v6, :cond_8

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isLowPriorityArchivePath(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    :cond_7
    move-object v3, v5

    :cond_8
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_9
    if-eqz v1, :cond_a

    goto :goto_2

    :cond_a
    move-object v1, v3

    :goto_2
    return-object v1
.end method

.method public static getAppContext()Landroid/content/Context;
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    return-object v0
.end method

.method private static getCachedAesKey()[B
    .locals 1

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedAesKey(Landroid/content/Context;)[B

    move-result-object v0

    return-object v0
.end method

.method private static getCachedAesKey(Landroid/content/Context;)[B
    .locals 0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->setAppContext(Landroid/content/Context;)V

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :goto_0
    invoke-static {p0}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->readAesKeyFromContext(Landroid/content/Context;)[B

    move-result-object p0

    return-object p0
.end method

.method private static getCachedTfit2Blob()[B
    .locals 1

    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedTfit2Blob:[B

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    return-object v0

    :cond_1
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->loadTfit2BlobDual(Landroid/content/Context;)[B

    move-result-object v0

    if-eqz v0, :cond_2

    sput-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedTfit2Blob:[B

    :cond_2
    return-object v0
.end method

.method public static getCachedTfit2Tables([B)[[I
    .locals 10

    if-eqz p0, :cond_5

    array-length v0, p0

    const v1, 0x15000

    if-ge v0, v1, :cond_0

    goto :goto_2

    :cond_0
    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedTfit2Tables:Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;

    if-eqz v0, :cond_1

    iget-object v1, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->blobRef:[B

    if-ne v1, p0, :cond_1

    iget-object p0, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->tables:[[I

    return-object p0

    :cond_1
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->computeTfit2Fingerprint([B)I

    move-result v1

    if-eqz v0, :cond_2

    iget v2, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->sigHash:I

    if-ne v2, v1, :cond_2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->blobRef:[B

    if-eqz v2, :cond_2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->blobRef:[B

    array-length v2, v2

    array-length v3, p0

    if-ne v2, v3, :cond_2

    iget-object v2, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->blobRef:[B

    invoke-static {v2, p0}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    iget-object p0, v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;->tables:[[I

    return-object p0

    :cond_2
    const/4 v0, 0x2

    new-array v0, v0, [I

    const/4 v2, 0x1

    const/16 v3, 0x100

    aput v3, v0, v2

    const/4 v2, 0x0

    const/16 v4, 0x54

    aput v4, v0, v2

    sget-object v5, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v5, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    move v5, v2

    :goto_0
    if-ge v5, v4, :cond_4

    mul-int/lit16 v6, v5, 0x400

    aget-object v7, v0, v5

    move v8, v2

    :goto_1
    if-ge v8, v3, :cond_3

    shl-int/lit8 v9, v8, 0x2

    add-int/2addr v9, v6

    invoke-static {p0, v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v9

    aput v9, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_4
    new-instance v2, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;

    invoke-direct {v2, p0, v1, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;-><init>([BI[[I)V

    sput-object v2, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedTfit2Tables:Lcom/thegwchr/fuzzy/ModsFormatHelper$Tfit2TableCacheEntry;

    return-object v0

    :cond_5
    :goto_2
    const/4 p0, 0x0

    return-object p0
.end method

.method public static getDlcListOrigBackupFile(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    :cond_0
    if-nez p1, :cond_1

    new-instance p1, Ljava/io/File;

    const-string v0, "update_rpf_dlclist_orig.bin"

    invoke-direct {p1, p0, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object p1

    :cond_1
    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hashPathHex(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "update_rpf_dlclist_orig_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".bin"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method public static getLegacyDlcListOrigBackupFile(Ljava/io/File;)Ljava/io/File;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    new-instance v1, Ljava/io/File;

    const-string v2, "update_rpf_dlclist_orig.bin"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_1

    move-object v0, v1

    :cond_1
    return-object v0
.end method

.method private static getOrReadRpfToc(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;
    .locals 18

    move-object/from16 v0, p2

    const/4 v1, 0x0

    if-eqz v0, :cond_17

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x20

    cmp-long v4, v2, v4

    if-gez v4, :cond_1

    return-object v1

    :cond_1
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "|"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, "|"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    monitor-enter v5

    :try_start_0
    sget-object v6, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;

    if-eqz v6, :cond_2

    monitor-exit v5

    return-object v6

    :cond_2
    monitor-exit v5
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v5, v0, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    const/16 v6, 0x10

    :try_start_2
    new-array v7, v6, [B

    const/4 v8, 0x0

    invoke-static {v5, v7, v8, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v9
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-ge v9, v6, :cond_3

    :try_start_3
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    return-object v1

    :cond_3
    :try_start_4
    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v6

    const/4 v9, 0x4

    invoke-static {v7, v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v11

    const/16 v10, 0x8

    invoke-static {v7, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v12

    const/16 v13, 0xc

    invoke-static {v7, v13}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v7
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const v13, 0x52504637

    if-ne v6, v13, :cond_16

    const/4 v6, 0x1

    if-lt v11, v6, :cond_16

    const v13, 0x30d40

    if-gt v11, v13, :cond_16

    if-lt v12, v6, :cond_16

    const/high16 v13, 0x2000000

    if-le v12, v13, :cond_4

    goto/16 :goto_4

    :cond_4
    int-to-long v13, v11

    const-wide/16 v15, 0x10

    mul-long/2addr v13, v15

    add-long/2addr v15, v13

    move/from16 v17, v11

    int-to-long v10, v12

    add-long/2addr v15, v10

    cmp-long v10, v15, v2

    if-lez v10, :cond_5

    :try_start_5
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    return-object v1

    :cond_5
    long-to-int v10, v13

    const v11, 0x4e45504f    # 8.2759366E8f

    if-eq v7, v11, :cond_7

    if-eqz v7, :cond_7

    const v11, 0xfffffff

    if-ne v7, v11, :cond_6

    goto :goto_0

    :cond_6
    move v6, v8

    :cond_7
    :goto_0
    const v11, 0xffffff9

    const v13, 0xfefffff

    if-nez v6, :cond_8

    if-eq v7, v13, :cond_8

    if-eq v7, v11, :cond_8

    nop

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    return-object v1

    :cond_8
    :try_start_6
    new-array v14, v10, [B

    new-array v15, v12, [B

    invoke-static {v5, v14, v8, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    if-ge v6, v10, :cond_9

    :try_start_7
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    return-object v1

    :cond_9
    :try_start_8
    invoke-static {v5, v15, v8, v12}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v6
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    if-ge v6, v12, :cond_a

    :try_start_9
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    return-object v1

    :cond_a
    const v6, 0x7fffff00

    if-ne v7, v13, :cond_f

    nop

    if-eqz p1, :cond_b

    :try_start_a
    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-static/range {p1 .. p1}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->readFromFile(Ljava/io/File;)[B

    move-result-object v7

    goto :goto_1

    :cond_b
    move-object v7, v1

    :goto_1
    if-nez v7, :cond_c

    if-eqz p0, :cond_c

    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->loadTfit2BlobDual(Landroid/content/Context;)[B

    move-result-object v7

    :cond_c
    if-nez v7, :cond_d

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedTfit2Blob()[B

    move-result-object v7
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    :cond_d
    if-nez v7, :cond_e

    :try_start_b
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    return-object v1

    :cond_e
    :try_start_c
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    long-to-int v2, v2

    invoke-static {v14, v10, v0, v2, v7}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    invoke-static {v15, v12, v0, v2, v7}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    invoke-static {v14, v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_1

    if-eq v0, v6, :cond_13

    :try_start_d
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_3

    return-object v1

    :cond_f
    if-ne v7, v11, :cond_13

    :try_start_e
    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedAesKey(Landroid/content/Context;)[B

    move-result-object v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_1

    if-nez v0, :cond_10

    :try_start_f
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    return-object v1

    :cond_10
    :try_start_10
    invoke-static {v14, v8, v10, v0}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->decryptAes256EcbInPlace([BII[B)Z

    move-result v2

    if-eqz v2, :cond_12

    invoke-static {v15, v8, v12, v0}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->decryptAes256EcbInPlace([BII[B)Z

    move-result v0

    if-nez v0, :cond_11

    goto :goto_2

    :cond_11
    invoke-static {v14, v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_1

    if-eq v0, v6, :cond_14

    :try_start_11
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    return-object v1

    :cond_12
    :goto_2
    nop

    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_3

    return-object v1

    :cond_13
    nop

    :cond_14
    move v13, v8

    :goto_3
    ushr-int v0, v12, v13

    const/high16 v2, 0x10000

    if-le v0, v2, :cond_15

    const/16 v0, 0x8

    if-ge v13, v0, :cond_15

    add-int/lit8 v13, v13, 0x1

    goto :goto_3

    :cond_15
    :try_start_12
    new-instance v10, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;

    move/from16 v11, v17

    invoke-direct/range {v10 .. v15}, Lcom/thegwchr/fuzzy/ModsFormatHelper$CachedRpfToc;-><init>(III[B[B)V

    sget-object v2, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    monitor-enter v2
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    :try_start_13
    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sRpfTocCache:Ljava/util/Map;

    invoke-interface {v0, v4, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_0

    nop

    :try_start_14
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    return-object v10

    :catchall_0
    move-exception v0

    :try_start_15
    monitor-exit v2
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_0

    :try_start_16
    throw v0
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    :cond_16
    :goto_4
    nop

    :try_start_17
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_3

    return-object v1

    :catchall_1
    move-exception v0

    move-object v2, v0

    :try_start_18
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    :try_start_19
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw v2
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_3

    :catchall_3
    move-exception v0

    return-object v1

    :catchall_4
    move-exception v0

    :try_start_1a
    monitor-exit v5
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_4

    throw v0

    :cond_17
    :goto_6
    return-object v1
.end method

.method public static getOutputEncryptionFlagForOpenRpf(Lcom/thegwchr/fuzzy/ModsRpf7$Node;)I
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getOutputEncryptionFlagForOpenRpfInternal(Lcom/thegwchr/fuzzy/ModsRpf7$Node;[B)I

    move-result p0

    return p0
.end method

.method static getOutputEncryptionFlagForOpenRpfInternal(Lcom/thegwchr/fuzzy/ModsRpf7$Node;[B)I
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    iget v1, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    if-nez v1, :cond_0

    goto :goto_3

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->memoryBytes:[B

    if-nez v1, :cond_6

    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->externalFile:Ljava/io/File;

    if-eqz v1, :cond_1

    goto :goto_2

    :cond_1
    iget v1, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->type:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5

    iget v1, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    const v2, 0xffffff9

    if-ne v1, v2, :cond_4

    if-eqz p1, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedAesKey()[B

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_3

    goto :goto_1

    :cond_3
    iget v0, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    :goto_1
    return v0

    :cond_4
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedTfit2Blob()[B

    move-result-object p1

    if-eqz p1, :cond_5

    return v0

    :cond_5
    iget p0, p0, Lcom/thegwchr/fuzzy/ModsRpf7$Node;->encryptionFlag:I

    return p0

    :cond_6
    :goto_2
    return v0

    :cond_7
    :goto_3
    return v0
.end method

.method public static handleOivDeleteDirective(Lorg/w3c/dom/Element;Ljava/util/List;Ljava/lang/String;Ljava/io/File;Ljava/util/Map;Ljava/util/List;Ljava/util/Map;Ljava/util/Map;Ljava/util/List;Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;Landroid/content/Context;Ljava/io/File;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/w3c/dom/Element;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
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
            ">;>;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[B>;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")V"
        }
    .end annotation

    move-object/from16 v1, p3

    move-object/from16 v2, p4

    move-object/from16 v3, p5

    move-object/from16 v4, p7

    move-object/from16 v5, p8

    move-object/from16 v6, p9

    if-nez p0, :cond_0

    return-void

    :cond_0
    const-string v7, "path"

    invoke-interface {p0, v7}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_1

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2

    :cond_1
    const-string v7, "source"

    invoke-interface {p0, v7}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_2
    if-eqz v7, :cond_3

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    :cond_3
    invoke-interface {p0}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object v7

    :cond_4
    if-eqz v7, :cond_2d

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_5

    goto/16 :goto_10

    :cond_5
    move-object/from16 p0, p2

    invoke-static {p0, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->joinOivFolderPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hasUnsafePathTraversal(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_7

    if-eqz v5, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "OIV <delete> rejected unsafe path: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    return-void

    :cond_7
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x1

    if-eqz p1, :cond_17

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_17

    if-eqz v6, :cond_8

    iget-object v1, v6, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;->relPath:Ljava/lang/String;

    if-eqz v1, :cond_8

    iget-object v1, v6, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;->relPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    iget-object v0, v6, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;->relPath:Ljava/lang/String;

    move-object v1, v0

    goto :goto_0

    :cond_8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v10

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    move-object v1, v0

    :goto_0
    nop

    if-eqz p6, :cond_d

    invoke-interface/range {p6 .. p6}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    if-eqz v2, :cond_c

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v11

    invoke-interface {v11}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_b

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    if-eqz v12, :cond_a

    invoke-virtual {v12, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-nez v13, :cond_9

    invoke-virtual {v12, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_a

    :cond_9
    invoke-interface {v3, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_a
    goto :goto_2

    :cond_b
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_3
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v2, v9}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    nop

    move v9, v10

    goto :goto_3

    :cond_c
    goto :goto_1

    :cond_d
    if-eqz v4, :cond_11

    const-string v0, "update/update.rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_10

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_f

    invoke-virtual {v3, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_e

    invoke-virtual {v3, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_f

    :cond_e
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_f
    goto :goto_4

    :cond_10
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    nop

    move v9, v10

    goto :goto_5

    :cond_11
    if-eqz v9, :cond_13

    if-eqz v5, :cond_12

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> removed pending patch \'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\' in "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_12
    return-void

    :cond_13
    nop

    if-eqz v6, :cond_14

    iget-object p0, v6, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;->file:Ljava/io/File;

    if-eqz p0, :cond_14

    iget-object p0, v6, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;->file:Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p0

    if-eqz p0, :cond_14

    :try_start_0
    iget-object p0, v6, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;->file:Ljava/io/File;

    move-object/from16 v0, p10

    move-object/from16 v2, p11

    invoke-static {v0, v2, p0, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_6
    goto :goto_7

    :catchall_0
    move-exception v0

    goto :goto_6

    :cond_14
    :goto_7
    if-eqz v5, :cond_16

    if-eqz v8, :cond_15

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> inside archive \'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\' is not supported for in-place RPF7 patching (skipped): "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_15
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> target not found in \'"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\' (skipped): "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_16
    :goto_8
    return-void

    :cond_17
    nop

    if-eqz v2, :cond_1b

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1a

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_19

    invoke-virtual {v6, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_18

    invoke-virtual {v6, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_19

    :cond_18
    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_19
    goto :goto_9

    :cond_1a
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v4, v9

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    nop

    move v4, v10

    goto :goto_a

    :cond_1b
    move v4, v9

    :cond_1c
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    if-eqz v3, :cond_1f

    const-string v2, "update/android/dlcpacks/"

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1f

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x2f

    invoke-virtual {v0, v2}, Ljava/lang/String;->indexOf(I)I

    move-result v2

    if-lez v2, :cond_1d

    invoke-virtual {v0, v9, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    :cond_1d
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1f

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v10

    :goto_b
    if-ltz v2, :cond_1f

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_1e

    invoke-virtual {v6, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_1e

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    :cond_1e
    add-int/lit8 v2, v2, -0x1

    goto :goto_b

    :cond_1f
    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isProtectedStockGamePath(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_21

    if-eqz v5, :cond_20

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> skipped protected stock path: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_20
    return-void

    :cond_21
    if-eqz v1, :cond_22

    invoke-static {v1, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    :cond_22
    if-nez v8, :cond_23

    if-eqz v1, :cond_23

    invoke-virtual {p0, v7}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_23

    invoke-static {v1, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    :cond_23
    if-eqz v8, :cond_2a

    invoke-virtual {v8}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_24

    goto :goto_e

    :cond_24
    invoke-virtual {v8}, Ljava/io/File;->isDirectory()Z

    move-result p0

    if-eqz p0, :cond_27

    const-string p0, "/"

    invoke-virtual {v7, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length p0, p0

    const/4 v0, 0x2

    if-ge p0, v0, :cond_26

    if-eqz v5, :cond_25

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> skipped top-level directory: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_25
    return-void

    :cond_26
    invoke-static {v1, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->deleteRecursivelySafe(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    goto :goto_c

    :cond_27
    invoke-static {v1, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->deleteRecursivelySafe(Ljava/io/File;Ljava/io/File;)Z

    move-result p0

    :goto_c
    if-eqz v5, :cond_29

    if-eqz p0, :cond_28

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> removed: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_28
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> failed to remove: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_29
    :goto_d
    return-void

    :cond_2a
    :goto_e
    if-eqz v5, :cond_2c

    if-eqz v4, :cond_2b

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> removed staged file: "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_2b
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OIV <delete> target not found (skipped): "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2c
    :goto_f
    return-void

    :cond_2d
    :goto_10
    if-eqz v5, :cond_2e

    const-string p0, "OIV <delete> directive has empty path (skipped)"

    invoke-interface {v5, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2e
    return-void
.end method

.method private static hasDirectDirIgnoreCase(Ljava/io/File;Ljava/lang/String;)Z
    .locals 6

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p0, v3

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static hasDirectFileIgnoreCase(Ljava/io/File;Ljava/lang/String;)Z
    .locals 6

    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    const/4 v0, 0x0

    if-nez p0, :cond_1

    return v0

    :cond_1
    array-length v2, p0

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, p0, v3

    if-eqz v4, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    return v1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method private static hasKnownModExtension(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    const-string v1, ".zip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".rar"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".7z"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".oiv"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isRsc7Extension(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".awc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".oac"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".rel"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".gxt2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".meta"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".xml"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".dat"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".cfg"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ini"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".cut"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".nametable"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".obj"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".fbx"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".glb"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".gltf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".dae"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".stl"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ply"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".blend"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method private static hasUnsafePathTraversal(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_2

    aget-object v4, p0, v3

    const-string v5, ".."

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    return v0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v2

    :cond_3
    :goto_1
    return v0
.end method

.method private static hasZipEocdInTail(Ljava/io/File;)Z
    .locals 8

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x16

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-gez v2, :cond_0

    return v3

    :cond_0
    const-wide/16 v4, 0x1000

    invoke-static {v0, v1, v4, v5}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v4

    long-to-int v2, v4

    new-array v4, v2, [B

    :try_start_0
    new-instance v5, Ljava/io/RandomAccessFile;

    const-string v6, "r"

    invoke-direct {v5, p0, v6}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    int-to-long v6, v2

    sub-long/2addr v0, v6

    :try_start_1
    invoke-virtual {v5, v0, v1}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {v5, v4, v3, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result p0

    add-int/lit8 p0, p0, -0x16

    :goto_0
    if-ltz p0, :cond_2

    aget-byte v0, v4, p0

    const/16 v1, 0x50

    if-ne v0, v1, :cond_1

    add-int/lit8 v0, p0, 0x1

    aget-byte v0, v4, v0

    const/16 v1, 0x4b

    if-ne v0, v1, :cond_1

    add-int/lit8 v0, p0, 0x2

    aget-byte v0, v4, v0

    const/4 v1, 0x5

    if-ne v0, v1, :cond_1

    add-int/lit8 v0, p0, 0x3

    aget-byte v0, v4, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    nop

    :try_start_2
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 p0, p0, -0x1

    goto :goto_0

    :cond_2
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_2

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    move-exception p0

    :goto_2
    return v3
.end method

.method private static hashPathHex(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    new-instance v0, Ljava/util/zip/CRC32;

    invoke-direct {v0}, Ljava/util/zip/CRC32;-><init>()V

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const-string p0, ""

    :goto_0
    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/zip/CRC32;->update([B)V

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%08x"

    invoke-static {p0, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static inferPedFolderFromArchive(Ljava/util/List;Lcom/thegwchr/fuzzy/ModsEngine$ArchiveReader;Ljava/util/List;Ljava/lang/String;Ljava/io/File;)Ljava/lang/String;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveReader;",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            ")",
            "Ljava/lang/String;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p2, :cond_17

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_a

    :cond_0
    invoke-static {p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectCustomPedStems(Ljava/util/List;)Ljava/util/Set;

    move-result-object v1

    nop

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    if-eqz v3, :cond_1

    iget-object v6, v3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    if-nez v6, :cond_2

    goto :goto_0

    :cond_2
    iget-object v3, v3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const/16 v6, 0x5e

    invoke-virtual {v3, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v6

    if-le v6, v4, :cond_3

    add-int/lit8 v6, v6, 0x1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v7

    if-ge v6, v7, :cond_3

    invoke-virtual {v3, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    :cond_3
    invoke-static {v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isPedComponentLeaf(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    nop

    move v2, v4

    goto :goto_1

    :cond_4
    goto :goto_0

    :cond_5
    move v2, v5

    :goto_1
    if-nez v2, :cond_6

    return-object v0

    :cond_6
    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v2

    if-ne v2, v4, :cond_7

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_7
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_8
    :goto_2
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    if-eqz v2, :cond_8

    iget-object v3, v2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    if-nez v3, :cond_9

    goto :goto_2

    :cond_9
    iget-object v2, v2, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    const/16 v3, 0x5c

    const/16 v4, 0x2f

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    add-int/lit8 v3, v3, -0x2

    :goto_3
    if-ltz v3, :cond_c

    aget-object v4, v2, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeKnownStockPedFolder(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_b

    const-string p0, "_p"

    invoke-virtual {v4, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x2

    invoke-virtual {v4, v5, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :cond_a
    return-object v4

    :cond_b
    add-int/lit8 v3, v3, -0x1

    goto :goto_3

    :cond_c
    goto :goto_2

    :cond_d
    invoke-static {p3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->inferStockPedFromText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_e

    return-object p2

    :cond_e
    if-eqz p0, :cond_15

    if-eqz p1, :cond_15

    if-eqz p4, :cond_15

    nop

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    move p2, v5

    :cond_f
    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_15

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    const/4 v2, 0x4

    if-lt p2, v2, :cond_10

    goto/16 :goto_9

    :cond_10
    if-eqz p3, :cond_f

    iget-object v2, p3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    if-eqz v2, :cond_f

    iget-wide v2, p3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->size:J

    const-wide/16 v6, 0x0

    cmp-long v2, v2, v6

    if-lez v2, :cond_f

    iget-wide v2, p3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->size:J

    const-wide/32 v6, 0x40000

    cmp-long v2, v2, v6

    if-lez v2, :cond_11

    goto :goto_4

    :cond_11
    iget-object v2, p3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-string v3, ".txt"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_12

    const-string v4, ".md"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_12

    const-string v4, ".nfo"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_12

    const-string v4, ".ini"

    invoke-virtual {v2, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_12

    goto :goto_4

    :cond_12
    add-int/lit8 p2, p2, 0x1

    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "_ped_hint_"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p4, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_0
    iget p3, p3, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->index:I

    invoke-interface {p1, p3, v2}, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveReader;->materialize(ILjava/io/File;)Ljava/io/File;

    move-result-object p3

    if-eqz p3, :cond_14

    invoke-virtual {p3}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-virtual {p3}, Ljava/io/File;->length()J

    move-result-wide v3

    const-wide/32 v6, 0x10000

    invoke-static {v6, v7, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v3

    long-to-int v3, v3

    new-array v4, v3, [B

    new-instance v6, Ljava/io/FileInputStream;

    invoke-direct {v6, p3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-static {v6, v4, v5, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result p3

    if-lez p3, :cond_13

    new-instance v3, Ljava/lang/String;

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v5, p3, v7}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->inferStockPedFromText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-eqz p3, :cond_13

    :try_start_2
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    :try_start_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_5

    :catchall_0
    move-exception p0

    :goto_5
    return-object p3

    :cond_13
    :try_start_4
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_7

    :catchall_1
    move-exception p3

    :try_start_5
    invoke-virtual {v6}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    goto :goto_6

    :catchall_2
    move-exception v3

    :try_start_6
    invoke-virtual {p3, v3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    :cond_14
    :goto_7
    :try_start_7
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    goto :goto_8

    :catchall_3
    move-exception p3

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception p3

    nop

    :goto_8
    goto/16 :goto_4

    :cond_15
    :goto_9
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_16

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    return-object p0

    :cond_16
    return-object v0

    :cond_17
    :goto_a
    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->clearArchiveCustomPedStems()V

    return-object v0
.end method

.method private static inferStockPedFromText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    sget-object v1, Lcom/thegwchr/fuzzy/ModsFormatHelper;->STOCK_PED_ID_REGEX:Ljava/util/regex/Pattern;

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    invoke-virtual {v1, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "_p"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0

    :cond_2
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "mp female"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "mp_female"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "freemode female"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, "mp male"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "mp_male"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "freemode male"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "eup"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    const-string v1, "franklin"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_5

    const-string p0, "player_one"

    return-object p0

    :cond_5
    const-string v1, "michael"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string p0, "player_zero"

    return-object p0

    :cond_6
    const-string v1, "trevor"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "player_two"

    return-object p0

    :cond_7
    return-object v0

    :cond_8
    :goto_0
    const-string p0, "mp_m_freemode_01"

    return-object p0

    :cond_9
    :goto_1
    const-string p0, "mp_f_freemode_01"

    return-object p0

    :cond_a
    :goto_2
    return-object v0
.end method

.method private static inspectZipOpenIvState(Ljava/io/File;)I
    .locals 10

    const/4 v0, -0x1

    if-eqz p0, :cond_d

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x16

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto/16 :goto_4

    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/zip/ZipFile;

    invoke-direct {v1, p0}, Ljava/util/zip/ZipFile;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    nop

    :try_start_1
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->entries()Ljava/util/Enumeration;

    move-result-object p0

    const/4 v2, 0x0

    move v3, v2

    :cond_1
    :goto_0
    invoke-interface {p0}, Ljava/util/Enumeration;->hasMoreElements()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-interface {p0}, Ljava/util/Enumeration;->nextElement()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/zip/ZipEntry;

    if-nez v4, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_1

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeZipEntryForOivCheck(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_4

    goto :goto_0

    :cond_4
    invoke-virtual {v4}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    const/4 v6, 0x1

    if-nez v4, :cond_6

    const-string v4, "/"

    invoke-virtual {v5, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    goto :goto_1

    :cond_5
    move v4, v2

    goto :goto_2

    :cond_6
    :goto_1
    move v4, v6

    :goto_2
    if-eqz v4, :cond_7

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    sub-int/2addr v7, v6

    invoke-virtual {v5, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    :cond_7
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v7, :cond_8

    goto :goto_0

    :cond_8
    const-string v7, "assembly.xml"

    if-nez v4, :cond_9

    :try_start_2
    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v8, :cond_9

    nop

    :try_start_3
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    return v6

    :cond_9
    const/16 v8, 0x2f

    :try_start_4
    invoke-virtual {v5, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-nez v4, :cond_b

    if-lez v8, :cond_b

    invoke-virtual {v5, v2, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v9, "__macosx"

    invoke-virtual {v9, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v5, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isLowPriorityArchivePath(Ljava/lang/String;)Z

    move-result v3
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    if-nez v3, :cond_a

    nop

    :try_start_5
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V

    return v6

    :cond_a
    move v3, v6

    :cond_b
    goto/16 :goto_0

    :cond_c
    nop

    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    return v3

    :catchall_0
    move-exception p0

    :try_start_6
    invoke-virtual {v1}, Ljava/util/zip/ZipFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    :try_start_7
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :catchall_2
    move-exception p0

    return v0

    :cond_d
    :goto_4
    return v0
.end method

.method private static isAsciiWs(B)Z
    .locals 1

    const/16 v0, 0x20

    if-eq p0, v0, :cond_1

    const/16 v0, 0x9

    if-eq p0, v0, :cond_1

    const/16 v0, 0xd

    if-eq p0, v0, :cond_1

    const/16 v0, 0xa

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

.method private static isDefaultAppGameDir(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 8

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

    array-length v4, v2

    move v5, v1

    :goto_0
    if-ge v5, v4, :cond_4

    aget-object v6, v2, v5

    if-nez v6, :cond_1

    goto :goto_1

    :cond_1
    invoke-static {v6, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    if-nez v7, :cond_2

    new-instance v7, Ljava/io/File;

    invoke-direct {v7, v6, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :cond_2
    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_3

    return v3

    :cond_3
    :goto_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :catchall_0
    move-exception v2

    :cond_4
    nop

    :try_start_1
    invoke-virtual {p0, v0}, Landroid/content/Context;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_5

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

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

.method private static isDeprioritizedOivPath(Ljava/lang/String;)Z
    .locals 5

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->OIV_SKIP_KEYWORDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {p0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method public static isDualFormatMetaExtension(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ".ymt"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ymf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ymap"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ytyp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method public static isLowPriorityArchivePath(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    move v1, v0

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_4

    aget-object v2, p0, v1

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v3, "old"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "old "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "old_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "old-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "optional"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "optionals"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "optional "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "optional_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "optional-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "backup"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "backups"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "backup "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "backup_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "backup-"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "extra"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "extras"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "extra "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "extras "

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "extras_"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "legacy"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "previous"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "prev"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "outdated"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "deprecated"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "uninstall"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "remover"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "screenshot"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "readme"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_3
    :goto_2
    const/4 p0, 0x1

    return p0

    :cond_4
    return v0

    :cond_5
    :goto_3
    return v0
.end method

.method public static isPedFolder(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/thegwchr/fuzzy/ModsFormatHelper;->NON_PED_FOLDER_NAMES:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeKnownStockPedFolder(Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    sget-object v1, Lcom/thegwchr/fuzzy/ModsFormatHelper;->ARCHIVE_CUSTOM_PED_STEMS:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Set;

    if-eqz v1, :cond_4

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    :cond_3
    const-string v3, "_p"

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-le v3, v4, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    add-int/lit8 v3, v3, -0x2

    invoke-virtual {p0, v0, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_4

    return v2

    :cond_4
    return v0

    :cond_5
    :goto_0
    return v0
.end method

.method public static isPlainXmlBytes([BI)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    const/4 v1, 0x3

    if-ge p1, v1, :cond_0

    goto/16 :goto_3

    :cond_0
    aget-byte v2, p0, v0

    const/16 v3, 0xff

    and-int/2addr v2, v3

    const/16 v4, 0xfe

    const/4 v5, 0x2

    const/16 v6, 0x3c

    const/4 v7, 0x1

    if-ne v2, v3, :cond_3

    aget-byte v2, p0, v7

    and-int/2addr v2, v3

    if-ne v2, v4, :cond_3

    nop

    :goto_0
    add-int/lit8 v1, v5, 0x1

    if-ge v1, p1, :cond_1

    aget-byte v2, p0, v1

    if-nez v2, :cond_1

    aget-byte v2, p0, v5

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isAsciiWs(B)Z

    move-result v2

    if-eqz v2, :cond_1

    add-int/lit8 v5, v5, 0x2

    goto :goto_0

    :cond_1
    if-ge v1, p1, :cond_2

    aget-byte p1, p0, v5

    if-ne p1, v6, :cond_2

    aget-byte p0, p0, v1

    if-nez p0, :cond_2

    move v0, v7

    :cond_2
    return v0

    :cond_3
    aget-byte v2, p0, v0

    and-int/2addr v2, v3

    if-ne v2, v4, :cond_6

    aget-byte v2, p0, v7

    and-int/2addr v2, v3

    if-ne v2, v3, :cond_6

    nop

    :goto_1
    add-int/lit8 v1, v5, 0x1

    if-ge v1, p1, :cond_4

    aget-byte v2, p0, v5

    if-nez v2, :cond_4

    aget-byte v2, p0, v1

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isAsciiWs(B)Z

    move-result v2

    if-eqz v2, :cond_4

    add-int/lit8 v5, v5, 0x2

    goto :goto_1

    :cond_4
    if-ge v1, p1, :cond_5

    aget-byte p1, p0, v5

    if-nez p1, :cond_5

    aget-byte p0, p0, v1

    if-ne p0, v6, :cond_5

    move v0, v7

    :cond_5
    return v0

    :cond_6
    aget-byte v2, p0, v0

    if-ne v2, v6, :cond_7

    aget-byte v2, p0, v7

    if-nez v2, :cond_7

    return v7

    :cond_7
    aget-byte v2, p0, v0

    if-nez v2, :cond_8

    aget-byte v2, p0, v7

    if-ne v2, v6, :cond_8

    return v7

    :cond_8
    nop

    if-lt p1, v1, :cond_9

    aget-byte v2, p0, v0

    and-int/2addr v2, v3

    const/16 v4, 0xef

    if-ne v2, v4, :cond_9

    aget-byte v2, p0, v7

    and-int/2addr v2, v3

    const/16 v4, 0xbb

    if-ne v2, v4, :cond_9

    aget-byte v2, p0, v5

    and-int/2addr v2, v3

    const/16 v3, 0xbf

    if-ne v2, v3, :cond_9

    goto :goto_2

    :cond_9
    move v1, v0

    :goto_2
    if-ge v1, p1, :cond_a

    aget-byte v2, p0, v1

    invoke-static {v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isAsciiWs(B)Z

    move-result v2

    if-eqz v2, :cond_a

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_a
    if-ge v1, p1, :cond_b

    aget-byte p0, p0, v1

    if-ne p0, v6, :cond_b

    move v0, v7

    :cond_b
    return v0

    :cond_c
    :goto_3
    return v0
.end method

.method public static isPlainXmlFile(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x4

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v1, 0x100

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    new-array v2, v1, [B

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v3, v2, v0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x4

    if-ge p0, v1, :cond_1

    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    :cond_1
    :try_start_3
    invoke-static {v2, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPlainXmlBytes([BI)Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return p0

    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception p0

    return v0

    :cond_2
    :goto_1
    return v0
.end method

.method public static isPlausibleGtaDataFile(Ljava/io/File;Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x0

    if-eqz p0, :cond_11

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto/16 :goto_7

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-gtz v3, :cond_1

    return v0

    :cond_1
    if-eqz p1, :cond_2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, ""

    :goto_0
    const-string v3, ".gxt2"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_f

    const-string v3, ".rel"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f

    const-string v3, ".nametable"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f

    const-string v3, ".cut"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_f

    const-string v3, ".oac"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_6

    :cond_3
    const-string v3, ".meta"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    const/4 v5, 0x4

    if-nez v3, :cond_8

    const-string v3, ".xml"

    invoke-virtual {p1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    const-wide/16 v6, 0x400

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p1, v1

    new-array v1, p1, [B

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v2, v1, v0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gtz p0, :cond_5

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    :cond_5
    if-lt p0, v5, :cond_7

    :try_start_3
    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const p1, 0x52504637

    if-eq p0, p1, :cond_6

    const p1, 0x37435352

    if-eq p0, p1, :cond_6

    const p1, 0x4034b50

    if-ne p0, p1, :cond_7

    :cond_6
    :try_start_4
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return v0

    :cond_7
    nop

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return v4

    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception p0

    return v0

    :cond_8
    :goto_2
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadata(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_9

    return v4

    :cond_9
    const-wide/16 v6, 0x1000

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int p1, v1

    new-array v1, p1, [B

    :try_start_7
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1

    :try_start_8
    invoke-static {v2, v1, v0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result p0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-ge p0, v5, :cond_a

    :try_start_9
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_1

    return v0

    :cond_a
    :try_start_a
    invoke-static {v1, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadataBytes([BI)Z

    move-result p1
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    if-eqz p1, :cond_b

    :try_start_b
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_1

    return v4

    :cond_b
    :try_start_c
    aget-byte p1, v1, v0

    const/16 v3, 0xff

    and-int/2addr p1, v3

    const/16 v5, 0xfe

    const/4 v6, 0x2

    if-ne p1, v3, :cond_c

    aget-byte p1, v1, v4

    and-int/2addr p1, v3

    if-ne p1, v5, :cond_c

    new-instance p1, Ljava/lang/String;

    sub-int/2addr p0, v6

    and-int/lit8 p0, p0, -0x2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16LE:Ljava/nio/charset/Charset;

    invoke-direct {p1, v1, v6, p0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_3

    :cond_c
    aget-byte p1, v1, v0

    and-int/2addr p1, v3

    if-ne p1, v5, :cond_d

    aget-byte p1, v1, v4

    and-int/2addr p1, v3

    if-ne p1, v3, :cond_d

    new-instance p1, Ljava/lang/String;

    sub-int/2addr p0, v6

    and-int/lit8 p0, p0, -0x2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_16BE:Ljava/nio/charset/Charset;

    invoke-direct {p1, v1, v6, p0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    goto :goto_3

    :cond_d
    new-instance p1, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {p1, v1, v0, p0, v3}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    :goto_3
    const/16 p0, 0x3c

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0

    if-ltz p0, :cond_e

    const/16 p0, 0x3e

    invoke-virtual {p1, p0}, Ljava/lang/String;->indexOf(I)I

    move-result p0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    if-ltz p0, :cond_e

    goto :goto_4

    :cond_e
    move v4, v0

    :goto_4
    :try_start_d
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_1

    return v4

    :catchall_2
    move-exception p0

    :try_start_e
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    goto :goto_5

    :catchall_3
    move-exception p1

    :try_start_f
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0
    :try_end_f
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_1

    :catch_1
    move-exception p0

    return v0

    :cond_f
    :goto_6
    const-wide/16 p0, 0x4

    cmp-long p0, v1, p0

    if-ltz p0, :cond_10

    move v0, v4

    :cond_10
    return v0

    :cond_11
    :goto_7
    return v0
.end method

.method private static isProtectedStockGamePath(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x1

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "update"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "update/update.rpf"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "update/update2.rpf"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "update/android"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "update/android/dlcpacks"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "update/x64"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "update/x64/dlcpacks"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "common.rpf"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "android"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "x64"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v1, "mods"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    const-string v1, "^(?:android|x64)[a-w]\\.rpf$"

    invoke-virtual {p0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const-string v1, "android/audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "x64/audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    return p0

    :cond_4
    :goto_0
    return v0

    :cond_5
    :goto_1
    return v0

    :cond_6
    :goto_2
    return v0
.end method

.method public static isPsoOrRbfMetadata(Ljava/io/File;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/16 v3, 0x4

    cmp-long v1, v1, v3

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    const-wide/16 v1, 0x100

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v3

    invoke-static {v1, v2, v3, v4}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    new-array v2, v1, [B

    :try_start_0
    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {v3, v2, v0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v1, 0x4

    if-ge p0, v1, :cond_1

    :try_start_2
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    return v0

    :cond_1
    :try_start_3
    invoke-static {v2, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadataBytes([BI)Z

    move-result p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    return p0

    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {v3}, Ljava/io/FileInputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_0

    :catch_0
    move-exception p0

    return v0

    :cond_2
    :goto_1
    return v0
.end method

.method public static isPsoOrRbfMetadataBytes([BI)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    const/4 v1, 0x4

    if-ge p1, v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v0

    const v1, 0x4e495350    # 8.444201E8f

    if-eq v0, v1, :cond_2

    const v1, 0x30464252

    if-ne v0, v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPlainXmlBytes([BI)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    const/4 p0, 0x1

    return p0

    :cond_3
    :goto_1
    return v0
.end method

.method public static isRsc7Extension(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_0

    :cond_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v1, ".yft"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ytd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ydr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ydd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ybn"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ymap"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ytyp"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ymt"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ycd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ypt"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ynv"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".yvr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ywr"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".yld"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".yed"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ymf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ysc"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ynd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".yfd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ypdb"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    :cond_3
    :goto_0
    return v0
.end method

.method private static isValidPedFolderToken(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x40

    if-le v1, v2, :cond_0

    goto :goto_2

    :cond_0
    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_6

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v4, 0x61

    if-lt v2, v4, :cond_1

    const/16 v4, 0x7a

    if-le v2, v4, :cond_4

    :cond_1
    const/16 v4, 0x30

    if-lt v2, v4, :cond_2

    const/16 v4, 0x39

    if-le v2, v4, :cond_4

    :cond_2
    const/16 v4, 0x5f

    if-eq v2, v4, :cond_4

    const/16 v4, 0x2d

    if-ne v2, v4, :cond_3

    goto :goto_1

    :cond_3
    move v3, v0

    :cond_4
    :goto_1
    if-nez v3, :cond_5

    return v0

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_6
    return v3

    :cond_7
    :goto_2
    return v0
.end method

.method public static isValidRsc7Magic([B)Z
    .locals 3

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    array-length v1, p0

    const/4 v2, 0x4

    if-lt v1, v2, :cond_0

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result p0

    const v1, 0x37435352

    if-ne p0, v1, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method public static isZipOpenIvPackage(Ljava/io/File;)Z
    .locals 1

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->inspectZipOpenIvState(Ljava/io/File;)I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static joinOivFolderPath(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeOivRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->normalizeOivRelPath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    return-object p0

    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    :cond_3
    return-object p1

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_5
    :goto_0
    return-object p1
.end method

.method private static leafName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    const-string p0, ""

    return-object p0

    :cond_0
    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method public static loadTfit2BlobDual(Landroid/content/Context;)[B
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->readFromContext(Landroid/content/Context;)[B

    move-result-object p0

    return-object p0
.end method

.method public static mirrorUpdate2Patches(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;",
            ">;>;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_0
    if-eqz p1, :cond_15

    if-eqz p2, :cond_15

    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_8

    :cond_1
    nop

    nop

    nop

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move-object v2, v1

    move-object v3, v2

    move-object v4, v3

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, "update/update2.rpf"

    const/16 v7, 0x2f

    const/16 v8, 0x5c

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_2

    goto :goto_0

    :cond_2
    invoke-virtual {v9, v8, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    :goto_1
    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_3

    const/4 v8, 0x1

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_3
    const-string v8, "update/update.rpf"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    goto :goto_2

    :cond_4
    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/util/Map;

    move-object v3, v9

    :cond_5
    :goto_2
    goto :goto_0

    :cond_6
    if-eqz v2, :cond_14

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    goto/16 :goto_7

    :cond_7
    invoke-static {p1, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v5

    if-nez v5, :cond_8

    goto/16 :goto_6

    :cond_8
    if-eqz v3, :cond_9

    goto :goto_3

    :cond_9
    invoke-static {p1, v0, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_3
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    if-eqz v4, :cond_b

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_a

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v6

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {p1, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_a
    goto :goto_4

    :cond_b
    new-instance v5, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_c

    goto :goto_5

    :cond_c
    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "dlclist.xml"

    invoke-virtual {v9, v10}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_d

    goto :goto_5

    :cond_d
    invoke-interface {p1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_e

    goto :goto_5

    :cond_e
    invoke-static {p0, v1, v0, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findPathInRpfFlex(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_11

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_11

    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {p1, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_f

    goto :goto_5

    :cond_f
    if-nez v4, :cond_10

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-interface {p2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_10
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;

    invoke-interface {v4, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {p1, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_11
    goto :goto_5

    :cond_12
    return-void

    :cond_13
    :goto_6
    return-void

    :cond_14
    :goto_7
    return-void

    :cond_15
    :goto_8
    return-void
.end method

.method private static naturalCompareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I
    .locals 13

    nop

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v0, :cond_5

    if-ge v3, v1, :cond_5

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v4

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v5

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-static {v5}, Ljava/lang/Character;->isDigit(C)Z

    move-result v6

    if-eqz v6, :cond_3

    const-wide/16 v4, 0x0

    move-wide v6, v4

    :goto_1
    const-wide/16 v8, 0xa

    if-ge v2, v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isDigit(C)Z

    move-result v10

    if-eqz v10, :cond_0

    mul-long/2addr v6, v8

    add-int/lit8 v8, v2, 0x1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    add-int/lit8 v2, v2, -0x30

    int-to-long v9, v2

    add-long/2addr v6, v9

    move v2, v8

    goto :goto_1

    :cond_0
    :goto_2
    if-ge v3, v1, :cond_1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isDigit(C)Z

    move-result v10

    if-eqz v10, :cond_1

    mul-long/2addr v4, v8

    add-int/lit8 v10, v3, 0x1

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v3

    add-int/lit8 v3, v3, -0x30

    int-to-long v11, v3

    add-long/2addr v4, v11

    move v3, v10

    goto :goto_2

    :cond_1
    cmp-long v8, v6, v4

    if-eqz v8, :cond_2

    invoke-static {v6, v7, v4, v5}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0

    :cond_2
    goto :goto_3

    :cond_3
    if-eq v4, v5, :cond_4

    invoke-static {v4, v5}, Ljava/lang/Character;->compare(CC)I

    move-result p0

    return p0

    :cond_4
    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v3, v3, 0x1

    :goto_3
    goto :goto_0

    :cond_5
    sub-int/2addr v0, v2

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method public static normalize7zArchivePath(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v1, "/"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v0

    :cond_2
    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-direct {v3, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length p0, v1

    const/4 v4, 0x0

    :goto_1
    if-ge v4, p0, :cond_7

    aget-object v5, v1, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    const-string v6, "."

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    goto :goto_2

    :cond_3
    const-string v6, ".."

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    return-object v0

    :cond_4
    const/16 v6, 0x3a

    const/16 v7, 0x5f

    invoke-virtual {v5, v6, v7}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_5

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_5
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_7
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result p0

    if-lez p0, :cond_8

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_8
    return-object v0
.end method

.method private static normalizeKnownStockPedFolder(Ljava/lang/String;Z)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v8, "p_franklin_02"

    const-string v9, "p_trevor_02"

    const-string v2, "player_zero"

    const-string v3, "player_one"

    const-string v4, "player_two"

    const-string v5, "mp_m_freemode_01"

    const-string v6, "mp_f_freemode_01"

    const-string v7, "p_michael_02"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const-string v4, "_p"

    const/16 v5, 0x8

    if-ge v3, v5, :cond_c

    aget-object v5, v1, v3

    invoke-virtual {p0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_2

    if-eqz p1, :cond_1

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    return-object v5

    :cond_2
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    invoke-virtual {p0, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {p0, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x5f

    const/16 v8, 0x28

    const/16 v9, 0x20

    if-eq v6, v7, :cond_4

    if-eq v6, v9, :cond_4

    const/16 v7, 0x2d

    if-eq v6, v7, :cond_4

    if-eq v6, v8, :cond_4

    const/16 v7, 0x2e

    if-ne v6, v7, :cond_b

    :cond_4
    const-string v0, "mp_m_freemode_01"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "_p_"

    if-nez v0, :cond_5

    const-string v0, "mp_f_freemode_01"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_5
    invoke-virtual {p0, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_7

    invoke-virtual {p0, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_7

    const-string v0, "_mp_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "_male_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "_female_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_7

    :cond_6
    return-object p0

    :cond_7
    if-nez p1, :cond_8

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_8

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_9

    :cond_8
    const/4 v2, 0x1

    :cond_9
    if-eqz v2, :cond_a

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_a
    return-object v5

    :cond_b
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_c
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isValidPedFolderToken(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    const-string v1, "a_c_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "a_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "a_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "cs_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "csb_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "g_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "g_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "hc_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "ig_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "mp_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "mp_g_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "mp_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "mp_s_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "s_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "s_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "slod_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "u_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    const-string v1, "u_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    :cond_d
    if-eqz p1, :cond_e

    invoke-virtual {p0, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_e

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    return-object p0

    :cond_f
    return-object v0

    :cond_10
    :goto_1
    return-object v0
.end method

.method private static normalizeOivRelPath(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    const/16 v1, 0x5c

    const/16 v2, 0x2f

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v1, "//"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "/"

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    :goto_1
    const-string v1, "/./"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {p0, v1, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_2
    :goto_2
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_6

    const-string v1, "./"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_5

    :cond_3
    :goto_3
    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    sub-int/2addr v1, v2

    const/4 v4, 0x0

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_3

    :cond_4
    const-string v1, "."

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_4

    :cond_5
    move-object v0, p0

    :goto_4
    return-object v0

    :cond_6
    :goto_5
    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-virtual {p0, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_7
    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2
.end method

.method private static normalizeZipEntryForOivCheck(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "./"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    :cond_0
    :goto_1
    const-string v1, "//"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_3
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0
.end method

.method private static packDirToZip(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;[B[I)V
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_a

    aget-object v3, p0, v2

    if-nez v3, :cond_1

    move-object v5, p2

    move-object p2, p3

    move-object v7, p4

    move-object v8, p5

    goto/16 :goto_6

    :cond_1
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v5

    const-string v6, "/"

    if-eqz v5, :cond_4

    const-string v5, "__MACOSX"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v5, p2

    move-object p2, p3

    move-object v7, p4

    move-object v8, p5

    goto/16 :goto_6

    :cond_2
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_3

    goto :goto_1

    :cond_3
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_1
    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v8, p5

    invoke-static/range {v3 .. v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->packDirToZip(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;[B[I)V

    move-object p2, v6

    goto/16 :goto_6

    :cond_4
    move-object v5, p2

    move-object p2, p3

    move-object v7, p4

    move-object v8, p5

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p3

    if-eqz p3, :cond_9

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_5

    goto :goto_6

    :cond_5
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_6

    const-string p3, "assembly.xml"

    invoke-virtual {p3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_6

    goto :goto_3

    :cond_6
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_7

    goto :goto_2

    :cond_7
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    move-object p3, v4

    :goto_3
    new-instance p4, Ljava/util/zip/ZipEntry;

    invoke-direct {p4, p3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    new-instance p3, Ljava/io/FileInputStream;

    invoke-direct {p3, v3}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    :goto_4
    :try_start_0
    invoke-virtual {p3, v7}, Ljava/io/FileInputStream;->read([B)I

    move-result p4

    if-lez p4, :cond_8

    invoke-virtual {p2, v7, v1, p4}, Ljava/util/zip/ZipOutputStream;->write([BII)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_4

    :cond_8
    invoke-virtual {p3}, Ljava/io/FileInputStream;->close()V

    invoke-virtual {p2}, Ljava/util/zip/ZipOutputStream;->closeEntry()V

    aget p3, v8, v1

    add-int/lit8 p3, p3, 0x1

    aput p3, v8, v1

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    invoke-virtual {p3}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_5
    throw p0

    :cond_9
    :goto_6
    add-int/lit8 v2, v2, 0x1

    move-object p3, p2

    move-object p2, v5

    move-object p4, v7

    move-object p5, v8

    goto/16 :goto_0

    :cond_a
    return-void
.end method

.method public static patchTextOpenIv(Ljava/lang/String;Lorg/w3c/dom/Element;)Ljava/lang/String;
    .locals 13

    if-eqz p0, :cond_12

    if-nez p1, :cond_0

    goto/16 :goto_7

    :cond_0
    const-string v0, "\r\n"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "\n"

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move-object v0, v2

    :goto_0
    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_3

    const-string v3, "\\r?\\n"

    const/4 v6, -0x1

    invoke-virtual {p0, v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v3

    if-eqz v1, :cond_2

    array-length v6, v3

    if-lez v6, :cond_2

    array-length v6, v3

    sub-int/2addr v6, v5

    aget-object v6, v3, v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    array-length v6, v3

    sub-int/2addr v6, v5

    goto :goto_1

    :cond_2
    array-length v6, v3

    :goto_1
    move v7, v4

    :goto_2
    if-ge v7, v6, :cond_3

    aget-object v8, v3, v7

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    :cond_3
    nop

    invoke-interface {p1}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object p1

    move v3, v4

    move v6, v3

    :goto_3
    invoke-interface {p1}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v7

    if-ge v3, v7, :cond_d

    invoke-interface {p1, v3}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v7

    invoke-interface {v7}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v8

    if-eq v8, v5, :cond_4

    goto/16 :goto_5

    :cond_4
    check-cast v7, Lorg/w3c/dom/Element;

    invoke-interface {v7}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v8

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object v9

    if-nez v9, :cond_5

    const-string v9, ""

    :cond_5
    invoke-static {v9}, Lcom/thegwchr/fuzzy/ModsRpf7;->adaptTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "line"

    invoke-interface {v7, v10}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "condition"

    invoke-interface {v7, v11}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v11, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "where"

    invoke-interface {v7, v12}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const-string v12, "add"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v2, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v6, v5

    goto :goto_5

    :cond_6
    const-string v12, "insert"

    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_9

    invoke-static {v2, v10, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findMatchingTextLine(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)I

    move-result v8

    if-ltz v8, :cond_8

    const-string v6, "before"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_4

    :cond_7
    add-int/lit8 v8, v8, 0x1

    :goto_4
    invoke-interface {v2, v8, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    move v6, v5

    :cond_8
    goto :goto_5

    :cond_9
    const-string v7, "delete"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-static {v2, v10, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findMatchingTextLine(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_a

    invoke-interface {v2, v7}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    move v6, v5

    :cond_a
    goto :goto_5

    :cond_b
    const-string v7, "replace"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-static {v2, v10, v11}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findMatchingTextLine(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-ltz v7, :cond_c

    invoke-interface {v2, v7, v9}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v6, v5

    :cond_c
    :goto_5
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_3

    :cond_d
    if-nez v6, :cond_e

    return-object p0

    :cond_e
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit16 p0, p0, 0x100

    invoke-direct {p1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    nop

    :goto_6
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p0

    if-ge v4, p0, :cond_10

    if-lez v4, :cond_f

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_f
    invoke-interface {v2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_10
    if-eqz v1, :cond_11

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_11

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_11
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_7
    return-object p0
.end method

.method public static patchXmlWithXPath(Ljava/lang/String;Lorg/w3c/dom/Element;)Ljava/lang/String;
    .locals 18

    const-string v1, "first"

    if-eqz p0, :cond_1b

    if-nez p1, :cond_0

    goto/16 :goto_d

    :cond_0
    :try_start_0
    invoke-static {}, Ljavax/xml/parsers/DocumentBuilderFactory;->newInstance()Ljavax/xml/parsers/DocumentBuilderFactory;

    move-result-object v3

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Ljavax/xml/parsers/DocumentBuilderFactory;->setNamespaceAware(Z)V

    invoke-virtual {v3, v4}, Ljavax/xml/parsers/DocumentBuilderFactory;->setExpandEntityReferences(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    const/4 v5, 0x1

    :try_start_1
    const-string v0, "http://apache.org/xml/features/disallow-doctype-decl"

    invoke-virtual {v3, v0, v5}, Ljavax/xml/parsers/DocumentBuilderFactory;->setFeature(Ljava/lang/String;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    :goto_0
    :try_start_2
    invoke-virtual {v3}, Ljavax/xml/parsers/DocumentBuilderFactory;->newDocumentBuilder()Ljavax/xml/parsers/DocumentBuilder;

    move-result-object v0

    move-object/from16 v3, p0

    :goto_1
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v3, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const v7, 0xfeff

    if-ne v6, v7, :cond_1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_1
    new-instance v6, Lorg/xml/sax/InputSource;

    new-instance v7, Ljava/io/StringReader;

    invoke-direct {v7, v3}, Ljava/io/StringReader;-><init>(Ljava/lang/String;)V

    invoke-direct {v6, v7}, Lorg/xml/sax/InputSource;-><init>(Ljava/io/Reader;)V

    invoke-virtual {v0, v6}, Ljavax/xml/parsers/DocumentBuilder;->parse(Lorg/xml/sax/InputSource;)Lorg/w3c/dom/Document;

    move-result-object v0

    invoke-static {}, Ljavax/xml/xpath/XPathFactory;->newInstance()Ljavax/xml/xpath/XPathFactory;

    move-result-object v3

    invoke-virtual {v3}, Ljavax/xml/xpath/XPathFactory;->newXPath()Ljavax/xml/xpath/XPath;

    move-result-object v3

    nop

    invoke-interface/range {p1 .. p1}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v6

    move v7, v4

    move v8, v7

    :goto_2
    invoke-interface {v6}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v9

    if-ge v7, v9, :cond_19

    invoke-interface {v6, v7}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v9

    invoke-interface {v9}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v10

    if-eq v10, v5, :cond_2

    move v15, v5

    const/16 v17, 0x0

    goto/16 :goto_b

    :cond_2
    check-cast v9, Lorg/w3c/dom/Element;

    invoke-interface {v9}, Lorg/w3c/dom/Element;->getTagName()Ljava/lang/String;

    move-result-object v10

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "xpath"

    invoke-interface {v9, v11}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_18

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_3

    move v15, v5

    const/16 v17, 0x0

    goto/16 :goto_b

    :cond_3
    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    sget-object v12, Ljavax/xml/xpath/XPathConstants;->NODESET:Ljavax/xml/namespace/QName;

    invoke-interface {v3, v11, v0, v12}, Ljavax/xml/xpath/XPath;->evaluate(Ljava/lang/String;Ljava/lang/Object;Ljavax/xml/namespace/QName;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lorg/w3c/dom/NodeList;

    if-eqz v11, :cond_17

    invoke-interface {v11}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v12

    if-nez v12, :cond_4

    move v15, v5

    const/16 v17, 0x0

    goto/16 :goto_b

    :cond_4
    const-string v12, "remove"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_7

    invoke-interface {v11}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v9

    sub-int/2addr v9, v5

    :goto_3
    if-ltz v9, :cond_6

    invoke-interface {v11, v9}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v10}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v12

    if-eqz v12, :cond_5

    invoke-interface {v12, v10}, Lorg/w3c/dom/Node;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    move v8, v5

    :cond_5
    add-int/lit8 v9, v9, -0x1

    goto :goto_3

    :cond_6
    move v15, v5

    const/16 v17, 0x0

    goto/16 :goto_b

    :cond_7
    const-string v12, "add"

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_f

    const-string v10, "append"

    invoke-interface {v9, v10}, Lorg/w3c/dom/Element;->getAttribute(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    move v12, v4

    :goto_4
    invoke-interface {v11}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v13

    if-ge v12, v13, :cond_e

    invoke-interface {v11, v12}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v14

    nop

    nop

    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_8

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getFirstChild()Lorg/w3c/dom/Node;

    move-result-object v15

    move/from16 v16, v4

    goto :goto_5

    :cond_8
    const-string v15, "before"

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_9

    if-eqz v14, :cond_9

    nop

    move/from16 v16, v5

    move-object v15, v13

    goto :goto_5

    :cond_9
    const-string v15, "after"

    invoke-virtual {v15, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    if-eqz v15, :cond_a

    if-eqz v14, :cond_a

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getNextSibling()Lorg/w3c/dom/Node;

    move-result-object v15
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move/from16 v16, v5

    goto :goto_5

    :cond_a
    move/from16 v16, v4

    const/4 v15, 0x0

    :goto_5
    const/16 v17, 0x0

    :try_start_3
    invoke-interface {v9}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v2

    nop

    :goto_6
    invoke-interface {v2}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v5

    if-ge v4, v5, :cond_d

    invoke-interface {v2, v4}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    const/4 v8, 0x1

    invoke-interface {v0, v5, v8}, Lorg/w3c/dom/Document;->importNode(Lorg/w3c/dom/Node;Z)Lorg/w3c/dom/Node;

    move-result-object v5

    if-eqz v16, :cond_b

    invoke-interface {v14, v5, v15}, Lorg/w3c/dom/Node;->insertBefore(Lorg/w3c/dom/Node;Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_7

    :cond_b
    invoke-virtual {v1, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_c

    if-eqz v15, :cond_c

    invoke-interface {v13, v5, v15}, Lorg/w3c/dom/Node;->insertBefore(Lorg/w3c/dom/Node;Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    goto :goto_7

    :cond_c
    invoke-interface {v13, v5}, Lorg/w3c/dom/Node;->appendChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    :goto_7
    nop

    add-int/lit8 v4, v4, 0x1

    const/4 v5, 0x1

    const/4 v8, 0x1

    goto :goto_6

    :cond_d
    add-int/lit8 v12, v12, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x1

    goto :goto_4

    :cond_e
    const/16 v17, 0x0

    const/4 v15, 0x1

    goto/16 :goto_b

    :cond_f
    const/16 v17, 0x0

    const-string v2, "replace"

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    const/4 v2, 0x0

    :goto_8
    invoke-interface {v11}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v4

    if-ge v2, v4, :cond_15

    invoke-interface {v11, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v4

    invoke-interface {v4}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v5

    const/4 v10, 0x2

    if-ne v5, v10, :cond_10

    invoke-interface {v9}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lorg/w3c/dom/Node;->setNodeValue(Ljava/lang/String;)V

    nop

    const/4 v8, 0x1

    const/4 v15, 0x1

    goto :goto_a

    :cond_10
    invoke-interface {v4}, Lorg/w3c/dom/Node;->getParentNode()Lorg/w3c/dom/Node;

    move-result-object v5

    if-nez v5, :cond_11

    const/4 v15, 0x1

    goto :goto_a

    :cond_11
    invoke-interface {v9}, Lorg/w3c/dom/Element;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object v8

    nop

    const/4 v10, 0x0

    const/4 v12, 0x0

    :goto_9
    invoke-interface {v8}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v13

    if-ge v12, v13, :cond_13

    invoke-interface {v8, v12}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v13

    invoke-interface {v13}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v14

    const/4 v15, 0x1

    if-ne v14, v15, :cond_12

    invoke-interface {v0, v13, v15}, Lorg/w3c/dom/Document;->importNode(Lorg/w3c/dom/Node;Z)Lorg/w3c/dom/Node;

    move-result-object v10

    invoke-interface {v5, v10, v4}, Lorg/w3c/dom/Node;->insertBefore(Lorg/w3c/dom/Node;Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    move v10, v15

    :cond_12
    add-int/lit8 v12, v12, 0x1

    goto :goto_9

    :cond_13
    const/4 v15, 0x1

    if-eqz v10, :cond_14

    invoke-interface {v5, v4}, Lorg/w3c/dom/Node;->removeChild(Lorg/w3c/dom/Node;)Lorg/w3c/dom/Node;

    move v8, v15

    goto :goto_a

    :cond_14
    invoke-interface {v9}, Lorg/w3c/dom/Element;->getTextContent()Ljava/lang/String;

    move-result-object v5

    invoke-interface {v4, v5}, Lorg/w3c/dom/Node;->setTextContent(Ljava/lang/String;)V

    move v8, v15

    :goto_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_15
    const/4 v15, 0x1

    goto :goto_b

    :cond_16
    const/4 v15, 0x1

    goto :goto_b

    :cond_17
    move v15, v5

    const/16 v17, 0x0

    goto :goto_b

    :cond_18
    move v15, v5

    const/16 v17, 0x0

    :goto_b
    add-int/lit8 v7, v7, 0x1

    move v5, v15

    const/4 v4, 0x0

    goto/16 :goto_2

    :cond_19
    const/16 v17, 0x0

    if-nez v8, :cond_1a

    return-object p0

    :cond_1a
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual/range {p0 .. p0}, Ljava/lang/String;->length()I

    move-result v2

    add-int/lit16 v2, v2, 0x200

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v2, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Lorg/w3c/dom/Document;->getDocumentElement()Lorg/w3c/dom/Element;

    move-result-object v0

    invoke-static {v0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->serializeNodeEscaped(Lorg/w3c/dom/Node;Ljava/lang/StringBuilder;)V

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsRpf7;->adaptTextString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    return-object v0

    :catchall_1
    move-exception v0

    goto :goto_c

    :catchall_2
    move-exception v0

    const/16 v17, 0x0

    :goto_c
    return-object v17

    :cond_1b
    :goto_d
    return-object p0
.end method

.method public static planSelectedOivEntries(Lcom/thegwchr/fuzzy/ModsEngine;Landroid/content/Context;Ljava/util/List;Lcom/thegwchr/fuzzy/ModsEngine$ArchiveReader;Ljava/lang/String;Ljava/io/File;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/thegwchr/fuzzy/ModsEngine;",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveReader;",
            "Ljava/lang/String;",
            "Ljava/io/File;",
            "Ljava/io/File;",
            "Ljava/util/concurrent/atomic/AtomicBoolean;",
            ")",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p4

    invoke-static/range {p2 .. p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->selectOivEntriesToInstall(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    nop

    nop

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    const/4 v0, 0x0

    const/4 v6, 0x0

    move v7, v6

    move-object v6, v0

    :goto_0
    if-ge v7, v5, :cond_b

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v8, v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const/4 v8, 0x1

    if-ne v5, v8, :cond_0

    move-object/from16 v11, p5

    move-object v13, v11

    goto :goto_1

    :cond_0
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, "oiv_part_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    move-object/from16 v11, p5

    invoke-direct {v9, v11, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    move-object v13, v9

    :goto_1
    invoke-virtual {v13}, Ljava/io/File;->exists()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-virtual {v13}, Ljava/io/File;->mkdirs()Z

    :cond_1
    new-instance v9, Ljava/io/File;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "nested_pkg_"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v14, ".oiv"

    invoke-virtual {v10, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v9, v13, v10}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget v0, v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->index:I

    move-object/from16 v10, p3

    invoke-interface {v10, v0, v9}, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveReader;->materialize(ILjava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v1, :cond_3

    const-string v9, ")"

    const-string v14, "ModsRpf7: parsing OpenIV package ("

    if-le v5, v8, :cond_2

    add-int/lit8 v15, v7, 0x1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, "/"

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v14, ": "

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    goto :goto_2

    :cond_2
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Lcom/thegwchr/fuzzy/ModsEngine;->appendLog(Ljava/lang/String;)V

    :cond_3
    :goto_2
    const/4 v10, 0x0

    move-object/from16 v9, p1

    move-object/from16 v14, p6

    move-object/from16 v15, p7

    move-object v11, v0

    invoke-static/range {v9 .. v15}, Lcom/thegwchr/fuzzy/ModsOiv;->parseAndPlan(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;)Lcom/thegwchr/fuzzy/ModsOiv$OivPlan;

    move-result-object v8

    :try_start_0
    invoke-virtual {v11}, Ljava/io/File;->delete()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    move-exception v0

    :goto_3
    if-nez v6, :cond_5

    const/4 v6, 0x1

    iget-object v0, v8, Lcom/thegwchr/fuzzy/ModsOiv$OivPlan;->modName:Ljava/lang/String;

    if-le v5, v6, :cond_4

    invoke-static {v0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->stripMultiPartSuffix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_4
    new-instance v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;

    const-string v9, "oiv"

    invoke-direct {v6, v0, v9}, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    iget-object v0, v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;->stagedFiles:Ljava/util/Map;

    iget-object v9, v8, Lcom/thegwchr/fuzzy/ModsOiv$OivPlan;->stagedFiles:Ljava/util/Map;

    invoke-interface {v0, v9}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    iget-object v0, v8, Lcom/thegwchr/fuzzy/ModsOiv$OivPlan;->dlcPackNames:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_6

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_6

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-interface {v4, v10}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    iget-object v10, v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;->dlcPackNames:Ljava/util/List;

    invoke-interface {v10, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    goto :goto_4

    :cond_7
    iget-object v0, v8, Lcom/thegwchr/fuzzy/ModsOiv$OivPlan;->rpfPatches:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map$Entry;

    iget-object v10, v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;->rpfPatches:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    invoke-interface {v10, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map;

    if-nez v10, :cond_8

    new-instance v10, Ljava/util/LinkedHashMap;

    invoke-direct {v10}, Ljava/util/LinkedHashMap;-><init>()V

    iget-object v11, v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;->rpfPatches:Ljava/util/Map;

    invoke-interface {v9}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-interface {v11, v12, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v11

    if-eqz v11, :cond_9

    invoke-interface {v9}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/Map;

    invoke-interface {v10, v9}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    :cond_9
    goto :goto_5

    :cond_a
    iget-object v0, v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;->skippedWarnings:Ljava/util/List;

    iget-object v8, v8, Lcom/thegwchr/fuzzy/ModsOiv$OivPlan;->skippedWarnings:Ljava/util/List;

    invoke-interface {v0, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_b
    iget-object v0, v6, Lcom/thegwchr/fuzzy/ModsEngine$ArchivePlan;->rpfPatches:Ljava/util/Map;

    move-object/from16 v9, p1

    move-object/from16 v14, p6

    invoke-static {v9, v14, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->mirrorUpdate2Patches(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-object v6

    :cond_c
    new-instance v0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string v1, "no installable OpenIV (.oiv) package found"

    invoke-direct {v0, v2, v1}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw v0
.end method

.method private static promoteToOivName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, ".oiv"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p0

    :cond_0
    const-string v1, ".zip"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static putLeInt([BII)V
    .locals 2

    and-int/lit16 v0, p2, 0xff

    int-to-byte v0, v0

    aput-byte v0, p0, p1

    add-int/lit8 v0, p1, 0x1

    ushr-int/lit8 v1, p2, 0x8

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 v0, p1, 0x2

    ushr-int/lit8 v1, p2, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-byte v1, v1

    aput-byte v1, p0, v0

    add-int/lit8 p1, p1, 0x3

    ushr-int/lit8 p2, p2, 0x18

    and-int/lit16 p2, p2, 0xff

    int-to-byte p2, p2

    aput-byte p2, p0, p1

    return-void
.end method

.method private static rawDeflate([B)[B
    .locals 4

    new-instance v0, Ljava/util/zip/Deflater;

    const/4 v1, -0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Ljava/util/zip/Deflater;-><init>(IZ)V

    :try_start_0
    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->setInput([B)V

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finish()V

    new-instance v1, Ljava/io/ByteArrayOutputStream;

    array-length p0, p0

    div-int/lit8 p0, p0, 0x2

    const/16 v2, 0x100

    invoke-static {v2, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p0, 0x2000

    new-array p0, p0, [B

    :goto_0
    invoke-virtual {v0}, Ljava/util/zip/Deflater;->finished()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v0, p0}, Ljava/util/zip/Deflater;->deflate([B)I

    move-result v2

    if-gtz v2, :cond_0

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    :cond_1
    :goto_1
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    return-object p0

    :catchall_0
    move-exception p0

    invoke-virtual {v0}, Ljava/util/zip/Deflater;->end()V

    throw p0
.end method

.method private static readAsciiCString([BI)Ljava/lang/String;
    .locals 3

    if-eqz p0, :cond_2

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

    sget-object v2, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, p1, v0, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v1

    :cond_2
    :goto_1
    const-string p0, ""

    return-object p0
.end method

.method private static readFileBytes(Ljava/io/File;)[B
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    long-to-int v0, v0

    new-array v1, v0, [B

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/4 p0, 0x0

    :try_start_0
    invoke-static {v2, v1, p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result p0

    if-ge p0, v0, :cond_0

    invoke-static {v1, p0}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object p0

    :cond_0
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object v1

    :catchall_0
    move-exception p0

    :try_start_1
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
.end method

.method private static readFully(Ljava/io/FileInputStream;[BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    add-int v1, p2, v0

    sub-int v2, p3, v0

    invoke-virtual {p0, p1, v1, v2}, Ljava/io/FileInputStream;->read([BII)I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
.end method

.method private static readFullyRaf(Ljava/io/RandomAccessFile;[BII)I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_1

    add-int v1, p2, v0

    sub-int v2, p3, v0

    invoke-virtual {p0, p1, v1, v2}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v1

    if-gez v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/2addr v0, v1

    goto :goto_0

    :cond_1
    :goto_1
    return v0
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

.method private static relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const-string v0, "/"

    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x2f

    const/16 v2, 0x5c

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {p1, p0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception p0

    :cond_1
    nop

    return-object p2
.end method

.method public static repackUnpackedOivToTempZip(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .locals 8

    const/4 v1, 0x0

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findUnpackedOivRootDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    nop

    if-nez p1, :cond_2

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-nez p1, :cond_2

    new-instance p1, Ljava/io/File;

    const-string p0, "java.io.tmpdir"

    invoke-static {p0}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :cond_2
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result p0

    if-nez p0, :cond_3

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    :cond_3
    new-instance p0, Ljava/io/File;

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "unpacked_oiv_"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, ".oiv"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->canonicalPathOf(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    const/high16 p1, 0x10000

    new-array v6, p1, [B

    const/4 p1, 0x0

    filled-new-array {p1}, [I

    move-result-object v7

    :try_start_0
    new-instance v5, Ljava/util/zip/ZipOutputStream;

    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v5, v0}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    :try_start_1
    invoke-virtual {v5, p1}, Ljava/util/zip/ZipOutputStream;->setLevel(I)V

    const-string v3, ""

    invoke-static/range {v2 .. v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->packDirToZip(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/util/zip/ZipOutputStream;[B[I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    nop

    aget p1, v7, p1

    if-lez p1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x16

    cmp-long p1, v2, v4

    if-gtz p1, :cond_4

    goto :goto_0

    :cond_4
    return-object p0

    :cond_5
    :goto_0
    :try_start_3
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    :goto_1
    return-object v1

    :catchall_1
    move-exception v0

    move-object p1, v0

    :try_start_4
    invoke-virtual {v5}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_2

    :catchall_2
    move-exception v0

    :try_start_5
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_3

    :catchall_3
    move-exception v0

    :try_start_6
    invoke-virtual {p0}, Ljava/io/File;->delete()Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_4

    goto :goto_3

    :catchall_4
    move-exception v0

    :goto_3
    return-object v1

    :cond_6
    :goto_4
    return-object v1
.end method

.method public static resolveDirectPatchTarget(Ljava/io/File;Ljava/lang/String;)Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;
    .locals 9

    const/4 v0, 0x0

    if-eqz p0, :cond_b

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->adaptOivGamePath(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "update/update.rpf"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "update/x64/dlcpacks/"

    const-string v4, "update/android/dlcpacks/"

    const-string v5, "x64/audio/"

    const-string v6, "android/audio/"

    if-nez v2, :cond_3

    const-string v2, "update/update2.rpf"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "common.rpf"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    const-string v2, "^(?:android|x64)[a-w]\\.rpf$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    const/4 v2, 0x1

    :goto_1
    if-nez v2, :cond_4

    return-object v0

    :cond_4
    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_5

    new-instance v0, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;

    invoke-static {p0, v2, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, v2}, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;-><init>(Ljava/lang/String;Ljava/io/File;)V

    return-object v0

    :cond_5
    const-string v2, "^android[a-w]\\.rpf$"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x7

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "x64"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_6

    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_6

    new-instance p1, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;

    invoke-static {p0, v7, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v7}, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;-><init>(Ljava/lang/String;Ljava/io/File;)V

    return-object p1

    :cond_6
    invoke-virtual {v1, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_8

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_8

    new-instance p1, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;

    invoke-static {p0, v5, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v5}, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;-><init>(Ljava/lang/String;Ljava/io/File;)V

    return-object p1

    :cond_7
    invoke-virtual {v1, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    if-eqz v5, :cond_9

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v6

    if-eqz v6, :cond_9

    new-instance p1, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;

    invoke-static {p0, v5, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0, v5}, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;-><init>(Ljava/lang/String;Ljava/io/File;)V

    return-object p1

    :cond_8
    nop

    :cond_9
    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->findFileCaseInsensitive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_a

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_a

    new-instance v0, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;

    invoke-static {p0, v1, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->relPathUnder(Ljava/io/File;Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, v1}, Lcom/thegwchr/fuzzy/ModsOiv$ResolvedTargetRpf;-><init>(Ljava/lang/String;Ljava/io/File;)V

    return-object v0

    :cond_a
    return-object v0

    :cond_b
    :goto_2
    return-object v0
.end method

.method public static selectOivEntriesToInstall(Ljava/util/List;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;"
        }
    .end annotation

    if-eqz p0, :cond_13

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    :cond_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    if-eqz v4, :cond_2

    iget-object v5, v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    if-nez v5, :cond_3

    goto :goto_0

    :cond_3
    iget-object v5, v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isDeprioritizedOivPath(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    goto :goto_0

    :cond_5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0, p0}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    :cond_6
    nop

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const v3, 0x7fffffff

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/16 v5, 0x2f

    if-eqz v4, :cond_8

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v4, v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v4, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->countChar(Ljava/lang/String;C)I

    move-result v4

    if-ge v4, v3, :cond_7

    move v3, v4

    :cond_7
    goto :goto_1

    :cond_8
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v6, v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v6, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->countChar(Ljava/lang/String;C)I

    move-result v6

    if-ne v6, v3, :cond_9

    invoke-interface {p0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    goto :goto_2

    :cond_a
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    if-ne v0, v2, :cond_b

    return-object p0

    :cond_b
    nop

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v3, v1

    :goto_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v4, v4, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->extractPartNumber(Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_c

    add-int/lit8 v3, v3, 0x1

    :cond_c
    goto :goto_3

    :cond_d
    const/4 v0, 0x2

    if-ge v3, v0, :cond_12

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->shareCommonStemWithTrailingDigits(Ljava/util/List;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_5

    :cond_e
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    nop

    :goto_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_11

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v3, v1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->naturalCompareIgnoreCase(Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-gtz v3, :cond_f

    if-nez v3, :cond_10

    iget-wide v3, v1, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->size:J

    iget-wide v5, v0, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->size:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_10

    :cond_f
    move-object v0, v1

    :cond_10
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_11
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_12
    :goto_5
    new-instance v0, Lcom/thegwchr/fuzzy/ModsFormatHelper$5;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper$5;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0

    :cond_13
    :goto_6
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method private static serializeNodeEscaped(Lorg/w3c/dom/Node;Ljava/lang/StringBuilder;)V
    .locals 8

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeType()S

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->appendXmlEscaped(Ljava/lang/StringBuilder;Ljava/lang/String;Z)V

    goto/16 :goto_3

    :cond_1
    const/4 v1, 0x4

    if-ne v0, v1, :cond_2

    const-string v0, "<![CDATA["

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "]]>"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_2
    const/16 v1, 0x8

    if-ne v0, v1, :cond_3

    const-string v0, "<!--"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, "-->"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_3

    :cond_3
    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v0

    const/16 v3, 0x3c

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Lorg/w3c/dom/Node;->getAttributes()Lorg/w3c/dom/NamedNodeMap;

    move-result-object v3

    if-eqz v3, :cond_4

    move v4, v2

    :goto_0
    invoke-interface {v3}, Lorg/w3c/dom/NamedNodeMap;->getLength()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-interface {v3, v4}, Lorg/w3c/dom/NamedNodeMap;->item(I)Lorg/w3c/dom/Node;

    move-result-object v5

    const/16 v6, 0x20

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getNodeName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "=\""

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v5}, Lorg/w3c/dom/Node;->getNodeValue()Ljava/lang/String;

    move-result-object v5

    invoke-static {p1, v5, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->appendXmlEscaped(Ljava/lang/StringBuilder;Ljava/lang/String;Z)V

    const/16 v5, 0x22

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    invoke-interface {p0}, Lorg/w3c/dom/Node;->getChildNodes()Lorg/w3c/dom/NodeList;

    move-result-object p0

    if-eqz p0, :cond_7

    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v1

    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    const/16 v1, 0x3e

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    nop

    :goto_1
    invoke-interface {p0}, Lorg/w3c/dom/NodeList;->getLength()I

    move-result v3

    if-ge v2, v3, :cond_6

    invoke-interface {p0, v2}, Lorg/w3c/dom/NodeList;->item(I)Lorg/w3c/dom/Node;

    move-result-object v3

    invoke-static {v3, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->serializeNodeEscaped(Lorg/w3c/dom/Node;Ljava/lang/StringBuilder;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_6
    const-string p0, "</"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_3

    :cond_7
    :goto_2
    const-string p0, " />"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_8
    :goto_3
    return-void
.end method

.method public static setAppContext(Landroid/content/Context;)V
    .locals 1

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_0

    move-object p0, v0

    :cond_0
    sput-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_1
    return-void
.end method

.method private static shareCommonStemWithTrailingDigits(Ljava/util/List;)Z
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_0

    return v1

    :cond_0
    nop

    new-instance v0, Ljava/util/HashSet;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    mul-int/2addr v3, v2

    invoke-direct {v0, v3}, Ljava/util/HashSet;-><init>(I)V

    nop

    nop

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    const v5, 0x7fffffff

    const/high16 v6, -0x80000000

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x1

    if-eqz v7, :cond_c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;

    iget-object v7, v7, Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;->normPath:Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    sget-object v9, Lcom/thegwchr/fuzzy/ModsFormatHelper;->TRAILING_NUM_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    invoke-virtual {v7}, Ljava/util/regex/Matcher;->matches()Z

    move-result v9

    if-nez v9, :cond_1

    return v1

    :cond_1
    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-ge v9, v2, :cond_2

    return v1

    :cond_2
    const-string v9, "."

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v2

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-eqz v9, :cond_3

    return v1

    :cond_3
    const-string v9, "v"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    sub-int/2addr v9, v2

    invoke-virtual {v8, v9}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->isLetterOrDigit(C)Z

    move-result v9

    if-nez v9, :cond_4

    return v1

    :cond_4
    const-string v9, "ver"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_b

    const-string v9, "ver."

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_b

    const-string v9, "ver_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_b

    const-string v9, "ver "

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_2

    :cond_5
    :try_start_0
    invoke-virtual {v7, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v7
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    nop

    if-nez v4, :cond_6

    move-object v4, v8

    goto :goto_1

    :cond_6
    invoke-virtual {v4, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    return v1

    :cond_7
    :goto_1
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_8

    return v1

    :cond_8
    if-ge v7, v5, :cond_9

    move v5, v7

    :cond_9
    if-le v7, v6, :cond_a

    move v6, v7

    :cond_a
    goto/16 :goto_0

    :catch_0
    move-exception p0

    return v1

    :cond_b
    :goto_2
    return v1

    :cond_c
    if-ltz v5, :cond_d

    if-gt v5, v8, :cond_d

    sub-int/2addr v6, v5

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v8

    if-ne v6, p0, :cond_d

    move v1, v8

    :cond_d
    return v1
.end method

.method public static sniffArchiveLowerName(Ljava/io/File;Ljava/lang/String;)Ljava/lang/String;
    .locals 11

    if-eqz p1, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, ""

    :goto_0
    if-eqz p0, :cond_12

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_12

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x8

    cmp-long v0, v0, v2

    if-gez v0, :cond_1

    goto/16 :goto_5

    :cond_1
    const/16 v0, 0x8

    new-array v1, v0, [B

    :try_start_0
    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v3, 0x0

    :try_start_1
    invoke-static {v2, v1, v3, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFully(Ljava/io/FileInputStream;[BII)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-ge v4, v0, :cond_2

    :try_start_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V

    return-object p1

    :cond_2
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    nop

    aget-byte v2, v1, v3

    const/16 v4, 0x52

    const/4 v5, 0x7

    const/4 v6, 0x5

    const/4 v7, 0x4

    const/4 v8, 0x2

    const/4 v9, 0x3

    const/4 v10, 0x1

    if-ne v2, v4, :cond_4

    aget-byte v2, v1, v10

    const/16 v4, 0x61

    if-ne v2, v4, :cond_4

    aget-byte v2, v1, v8

    const/16 v4, 0x72

    if-ne v2, v4, :cond_4

    aget-byte v2, v1, v9

    const/16 v4, 0x21

    if-ne v2, v4, :cond_4

    aget-byte v2, v1, v7

    const/16 v4, 0x1a

    if-ne v2, v4, :cond_4

    aget-byte v2, v1, v6

    if-ne v2, v5, :cond_4

    const-string p0, ".rar"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    return-object p1

    :cond_4
    aget-byte v2, v1, v3

    const/16 v4, 0x37

    if-ne v2, v4, :cond_6

    aget-byte v2, v1, v10

    const/16 v4, 0x7a

    if-ne v2, v4, :cond_6

    aget-byte v2, v1, v8

    and-int/lit16 v2, v2, 0xff

    const/16 v4, 0xbc

    if-ne v2, v4, :cond_6

    aget-byte v2, v1, v9

    and-int/lit16 v2, v2, 0xff

    const/16 v4, 0xaf

    if-ne v2, v4, :cond_6

    aget-byte v2, v1, v7

    const/16 v4, 0x27

    if-ne v2, v4, :cond_6

    aget-byte v2, v1, v6

    const/16 v4, 0x1c

    if-ne v2, v4, :cond_6

    const-string p0, ".7z"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_2

    :cond_5
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    return-object p1

    :cond_6
    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v2

    const v4, 0x52504637

    if-ne v2, v4, :cond_8

    const-string p0, ".rpf"

    invoke-virtual {p1, p0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_3
    return-object p1

    :cond_8
    aget-byte v2, v1, v3

    const/16 v4, 0x50

    if-ne v2, v4, :cond_c

    aget-byte v2, v1, v10

    const/16 v4, 0x4b

    if-ne v2, v4, :cond_c

    aget-byte v2, v1, v8

    if-ne v2, v9, :cond_9

    aget-byte v2, v1, v9

    if-eq v2, v7, :cond_b

    :cond_9
    aget-byte v2, v1, v8

    if-ne v2, v6, :cond_a

    aget-byte v2, v1, v9

    const/4 v4, 0x6

    if-eq v2, v4, :cond_b

    :cond_a
    aget-byte v2, v1, v8

    if-ne v2, v5, :cond_c

    aget-byte v1, v1, v9

    if-ne v1, v0, :cond_c

    :cond_b
    move v3, v10

    :cond_c
    if-eqz v3, :cond_e

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->inspectZipOpenIvState(Ljava/io/File;)I

    move-result p0

    if-ne p0, v10, :cond_d

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->promoteToOivName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_d
    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->demoteToZipName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_e
    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x16

    cmp-long v0, v0, v2

    if-ltz v0, :cond_11

    const-string v0, ".zip"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    const-string v0, ".oiv"

    invoke-virtual {p1, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_f

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hasZipEocdInTail(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_11

    :cond_f
    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->inspectZipOpenIvState(Ljava/io/File;)I

    move-result p0

    if-ne p0, v10, :cond_10

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->promoteToOivName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    if-nez p0, :cond_11

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->demoteToZipName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_11
    return-object p1

    :catchall_0
    move-exception p0

    :try_start_3
    invoke-virtual {v2}, Ljava/io/FileInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    move-exception p0

    return-object p1

    :cond_12
    :goto_5
    return-object p1
.end method

.method public static sniffStreamExtension(Landroid/content/Context;Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "mod_file"

    :goto_0
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->hasKnownModExtension(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    move-object p2, v0

    :goto_1
    return-object p2

    :cond_2
    if-eqz p0, :cond_13

    if-nez p1, :cond_3

    goto/16 :goto_b

    :cond_3
    const/16 v2, 0x40

    new-array v3, v2, [B

    nop

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    if-nez p0, :cond_5

    if-eqz p2, :cond_4

    goto :goto_2

    :cond_4
    move-object p2, v0

    :goto_2
    return-object p2

    :cond_5
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_8

    if-eqz p2, :cond_6

    move-object p1, p2

    goto :goto_3

    :cond_6
    move-object p1, v0

    :goto_3
    if-eqz p0, :cond_7

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_7
    return-object p1

    :cond_8
    const/4 p1, 0x0

    :goto_4
    if-ge p1, v2, :cond_b

    rsub-int/lit8 v4, p1, 0x40

    :try_start_1
    invoke-virtual {p0, v3, p1, v4}, Ljava/io/InputStream;->read([BII)I

    move-result v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-gez v4, :cond_9

    goto :goto_6

    :cond_9
    add-int/2addr p1, v4

    goto :goto_4

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_a

    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_5

    :catchall_1
    move-exception p0

    :try_start_3
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a
    :goto_5
    throw p1

    :cond_b
    :goto_6
    if-eqz p0, :cond_c

    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    :cond_c
    nop

    const/4 p0, 0x4

    if-ge p1, p0, :cond_e

    if-eqz p2, :cond_d

    goto :goto_7

    :cond_d
    move-object p2, v0

    :goto_7
    return-object p2

    :cond_e
    invoke-static {v3, p1, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->detectExtensionFromMagicBytes([BILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_10

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_f

    goto :goto_8

    :cond_f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_10
    :goto_8
    if-eqz p2, :cond_11

    goto :goto_9

    :cond_11
    move-object p2, v0

    :goto_9
    return-object p2

    :catchall_2
    move-exception p0

    if-eqz p2, :cond_12

    goto :goto_a

    :cond_12
    move-object p2, v0

    :goto_a
    return-object p2

    :cond_13
    :goto_b
    if-eqz p2, :cond_14

    goto :goto_c

    :cond_14
    move-object p2, v0

    :goto_c
    return-object p2
.end method

.method private static stripExt(Ljava/lang/String;)Ljava/lang/String;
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

.method private static stripMultiPartSuffix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->leafName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->stripExt(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "[^A-Za-z0-9_\\- ]+"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-lt v0, v1, :cond_0

    return-object p1

    :cond_0
    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    const-string p0, "oiv_mod"

    :goto_0
    return-object p0
.end method

.method public static syncModsUpdateDlcList(Landroid/content/Context;Ljava/io/File;Ljava/util/List;Z)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    if-nez p0, :cond_0

    sget-object p0, Lcom/thegwchr/fuzzy/ModsFormatHelper;->sCachedAppContext:Landroid/content/Context;

    :cond_0
    move-object v1, p0

    if-eqz p1, :cond_4

    if-eqz p2, :cond_4

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_3

    :cond_1
    invoke-static {v1, p1}, Lcom/thegwchr/fuzzy/ModMethods;->ownsModsUpdate(Landroid/content/Context;Ljava/io/File;)Z

    move-result p0

    if-nez p0, :cond_4

    :try_start_0
    invoke-static {v1, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->collectModsUpdateRpfFiles(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Ljava/io/File;

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->isFile()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {v3}, Ljava/io/File;->canWrite()Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz p1, :cond_2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v2, 0x0

    move-object v4, p2

    move v5, p3

    :try_start_1
    invoke-static/range {v1 .. v7}, Lcom/thegwchr/fuzzy/ModsRpf7;->patchUpdateRpfDlcList(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/util/List;ZLjava/io/File;Ljava/io/File;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_1

    :cond_2
    move-object v4, p2

    move v5, p3

    :goto_2
    move-object p2, v4

    move p3, v5

    goto :goto_0

    :catchall_1
    move-exception v0

    :cond_3
    nop

    return-void

    :cond_4
    :goto_3
    return-void
.end method

.method public static tryReadRsc7HeaderFromPatch(Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;)Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->file:Ljava/io/File;

    if-eqz v1, :cond_1

    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->file:Ljava/io/File;

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsRpf7;->tryReadRsc7Header(Ljava/io/File;)Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;

    move-result-object p0

    return-object p0

    :cond_1
    iget-object p0, p0, Lcom/thegwchr/fuzzy/ModsRpf7$RpfEntryPatch;->bytes:[B

    if-eqz p0, :cond_5

    array-length v1, p0

    const/16 v2, 0x10

    if-ge v1, v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    const v2, 0x37435352

    if-eq v1, v2, :cond_3

    return-object v0

    :cond_3
    const/4 v1, 0x4

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    const/16 v2, 0x8

    invoke-static {p0, v2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v2

    const/16 v3, 0xc

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result p0

    if-nez v2, :cond_4

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    new-instance v0, Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;

    invoke-direct {v0, v1, v2, p0}, Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;-><init>(III)V

    return-object v0

    :cond_5
    :goto_0
    return-object v0
.end method

.method public static unlockAesRpfHeaderInPlace(Landroid/content/Context;Ljava/io/RandomAccessFile;II)Z
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedAesKey(Landroid/content/Context;)[B

    move-result-object p0

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p1, p2, p3, p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->unlockAesRpfHeaderInPlaceWithKey(Ljava/io/RandomAccessFile;II[B)Z

    move-result p0

    return p0
.end method

.method static unlockAesRpfHeaderInPlaceWithKey(Ljava/io/RandomAccessFile;II[B)Z
    .locals 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_c

    if-eqz p3, :cond_c

    array-length v1, p3

    const/16 v2, 0x20

    if-eq v1, v2, :cond_0

    goto/16 :goto_3

    :cond_0
    const/4 v1, 0x1

    if-lt p1, v1, :cond_b

    const v1, 0x30d40

    if-gt p1, v1, :cond_b

    if-ltz p2, :cond_b

    const/high16 v1, 0x2000000

    if-le p2, v1, :cond_1

    goto/16 :goto_2

    :cond_1
    invoke-virtual {p0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v1

    int-to-long v3, p1

    const-wide/16 v5, 0x10

    mul-long/2addr v3, v5

    add-long/2addr v5, v3

    int-to-long v7, p2

    add-long/2addr v5, v7

    const-wide/16 v7, 0x20

    cmp-long v7, v1, v7

    if-ltz v7, :cond_a

    cmp-long v1, v5, v1

    if-lez v1, :cond_2

    goto :goto_1

    :cond_2
    const/16 v1, 0x10

    new-array v2, v1, [B

    const-wide/16 v5, 0x0

    invoke-virtual {p0, v5, v6}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {p0, v2, v0, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v5

    if-ge v5, v1, :cond_3

    return v0

    :cond_3
    invoke-static {v2, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v1

    const/4 v5, 0x4

    invoke-static {v2, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v5

    const/16 v6, 0x8

    invoke-static {v2, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {v2, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v2

    const v7, 0x52504637

    if-ne v1, v7, :cond_9

    const v1, 0xffffff9

    if-ne v2, v1, :cond_9

    if-ne v5, p1, :cond_9

    if-eq v6, p2, :cond_4

    goto :goto_0

    :cond_4
    long-to-int p1, v3

    new-array v1, p1, [B

    new-array v2, p2, [B

    invoke-static {p0, v1, v0, p1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, p1, :cond_5

    return v0

    :cond_5
    if-lez p2, :cond_6

    invoke-static {p0, v2, v0, p2}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, p2, :cond_6

    return v0

    :cond_6
    invoke-static {v1, v0, p1, p3}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->decryptAes256EcbInPlace([BII[B)Z

    move-result p1

    if-nez p1, :cond_7

    return v0

    :cond_7
    if-lez p2, :cond_8

    invoke-static {v2, v0, p2, p3}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->decryptAes256EcbInPlace([BII[B)Z

    move-result p1

    if-nez p1, :cond_8

    return v0

    :cond_8
    const/4 p1, 0x0

    invoke-static {p0, v1, v2, p1, p3}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->unlockAesRpfTableInPlaceWithKey(Ljava/io/RandomAccessFile;[B[BLjava/util/List;[B)Z

    move-result p0

    return p0

    :cond_9
    :goto_0
    return v0

    :cond_a
    :goto_1
    return v0

    :cond_b
    :goto_2
    return v0

    :cond_c
    :goto_3
    return v0
.end method

.method public static unlockAesRpfTableInPlace(Ljava/io/RandomAccessFile;[B[BLjava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "[B[B",
            "Ljava/util/List<",
            "[B>;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedAesKey(Landroid/content/Context;)[B

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-static {p0, p1, p2, p3, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->unlockAesRpfTableInPlaceWithKey(Ljava/io/RandomAccessFile;[B[BLjava/util/List;[B)Z

    move-result p0

    return p0
.end method

.method static unlockAesRpfTableInPlaceWithKey(Ljava/io/RandomAccessFile;[B[BLjava/util/List;[B)Z
    .locals 30
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "[B[B",
            "Ljava/util/List<",
            "[B>;[B)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    const/4 v5, 0x0

    if-eqz v0, :cond_23

    if-eqz v1, :cond_23

    if-eqz v4, :cond_23

    array-length v6, v4

    const/16 v7, 0x20

    if-eq v6, v7, :cond_0

    move/from16 v18, v5

    goto/16 :goto_e

    :cond_0
    array-length v6, v1

    const/16 v7, 0x10

    if-lt v6, v7, :cond_22

    array-length v6, v1

    and-int/lit8 v6, v6, 0xf

    if-eqz v6, :cond_1

    goto/16 :goto_d

    :cond_1
    array-length v6, v1

    const/4 v8, 0x4

    ushr-int/2addr v6, v8

    if-eqz v2, :cond_2

    array-length v9, v2

    goto :goto_0

    :cond_2
    move v9, v5

    :goto_0
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v10

    array-length v12, v1

    int-to-long v12, v12

    const-wide/16 v14, 0x10

    add-long/2addr v12, v14

    int-to-long v14, v9

    add-long/2addr v12, v14

    cmp-long v14, v12, v10

    if-lez v14, :cond_3

    return v5

    :cond_3
    invoke-static {v1, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v14

    const v15, 0x7fffff00

    if-eq v14, v15, :cond_4

    return v5

    :cond_4
    if-lez v9, :cond_5

    aget-byte v14, v2, v5

    if-eqz v14, :cond_5

    return v5

    :cond_5
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move v8, v5

    :goto_1
    move/from16 v16, v7

    const/high16 v17, -0x80000000

    move/from16 v18, v5

    move/from16 v19, v6

    const-wide/16 v20, 0x0

    move/from16 v5, v19

    const/16 v22, 0x8

    if-ge v8, v5, :cond_d

    shl-int/lit8 v19, v8, 0x4

    add-int/lit8 v7, v19, 0x4

    invoke-static {v1, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v6

    if-eq v6, v15, :cond_b

    and-int v6, v6, v17

    if-eqz v6, :cond_6

    move v15, v8

    goto/16 :goto_3

    :cond_6
    add-int/lit8 v6, v19, 0xc

    invoke-static {v1, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v6

    const/4 v15, 0x1

    if-eq v6, v15, :cond_7

    const v15, 0xffffff9

    if-eq v6, v15, :cond_7

    move v15, v8

    goto :goto_3

    :cond_7
    add-int/lit8 v6, v19, 0x2

    aget-byte v6, v1, v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v15, v19, 0x3

    aget-byte v15, v1, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v6, v15

    aget-byte v7, v1, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v6, v7

    add-int/lit8 v7, v19, 0x5

    aget-byte v7, v1, v7

    and-int/lit16 v7, v7, 0xff

    add-int/lit8 v15, v19, 0x6

    aget-byte v15, v1, v15

    and-int/lit16 v15, v15, 0xff

    shl-int/lit8 v15, v15, 0x8

    or-int/2addr v7, v15

    add-int/lit8 v15, v19, 0x7

    aget-byte v15, v1, v15

    and-int/lit8 v15, v15, 0x7f

    shl-int/lit8 v15, v15, 0x10

    or-int/2addr v7, v15

    move v15, v8

    int-to-long v7, v7

    const-wide/16 v22, 0x200

    mul-long v7, v7, v22

    move-wide/from16 v22, v7

    add-int/lit8 v7, v19, 0x8

    invoke-static {v1, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v7

    int-to-long v7, v7

    const-wide v25, 0xffffffffL

    and-long v7, v7, v25

    if-lez v6, :cond_8

    int-to-long v7, v6

    :cond_8
    cmp-long v6, v7, v20

    if-lez v6, :cond_c

    cmp-long v6, v22, v12

    if-ltz v6, :cond_a

    add-long v25, v22, v7

    cmp-long v6, v25, v10

    if-lez v6, :cond_9

    goto :goto_2

    :cond_9
    const-wide/16 v25, -0x10

    and-long v6, v7, v25

    cmp-long v8, v6, v20

    if-lez v8, :cond_c

    const/4 v8, 0x2

    new-array v8, v8, [J

    aput-wide v22, v8, v18

    const/16 v24, 0x1

    aput-wide v6, v8, v24

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_a
    :goto_2
    return v18

    :cond_b
    move v15, v8

    :cond_c
    :goto_3
    add-int/lit8 v8, v15, 0x1

    move v6, v5

    move/from16 v7, v16

    move/from16 v5, v18

    const v15, 0x7fffff00

    goto/16 :goto_1

    :cond_d
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v15, 0x1

    if-le v6, v15, :cond_11

    new-instance v6, Lcom/thegwchr/fuzzy/ModsFormatHelper$4;

    invoke-direct {v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper$4;-><init>()V

    invoke-static {v14, v6}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v7

    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(I)V

    nop

    nop

    const-wide/16 v7, -0x1

    move-wide v10, v7

    move/from16 v12, v18

    :goto_4
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v13

    if-ge v12, v13, :cond_10

    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    check-cast v13, [J

    aget-wide v25, v13, v18

    const/16 v24, 0x1

    aget-wide v27, v13, v24

    add-long v27, v25, v27

    cmp-long v15, v25, v7

    if-nez v15, :cond_e

    cmp-long v15, v27, v10

    if-nez v15, :cond_e

    goto :goto_5

    :cond_e
    cmp-long v7, v25, v10

    if-gez v7, :cond_f

    return v18

    :cond_f
    invoke-virtual {v6, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    nop

    move-wide/from16 v7, v25

    move-wide/from16 v10, v27

    :goto_5
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_10
    move-object v14, v6

    :cond_11
    invoke-virtual {v14}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_15

    const/high16 v6, 0x10000

    new-array v7, v6, [B

    move/from16 v8, v18

    :goto_6
    invoke-virtual {v14}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v8, v10, :cond_15

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [J

    aget-wide v10, v10, v18

    invoke-virtual {v14, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [J

    const/16 v24, 0x1

    aget-wide v12, v12, v24

    move-wide/from16 v25, v20

    :goto_7
    cmp-long v15, v25, v12

    if-gez v15, :cond_14

    move-wide/from16 v27, v10

    int-to-long v10, v6

    move-object/from16 v19, v7

    sub-long v6, v12, v25

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    add-long v10, v27, v25

    invoke-virtual {v0, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    move/from16 v29, v8

    move/from16 v15, v18

    move-object/from16 v7, v19

    invoke-static {v0, v7, v15, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v8

    if-lt v8, v6, :cond_13

    invoke-static {v7, v15, v6, v4}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->decryptAes256EcbInPlace([BII[B)Z

    move-result v8

    if-eqz v8, :cond_12

    invoke-virtual {v0, v10, v11}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v0, v7, v15, v6}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v10, v6

    add-long v25, v25, v10

    move-wide/from16 v10, v27

    move/from16 v8, v29

    const/high16 v6, 0x10000

    const/16 v18, 0x0

    goto :goto_7

    :cond_12
    new-instance v0, Ljava/io/IOException;

    const-string v1, "AES-256 RPF7 entry decryption failed"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_13
    new-instance v0, Ljava/io/IOException;

    const-string v1, "unexpected EOF decrypting AES-256 RPF7 entry"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_14
    move/from16 v29, v8

    add-int/lit8 v8, v29, 0x1

    const/high16 v6, 0x10000

    const/16 v18, 0x0

    goto :goto_6

    :cond_15
    const/4 v4, 0x0

    :goto_8
    if-ge v4, v5, :cond_19

    shl-int/lit8 v6, v4, 0x4

    add-int/lit8 v7, v6, 0x4

    invoke-static {v1, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v7

    const v8, 0x7fffff00

    if-eq v7, v8, :cond_18

    and-int v7, v7, v17

    if-eqz v7, :cond_16

    goto :goto_9

    :cond_16
    add-int/lit8 v6, v6, 0xc

    invoke-static {v1, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v7

    const/4 v15, 0x1

    if-eq v7, v15, :cond_17

    const v15, 0xffffff9

    if-ne v7, v15, :cond_18

    :cond_17
    const/4 v15, 0x0

    invoke-static {v1, v6, v15}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    :cond_18
    :goto_9
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_19
    const/16 v4, 0xc

    if-eqz v3, :cond_20

    const/4 v6, 0x0

    :goto_a
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_20

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [B

    if-eqz v7, :cond_1e

    array-length v8, v7

    move/from16 v10, v16

    if-ge v8, v10, :cond_1a

    const v8, 0x7fffff00

    const v15, 0xffffff9

    goto :goto_c

    :cond_1a
    const/4 v8, 0x4

    invoke-static {v7, v8}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v10

    const v8, 0x7fffff00

    if-eq v10, v8, :cond_1d

    and-int v10, v10, v17

    if-eqz v10, :cond_1b

    const v15, 0xffffff9

    goto :goto_c

    :cond_1b
    invoke-static {v7, v4}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v10

    const/4 v15, 0x1

    if-eq v10, v15, :cond_1c

    const v15, 0xffffff9

    if-ne v10, v15, :cond_1f

    goto :goto_b

    :cond_1c
    const v15, 0xffffff9

    :goto_b
    const/4 v10, 0x0

    invoke-static {v7, v4, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    goto :goto_c

    :cond_1d
    const v15, 0xffffff9

    goto :goto_c

    :cond_1e
    const v8, 0x7fffff00

    const v15, 0xffffff9

    :cond_1f
    :goto_c
    add-int/lit8 v6, v6, 0x1

    const/16 v16, 0x10

    goto :goto_a

    :cond_20
    const/16 v10, 0x10

    new-array v3, v10, [B

    const v6, 0x52504637

    const/4 v15, 0x0

    invoke-static {v3, v15, v6}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    const/4 v8, 0x4

    invoke-static {v3, v8, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    move/from16 v5, v22

    invoke-static {v3, v5, v9}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    const v5, 0x4e45504f    # 8.2759366E8f

    invoke-static {v3, v4, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    move-wide/from16 v4, v20

    invoke-virtual {v0, v4, v5}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v0, v3}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual/range {p0 .. p1}, Ljava/io/RandomAccessFile;->write([B)V

    if-lez v9, :cond_21

    invoke-virtual {v0, v2}, Ljava/io/RandomAccessFile;->write([B)V

    :cond_21
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V

    const-wide/16 v1, 0x10

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/16 v24, 0x1

    return v24

    :cond_22
    :goto_d
    const/16 v18, 0x0

    return v18

    :cond_23
    move/from16 v18, v5

    :goto_e
    return v18
.end method

.method public static unlockNgRpfHeaderInPlace(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/io/RandomAccessFile;)Z
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p3

    if-eqz p0, :cond_0

    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->setAppContext(Landroid/content/Context;)V

    :cond_0
    const/4 v1, 0x0

    if-nez v0, :cond_1

    return v1

    :cond_1
    nop

    if-eqz p1, :cond_2

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-static/range {p1 .. p1}, Lcom/d4trainer/plus/Rpf7Tfit2Loader;->readFromFile(Ljava/io/File;)[B

    move-result-object v2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    if-nez v2, :cond_3

    if-eqz p0, :cond_3

    invoke-static/range {p0 .. p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->loadTfit2BlobDual(Landroid/content/Context;)[B

    move-result-object v2

    :cond_3
    if-nez v2, :cond_4

    invoke-static {}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->getCachedTfit2Blob()[B

    move-result-object v2

    :cond_4
    if-nez v2, :cond_5

    return v1

    :cond_5
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v3

    const-wide/16 v5, 0x20

    cmp-long v5, v3, v5

    if-ltz v5, :cond_15

    const-wide v5, 0xffffffffL

    cmp-long v5, v3, v5

    if-lez v5, :cond_6

    goto/16 :goto_5

    :cond_6
    const/16 v5, 0x10

    new-array v6, v5, [B

    const-wide/16 v7, 0x0

    invoke-virtual {v0, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {v0, v6, v1, v5}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v9

    if-ge v9, v5, :cond_7

    return v1

    :cond_7
    invoke-static {v6, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v9

    const/4 v10, 0x4

    invoke-static {v6, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v11

    const/16 v12, 0x8

    invoke-static {v6, v12}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v12

    const/16 v13, 0xc

    invoke-static {v6, v13}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v14

    const v15, 0x52504637

    if-ne v9, v15, :cond_14

    const v9, 0xfefffff

    if-eq v14, v9, :cond_8

    goto/16 :goto_4

    :cond_8
    const/4 v9, 0x1

    if-lt v11, v9, :cond_13

    const v14, 0x30d40

    if-gt v11, v14, :cond_13

    if-ltz v12, :cond_13

    const/high16 v14, 0x2000000

    if-le v12, v14, :cond_9

    goto/16 :goto_3

    :cond_9
    int-to-long v14, v11

    const-wide/16 v7, 0x10

    mul-long/2addr v14, v7

    add-long v16, v14, v7

    int-to-long v7, v12

    add-long v16, v16, v7

    cmp-long v7, v16, v3

    if-lez v7, :cond_a

    return v1

    :cond_a
    long-to-int v7, v14

    new-array v8, v7, [B

    new-array v11, v12, [B

    invoke-static {v0, v8, v1, v7}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v14

    if-ge v14, v7, :cond_b

    return v1

    :cond_b
    if-lez v12, :cond_c

    invoke-static {v0, v11, v1, v12}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readFullyRaf(Ljava/io/RandomAccessFile;[BII)I

    move-result v14

    if-ge v14, v12, :cond_c

    return v1

    :cond_c
    if-eqz p2, :cond_d

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_d

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_d

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v14

    goto :goto_1

    :cond_d
    const-string v14, "update.rpf"

    :goto_1
    long-to-int v3, v3

    invoke-static {v8, v7, v14, v3, v2}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    if-lez v12, :cond_e

    invoke-static {v11, v12, v14, v3, v2}, Lcom/thegwchr/fuzzy/ModsRpf7;->decryptNgInPlace([BILjava/lang/String;I[B)V

    :cond_e
    if-lt v7, v5, :cond_12

    invoke-static {v8, v10}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->readLeInt([BI)I

    move-result v2

    const v3, 0x7fffff00

    if-eq v2, v3, :cond_f

    goto :goto_2

    :cond_f
    if-lez v12, :cond_10

    aget-byte v2, v11, v1

    if-eqz v2, :cond_10

    return v1

    :cond_10
    const v1, 0x4e45504f    # 8.2759366E8f

    invoke-static {v6, v13, v1}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->putLeInt([BII)V

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v0, v6}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v0, v8}, Ljava/io/RandomAccessFile;->write([B)V

    if-lez v12, :cond_11

    invoke-virtual {v0, v11}, Ljava/io/RandomAccessFile;->write([B)V

    :cond_11
    invoke-virtual {v0}, Ljava/io/RandomAccessFile;->getFD()Ljava/io/FileDescriptor;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/FileDescriptor;->sync()V

    const-wide/16 v1, 0x10

    invoke-virtual {v0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    return v9

    :cond_12
    :goto_2
    return v1

    :cond_13
    :goto_3
    return v1

    :cond_14
    :goto_4
    return v1

    :cond_15
    :goto_5
    return v1
.end method

.method public static urlDecodeUri(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-eqz p0, :cond_1

    const/16 v0, 0x25

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_0
    const-string v0, "+"

    const-string v1, "%2B"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "UTF-8"

    invoke-static {v0, v1}, Ljava/net/URLDecoder;->decode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    :catchall_0
    move-exception v0

    return-object p0

    :cond_1
    :goto_0
    return-object p0
.end method

.method public static validateResourceOrDualMeta(Ljava/io/File;Ljava/lang/String;)Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_4

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsRpf7;->tryReadRsc7Header(Ljava/io/File;)Lcom/thegwchr/fuzzy/ModsRpf7$Rsc7Header;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x7fffffff

    cmp-long p0, v1, v3

    if-gtz p0, :cond_0

    return-object v0

    :cond_0
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string v0, "RSC7 resource exceeds 2 GB RPF7 entry limit"

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_1
    if-eqz p1, :cond_2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const-string v0, ""

    :goto_0
    invoke-static {v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isDualFormatMetaExtension(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lcom/thegwchr/fuzzy/ModsFormatHelper;->isPsoOrRbfMetadata(Ljava/io/File;)Z

    move-result p0

    if-eqz p0, :cond_3

    const/4 p0, 0x0

    return-object p0

    :cond_3
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string v0, "invalid RSC7 resource header (expected RSC7)"

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0

    :cond_4
    new-instance p0, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;

    const-string v0, "truncated or empty RSC7 resource"

    invoke-direct {p0, p1, v0}, Lcom/thegwchr/fuzzy/ModsRpf7$ArchiveException;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    throw p0
.end method

.method private static wildcardMatchIgnoreCase(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 11

    nop

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, -0x1

    move v4, v2

    move v5, v4

    move v7, v5

    move v6, v3

    :goto_0
    const/16 v8, 0x2a

    if-ge v4, v0, :cond_4

    if-ge v5, v1, :cond_1

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x3f

    if-eq v9, v10, :cond_0

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    invoke-static {v9}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v9

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->toLowerCase(C)C

    move-result v10

    if-ne v9, v10, :cond_1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_1
    if-ge v5, v1, :cond_2

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v9

    if-ne v9, v8, :cond_2

    add-int/lit8 v6, v5, 0x1

    move v7, v6

    move v6, v5

    move v5, v7

    move v7, v4

    goto :goto_0

    :cond_2
    if-eq v6, v3, :cond_3

    add-int/lit8 v5, v6, 0x1

    add-int/lit8 v7, v7, 0x1

    move v4, v7

    goto :goto_0

    :cond_3
    return v2

    :cond_4
    :goto_1
    if-ge v5, v1, :cond_5

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result p0

    if-ne p0, v8, :cond_5

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_5
    if-ne v5, v1, :cond_6

    const/4 v2, 0x1

    :cond_6
    return v2
.end method

.method public static wrapDeflateClosingInflater(Ljava/io/InputStream;)Ljava/io/InputStream;
    .locals 2

    new-instance v0, Ljava/util/zip/Inflater;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/zip/Inflater;-><init>(Z)V

    new-instance v1, Lcom/thegwchr/fuzzy/ModsFormatHelper$2;

    invoke-direct {v1, p0, v0}, Lcom/thegwchr/fuzzy/ModsFormatHelper$2;-><init>(Ljava/io/InputStream;Ljava/util/zip/Inflater;)V

    return-object v1
.end method

.method private static writeTgaPixel([BII[BI)V
    .locals 3

    const/4 v0, 0x1

    const/4 v1, -0x1

    if-ne p2, v0, :cond_0

    aget-byte p0, p0, p1

    aput-byte p0, p3, p4

    add-int/lit8 p1, p4, 0x1

    aput-byte p0, p3, p1

    add-int/lit8 p1, p4, 0x2

    aput-byte p0, p3, p1

    add-int/lit8 p4, p4, 0x3

    aput-byte v1, p3, p4

    goto :goto_0

    :cond_0
    add-int/lit8 v0, p1, 0x2

    aget-byte v0, p0, v0

    aput-byte v0, p3, p4

    add-int/lit8 v0, p4, 0x1

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, p0, v2

    aput-byte v2, p3, v0

    add-int/lit8 v0, p4, 0x2

    aget-byte v2, p0, p1

    aput-byte v2, p3, v0

    add-int/lit8 p4, p4, 0x3

    const/4 v0, 0x4

    if-ne p2, v0, :cond_1

    add-int/lit8 p1, p1, 0x3

    aget-byte v1, p0, p1

    :cond_1
    aput-byte v1, p3, p4

    :goto_0
    return-void
.end method
