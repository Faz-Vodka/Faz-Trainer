.class public final Lcom/thegwchr/fuzzy/PedDlcSupport;
.super Ljava/lang/Object;
.source "PedDlcSupport.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;,
        Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;
    }
.end annotation


# static fields
.field private static final DEVICE_NAME_PAT:Ljava/util/regex/Pattern;

.field private static final DIR_MARKER:I = 0x7fffff00

.field private static final IGNORED_FOLDER_NAMES:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final MAGIC_RPF7:I = 0x52504637

.field private static final MAX_RPF_ENTRIES:I = 0x10000

.field private static final MAX_RPF_NAMES:I = 0x800000

.field private static final PED_LEAF_PREFIXES:[Ljava/lang/String;

.field private static final STOCK_DLC_PACKS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final STOCK_PED_EXACT:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final STOCK_PED_PREFIXES:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "PedDlcSupport"


# direct methods
.method static bridge synthetic -$$Nest$smasciiCaseInsensitiveCompare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 0

    invoke-static {p0, p1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->asciiCaseInsensitiveCompare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smcountSlashes(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->countSlashes(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 52

    const-string v0, "<\\s*deviceName\\s*>\\s*([^<\\s]+)\\s*</\\s*deviceName\\s*>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/PedDlcSupport;->DEVICE_NAME_PAT:Ljava/util/regex/Pattern;

    const-string v23, "p_lfoot_"

    const-string v24, "p_rfoot_"

    const-string v1, "head_"

    const-string v2, "berd_"

    const-string v3, "hair_"

    const-string v4, "uppr_"

    const-string v5, "lowr_"

    const-string v6, "hand_"

    const-string v7, "feet_"

    const-string v8, "teef_"

    const-string v9, "accs_"

    const-string v10, "task_"

    const-string v11, "decl_"

    const-string v12, "jbib_"

    const-string v13, "p_head_"

    const-string v14, "p_eyes_"

    const-string v15, "p_ears_"

    const-string v16, "p_mouth_"

    const-string v17, "p_lhand_"

    const-string v18, "p_rhand_"

    const-string v19, "p_lwrist_"

    const-string v20, "p_rwrist_"

    const-string v21, "p_lhip_"

    const-string v22, "p_hip_"

    filled-new-array/range {v1 .. v24}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/PedDlcSupport;->PED_LEAF_PREFIXES:[Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    const-string v50, "spupgrade"

    const-string v51, "titleupdate"

    const-string v1, "mpairraces"

    const-string v2, "mpapartment"

    const-string v3, "mpassault"

    const-string v4, "mpbattle"

    const-string v5, "mpbeach"

    const-string v6, "mpbiker"

    const-string v7, "mpbusiness"

    const-string v8, "mpbusiness2"

    const-string v9, "mpchristmas"

    const-string v10, "mpchristmas2"

    const-string v11, "mpchristmas2017"

    const-string v12, "mpchristmas2018"

    const-string v13, "mpchristmas3"

    const-string v14, "mpcommon"

    const-string v15, "mpdoomsday"

    const-string v16, "mpexecutive"

    const-string v17, "mpg9ec"

    const-string v18, "mpgunrunning"

    const-string v19, "mphalloween"

    const-string v20, "mpheist"

    const-string v21, "mpheist2"

    const-string v22, "mpheist3"

    const-string v23, "mpheist4"

    const-string v24, "mphipster"

    const-string v25, "mpimportexport"

    const-string v26, "mpindependance"

    const-string v27, "mpindependence"

    const-string v28, "mpjanuary2016"

    const-string v29, "mplowrider"

    const-string v30, "mplowrider2"

    const-string v31, "mpltsc"

    const-string v32, "mpluxe"

    const-string v33, "mpluxe2"

    const-string v34, "mppatchesng"

    const-string v35, "mppilot"

    const-string v36, "mpreplay"

    const-string v37, "mpsecurity"

    const-string v38, "mpsmuggler"

    const-string v39, "mpspecialraces"

    const-string v40, "mpstunt"

    const-string v41, "mpsum"

    const-string v42, "mpsum2"

    const-string v43, "mptuner"

    const-string v44, "mpvalentines"

    const-string v45, "mpvalentines2"

    const-string v46, "mpvinewood"

    const-string v47, "mpxmas"

    const-string v48, "mpxmas_604490"

    const-string v49, "spcommon"

    filled-new-array/range {v1 .. v51}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_DLC_PACKS:Ljava/util/Set;

    new-instance v0, Ljava/util/HashSet;

    const-string v5, "p_michael_02"

    const-string v6, "p_trevor_02"

    const-string v1, "player_zero"

    const-string v2, "player_one"

    const-string v3, "player_two"

    const-string v4, "p_franklin_02"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_PED_EXACT:Ljava/util/Set;

    const-string v21, "u_f_"

    const-string v22, "u_m_"

    const-string v2, "a_c_"

    const-string v3, "a_f_"

    const-string v4, "a_m_"

    const-string v5, "cs_"

    const-string v6, "csb_"

    const-string v7, "g_f_"

    const-string v8, "g_m_"

    const-string v9, "hc_"

    const-string v10, "ig_"

    const-string v11, "mp_f_"

    const-string v12, "mp_g_"

    const-string v13, "mp_m_"

    const-string v14, "mp_s_"

    const-string v15, "p_franklin"

    const-string v16, "p_michael"

    const-string v17, "p_trevor"

    const-string v18, "s_f_"

    const-string v19, "s_m_"

    const-string v20, "slod_"

    filled-new-array/range {v2 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_PED_PREFIXES:[Ljava/lang/String;

    new-instance v0, Ljava/util/HashSet;

    const-string v12, "levels"

    const-string v13, "gta5"

    const-string v1, "peds"

    const-string v2, "streamedpeds"

    const-string v3, "componentpeds"

    const-string v4, "pedprops"

    const-string v5, "stream"

    const-string v6, "x64"

    const-string v7, "android"

    const-string v8, "common"

    const-string v9, "data"

    const-string v10, "models"

    const-string v11, "cdimages"

    filled-new-array/range {v1 .. v13}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/thegwchr/fuzzy/PedDlcSupport;->IGNORED_FOLDER_NAMES:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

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

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    :cond_0
    :try_start_0
    invoke-virtual {p1}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_0
    invoke-interface {p0, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    invoke-interface {p0, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-void

    :cond_2
    :goto_1
    return-void
.end method

.method private static align512(J)J
    .locals 2

    const-wide/16 v0, 0x1ff

    add-long/2addr p0, v0

    const-wide/16 v0, -0x200

    and-long/2addr p0, v0

    return-wide p0
.end method

.method private static asciiCaseInsensitiveCompare(Ljava/lang/String;Ljava/lang/String;)I
    .locals 8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {p1, v3}, Ljava/lang/String;->charAt(I)C

    move-result v5

    const/16 v6, 0x5a

    const/16 v7, 0x41

    if-lt v4, v7, :cond_0

    if-gt v4, v6, :cond_0

    add-int/lit8 v4, v4, 0x20

    int-to-char v4, v4

    :cond_0
    if-lt v5, v7, :cond_1

    if-gt v5, v6, :cond_1

    add-int/lit8 v5, v5, 0x20

    int-to-char v5, v5

    :cond_1
    if-eq v4, v5, :cond_2

    sub-int/2addr v4, v5

    return v4

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    sub-int/2addr v0, v1

    return v0
.end method

.method static buildPedsMetaXml(Ljava/util/List;)Ljava/lang/String;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    mul-int/lit16 v1, v1, 0x800

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "<?xml version=\"1.0\" encoding=\"UTF-8\"?>\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "<CPedModelInfo__InitDataList>\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  <residentTxd>peds</residentTxd>\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  <residentAnims />\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "  <InitDatas>\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v1, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    const-string v3, "    <Item>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <Name>"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "</Name>\r\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PropsName>"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v2, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->propsName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "</PropsName>\r\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <ClipDictionaryName>move_m@generic</ClipDictionaryName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <BlendShapeFileName>null</BlendShapeFileName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <ExpressionSetName>expr_set_ambient_male</ExpressionSetName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <ExpressionDictionaryName>null</ExpressionDictionaryName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <ExpressionName>null</ExpressionName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <Pedtype>CIVMALE</Pedtype>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <MovementClipSet>move_m@generic</MovementClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <StrafeClipSet>move_ped_strafing</StrafeClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <MovementToStrafeClipSet>move_ped_to_strafe</MovementToStrafeClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <InjuredStrafeClipSet>move_strafe_injured</InjuredStrafeClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <FullBodyDamageClipSet>dam_ko</FullBodyDamageClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <AdditiveDamageClipSet>dam_ad</AdditiveDamageClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <DefaultGestureClipSet>ANIM_GROUP_GESTURE_M_GENERIC</DefaultGestureClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <FacialClipsetGroupName>facial_clipset_group_gen_male</FacialClipsetGroupName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <DefaultVisemeClipSet>ANIM_GROUP_VISEMES_M_LO</DefaultVisemeClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <SidestepClipSet>CLIP_SET_ID_INVALID</SidestepClipSet>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PoseMatcherName>Male</PoseMatcherName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PoseMatcherProneName>Male_prone</PoseMatcherProneName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <GetupSetHash>NMBS_SLOW_GETUPS</GetupSetHash>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <CreatureMetadataName>null</CreatureMetadataName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <DecisionMakerName>DEFAULT</DecisionMakerName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <MotionTaskDataSetName>STANDARD_PED</MotionTaskDataSetName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <DefaultTaskDataSetName>STANDARD_PED</DefaultTaskDataSetName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PedCapsuleName>STANDARD_MALE</PedCapsuleName>\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PedLayoutName />\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PedComponentSetName />\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PedComponentClothName />\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <PedIKSettingsName />\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <TaskDataName />\r\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "      <IsStreamedGfx value=\""

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-boolean v2, v2, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->streamed:Z

    if-eqz v2, :cond_0

    const-string v2, "true"

    goto :goto_1

    :cond_0
    const-string v2, "false"

    :goto_1
    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "\" />\r\n"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <AmbulanceShouldRespondTo value=\"true\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <CanRideBikeWithNoHelmet value=\"false\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <CanSpawnInCar value=\"true\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <IsHeadBlendPed value=\"false\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <bOnlyBulkyItemVariations value=\"false\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <RelationshipGroup>CIVMALE</RelationshipGroup>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <NavCapabilitiesName>STANDARD_PED</NavCapabilitiesName>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <PerceptionInfo>DEFAULT_PERCEPTION</PerceptionInfo>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <DefaultBrawlingStyle>BS_AI</DefaultBrawlingStyle>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <DefaultUnarmedWeapon>WEAPON_UNARMED</DefaultUnarmedWeapon>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <Personality>Streamed_Male</Personality>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <CombatInfo>DEFAULT</CombatInfo>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <VfxInfoName>VFXPEDINFO_HUMAN_GENERIC</VfxInfoName>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <AmbientClipsForFlee>FLEE</AmbientClipsForFlee>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <Radio1>RADIO_GENRE_PUNK</Radio1>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <Radio2>RADIO_GENRE_JAZZ</Radio2>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <FUpOffset value=\"0.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <RUpOffset value=\"0.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <FFrontOffset value=\"0.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <RFrontOffset value=\"0.147000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <MinActivationImpulse value=\"20.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <Stubble value=\"0.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <HDDist value=\"3.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <TargetingThreatModifier value=\"1.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <KilledPerceptionRangeModifer value=\"-1.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <Sexiness />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <Age value=\"0\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <MaxPassengersInCar value=\"0\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <ExternallyDrivenDOFs />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <PedVoiceGroup>MALE_BRAVE_PVG</PedVoiceGroup>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <AnimalAudioObject />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <AbilityType>SAT_NONE</AbilityType>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <ThermalBehaviour>TB_WARM</ThermalBehaviour>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <SuperlodType>SLOD_KEEP_LOWEST</SuperlodType>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <ScenarioPopStreamingSlot>SCENARIO_POP_STREAMING_NORMAL</ScenarioPopStreamingSlot>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <DefaultSpawningPreference>DSP_NORMAL</DefaultSpawningPreference>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <DefaultRemoveRangeMultiplier value=\"1.000000\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "      <AllowCloseSpawning value=\"false\" />\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "    </Item>\r\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_1
    const-string p0, "  </InitDatas>\r\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "  <txdRelationships />\r\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "</CPedModelInfo__InitDataList>\r\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static collectDlcRoots(Ljava/util/Map;Ljava/io/File;)V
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

    if-eqz p1, :cond_1

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v1, "update/android/dlcpacks"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "update/x64/dlcpacks"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "android/dlcpacks"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "x64/dlcpacks"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    new-instance v0, Ljava/io/File;

    const-string v1, "dlcpacks"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p0, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static collectNestedRpfPaths(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;JLjava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-nez p1, :cond_0

    return-void

    :cond_0
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    invoke-static {p0, v1, p2, p3, p4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->collectNestedRpfPaths(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;JLjava/util/List;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void

    :cond_2
    iget-boolean v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isResource:Z

    if-nez v0, :cond_4

    iget v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->encryptionFlag:I

    if-nez v0, :cond_4

    iget-object v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ".rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    if-eqz v0, :cond_3

    iget v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    iget v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    if-ne v0, v1, :cond_4

    :cond_3
    iget-wide v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    const-wide/16 v2, 0x20

    cmp-long v0, v0, v2

    if-lez v0, :cond_4

    iget-wide v0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    iget-wide v2, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    add-long/2addr v0, v2

    cmp-long p2, v0, p2

    if-gtz p2, :cond_4

    iget-wide v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    iget-wide v3, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    move-object v0, p0

    move-object v5, p4

    invoke-static/range {v0 .. v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->scanNestedRpfTocPaths(Ljava/io/RandomAccessFile;JJLjava/util/List;)V

    :cond_4
    return-void
.end method

.method private static containsAsciiIgnoreCaseRange(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 4

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v0

    sub-int/2addr p2, v0

    nop

    :goto_0
    const/4 v1, 0x0

    if-gt p1, p2, :cond_4

    nop

    :goto_1
    if-ge v1, v0, :cond_2

    add-int v2, p1, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x41

    if-lt v2, v3, :cond_0

    const/16 v3, 0x5a

    if-gt v2, v3, :cond_0

    add-int/lit8 v2, v2, 0x20

    int-to-char v2, v2

    :cond_0
    invoke-virtual {p3, v1}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-eq v2, v3, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    if-ne v1, v0, :cond_3

    const/4 p0, 0x1

    return p0

    :cond_3
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_4
    return v1
.end method

.method private static containsExactRange(Ljava/lang/String;IILjava/lang/String;)Z
    .locals 0

    invoke-virtual {p0, p3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p0

    if-ltz p0, :cond_0

    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result p1

    add-int/2addr p0, p1

    if-gt p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static countSlashes(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    nop

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2f

    if-eq v2, v3, :cond_1

    const/16 v3, 0x5c

    if-ne v2, v3, :cond_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    return v1
.end method

.method private static detectCustomAddonPeds(Ljava/util/List;)Ljava/util/List;
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;",
            ">;"
        }
    .end annotation

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v8

    const-string v9, "_p"

    const/4 v10, 0x1

    if-ge v7, v8, :cond_f

    invoke-interface {p0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    if-eqz v8, :cond_e

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_0

    goto/16 :goto_5

    :cond_0
    const/16 v11, 0x5c

    const/16 v12, 0x2f

    invoke-virtual {v8, v11, v12}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v8

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_1
    const-string v11, "/"

    invoke-virtual {v8, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_1
    invoke-virtual {v8, v12}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    if-ltz v10, :cond_2

    add-int/lit8 v11, v10, 0x1

    invoke-virtual {v8, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    goto :goto_2

    :cond_2
    move-object v11, v8

    :goto_2
    if-lez v10, :cond_3

    invoke-virtual {v8, v6, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    goto :goto_3

    :cond_3
    const-string v8, ""

    :goto_3
    invoke-virtual {v8, v12}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    if-ltz v10, :cond_4

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v8, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    :cond_4
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    const/4 v12, 0x3

    if-nez v10, :cond_6

    sget-object v10, Lcom/thegwchr/fuzzy/PedDlcSupport;->IGNORED_FOLDER_NAMES:Ljava/util/Set;

    invoke-interface {v10, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-static {v11}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isPedComponentLeaf(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_6

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v12, :cond_5

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x2

    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :cond_5
    invoke-static {v8}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isValidModelId(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-virtual {v4, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto/16 :goto_5

    :cond_6
    const-string v8, ".yft"

    invoke-virtual {v11, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    const-string v8, "_hi.yft"

    invoke-virtual {v11, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_8

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x4

    invoke-virtual {v11, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isValidModelId(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-virtual {v0, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_7
    goto/16 :goto_5

    :cond_8
    const-string v8, ".ymt"

    invoke-virtual {v11, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x4

    invoke-virtual {v11, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isValidModelId(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-virtual {v1, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_9
    goto :goto_5

    :cond_a
    const-string v8, ".ydd"

    invoke-virtual {v11, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x4

    invoke-virtual {v11, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_b

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    if-le v9, v12, :cond_b

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x2

    invoke-virtual {v8, v6, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_b
    invoke-static {v8}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isValidModelId(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_d

    invoke-virtual {v2, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_c
    const-string v8, ".ytd"

    invoke-virtual {v11, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v8

    add-int/lit8 v8, v8, -0x4

    invoke-virtual {v11, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isValidModelId(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-virtual {v3, v8}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_d
    :goto_4
    nop

    :cond_e
    :goto_5
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    :cond_f
    new-instance p0, Ljava/util/LinkedHashMap;

    invoke-direct {p0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-static {v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockPedModelName(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_10

    goto :goto_6

    :cond_10
    invoke-virtual {v4, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    invoke-virtual {v1, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v2, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_11

    invoke-virtual {v3, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_11

    move v13, v10

    goto :goto_7

    :cond_11
    move v13, v6

    :goto_7
    const-string v14, "null"

    if-eqz v8, :cond_13

    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_12

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_12
    new-instance v8, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    invoke-direct {v8, v7, v10, v14}, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;-><init>(Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {p0, v7, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_13
    if-eqz v11, :cond_16

    if-nez v13, :cond_14

    invoke-virtual {v4}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_14

    move v8, v10

    goto :goto_8

    :cond_14
    move v8, v6

    :goto_8
    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_15

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_15
    new-instance v11, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    invoke-direct {v11, v7, v8, v14}, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;-><init>(Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {p0, v7, v11}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_9

    :cond_16
    if-eqz v12, :cond_18

    invoke-virtual {v5, v7}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_17

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    :cond_17
    new-instance v8, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    invoke-direct {v8, v7, v6, v14}, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;-><init>(Ljava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {p0, v7, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a

    :cond_18
    :goto_9
    nop

    :goto_a
    goto/16 :goto_6

    :cond_19
    new-instance v0, Ljava/util/ArrayList;

    invoke-virtual {p0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private static findNodeByPath(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;
    .locals 7

    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    nop

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    array-length v2, p1

    if-ge v1, v2, :cond_5

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    goto :goto_3

    :cond_0
    iget-boolean v3, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    const/4 v4, 0x0

    if-nez v3, :cond_1

    return-object v4

    :cond_1
    nop

    move v3, v0

    :goto_1
    iget-object v5, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_3

    iget-object v5, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    iget-object v6, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    invoke-virtual {v2, v6}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    nop

    goto :goto_2

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    move-object v5, v4

    :goto_2
    if-nez v5, :cond_4

    return-object v4

    :cond_4
    move-object p0, v5

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_5
    return-object p0
.end method

.method private static findOrCreateDir(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    iget-object v2, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    iget-object v2, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    iget-boolean v3, v2, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-eqz v3, :cond_0

    iget-object v3, v2, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    return-object v2

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    new-instance v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0, p1}, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;-><init>(ZZLjava/lang/String;)V

    iget-object p0, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method private static hasStreamRpfAsRpfFile(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_4

    :cond_0
    const-string v1, "<dataFiles>"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    const-string v2, "</dataFiles>"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    if-ltz v1, :cond_7

    if-gez v2, :cond_2

    goto :goto_3

    :cond_2
    nop

    :goto_1
    if-ge v1, v2, :cond_6

    const-string v3, "<Item>"

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_6

    if-lt v1, v2, :cond_3

    goto :goto_2

    :cond_3
    const-string v3, "</Item>"

    invoke-virtual {p0, v3, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v4

    if-ltz v4, :cond_6

    if-le v4, v2, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v3, v4

    const-string v4, "stream.rpf</filename>"

    invoke-static {p0, v1, v3, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->containsAsciiIgnoreCaseRange(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_5

    const-string v4, "<fileType>RPF_FILE</fileType>"

    invoke-static {p0, v1, v3, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->containsExactRange(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 p0, 0x1

    return p0

    :cond_5
    nop

    move v1, v3

    goto :goto_1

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

.method private static injectPedMetaIntoContentXml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    nop

    nop

    const-string v0, "<dataFiles>"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const-string v2, "<filesToEnable>"

    invoke-virtual {p0, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    if-ltz v1, :cond_2

    if-gez v3, :cond_0

    goto/16 :goto_1

    :cond_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\r\n    <Item>\r\n      <filename>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "</filename>\r\n      <fileType>PED_METADATA_FILE</fileType>\r\n      <overlay value=\"false\" />\r\n      <disabled value=\"true\" />\r\n      <persistent value=\"false\" />\r\n    </Item>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\r\n        <Item>"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v5, "</Item>"

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    add-int/lit8 v6, v6, 0x10

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v1, v0

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/2addr v3, v0

    const/4 v0, 0x0

    if-ge v1, v3, :cond_1

    invoke-virtual {v5, p0, v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0, v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v5, p0, v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    invoke-virtual {v5, p0, v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0, v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {v5, p0, v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    :goto_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static isOpenEnc(I)Z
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

.method public static isPedComponentLeaf(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, ".ydd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".ytd"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v1, ".yld"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    move v1, v0

    :goto_0
    sget-object v2, Lcom/thegwchr/fuzzy/PedDlcSupport;->PED_LEAF_PREFIXES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_3

    sget-object v2, Lcom/thegwchr/fuzzy/PedDlcSupport;->PED_LEAF_PREFIXES:[Ljava/lang/String;

    aget-object v2, v2, v1

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method public static isStockDlcPackName(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x1

    if-eqz p0, :cond_b

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_DLC_PACKS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    nop

    const-string v1, "_g9ec"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    const-string v1, "_gen9"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x5

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_DLC_PACKS:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    return v0

    :cond_3
    const-string v1, "patchg9ec"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "patchgen9"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "patchdayg9ec"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "patchdayg9ecng"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "patchdaygen9"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "patchdaygen9ng"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    const-string v1, "g9ec"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "mp_g9ec"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "mpg9ec"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    const-string v3, "mpgen9"

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    goto/16 :goto_2

    :cond_4
    const-string v3, "patchday"

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/16 v4, 0x8

    if-le v3, v4, :cond_7

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_7

    nop

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v4, v3, :cond_5

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isDigit(C)Z

    move-result v3

    if-eqz v3, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_5
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "ng"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "bng"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "cng"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "dng"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "g9ecng"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "gen9"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "gen9ng"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    :cond_6
    return v0

    :cond_7
    const-string v1, "mp20"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->matchesYearSeasonStock(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "patch20"

    invoke-static {p0, v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->matchesYearSeasonStock(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_8

    goto :goto_1

    :cond_8
    return v2

    :cond_9
    :goto_1
    return v0

    :cond_a
    :goto_2
    return v0

    :cond_b
    :goto_3
    return v0
.end method

.method public static isStockPedModelName(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x1

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    sget-object v1, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_PED_EXACT:Ljava/util/Set;

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    const/4 v1, 0x0

    move v2, v1

    :goto_0
    sget-object v3, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_PED_PREFIXES:[Ljava/lang/String;

    array-length v3, v3

    if-ge v2, v3, :cond_3

    sget-object v3, Lcom/thegwchr/fuzzy/PedDlcSupport;->STOCK_PED_PREFIXES:[Ljava/lang/String;

    aget-object v3, v3, v2

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return v0

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return v1

    :cond_4
    :goto_1
    return v0
.end method

.method public static isStreamedPedResourceList(Ljava/util/List;)Z
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_e

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    :cond_0
    nop

    move v1, v0

    move v2, v1

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v1, v3, :cond_c

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    goto/16 :goto_6

    :cond_1
    const/16 v5, 0x5c

    const/16 v6, 0x2f

    invoke-virtual {v3, v5, v6}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    :goto_1
    const-string v5, "/"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :cond_2
    invoke-virtual {v3, v6}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    if-lez v5, :cond_4

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isPedComponentLeaf(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_3

    return v0

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_4
    const-string v5, "_hi.yft"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    return v0

    :cond_5
    const-string v5, ".yft"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, ".ymt"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, ".ydd"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, ".ytd"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_7

    const-string v5, ".yld"

    invoke-virtual {v3, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    goto :goto_2

    :cond_6
    move v5, v0

    goto :goto_3

    :cond_7
    :goto_2
    move v5, v4

    :goto_3
    if-nez v5, :cond_8

    return v0

    :cond_8
    const/16 v5, 0x2e

    invoke-virtual {v3, v5}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    if-le v5, v4, :cond_a

    invoke-virtual {v3, v0, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isValidModelId(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_9

    goto :goto_5

    :cond_9
    :goto_4
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_a
    :goto_5
    return v0

    :cond_b
    :goto_6
    return v0

    :cond_c
    if-lez v2, :cond_d

    move v0, v4

    :cond_d
    return v0

    :cond_e
    :goto_7
    return v0
.end method

.method private static isValidModelId(Ljava/lang/String;)Z
    .locals 6

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_9

    const/16 v2, 0x40

    if-le v1, v2, :cond_1

    goto :goto_2

    :cond_1
    move v2, v0

    :goto_0
    const/4 v3, 0x1

    if-ge v2, v1, :cond_8

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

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

    const/16 v5, 0x2d

    if-ne v4, v5, :cond_5

    goto :goto_1

    :cond_5
    move v3, v0

    :cond_6
    :goto_1
    if-nez v3, :cond_7

    return v0

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_8
    return v3

    :cond_9
    :goto_2
    return v0
.end method

.method private static matchesYearSeasonStock(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    const/4 v1, 0x0

    if-eqz p1, :cond_9

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    add-int/lit8 v2, v0, 0x2

    if-ge p1, v2, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-eqz p1, :cond_8

    add-int/lit8 p1, v0, 0x1

    invoke-virtual {p0, p1}, Ljava/lang/String;->charAt(I)C

    move-result p1

    invoke-static {p1}, Ljava/lang/Character;->isDigit(C)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_2

    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/4 v3, 0x1

    if-ne p1, v2, :cond_2

    return v3

    :cond_2
    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v2, 0x5f

    if-eq p1, v2, :cond_3

    return v1

    :cond_3
    add-int/lit8 v0, v0, 0x3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-lt v0, p1, :cond_4

    return v1

    :cond_4
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    if-ge v0, p1, :cond_7

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result p1

    const/16 v2, 0x30

    if-lt p1, v2, :cond_6

    const/16 v2, 0x39

    if-le p1, v2, :cond_5

    goto :goto_1

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_6
    :goto_1
    return v1

    :cond_7
    return v3

    :cond_8
    :goto_2
    return v1

    :cond_9
    :goto_3
    return v1
.end method

.method public static maybeAugmentPedMetadata(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/io/File;)[Ljava/util/List;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/io/File;",
            ")[",
            "Ljava/util/List;"
        }
    .end annotation

    const-string v0, "PedDlcSupport"

    const/4 v1, 0x0

    if-eqz p0, :cond_c

    :try_start_0
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-nez v2, :cond_c

    if-nez p4, :cond_0

    goto/16 :goto_8

    :cond_0
    const-string v2, "PED_METADATA_FILE"

    const/4 v3, 0x0

    if-eqz p3, :cond_4

    move v4, v3

    :goto_0
    :try_start_1
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_4

    invoke-interface {p3, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "VEHICLE_METADATA_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "HANDLING_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "VEHICLE_VARIATION_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "CARCOLS_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "WEAPONINFO_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "WEAPONINFO_FILE_PATCH"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "WEAPON_METADATA_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "WEAPONCOMPONENTSINFO_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "WEAPON_ANIMATIONS_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    const-string v6, "WEAPON_SHOP_INFO_METADATA_FILE"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    if-eqz v5, :cond_2

    goto :goto_2

    :cond_2
    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    :goto_2
    return-object v1

    :cond_4
    const-string v4, "peds.meta"

    if-eqz p2, :cond_8

    move v5, v3

    :goto_3
    :try_start_2
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_8

    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_5

    goto :goto_4

    :cond_5
    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "addonpeds.meta"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "peds_"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "_peds.meta"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_7

    const-string v7, "pedmodelinfo"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_6

    goto :goto_5

    :cond_6
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    :cond_7
    :goto_5
    return-object v1

    :cond_8
    invoke-static {p0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->detectCustomAddonPeds(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_9

    return-object v1

    :cond_9
    invoke-static {p0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->buildPedsMetaXml(Ljava/util/List;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p4}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_a

    invoke-virtual {p4}, Ljava/io/File;->mkdirs()Z

    :cond_a
    new-instance v6, Ljava/io/File;

    const-string v7, "d4_autogen_peds.meta"

    invoke-direct {v6, p4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance p4, Ljava/io/FileOutputStream;

    invoke-direct {p4, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :try_start_3
    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v5, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v5

    invoke-virtual {p4, v5}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V

    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    if-eqz p1, :cond_b

    if-eqz p2, :cond_b

    if-eqz p3, :cond_b

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v8

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v9

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v10

    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    move v9, v3

    :goto_6
    if-ge v9, v8, :cond_b

    invoke-interface {p1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/io/File;

    invoke-virtual {p4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p2, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v5, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p3, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_b
    invoke-virtual {p4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    iget-object p0, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->name:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "Auto-generated peds.meta for "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, " addon ped(s): "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p0, 0x3

    new-array p0, p0, [Ljava/util/List;

    aput-object p4, p0, v3

    const/4 p1, 0x1

    aput-object v5, p0, p1

    const/4 p1, 0x2

    aput-object v7, p0, p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    return-object p0

    :catchall_0
    move-exception p0

    :try_start_5
    invoke-virtual {p4}, Ljava/io/FileOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception p1

    :try_start_6
    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_7
    throw p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception p0

    const-string p1, "maybeAugmentPedMetadata failed (non-fatal)"

    invoke-static {v0, p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v1

    :cond_c
    :goto_8
    return-object v1
.end method

.method private static parseNodeRecursive([B[BIIIJ[Z)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;
    .locals 13

    move/from16 v3, p4

    const/4 v4, 0x0

    if-ltz v3, :cond_c

    if-ge v3, p2, :cond_c

    aget-boolean v5, p7, v3

    if-eqz v5, :cond_0

    goto/16 :goto_7

    :cond_0
    const/4 v5, 0x1

    aput-boolean v5, p7, v3

    mul-int/lit8 v6, v3, 0x10

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v7

    add-int/lit8 v8, v6, 0x4

    invoke-static {p0, v8}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v8

    add-int/lit8 v9, v6, 0x8

    invoke-static {p0, v9}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v9

    add-int/lit8 v6, v6, 0xc

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v6

    const v10, 0x7fffff00

    const/4 v11, 0x0

    const v12, 0xffff

    if-ne v8, v10, :cond_4

    if-nez v3, :cond_1

    const-string v3, ""

    goto :goto_0

    :cond_1
    and-int v3, v7, v12

    shl-int v3, v3, p3

    invoke-static {p1, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readCString([BI)Ljava/lang/String;

    move-result-object v3

    :goto_0
    new-instance v8, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    invoke-direct {v8, v5, v11, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;-><init>(ZZLjava/lang/String;)V

    nop

    nop

    if-ltz v9, :cond_3

    if-lez v6, :cond_3

    add-int v10, v9, v6

    if-gt v10, p2, :cond_3

    move v4, v9

    :goto_1
    if-ge v4, v10, :cond_3

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move/from16 v3, p3

    move-wide/from16 v5, p5

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->parseNodeRecursive([B[BIIIJ[Z)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v9

    if-eqz v9, :cond_2

    iget-object v0, v8, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v0, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    return-object v8

    :cond_4
    and-int v0, v7, v12

    shl-int v0, v0, p3

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readCString([BI)Ljava/lang/String;

    move-result-object v0

    if-gez v8, :cond_5

    goto :goto_2

    :cond_5
    move v5, v11

    :goto_2
    new-instance v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    invoke-direct {v1, v11, v5, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;-><init>(ZZLjava/lang/String;)V

    const-wide/16 v2, 0x0

    const-wide/16 v10, 0x200

    const v0, 0x7fffff

    if-nez v5, :cond_9

    ushr-int/lit8 v5, v7, 0x10

    and-int/2addr v5, v12

    and-int/lit16 v7, v8, 0xff

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v5, v7

    ushr-int/lit8 v7, v8, 0x8

    and-int/2addr v0, v7

    int-to-long v7, v0

    mul-long/2addr v7, v10

    iput-wide v7, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    iput v5, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    iput v9, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    iput v6, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->encryptionFlag:I

    const-wide v10, 0xffffffffL

    if-lez v5, :cond_6

    int-to-long v5, v5

    goto :goto_3

    :cond_6
    int-to-long v5, v9

    :goto_3
    and-long/2addr v5, v10

    cmp-long v0, v7, v2

    if-ltz v0, :cond_8

    add-long/2addr v7, v5

    cmp-long v0, v7, p5

    if-lez v0, :cond_7

    goto :goto_4

    :cond_7
    iput-wide v5, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    goto :goto_5

    :cond_8
    :goto_4
    return-object v4

    :cond_9
    ushr-int/lit8 v5, v7, 0x10

    and-int/2addr v5, v12

    and-int/lit16 v7, v8, 0xff

    shl-int/lit8 v7, v7, 0x10

    or-int/2addr v5, v7

    ushr-int/lit8 v7, v8, 0x8

    and-int/2addr v0, v7

    int-to-long v7, v0

    mul-long/2addr v7, v10

    const v0, 0xffffff

    if-eq v5, v0, :cond_b

    cmp-long v0, v7, v2

    if-ltz v0, :cond_b

    int-to-long v2, v5

    add-long v10, v7, v2

    cmp-long v0, v10, p5

    if-lez v0, :cond_a

    goto :goto_6

    :cond_a
    iput-wide v7, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    iput-wide v2, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    iput v9, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->resW2:I

    iput v6, v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->resW3:I

    :goto_5
    return-object v1

    :cond_b
    :goto_6
    return-object v4

    :cond_c
    :goto_7
    return-object v4
.end method

.method private static readBinaryNodeBytes(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;J)[B
    .locals 5

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    iget-boolean v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-nez v1, :cond_8

    iget-boolean v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isResource:Z

    if-nez v1, :cond_8

    iget v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->encryptionFlag:I

    if-eqz v1, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-wide v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    const-wide/16 v3, 0x0

    cmp-long v1, v1, v3

    if-lez v1, :cond_7

    iget-wide v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    const-wide/32 v3, 0x100000

    cmp-long v1, v1, v3

    if-lez v1, :cond_1

    goto :goto_2

    :cond_1
    iget-wide v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    iget-wide v3, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    add-long/2addr v1, v3

    cmp-long p2, v1, p2

    if-lez p2, :cond_2

    return-object v0

    :cond_2
    :try_start_0
    iget-wide p2, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    long-to-int p2, p2

    new-array p3, p2, [B

    iget-wide v1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    invoke-virtual {p0, v1, v2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v1, 0x0

    invoke-static {p0, p3, v1, p2}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result p0

    if-ge p0, p2, :cond_3

    return-object v0

    :cond_3
    iget p0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    if-lez p0, :cond_6

    iget p0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    if-lez p0, :cond_6

    iget p0, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    iget p2, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    if-eq p0, p2, :cond_6

    new-instance p0, Ljava/util/zip/Inflater;

    const/4 p2, 0x1

    invoke-direct {p0, p2}, Ljava/util/zip/Inflater;-><init>(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-virtual {p0, p3}, Ljava/util/zip/Inflater;->setInput([B)V

    new-instance p2, Ljava/io/ByteArrayOutputStream;

    iget p1, p1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    const/high16 p3, 0x80000

    invoke-static {p1, p3}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {p2, p1}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/16 p1, 0x1000

    new-array p1, p1, [B

    move p3, v1

    :goto_0
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->finished()Z

    move-result v2

    if-nez v2, :cond_5

    const/high16 v2, 0x100000

    if-ge p3, v2, :cond_5

    invoke-virtual {p0, p1}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v2

    if-gtz v2, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {p2, p1, v1, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    add-int/2addr p3, v2

    goto :goto_0

    :cond_5
    :goto_1
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-virtual {p0}, Ljava/util/zip/Inflater;->end()V

    return-object p1

    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Ljava/util/zip/Inflater;->end()V

    throw p1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    :cond_6
    return-object p3

    :catchall_1
    move-exception p0

    return-object v0

    :cond_7
    :goto_2
    return-object v0

    :cond_8
    :goto_3
    return-object v0
.end method

.method private static readCString([BI)Ljava/lang/String;
    .locals 3

    const-string v0, ""

    if-ltz p1, :cond_3

    array-length v1, p0

    if-lt p1, v1, :cond_0

    goto :goto_1

    :cond_0
    move v1, p1

    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    aget-byte v2, p0, v1

    if-eqz v2, :cond_1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-gt v1, p1, :cond_2

    return-object v0

    :cond_2
    new-instance v0, Ljava/lang/String;

    sub-int/2addr v1, p1

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, p1, v1, v2}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    return-object v0

    :cond_3
    :goto_1
    return-object v0
.end method

.method private static readFully(Ljava/io/RandomAccessFile;[BII)I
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

.method private static readOuterOpenRpfTree(Ljava/io/RandomAccessFile;I[BJ)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v3, 0x0

    if-eqz p2, :cond_5

    const/4 v4, 0x1

    if-lt p1, v4, :cond_5

    const/high16 v4, 0x10000

    if-le p1, v4, :cond_0

    goto :goto_1

    :cond_0
    int-to-long v5, p1

    const-wide/16 v7, 0x10

    mul-long/2addr v5, v7

    add-long v9, v5, v7

    array-length v11, p2

    int-to-long v11, v11

    add-long/2addr v9, v11

    cmp-long v9, v9, p3

    if-lez v9, :cond_1

    return-object v3

    :cond_1
    long-to-int v5, v5

    new-array v6, v5, [B

    invoke-virtual {p0, v7, v8}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v7, 0x0

    invoke-static {p0, v6, v7, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v0

    if-ge v0, v5, :cond_2

    return-object v3

    :cond_2
    const/4 v0, 0x4

    invoke-static {v6, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v0

    const v5, 0x7fffff00

    if-eq v0, v5, :cond_3

    return-object v3

    :cond_3
    move v3, v7

    :goto_0
    array-length v0, p2

    ushr-int/2addr v0, v3

    if-le v0, v4, :cond_4

    const/16 v0, 0x8

    if-ge v3, v0, :cond_4

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    new-array v7, p1, [Z

    const/4 v4, 0x0

    move v2, p1

    move-object v1, p2

    move-object v0, v6

    move-wide/from16 v5, p3

    invoke-static/range {v0 .. v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->parseNodeRecursive([B[BIIIJ[Z)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v0

    return-object v0

    :cond_5
    :goto_1
    return-object v3
.end method

.method public static repairLegacyAutogenPedPacks(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->repairLegacyAutogenPedPacks(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;)I

    move-result p0

    return p0
.end method

.method public static repairLegacyAutogenPedPacks(Landroid/content/Context;Ljava/lang/String;Ljava/util/ArrayList;)I
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    move-object/from16 v0, p1

    const-string v1, "|"

    :try_start_0
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->collectDlcRoots(Ljava/util/Map;Ljava/io/File;)V

    :cond_0
    if-eqz p2, :cond_1

    move-object/from16 v0, p2

    goto :goto_0

    :cond_1
    invoke-static/range {p0 .. p1}, Lcom/d4trainer/plus/OpenIVModSync;->collectActiveModsDirs(Landroid/content/Context;Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_3

    const/4 v4, 0x0

    :goto_1
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v4, v5, :cond_3

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-eqz v5, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v3, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->collectDlcRoots(Ljava/util/Map;Ljava/io/File;)V

    invoke-static {v3, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->addUniqueDir(Ljava/util/Map;Ljava/io/File;)V

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_3
    new-instance v4, Ljava/util/LinkedHashSet;

    invoke-direct {v4}, Ljava/util/LinkedHashSet;-><init>()V

    nop

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    nop

    const/4 v6, 0x0

    if-eqz p0, :cond_7

    :try_start_1
    new-instance v7, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v0

    const-string v8, "d4t_ped_dlc_verified.txt"

    invoke-direct {v7, v0, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    :try_start_2
    invoke-virtual {v7}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v6, Ljava/io/BufferedReader;

    new-instance v0, Ljava/io/FileReader;

    invoke-direct {v0, v7}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    const/16 v8, 0x2000

    invoke-direct {v6, v0, v8}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_4
    :goto_2
    :try_start_3
    invoke-virtual {v6}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    invoke-virtual {v5, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :cond_5
    :try_start_4
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v8, v0

    :try_start_5
    invoke-virtual {v6}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    :try_start_6
    invoke-virtual {v8, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v8
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :cond_6
    :goto_4
    move-object v6, v7

    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_4

    :catchall_3
    move-exception v0

    :cond_7
    :goto_5
    nop

    :try_start_7
    new-instance v7, Ljava/util/HashSet;

    invoke-direct {v7}, Ljava/util/HashSet;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_a

    const/4 v0, 0x0

    const/4 v8, 0x0

    :goto_6
    :try_start_8
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v9
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    if-nez v9, :cond_8

    goto :goto_6

    :cond_8
    move v10, v8

    const/4 v11, 0x0

    move v8, v0

    :goto_7
    :try_start_9
    array-length v0, v9

    if-ge v11, v0, :cond_11

    aget-object v0, v9, v11

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v12

    if-nez v12, :cond_9

    move-object/from16 p0, v3

    goto/16 :goto_9

    :cond_9
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v12

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_a

    move-object/from16 p0, v3

    goto/16 :goto_9

    :cond_a
    new-instance v12, Ljava/io/File;

    const-string v13, "dlc.rpf"

    invoke-direct {v12, v0, v13}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v13

    const-wide/16 v15, 0x40

    cmp-long v0, v13, v15

    if-ltz v0, :cond_f

    invoke-virtual {v12}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {v12}, Ljava/io/File;->canWrite()Z

    move-result v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    if-nez v0, :cond_b

    move-object/from16 p0, v3

    goto :goto_9

    :cond_b
    :try_start_a
    invoke-virtual {v12}, Ljava/io/File;->getCanonicalPath()Ljava/lang/String;

    move-result-object v0
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    goto :goto_8

    :catchall_4
    move-exception v0

    :try_start_b
    invoke-virtual {v12}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    :goto_8
    invoke-virtual {v4, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    move-result v15

    if-nez v15, :cond_c

    move-object/from16 p0, v3

    goto :goto_9

    :cond_c
    move-object/from16 p0, v3

    invoke-virtual {v12}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-virtual {v7, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_d
    invoke-static {v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->repairSingleAutogenPedDlc(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_e

    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    :cond_e
    invoke-virtual {v7, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    const/4 v8, 0x1

    goto :goto_9

    :cond_f
    move-object/from16 p0, v3

    goto :goto_9

    :cond_10
    move-object/from16 p0, v3

    :goto_9
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, p0

    goto/16 :goto_7

    :cond_11
    move-object/from16 p0, v3

    move v0, v8

    move v8, v10

    goto/16 :goto_6

    :catchall_5
    move-exception v0

    move v2, v10

    goto/16 :goto_d

    :cond_12
    if-eqz v6, :cond_15

    if-nez v0, :cond_13

    :try_start_c
    invoke-virtual {v7}, Ljava/util/HashSet;->size()I

    move-result v0

    invoke-virtual {v5}, Ljava/util/HashSet;->size()I

    move-result v1

    if-eq v0, v1, :cond_15

    :cond_13
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_a

    :cond_14
    new-instance v1, Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ".tmp"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    :try_start_d
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :try_start_e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V

    invoke-virtual {v1, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_15

    invoke-virtual {v6}, Ljava/io/File;->delete()Z

    invoke-virtual {v1, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_c

    :catchall_6
    move-exception v0

    move-object v1, v0

    :try_start_f
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    goto :goto_b

    :catchall_7
    move-exception v0

    :try_start_10
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v1
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    :catchall_8
    move-exception v0

    :cond_15
    :goto_c
    nop

    goto :goto_e

    :catchall_9
    move-exception v0

    move v2, v8

    goto :goto_d

    :catchall_a
    move-exception v0

    const/4 v2, 0x0

    :goto_d
    const-string v1, "PedDlcSupport"

    const-string v3, "repairLegacyAutogenPedPacks error (non-fatal)"

    invoke-static {v1, v3, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move v8, v2

    :goto_e
    return v8
.end method

.method static repairSingleAutogenPedDlc(Ljava/io/File;)Z
    .locals 21

    move-object/from16 v1, p0

    const-string v2, "PedDlcSupport"

    const-string v0, "common/data/peds.meta"

    const-string v3, "setup2.xml"

    const-string v4, "r"

    const-string v5, "content.xml"

    const/4 v6, 0x0

    if-eqz v1, :cond_2d

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_2d

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v7

    const-wide/16 v9, 0x40

    cmp-long v7, v7, v9

    if-gez v7, :cond_0

    move/from16 v16, v6

    goto/16 :goto_15

    :cond_0
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    :try_start_0
    new-instance v8, Ljava/io/RandomAccessFile;

    invoke-direct {v8, v1, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_9

    :try_start_1
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v11

    const/16 v13, 0x10

    new-array v14, v13, [B

    move-wide v15, v9

    const-wide/16 v9, 0x0

    invoke-virtual {v8, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {v8, v14, v6, v13}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v9
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    if-ge v9, v13, :cond_1

    :try_start_2
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_9

    return v6

    :cond_1
    :try_start_3
    invoke-static {v14, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v9

    const/4 v10, 0x4

    invoke-static {v14, v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v10

    move-wide/from16 v17, v15

    const/16 v15, 0x8

    invoke-static {v14, v15}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v15

    const/16 v6, 0xc

    invoke-static {v14, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v6

    const v14, 0x52504637

    if-ne v9, v14, :cond_2c

    invoke-static {v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isOpenEnc(I)Z

    move-result v6

    if-eqz v6, :cond_2c

    const/4 v6, 0x2

    if-lt v10, v6, :cond_2c

    const/16 v6, 0x80

    if-gt v10, v6, :cond_2c

    if-lt v15, v13, :cond_2c

    const/high16 v6, 0x10000

    if-gt v15, v6, :cond_2c

    int-to-long v13, v10

    const-wide/16 v19, 0x10

    mul-long v13, v13, v19

    add-long v13, v13, v19

    move-object v6, v2

    int-to-long v1, v15

    add-long/2addr v1, v13

    cmp-long v1, v1, v11

    if-lez v1, :cond_2

    goto/16 :goto_13

    :cond_2
    new-array v1, v15, [B

    invoke-virtual {v8, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v2, 0x0

    invoke-static {v8, v1, v2, v15}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v9
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    if-ge v9, v15, :cond_3

    :try_start_4
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_9

    return v2

    :cond_3
    :try_start_5
    new-instance v2, Ljava/lang/String;

    sget-object v9, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v2, v1, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v9

    if-ltz v9, :cond_2b

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v2

    if-gez v2, :cond_4

    goto/16 :goto_12

    :cond_4
    invoke-static {v8, v10, v1, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readOuterOpenRpfTree(Ljava/io/RandomAccessFile;I[BJ)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_7

    if-nez v1, :cond_5

    :try_start_6
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_9

    const/16 v16, 0x0

    return v16

    :cond_5
    :try_start_7
    invoke-static {v1, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findNodeByPath(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v2

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findNodeByPath(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v3

    if-eqz v2, :cond_2a

    if-nez v3, :cond_6

    goto/16 :goto_11

    :cond_6
    invoke-static {v8, v2, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readBinaryNodeBytes(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;J)[B

    move-result-object v2
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    if-nez v2, :cond_7

    :try_start_8
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_9

    const/16 v16, 0x0

    return v16

    :cond_7
    :try_start_9
    new-instance v9, Ljava/lang/String;

    sget-object v10, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v9, v2, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v2, "_AUTOGEN"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_7

    if-nez v2, :cond_8

    :try_start_a
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_9

    const/16 v16, 0x0

    return v16

    :cond_8
    :try_start_b
    const-string v2, "PEDSTREAM_FILE"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_9

    const-string v2, "stream.rpf"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    if-nez v2, :cond_9

    :try_start_c
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_9

    const/16 v16, 0x0

    return v16

    :cond_9
    :try_start_d
    const-string v2, "VEHICLE_METADATA_FILE"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string v2, "HANDLING_FILE"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_29

    const-string v2, "WEAPONINFO_FILE"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_a

    goto/16 :goto_10

    :cond_a
    const-string v2, "PED_METADATA_FILE"

    invoke-virtual {v9, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findNodeByPath(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v10

    if-eqz v10, :cond_b

    const/4 v14, 0x1

    goto :goto_0

    :cond_b
    const/4 v14, 0x0

    :goto_0
    invoke-static {v9}, Lcom/thegwchr/fuzzy/PedDlcSupport;->hasStreamRpfAsRpfFile(Ljava/lang/String;)Z

    move-result v15

    nop

    if-eqz v14, :cond_d

    invoke-static {v8, v10, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readBinaryNodeBytes(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;J)[B

    move-result-object v10

    if-eqz v10, :cond_c

    new-instance v13, Ljava/lang/String;

    move/from16 v20, v2

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v13, v10, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const-string v2, "<SuperlodType>SLOD_HUMAN</SuperlodType>"

    invoke-virtual {v13, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    const-string v2, "<residentTxd>vehshare</residentTxd>"

    invoke-virtual {v13, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    if-eqz v2, :cond_e

    const/4 v2, 0x1

    goto :goto_2

    :cond_c
    move/from16 v20, v2

    goto :goto_1

    :cond_d
    move/from16 v20, v2

    :cond_e
    :goto_1
    const/4 v2, 0x0

    :goto_2
    if-eqz v20, :cond_f

    if-eqz v14, :cond_f

    if-nez v15, :cond_f

    if-nez v2, :cond_f

    nop

    :try_start_e
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_9

    const/16 v16, 0x0

    return v16

    :cond_f
    if-nez v20, :cond_11

    :try_start_f
    invoke-static {v8, v3, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readBinaryNodeBytes(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;J)[B

    move-result-object v3
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_7

    if-nez v3, :cond_10

    :try_start_10
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_9

    const/16 v16, 0x0

    return v16

    :cond_10
    :try_start_11
    new-instance v10, Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v10, v3, v13}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    goto :goto_3

    :cond_11
    const/4 v10, 0x0

    :goto_3
    invoke-static {v8, v1, v11, v12, v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->collectNestedRpfPaths(Ljava/io/RandomAccessFile;Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;JLjava/util/List;)V
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_7

    :try_start_12
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    nop

    invoke-static {v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->detectCustomAddonPeds(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_12

    const/16 v16, 0x0

    return v16

    :cond_12
    nop

    const/4 v7, 0x0

    :goto_4
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    if-ge v7, v8, :cond_14

    invoke-interface {v3, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    iget-boolean v8, v8, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->streamed:Z

    if-eqz v8, :cond_13

    nop

    const/4 v7, 0x1

    goto :goto_5

    :cond_13
    add-int/lit8 v7, v7, 0x1

    goto :goto_4

    :cond_14
    const/4 v7, 0x0

    :goto_5
    if-eqz v20, :cond_16

    if-nez v14, :cond_15

    goto :goto_6

    :cond_15
    const/4 v8, 0x0

    goto :goto_7

    :cond_16
    :goto_6
    const/4 v8, 0x1

    :goto_7
    if-nez v8, :cond_17

    if-eqz v2, :cond_17

    const/4 v2, 0x1

    goto :goto_8

    :cond_17
    const/4 v2, 0x0

    :goto_8
    if-eqz v7, :cond_18

    if-eqz v15, :cond_18

    const/4 v7, 0x1

    goto :goto_9

    :cond_18
    const/4 v7, 0x0

    :goto_9
    if-nez v8, :cond_19

    if-nez v2, :cond_19

    if-nez v7, :cond_19

    const/16 v16, 0x0

    return v16

    :cond_19
    nop

    if-nez v20, :cond_1c

    sget-object v11, Lcom/thegwchr/fuzzy/PedDlcSupport;->DEVICE_NAME_PAT:Ljava/util/regex/Pattern;

    invoke-virtual {v11, v10}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v10

    invoke-virtual {v10}, Ljava/util/regex/Matcher;->find()Z

    move-result v11

    if-nez v11, :cond_1a

    const/16 v16, 0x0

    return v16

    :cond_1a
    const/16 v16, 0x0

    const/4 v11, 0x1

    invoke-virtual {v10, v11}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_1b

    return v16

    :cond_1b
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v11, ":/common/data/peds.meta"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->injectPedMetaIntoContentXml(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1d

    const/16 v16, 0x0

    return v16

    :cond_1c
    move-object v10, v9

    :cond_1d
    if-eqz v7, :cond_1e

    invoke-static {v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->upgradeStreamRpfFileTypeToPedStream(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_1e

    const/16 v16, 0x0

    return v16

    :cond_1e
    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_20

    invoke-static {v1, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findNodeByPath(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v5

    if-nez v5, :cond_1f

    const/4 v9, 0x0

    return v9

    :cond_1f
    const/4 v9, 0x0

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    iput-object v10, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->newBytes:[B

    iput v9, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    array-length v10, v10

    iput v10, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    iput v9, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->encryptionFlag:I

    :cond_20
    if-nez v8, :cond_21

    if-eqz v2, :cond_23

    :cond_21
    invoke-static {v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->buildPedsMetaXml(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v5}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findNodeByPath(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v0

    if-nez v0, :cond_22

    const-string v0, "common"

    invoke-static {v1, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findOrCreateDir(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v0

    const-string v5, "data"

    invoke-static {v0, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->findOrCreateDir(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/lang/String;)Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move-result-object v0

    new-instance v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    const-string v8, "peds.meta"

    const/4 v9, 0x0

    invoke-direct {v5, v9, v9, v8}, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;-><init>(ZZLjava/lang/String;)V

    iget-object v0, v0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v0, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object v0, v5

    goto :goto_a

    :cond_22
    const/4 v9, 0x0

    :goto_a
    iput-object v2, v0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->newBytes:[B

    iput v9, v0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    array-length v2, v2

    iput v2, v0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    iput v9, v0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->encryptionFlag:I

    :cond_23
    invoke-static {v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->sortTreeRecursive(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;)V

    new-instance v2, Ljava/io/File;

    invoke-virtual/range {p0 .. p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v8

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, ".d4_pedrepair_"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v8, ".tmp"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v0, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :try_start_13
    new-instance v5, Ljava/io/RandomAccessFile;
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_6

    move-object/from16 v9, p0

    :try_start_14
    invoke-direct {v5, v9, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_5

    :try_start_15
    new-instance v4, Ljava/io/RandomAccessFile;

    const-string v0, "rw"

    invoke-direct {v4, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_3

    :try_start_16
    invoke-static {v1, v5, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeRepackedRpf7(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_1

    :try_start_17
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_3

    :try_start_18
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V

    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v0

    cmp-long v0, v0, v17

    if-gez v0, :cond_24

    goto/16 :goto_c

    :cond_24
    new-instance v0, Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v4

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v11, ".d4_pedrepair_bak_"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_5

    if-eqz v1, :cond_27

    :try_start_19
    invoke-virtual {v2, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1
    :try_end_19
    .catchall {:try_start_19 .. :try_end_19} :catchall_0

    if-eqz v1, :cond_26

    :try_start_1a
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;

    iget-object v1, v3, Lcom/thegwchr/fuzzy/PedDlcSupport$AddonPedSpec;->name:Ljava/lang/String;

    if-eqz v7, :cond_25

    const-string v3, " [PEDSTREAM_FILE+SLOD_KEEP_LOWEST]"

    goto :goto_b

    :cond_25
    const-string v3, " [peds.meta]"

    :goto_b
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Auto-repaired ped dlc.rpf: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " -> "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_5

    const/16 v19, 0x1

    return v19

    :cond_26
    :try_start_1b
    invoke-virtual {v0, v9}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_0

    const/16 v16, 0x0

    return v16

    :catchall_0
    move-exception v0

    const/16 v16, 0x0

    goto :goto_f

    :cond_27
    const/16 v16, 0x0

    :try_start_1c
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    return v16

    :cond_28
    :goto_c
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_5

    const/16 v16, 0x0

    return v16

    :catchall_1
    move-exception v0

    move-object v1, v0

    :try_start_1d
    invoke-virtual {v4}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1d
    .catchall {:try_start_1d .. :try_end_1d} :catchall_2

    goto :goto_d

    :catchall_2
    move-exception v0

    :try_start_1e
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_d
    throw v1
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_3

    :catchall_3
    move-exception v0

    move-object v1, v0

    :try_start_1f
    invoke-virtual {v5}, Ljava/io/RandomAccessFile;->close()V
    :try_end_1f
    .catchall {:try_start_1f .. :try_end_1f} :catchall_4

    goto :goto_e

    :catchall_4
    move-exception v0

    :try_start_20
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_e
    throw v1
    :try_end_20
    .catchall {:try_start_20 .. :try_end_20} :catchall_5

    :catchall_5
    move-exception v0

    goto :goto_f

    :catchall_6
    move-exception v0

    move-object/from16 v9, p0

    :goto_f
    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Failed repacking legacy ped dlc.rpf: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v6, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    const/16 v16, 0x0

    return v16

    :cond_29
    :goto_10
    nop

    :try_start_21
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V

    const/16 v16, 0x0

    return v16

    :cond_2a
    :goto_11
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V

    const/16 v16, 0x0

    return v16

    :cond_2b
    :goto_12
    nop

    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V

    const/16 v16, 0x0

    return v16

    :cond_2c
    :goto_13
    nop

    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_21
    .catchall {:try_start_21 .. :try_end_21} :catchall_9

    const/16 v16, 0x0

    return v16

    :catchall_7
    move-exception v0

    move-object v1, v0

    :try_start_22
    invoke-virtual {v8}, Ljava/io/RandomAccessFile;->close()V
    :try_end_22
    .catchall {:try_start_22 .. :try_end_22} :catchall_8

    goto :goto_14

    :catchall_8
    move-exception v0

    :try_start_23
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_14
    throw v1
    :try_end_23
    .catchall {:try_start_23 .. :try_end_23} :catchall_9

    :catchall_9
    move-exception v0

    const/16 v16, 0x0

    return v16

    :cond_2d
    move/from16 v16, v6

    :goto_15
    return v16
.end method

.method private static scanNestedRpfTocPaths(Ljava/io/RandomAccessFile;JJLjava/util/List;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/RandomAccessFile;",
            "JJ",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/16 v0, 0x10

    :try_start_0
    new-array v1, v0, [B

    invoke-virtual/range {p0 .. p2}, Ljava/io/RandomAccessFile;->seek(J)V

    const/4 v2, 0x0

    invoke-static {p0, v1, v2, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, v0, :cond_0

    return-void

    :cond_0
    invoke-static {v1, v2}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v1, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v6

    const/16 v4, 0x8

    invoke-static {v1, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v5

    const/16 v7, 0xc

    invoke-static {v1, v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v1

    const v7, 0x52504637

    if-ne v0, v7, :cond_7

    invoke-static {v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isOpenEnc(I)Z

    move-result v0

    if-eqz v0, :cond_7

    const/4 v0, 0x1

    if-lt v6, v0, :cond_7

    const/high16 v1, 0x10000

    if-gt v6, v1, :cond_7

    if-lt v5, v0, :cond_7

    const/high16 v0, 0x800000

    if-le v5, v0, :cond_1

    goto :goto_1

    :cond_1
    int-to-long v7, v6

    const-wide/16 v9, 0x10

    mul-long/2addr v7, v9

    add-long/2addr v9, v7

    int-to-long v11, v5

    add-long/2addr v9, v11

    cmp-long v0, v9, p3

    if-lez v0, :cond_2

    return-void

    :cond_2
    long-to-int v0, v7

    new-array v7, v0, [B

    new-array v8, v5, [B

    invoke-static {p0, v7, v2, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v9

    if-ge v9, v0, :cond_3

    return-void

    :cond_3
    invoke-static {p0, v8, v2, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result p0

    if-ge p0, v5, :cond_4

    return-void

    :cond_4
    invoke-static {v7, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result p0

    const v0, 0x7fffff00

    if-eq p0, v0, :cond_5

    return-void

    :cond_5
    nop

    :goto_0
    ushr-int p0, v5, v2

    if-le p0, v1, :cond_6

    if-ge v2, v4, :cond_6

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_6
    new-array v10, v6, [Z

    const-string v9, ""

    move-object v5, v8

    const/4 v8, 0x0

    move-object/from16 v11, p5

    move-object v4, v7

    move v7, v2

    invoke-static/range {v4 .. v11}, Lcom/thegwchr/fuzzy/PedDlcSupport;->walkNestedPaths([B[BIIILjava/lang/String;[ZLjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :cond_7
    :goto_1
    return-void

    :catchall_0
    move-exception v0

    :goto_2
    nop

    return-void
.end method

.method public static sortArchiveEntriesShallowFirst(Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/thegwchr/fuzzy/ModsEngine$ArchiveEntryRef;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/thegwchr/fuzzy/PedDlcSupport$1;

    invoke-direct {v0}, Lcom/thegwchr/fuzzy/PedDlcSupport$1;-><init>()V

    invoke-static {p0, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method private static sortTreeRecursive(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;)V
    .locals 2

    iget-boolean v0, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-nez v0, :cond_0

    return-void

    :cond_0
    iget-object v0, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    new-instance v1, Lcom/thegwchr/fuzzy/PedDlcSupport$2;

    invoke-direct {v1}, Lcom/thegwchr/fuzzy/PedDlcSupport$2;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    invoke-static {v1}, Lcom/thegwchr/fuzzy/PedDlcSupport;->sortTreeRecursive(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static upgradeStreamRpfFileTypeToPedStream(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const-string v1, "<dataFiles>"

    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    const-string v2, "</dataFiles>"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    goto :goto_0

    :cond_1
    const/4 v2, -0x1

    :goto_0
    if-ltz v1, :cond_9

    if-gez v2, :cond_2

    goto :goto_3

    :cond_2
    nop

    nop

    const/4 v3, 0x0

    :goto_1
    if-ge v1, v2, :cond_7

    const-string v4, "<Item>"

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v1

    if-ltz v1, :cond_7

    if-lt v1, v2, :cond_3

    goto :goto_2

    :cond_3
    const-string v4, "</Item>"

    invoke-virtual {p0, v4, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-ltz v5, :cond_7

    if-le v5, v2, :cond_4

    goto :goto_2

    :cond_4
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    add-int/2addr v4, v5

    const-string v5, "stream.rpf</filename>"

    invoke-static {p0, v1, v4, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->containsAsciiIgnoreCaseRange(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "<fileType>RPF_FILE</fileType>"

    invoke-static {p0, v1, v4, v5}, Lcom/thegwchr/fuzzy/PedDlcSupport;->containsExactRange(Ljava/lang/String;IILjava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    if-nez v0, :cond_5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x10

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    :cond_5
    invoke-virtual {v0, p0, v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    const-string v3, "<fileType>PEDSTREAM_FILE</fileType>"

    invoke-virtual {v1, v5, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v3, v4

    :cond_6
    nop

    move v1, v4

    goto :goto_1

    :cond_7
    :goto_2
    if-nez v0, :cond_8

    return-object p0

    :cond_8
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {v0, p0, v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_3
    return-object p0

    :cond_a
    :goto_4
    return-object v0
.end method

.method private static walkNestedPaths([B[BIIILjava/lang/String;[ZLjava/util/List;)V
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B[BIII",
            "Ljava/lang/String;",
            "[Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move/from16 v3, p4

    if-ltz v3, :cond_b

    if-ge v3, p2, :cond_b

    aget-boolean v4, p6, v3

    if-eqz v4, :cond_0

    goto/16 :goto_7

    :cond_0
    const/4 v4, 0x1

    aput-boolean v4, p6, v3

    mul-int/lit8 v4, v3, 0x10

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v5

    add-int/lit8 v6, v4, 0x4

    invoke-static {p0, v6}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v6

    add-int/lit8 v7, v4, 0x8

    invoke-static {p0, v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v7

    add-int/lit8 v4, v4, 0xc

    invoke-static {p0, v4}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v4

    const v8, 0x7fffff00

    if-eq v6, v8, :cond_1

    return-void

    :cond_1
    const v9, 0xffff

    if-nez v3, :cond_2

    const-string v3, ""

    goto :goto_0

    :cond_2
    and-int v3, v5, v9

    shl-int/2addr v3, p3

    invoke-static {p1, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readCString([BI)Ljava/lang/String;

    move-result-object v3

    :goto_0
    invoke-virtual/range {p5 .. p5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const-string v10, "/"

    if-eqz v5, :cond_3

    :goto_1
    move-object v5, v3

    goto :goto_2

    :cond_3
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_4

    move-object/from16 v5, p5

    goto :goto_2

    :cond_4
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 v6, p5

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    :goto_2
    nop

    nop

    if-ltz v7, :cond_a

    if-lez v4, :cond_a

    add-int v11, v7, v4

    if-le v11, p2, :cond_5

    goto :goto_6

    :cond_5
    move v4, v7

    :goto_3
    if-ge v4, v11, :cond_9

    mul-int/lit8 v3, v4, 0x10

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v6

    add-int/lit8 v3, v3, 0x4

    invoke-static {p0, v3}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readLeInt([BI)I

    move-result v3

    if-ne v3, v8, :cond_6

    move-object v0, p0

    move-object v1, p1

    move v2, p2

    move v3, p3

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    invoke-static/range {v0 .. v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->walkNestedPaths([B[BIIILjava/lang/String;[ZLjava/util/List;)V

    goto :goto_5

    :cond_6
    and-int v0, v6, v9

    shl-int/2addr v0, p3

    invoke-static {p1, v0}, Lcom/thegwchr/fuzzy/PedDlcSupport;->readCString([BI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    goto :goto_4

    :cond_7
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_4
    move-object/from16 v7, p7

    invoke-interface {v7, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_8
    move-object/from16 v7, p7

    :goto_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_9
    return-void

    :cond_a
    :goto_6
    return-void

    :cond_b
    :goto_7
    return-void
.end method

.method private static writeLeInt([BII)V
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

.method private static writeRepackedRpf7(Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;Ljava/io/RandomAccessFile;Ljava/io/RandomAccessFile;)V
    .locals 20
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x0

    iput v4, v0, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->flatIndex:I

    move v0, v4

    :goto_0
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_1

    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    iget-boolean v6, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-eqz v6, :cond_0

    move v6, v4

    :goto_1
    iget-object v7, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_0

    iget-object v7, v5, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v7, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    iput v8, v7, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->flatIndex:I

    invoke-interface {v3, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    nop

    move v0, v4

    :goto_2
    const/high16 v5, 0x10000

    const v6, 0xffff

    const/16 v7, 0x8

    if-gt v0, v7, :cond_a

    const/4 v8, 0x1

    shl-int v9, v8, v0

    sub-int/2addr v9, v8

    new-instance v10, Ljava/io/ByteArrayOutputStream;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v11

    mul-int/lit8 v11, v11, 0x14

    const/16 v12, 0x200

    invoke-static {v12, v11}, Ljava/lang/Math;->max(II)I

    move-result v11

    invoke-direct {v10, v11}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    nop

    move v11, v4

    :goto_3
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v12

    if-ge v11, v12, :cond_5

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    :goto_4
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v13

    and-int/2addr v13, v9

    if-eqz v13, :cond_2

    invoke-virtual {v10, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_4

    :cond_2
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v13

    ushr-int/2addr v13, v0

    if-le v13, v6, :cond_3

    nop

    move v8, v4

    goto :goto_5

    :cond_3
    iput v13, v12, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->nameOffset:I

    if-lez v11, :cond_4

    iget-object v13, v12, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    if-eqz v13, :cond_4

    iget-object v13, v12, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_4

    iget-object v12, v12, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->name:Ljava/lang/String;

    sget-object v13, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v12, v13}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/io/ByteArrayOutputStream;->write([B)V

    :cond_4
    invoke-virtual {v10, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_3

    :cond_5
    :goto_5
    if-nez v8, :cond_6

    goto :goto_8

    :cond_6
    :goto_6
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    and-int/lit8 v8, v8, 0xf

    if-eqz v8, :cond_7

    invoke-virtual {v10, v4}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_6

    :cond_7
    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v8

    move v9, v4

    :goto_7
    ushr-int v11, v8, v9

    if-le v11, v5, :cond_8

    if-ge v9, v7, :cond_8

    add-int/lit8 v9, v9, 0x1

    goto :goto_7

    :cond_8
    if-ne v9, v0, :cond_9

    invoke-virtual {v10}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    goto :goto_9

    :cond_9
    :goto_8
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_2

    :cond_a
    const/4 v0, 0x0

    :goto_9
    if-eqz v0, :cond_17

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v8

    int-to-long v9, v8

    const-wide/16 v11, 0x10

    mul-long/2addr v9, v11

    add-long/2addr v9, v11

    array-length v11, v0

    int-to-long v11, v11

    add-long/2addr v9, v11

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->align512(J)J

    move-result-wide v9

    new-array v11, v5, [B

    move v12, v4

    :goto_a
    if-ge v12, v8, :cond_10

    invoke-interface {v3, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    move/from16 p0, v6

    iget-boolean v6, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-eqz v6, :cond_b

    move v15, v8

    goto :goto_c

    :cond_b
    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->align512(J)J

    move-result-wide v9

    iput-wide v9, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->dstOffset:J

    invoke-virtual {v2, v9, v10}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-object v6, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->newBytes:[B

    if-eqz v6, :cond_c

    iget-object v6, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->newBytes:[B

    invoke-virtual {v2, v6}, Ljava/io/RandomAccessFile;->write([B)V

    iget-object v6, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->newBytes:[B

    array-length v6, v6

    int-to-long v13, v6

    add-long/2addr v9, v13

    move v15, v8

    goto :goto_c

    :cond_c
    const-wide/16 v16, 0x0

    iget-wide v13, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    cmp-long v6, v13, v16

    if-lez v6, :cond_f

    iget-wide v13, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcOffset:J

    invoke-virtual {v1, v13, v14}, Ljava/io/RandomAccessFile;->seek(J)V

    iget-wide v13, v15, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    :goto_b
    cmp-long v6, v13, v16

    if-lez v6, :cond_e

    move v15, v8

    int-to-long v7, v5

    invoke-static {v13, v14, v7, v8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v7

    long-to-int v7, v7

    invoke-virtual {v1, v11, v4, v7}, Ljava/io/RandomAccessFile;->read([BII)I

    move-result v7

    if-lez v7, :cond_d

    invoke-virtual {v2, v11, v4, v7}, Ljava/io/RandomAccessFile;->write([BII)V

    int-to-long v7, v7

    sub-long/2addr v13, v7

    add-long/2addr v9, v7

    move v8, v15

    const/16 v7, 0x8

    goto :goto_b

    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "Unexpected EOF copying RPF payload"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    move v15, v8

    goto :goto_c

    :cond_f
    move v15, v8

    :goto_c
    add-int/lit8 v12, v12, 0x1

    move/from16 v6, p0

    move v8, v15

    const/16 v7, 0x8

    goto :goto_a

    :cond_10
    move/from16 p0, v6

    move v15, v8

    const-wide/16 v16, 0x0

    invoke-static {v9, v10}, Lcom/thegwchr/fuzzy/PedDlcSupport;->align512(J)J

    move-result-wide v7

    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v9

    cmp-long v1, v7, v9

    if-lez v1, :cond_11

    invoke-virtual {v2, v7, v8}, Ljava/io/RandomAccessFile;->setLength(J)V

    :cond_11
    const/16 v1, 0x10

    new-array v5, v1, [B

    const v7, 0x52504637

    invoke-static {v5, v4, v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    const/4 v7, 0x4

    invoke-static {v5, v7, v15}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    array-length v7, v0

    const/16 v6, 0x8

    invoke-static {v5, v6, v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    const v7, 0x4e45504f    # 8.2759366E8f

    const/16 v8, 0xc

    invoke-static {v5, v8, v7}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    mul-int/lit8 v8, v15, 0x10

    new-array v7, v8, [B

    move v8, v4

    :goto_d
    if-ge v8, v15, :cond_16

    invoke-interface {v3, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    mul-int/lit8 v10, v8, 0x10

    iget-boolean v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isDir:Z

    if-eqz v11, :cond_13

    iget v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->nameOffset:I

    invoke-static {v7, v10, v11}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v11, v10, 0x4

    const v12, 0x7fffff00

    invoke-static {v7, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    iget-object v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-eqz v11, :cond_12

    move v11, v4

    goto :goto_e

    :cond_12
    iget-object v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;

    iget v11, v11, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->flatIndex:I

    :goto_e
    add-int/lit8 v12, v10, 0x8

    invoke-static {v7, v12, v11}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v10, v10, 0xc

    iget-object v9, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->children:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    invoke-static {v7, v10, v9}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    const/16 v6, 0x8

    goto/16 :goto_10

    :cond_13
    iget-boolean v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->isResource:Z

    if-nez v11, :cond_14

    iget v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->compressedSize:I

    const p1, 0x7fffff

    const-wide/16 v18, 0x200

    iget-wide v12, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->dstOffset:J

    div-long v12, v12, v18

    long-to-int v12, v12

    iget v13, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->nameOffset:I

    and-int v13, v13, p0

    and-int v14, v11, p0

    shl-int/2addr v14, v1

    or-int/2addr v13, v14

    ushr-int/2addr v11, v1

    and-int/lit16 v11, v11, 0xff

    and-int v12, v12, p1

    const/16 v6, 0x8

    shl-int/2addr v12, v6

    or-int/2addr v11, v12

    invoke-static {v7, v10, v13}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v12, v10, 0x4

    invoke-static {v7, v12, v11}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v11, v10, 0x8

    iget v12, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->uncompressedSize:I

    invoke-static {v7, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v10, v10, 0xc

    iget v9, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->encryptionFlag:I

    invoke-static {v7, v10, v9}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    const/16 v6, 0x8

    goto :goto_10

    :cond_14
    const p1, 0x7fffff

    const-wide/16 v18, 0x200

    iget-wide v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    const-wide/32 v13, 0xffffff

    cmp-long v11, v11, v13

    if-ltz v11, :cond_15

    const v11, 0xffffff

    goto :goto_f

    :cond_15
    iget-wide v11, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->srcPayloadLen:J

    long-to-int v11, v11

    :goto_f
    iget-wide v12, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->dstOffset:J

    div-long v12, v12, v18

    long-to-int v12, v12

    iget v13, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->nameOffset:I

    and-int v13, v13, p0

    and-int v14, v11, p0

    shl-int/2addr v14, v1

    or-int/2addr v13, v14

    ushr-int/2addr v11, v1

    and-int/lit16 v11, v11, 0xff

    const/high16 v14, -0x80000000

    or-int/2addr v11, v14

    and-int v12, v12, p1

    const/16 v6, 0x8

    shl-int/2addr v12, v6

    or-int/2addr v11, v12

    invoke-static {v7, v10, v13}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v12, v10, 0x4

    invoke-static {v7, v12, v11}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v11, v10, 0x8

    iget v12, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->resW2:I

    invoke-static {v7, v11, v12}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    add-int/lit8 v10, v10, 0xc

    iget v9, v9, Lcom/thegwchr/fuzzy/PedDlcSupport$RpfNode;->resW3:I

    invoke-static {v7, v10, v9}, Lcom/thegwchr/fuzzy/PedDlcSupport;->writeLeInt([BII)V

    :goto_10
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_d

    :cond_16
    move-wide/from16 v3, v16

    invoke-virtual {v2, v3, v4}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-virtual {v2, v5}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v2, v7}, Ljava/io/RandomAccessFile;->write([B)V

    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->write([B)V

    return-void

    :cond_17
    new-instance v0, Ljava/io/IOException;

    const-string v1, "RPF7 names table exceeds 16 MB limit"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
