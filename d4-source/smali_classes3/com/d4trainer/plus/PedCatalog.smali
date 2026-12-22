.class public final Lcom/d4trainer/plus/PedCatalog;
.super Ljava/lang/Object;
.source "PedCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/PedCatalog$CatDef;,
        Lcom/d4trainer/plus/PedCatalog$PedClick;
    }
.end annotation


# static fields
.field private static final CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

.field public static final CAT_PREFIX:Ljava/lang/String; = "ped_cat_"

.field public static final ITEM_PREFIX:Ljava/lang/String; = "ext_pc_"

.field private static final LEGACY_MODEL_IDS:[Ljava/lang/String;

.field public static final LINK_PREFIX:Ljava/lang/String; = "ext_pedcat_"

.field private static final PED_PREFIXES:[Ljava/lang/String;

.field private static final TYPE_ACTION:I = 0x3

.field private static final TYPE_SUBMENU:I = 0x1

.field private static volatile sIsV173:I


# direct methods
.method static constructor <clinit>()V
    .locals 35

    const-string v8, "pl_model_chimp"

    const-string v9, "pl_model_alien"

    const-string v0, "pl_model_michael"

    const-string v1, "pl_model_franklin"

    const-string v2, "pl_model_trevor"

    const-string v3, "pl_model_cop"

    const-string v4, "pl_model_swat"

    const-string v5, "pl_model_marine"

    const-string v6, "pl_model_chop"

    const-string v7, "pl_model_lion"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedCatalog;->LEGACY_MODEL_IDS:[Ljava/lang/String;

    const/16 v0, 0xd

    new-array v0, v0, [Lcom/d4trainer/plus/PedCatalog$CatDef;

    new-instance v1, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v9, "Player_Zero,Player_One,Player_Two,P_Franklin_02"

    const-string v10, "P_Michael_02"

    const-string v2, "story_protags"

    const-string v3, "Story Protagonists"

    const-string v4, "Michael, Franklin, Trevor & Story variants."

    const-string v5, "story michael franklin trevor protagonist player"

    const/4 v6, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x1

    invoke-direct/range {v1 .. v10}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v11, "MP_M_Freemode_01,MP_F_Freemode_01,MP_M_Niko_01,MP_M_Claude_01,MP_M_Marston_01,MP_F_Misty_01,MP_F_BennyMech_01,MP_F_BoatStaff_01,MP_F_CarDesign_01,MP_F_CHBar_01,MP_F_Cocaine_01,MP_F_Counterfeit_01,MP_F_DeadHooker,MP_F_ExecPA_01,MP_F_ExecPA_02,MP_F_Forgery_01,MP_F_HeliStaff_01,MP_F_Meth_01,MP_F_StripperLite,MP_F_Weed_01,MP_G_M_Pros_01,MP_M_AvonGoon,MP_M_BoatStaff_01,MP_M_BogdanGoon,MP_M_Cocaine_01,MP_M_Counterfeit_01,MP_M_ExArmy_01,MP_M_ExecPA_01,MP_M_FamDD_01,MP_M_FIBSec_01,MP_M_Forgery_01,MP_M_G_VagFun_01,MP_M_Meth_01,MP_M_SecuroGuard_01,MP_M_ShopKeep_01,MP_M_WareMech_01,MP_M_WeapExp_01,MP_M_WeapWork_01,MP_M_Weed_01,MP_S_M_Armoured_01"

    const-string v12, ""

    const-string v4, "gta_online"

    const-string v5, "GTA Online / Multiplayer"

    const-string v6, "GTA Online Freemode (Male & Female) and Multiplayer peds."

    const-string v7, "gta online mp freemode multiplayer niko claude marston"

    const/16 v9, 0x28

    const/4 v10, 0x0

    invoke-direct/range {v3 .. v12}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v12, "A_C_Chop,A_C_Chop_02,A_C_MtLion,A_C_Chimp,A_C_Panther,A_C_Husky,A_C_shepherd,A_C_Rottweiler,A_C_Boar,A_C_Cat_01,A_C_Chickenhawk,A_C_Cormorant,A_C_Cow,A_C_Coyote,A_C_Crow,A_C_Deer,A_C_Dolphin,A_C_Fish,A_C_Hen,A_C_HumpBack,A_C_KillerWhale,A_C_Pig,A_C_Pigeon,A_C_Poodle,A_C_Pug,A_C_Rabbit_01,A_C_Rat,A_C_Retriever,A_C_Rhesus,A_C_Seagull,A_C_SharkHammer,A_C_SharkTiger,A_C_Stingray,A_C_Westy"

    const-string v13, "A_C_Boar_02,A_C_Cat_02,A_C_Chimp_02,A_C_Coyote_02,A_C_Deer_02,A_C_MtLion_02,A_C_Pug_02,A_C_Rabbit_02,A_C_Rottweiler_02"

    const-string v5, "animals"

    const-string v6, "Animals"

    const-string v7, "Playable dogs, wild animals, birds & sea creatures."

    const-string v8, "animal dog chop cat lion chimp shark bird panther"

    const/4 v9, 0x0

    const/16 v10, 0x22

    const/16 v11, 0x9

    invoke-direct/range {v4 .. v13}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x2

    aput-object v4, v0, v1

    new-instance v5, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v13, "S_M_Y_Cop_01,S_F_Y_Cop_01,S_M_Y_Swat_01,S_M_Y_Marine_03,S_M_Y_Sheriff_01,S_F_Y_Sheriff_01,S_M_Y_Fireman_01,S_M_M_Paramedic_01,S_F_Y_Ranger_01,S_M_M_Armoured_01,S_M_M_Armoured_02,S_M_M_CIASec_01,S_M_M_FIBOffice_01,S_M_M_FIBOffice_02,S_M_M_FIBSec_01,S_M_M_HighSec_01,S_M_M_HighSec_02,S_M_M_HighSec_03,S_M_M_HighSec_04,S_M_M_HighSec_05,S_M_M_Marine_01,S_M_M_Marine_02,S_M_M_Pilot_01,S_M_M_Pilot_02,S_M_M_PrisGuard_01,S_M_M_Security_01,S_M_M_SnowCop_01,S_M_Y_ArmyMech_01,S_M_Y_Autopsy_01,S_M_Y_BlackOps_01,S_M_Y_BlackOps_02,S_M_Y_BlackOps_03,S_M_Y_HwayCop_01,S_M_Y_Marine_01,S_M_Y_Marine_02,S_M_Y_Pilot_01,S_M_Y_Ranger_01,S_M_Y_USCG_01"

    const-string v14, "S_M_M_Cop_01,S_M_M_HighSec_06"

    const-string v6, "emergency_mil"

    const-string v7, "Police, Emergency & Military"

    const-string v8, "LSPD, Sheriff, NOOSE SWAT, FIB, Army, Fire & EMS."

    const-string v9, "police cop swat sheriff fib army marine military fire paramedic"

    const/4 v10, 0x1

    const/16 v11, 0x26

    const/4 v12, 0x2

    invoke-direct/range {v5 .. v14}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x3

    aput-object v5, v0, v1

    new-instance v6, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v14, "IG_Abigail,IG_Agatha,IG_Agent,IG_Agent_02,IG_AmandaTownley,IG_Andreas,IG_ARY,IG_ARY_02,IG_Ashley,IG_Avery,IG_AviSchwartzman_02,IG_Avon,IG_Ballas_Leader,IG_BallasOG,IG_Bankman,IG_Barry,IG_Benny,IG_Benny_02,IG_BestMen,IG_Beverly,IG_Billionaire,IG_Brad,IG_Bride,IG_Brucie2,IG_Car3guy1,IG_Car3guy2,IG_Casey,IG_Celeb_01,IG_Chef,IG_Chef2,IG_ChengSr,IG_ChrisFormage,IG_Clay,IG_ClayPain,IG_Cletus,IG_Dale,IG_DaveNorton,IG_Denise,IG_Devin,IG_Dix,IG_DJBlaMadon,IG_DJBlamRupert,IG_DJBlamRyanH,IG_DJBlamRyanS,IG_DJDixManager,IG_DJGeneric_01,IG_DJSolFotios,IG_DJSolJakob,IG_DJSolManager,IG_DJSolMike,IG_DJSolRobT,IG_DJTalAurelia,IG_DJTalIgnazio,IG_Dom,IG_Dreyfuss,IG_DrFriedlander,IG_DrugDealer,IG_EnglishDave,IG_EnglishDave_02,IG_Entourage_A,IG_Entourage_B,IG_Fabien,IG_FBISuit_01,IG_Floyd,IG_G,IG_GeorginaCheng,IG_Golfer_A,IG_Golfer_B,IG_Groom,IG_Gustavo,IG_Hao,IG_Hao_02,IG_HelmsmanPavel,IG_Huang,IG_Hunter,IG_Imani,IG_IslDJ_00,IG_IslDJ_01,IG_IslDJ_02,IG_IslDJ_03,IG_IslDJ_04,IG_ISLDJ_04_D_01,IG_ISLDJ_04_D_02,IG_ISLDJ_04_E_01,IG_Jackie,IG_Janet,ig_JAY_Norris,IG_JewelAss,IG_JimmyBoston,IG_JimmyBoston_02,IG_JimmyDiSanto,IG_JimmyDiSanto2,IG_JIO,IG_JIO_02,IG_JoeMinuteMan,IG_Johnny_Guns,ig_JohnnyKlebitz,IG_Josef,IG_Josh,IG_JuanStrickler,IG_Karen_Daniels,IG_Kaylee,IG_KerryMcIntosh,IG_KerryMcIntosh_02,IG_Lacey_Jones_02,IG_LamarDavis,IG_LamarDavis_02,IG_Lazlow,IG_Lazlow_2,IG_LesterCrest,IG_LesterCrest_2,IG_LesterCrest_3,IG_LifeInvad_01,IG_LifeInvad_02,IG_LilDee,IG_Magenta,IG_Malc,IG_Manuel,IG_Marnie,IG_MaryAnn,IG_Mason_Duggan,IG_Maude,IG_Michelle,IG_MiguelMadrazo,IG_Milton,IG_Mimi,IG_MJO,IG_MJO_02,IG_Molly,IG_Money,IG_Moodyman_02,IG_MP_Agent14,IG_MRK,IG_MRS_Thornhill,IG_MrsPhillips,IG_Musician_00,IG_Natalia,IG_NervousRon,IG_Nigel,IG_Old_Man1A,IG_Old_Man2,IG_OldRichGuy,IG_Omega,IG_ONeil,IG_Orleans,IG_Ortega,IG_Paige,IG_Paper,IG_Party_Promo,IG_Patricia,IG_Patricia_02,IG_Pilot,IG_Popov,IG_Priest,IG_ProlSec_02,IG_Ramp_Gang,IG_Ramp_Hic,IG_Ramp_Hipster,IG_Ramp_Mex,IG_Rashcosvki,IG_Req_Officer,IG_RoccoPelosi,IG_RussianDrunk,IG_Sacha,IG_Screen_Writer,IG_Security_A,IG_Sessanta,IG_SiemonYetarian,IG_Sol,IG_Solomon,IG_SoundEng_00,IG_SSS,IG_SteveHains,IG_Stretch,IG_TalCC,IG_Talina,IG_TalMM,IG_Tanisha,IG_TaoCheng,IG_TaoCheng2,IG_TaosTranslator,IG_TaosTranslator2,ig_TennisCoach,IG_Terry,IG_Thornton,IG_TomCasino,IG_TomEpsilon,IG_Tonya,IG_TonyPrince,IG_TracyDiSanto,IG_TrafficWarden,IG_TylerDix,IG_TylerDix_02,IG_Vagos_Leader,IG_VagSpeak,IG_Vernon,IG_Vincent,IG_Vincent_2,IG_Vincent_3,IG_Wade,IG_WarehouseBoss,IG_Wendy,IG_Zimbor"

    const-string v15, "IG_AcidLabCook,IG_Agent14_02,IG_AhronWard,IG_AmandaTownley_02,IG_ArmsManufac_01,IG_Avi_04,IG_AviSchwartzman_03,IG_BountyTarget_01,IG_BountyTarget_02,IG_BountyTarget_03,IG_BountyTarget_04,IG_BountyTarget_05,IG_BountyTarget_06,IG_CallGirl_01,IG_CallGirl_02,IG_Charlie_Reed,IG_Chef_03,IG_Dax,IG_DrFriedlander_02,IG_Faber_02,IG_FIBLeader_01,IG_Fooliganz_01,IG_Fooliganz_02,IG_Furry,IG_Guadalope,IG_GunVanSeller,IG_Gustavo_02,IG_HelmsmanPavel_02,IG_HippyLeader,IG_JamalAmir,IG_Jaywalker,IG_JenetteE,IG_JodiMarshall,IG_Labrat,IG_Luchadora,IG_MadrazoDriver_01,IG_MartinMadrazo_02,IG_MaudeBF,IG_Mechanic_01,IG_Mechanic_02,IG_Mechanic_03,IG_NervousRon_02,IG_Oscar_02,IG_Pernell_Moss,IG_Pilot_02,IG_RafDeAngelis,IG_RoosterMcCraw,IG_Skeleton_01,IG_SubCrewHead,IG_ValenCheat,IG_Valentina,IG_Vincent_4,IG_Weiss,IG_YusufAmir,IG_Zombie_DJ_01"

    const-string v7, "story_chars"

    const-string v8, "Story & Mission Characters"

    const-string v9, "In-game story & GTA Online DLC characters (ig_*)."

    const-string v10, "story mission character npc lamar lester pavel rubio dre"

    const/4 v11, 0x0

    const/16 v12, 0xcb

    const/16 v13, 0x37

    invoke-direct/range {v6 .. v15}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x4

    aput-object v6, v0, v1

    new-instance v7, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v15, "G_F_ImportExport_01,G_F_Y_ballas_01,G_F_Y_Families_01,G_F_Y_Lost_01,G_F_Y_Vagos_01,G_M_ImportExport_01,G_M_M_ArmBoss_01,G_M_M_ArmGoon_01,G_M_M_ArmLieut_01,G_M_M_CasRN_01,G_M_M_ChemWork_01,G_M_M_ChiBoss_01,G_M_M_ChiCold_01,G_M_M_ChiGoon_01,G_M_M_ChiGoon_02,G_M_M_GenThug_01,G_M_M_Goons_01,G_M_M_KorBoss_01,G_M_M_MexBoss_01,G_M_M_MexBoss_02,G_M_M_Prisoners_01,G_M_M_Slasher_01,G_M_Y_ArmGoon_02,G_M_Y_Azteca_01,G_M_Y_BallaEast_01,G_M_Y_BallaOrig_01,G_M_Y_BallaSout_01,G_M_Y_FamCA_01,G_M_Y_FamDNF_01,G_M_Y_FamFor_01,G_M_Y_Korean_01,G_M_Y_Korean_02,G_M_Y_KorLieut_01,G_M_Y_Lost_01,G_M_Y_Lost_02,G_M_Y_Lost_03,G_M_Y_MexGang_01,G_M_Y_MexGoon_01,G_M_Y_MexGoon_02,G_M_Y_MexGoon_03,G_M_Y_PoloGoon_01,G_M_Y_PoloGoon_02,G_M_Y_SalvaBoss_01,G_M_Y_SalvaGoon_01,G_M_Y_SalvaGoon_02,G_M_Y_SalvaGoon_03,G_M_Y_StrPunk_01,G_M_Y_StrPunk_02"

    const-string v16, "G_F_M_Fooliganz_01,G_F_M_UndeadMage,G_M_M_CartelGoons_01,G_M_M_CartelGuards_01,G_M_M_CartelGuards_02,G_M_M_Fooliganz_01,G_M_M_FriedlanderGoons_01,G_M_M_KnoWay_01,G_M_M_MaraGrande_01,G_M_M_Zombie_01,G_M_M_Zombie_02,G_M_M_Zombie_03,G_M_M_Zombie_04,G_M_M_Zombie_05"

    const-string v8, "gangs"

    const-string v9, "Gangs & Cartels"

    const-string v10, "Families, Ballas, Vagos, Lost MC, Cartel & street gangs."

    const-string v11, "gang ballas fam vagos lost cartel mafia triad"

    const/4 v12, 0x1

    const/16 v13, 0x30

    const/16 v14, 0xe

    invoke-direct/range {v7 .. v16}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x5

    aput-object v7, v0, v1

    new-instance v8, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v16, "HC_Driver,HC_Gunman,HC_Hacker"

    const-string v17, ""

    const-string v9, "heist_crew"

    const-string v10, "Heist Crew"

    const-string v11, "Playable Story Mode heist crew specialists."

    const-string v12, "heist crew driver gunman hacker"

    const/4 v13, 0x0

    const/4 v14, 0x3

    const/4 v15, 0x0

    invoke-direct/range {v8 .. v17}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x6

    aput-object v8, v0, v1

    new-instance v9, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v17, "S_M_M_MovAlien_01,S_M_M_MovSpace_01,S_M_Y_Clown_01,S_M_Y_Mime,U_M_Y_Pogo_01,U_M_Y_ImpoRage,U_M_Y_RSRanger_01,U_M_Y_Zombie_01,U_M_M_Jesus_01,U_M_Y_Juggernaut_01,U_F_M_CasinoCash_01,U_F_M_CasinoShop_01,U_F_M_Corpse_01,U_F_M_Debbie_01,U_F_M_Drowned_01,U_F_M_Miranda,U_F_M_Miranda_02,U_F_M_ProMourn_01,U_F_O_Carol,U_F_O_Eileen,U_F_O_MovieStar,U_F_O_ProlHost_01,U_F_Y_Beth,U_F_Y_BikerChic,U_F_Y_COMJane,U_F_Y_corpse_01,U_F_Y_corpse_02,U_F_Y_DanceBurl_01,U_F_Y_DanceLthr_01,U_F_Y_DanceRave_01,U_F_Y_HotPosh_01,U_F_Y_JewelAss_01,U_F_Y_Lauren,U_F_Y_Mistress,U_F_Y_PoppyMich,U_F_Y_PoppyMich_02,U_F_Y_Princess,U_F_Y_SpyActress,U_F_Y_Taylor,U_M_M_Aldinapoli,U_M_M_BankMan,U_M_M_BikeHire_01,U_M_M_Blane,U_M_M_Curtis,U_M_M_DOA_01,U_M_M_EdToh,U_M_M_FIBArchitect,U_M_M_FilmDirector,U_M_M_GlenStank_01,U_M_M_Griff_01,U_M_M_JewelSec_01,U_M_M_JewelThief,U_M_M_MarkFost,U_M_M_PartyTarget,U_M_M_ProlSec_01,U_M_M_ProMourn_01,U_M_M_RivalPap,U_M_M_SpyActor,U_M_M_StreetArt_01,U_M_M_Vince,U_M_M_WillyFist,U_M_O_Dean,U_M_O_FilmNoir,U_M_O_FinGuru_01,U_M_O_TapHillBilly,U_M_O_Tramp_01,U_M_Y_Abner,U_M_Y_AntonB,U_M_Y_BabyD,U_M_Y_Baygor,U_M_Y_BurgerDrug_01,U_M_Y_Caleb,U_M_Y_Chip,U_M_Y_Corpse_01,U_M_Y_CroupThief_01,U_M_Y_Cyclist_01,U_M_Y_DanceBurl_01,U_M_Y_DanceLthr_01,U_M_Y_DanceRave_01,U_M_Y_FIBMugger_01,U_M_Y_Gabriel,U_M_Y_Guido_01,U_M_Y_GunVend_01,U_M_Y_Hippie_01,U_M_Y_Juggernaut_02,U_M_Y_Justin,U_M_Y_Mani,U_M_Y_MilitaryBum,U_M_Y_Paparazzi,U_M_Y_Party_01,U_M_Y_Prisoner_01,U_M_Y_ProlDriver_01,U_M_Y_SBike,U_M_Y_SmugMech_01,U_M_Y_StagGrm_01,U_M_Y_Tattoo_01,U_M_Y_Ushi"

    const-string v18, "U_M_M_Juggernaut_03,U_M_M_Yeti,U_M_M_YuleMonster"

    const-string v10, "special_unique"

    const-string v11, "Special & Unique"

    const-string v12, "Alien, Astronaut, Clown, Zombie, Juggernaut & unique peds."

    const-string v13, "special unique alien space clown zombie bigfoot superhero"

    const/4 v14, 0x1

    const/16 v15, 0x61

    const/16 v16, 0x3

    invoke-direct/range {v9 .. v18}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x7

    aput-object v9, v0, v1

    new-instance v10, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v18, "CS_AmandaTownley,CS_Andreas,cs_ashley,CS_Bankman,CS_Barry,CS_Beverly,CS_Brad,CS_BradCadaver,CS_Carbuyer,CS_Casey,CS_ChengSr,CS_ChrisFormage,CS_Clay,CS_Dale,CS_DaveNorton,cs_debra,cs_denise,CS_Devin,CS_Dom,CS_Dreyfuss,CS_DrFriedlander,CS_Fabien,CS_FBISuit_01,CS_Floyd,CS_Guadalope,cs_gurk,CS_Hunter,CS_Janet,CS_JewelAss,CS_JimmyBoston,CS_JimmyDiSanto,CS_JimmyDiSanto2,CS_JoeMinuteMan,CS_JohnnyKlebitz,CS_Josef,CS_Josh,CS_Karen_Daniels,CS_LamarDavis,CS_LamarDavis_02,CS_Lazlow,CS_Lazlow_2,CS_LesterCrest,CS_LesterCrest_2,CS_LesterCrest_3,CS_LifeInvad_01,CS_Magenta,CS_Manuel,CS_Marnie,CS_MartinMadrazo,CS_MaryAnn,CS_Michelle,CS_Milton,CS_Molly,CS_MovPremF_01,CS_MovPremMale,CS_MRK,CS_MRS_Thornhill,CS_MrsPhillips,CS_Natalia,CS_NervousRon,CS_Nigel,CS_Old_Man1A,CS_Old_Man2,CS_Omega,CS_Orleans,CS_Paper,CS_Patricia,CS_Patricia_02,CS_Priest,CS_ProlSec_02,CS_RussianDrunk,CS_SiemonYetarian,CS_Solomon,CS_SteveHains,CS_Stretch,CS_Tanisha,CS_TaoCheng,CS_TaoCheng2,CS_TaosTranslator,CS_TaosTranslator2,CS_TennisCoach,CS_Terry,CS_Tom,CS_TomEpsilon,CS_TracyDiSanto,CS_Wade,CS_Zimbor,CSB_Abigail,CSB_Agatha,CSB_Agent,CSB_Alan,CSB_Anita,CSB_Anton,CSB_ARY,CSB_ARY_02,CSB_Avery,CSB_AviSchwartzman_02,CSB_Avon,CSB_Ballas_Leader,CSB_BallasOG,CSB_Billionaire,CSB_Bogdan,CSB_Bride,CSB_Brucie2,CSB_Bryony,CSB_BurgerDrug,CSB_Car3guy1,CSB_Car3guy2,CSB_Celeb_01,CSB_Chef,CSB_Chef2,CSB_Chin_goon,CSB_Cletus,CSB_Cop,CSB_Customer,CSB_Denise_friend,CSB_Dix,CSB_DJBlaMadon,CSB_DrugDealer,CSB_EnglishDave,CSB_EnglishDave_02,CSB_FOS_rep,CSB_G,CSB_GeorginaCheng,CSB_Golfer_A,CSB_Golfer_B,CSB_Groom,CSB_Grove_str_dlr,CSB_Gustavo,CSB_Hao,CSB_Hao_02,CSB_HelmsmanPavel,CSB_Huang,CSB_Hugh,CSB_Imani,CSB_Imran,CSB_IslDJ_00,CSB_IslDJ_01,CSB_ISLDJ_02,CSB_IslDJ_03,CSB_IslDJ_04,CSB_JackHowitzer,CSB_Janitor,CSB_JIO,CSB_JIO_02,CSB_Johnny_Guns,CSB_JuanStrickler,CSB_Maude,CSB_MiguelMadrazo,CSB_Mimi,CSB_MJO,CSB_MJO_02,CSB_Money,CSB_Moodyman_02,CSB_MP_Agent14,CSB_Mrs_R,CSB_Musician_00,CSB_MWeather,CSB_Ortega,CSB_Oscar,CSB_Paige,CSB_Party_Promo,CSB_Popov,CSB_PornDudes,CSB_PrologueDriver,CSB_ProlSec,CSB_Ramp_gang,CSB_Ramp_hic,CSB_Ramp_hipster,CSB_Ramp_marine,CSB_Ramp_mex,CSB_Rashcosvki,CSB_Reporter,CSB_Req_Officer,CSB_RoccoPelosi,CSB_Screen_Writer,CSB_Security_A,CSB_Sessanta,CSB_Sol,CSB_SoundEng_00,CSB_SSS,CSB_Stripper_01,CSB_Stripper_02,CSB_TalCC,CSB_TalMM,CSB_Thornton,CSB_TomCasino,CSB_Tonya,CSB_TonyPrince,CSB_TrafficWarden,CSB_Undercover,CSB_Vagos_Leader,CSB_VagSpeak,CSB_Vernon,CSB_Vincent,CSB_Vincent_2,CSB_Wendy"

    const-string v19, "CS_AmandaTownley_02,CS_DrFriedlander_02,CS_MartinMadrazo_02,CS_NervousRon_02,CSB_Agent14_02,CSB_Avi_04,CSB_AviSchwartzman_03,CSB_CallGirl_01,CSB_CallGirl_02,CSB_Charlie_Reed,CSB_Chef_03,CSB_Dax,CSB_Faber_02,CSB_HelmsmanPavel_02,CSB_JamalAmir,CSB_JenetteE,CSB_JodiMarshall,CSB_Labrat,CSB_Luchadora,CSB_Maude_02,CSB_Oscar_02,CSB_RafDeAngelis,CSB_Valentina,CSB_Vincent_4,CSB_Weiss,CSB_YusufAmir"

    const-string v11, "cutscene"

    const-string v12, "Cutscene Characters"

    const-string v13, "High-detail cutscene character models (cs_* / csb_*)."

    const-string v14, "cutscene character story high detail cs csb"

    const/4 v15, 0x0

    const/16 v16, 0xc5

    const/16 v17, 0x1a

    invoke-direct/range {v10 .. v19}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x8

    aput-object v10, v0, v1

    new-instance v11, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v19, "A_M_M_ACult_01,A_M_M_AfriAmer_01,A_M_M_Beach_01,A_M_M_Beach_02,A_M_M_BevHills_01,A_M_M_BevHills_02,A_M_M_Business_01,A_M_M_EastSA_01,A_M_M_EastSA_02,A_M_M_Farmer_01,A_M_M_FatLatin_01,A_M_M_GenBiker_01,A_M_M_GenFat_01,A_M_M_GenFat_02,A_M_M_Golfer_01,A_M_M_HasJew_01,A_M_M_Hillbilly_01,A_M_M_Hillbilly_02,A_M_M_Indian_01,A_M_M_KTown_01,A_M_M_Malibu_01,A_M_M_MexCntry_01,A_M_M_MexLabor_01,A_M_M_MLCrisis_01,A_M_M_OG_Boss_01,A_M_M_Paparazzi_01,A_M_M_Polynesian_01,A_M_M_ProlHost_01,A_M_M_RurMeth_01,A_M_M_Salton_01,A_M_M_Salton_02,A_M_M_Salton_03,A_M_M_Salton_04,A_M_M_Skater_01,A_M_M_Skidrow_01,A_M_M_SoCenLat_01,A_M_M_SouCent_01,A_M_M_SouCent_02,A_M_M_SouCent_03,A_M_M_SouCent_04,A_M_M_StLat_02,A_M_M_StudioParty_01,A_M_M_Tennis_01,A_M_M_Tourist_01,A_M_M_Tramp_01,A_M_M_TrampBeac_01,A_M_M_TranVest_01,A_M_M_TranVest_02,A_M_O_ACult_01,A_M_O_ACult_02,A_M_O_Beach_01,A_M_O_Beach_02,A_M_O_GenStreet_01,A_M_O_KTown_01,A_M_O_Salton_01,A_M_O_SouCent_01,A_M_O_SouCent_02,A_M_O_SouCent_03,A_M_O_Tramp_01,A_M_Y_ACult_01,A_M_Y_ACult_02,A_M_Y_Beach_01,A_M_Y_Beach_02,A_M_Y_Beach_03,A_M_Y_Beach_04,A_M_Y_BeachVesp_01,A_M_Y_BeachVesp_02,A_M_Y_BevHills_01,A_M_Y_BevHills_02,A_M_Y_BreakDance_01,A_M_Y_BusiCas_01,A_M_Y_Business_01,A_M_Y_Business_02,A_M_Y_Business_03,A_M_Y_CarClub_01,A_M_Y_ClubCust_01,A_M_Y_ClubCust_02,A_M_Y_ClubCust_03,A_M_Y_ClubCust_04,A_M_Y_Cyclist_01,A_M_Y_DHill_01,A_M_Y_Downtown_01,A_M_Y_EastSA_01,A_M_Y_EastSA_02,A_M_Y_Epsilon_01,A_M_Y_Epsilon_02,A_M_Y_Gay_01,A_M_Y_Gay_02,A_M_Y_GenCasPat_01,A_M_Y_GenStreet_01,A_M_Y_GenStreet_02,A_M_Y_Golfer_01,A_M_Y_HasJew_01,A_M_Y_Hiker_01,A_M_Y_Hippy_01,A_M_Y_Hipster_01,A_M_Y_Hipster_02,A_M_Y_Hipster_03,A_M_Y_Indian_01,A_M_Y_Jetski_01,A_M_Y_Juggalo_01,A_M_Y_KTown_01,A_M_Y_KTown_02,A_M_Y_Latino_01,A_M_Y_MethHead_01,A_M_Y_MexThug_01,A_M_Y_MotoX_01,A_M_Y_MotoX_02,A_M_Y_MusclBeac_01,A_M_Y_MusclBeac_02,A_M_Y_Polynesian_01,A_M_Y_RoadCyc_01,A_M_Y_Runner_01,A_M_Y_Runner_02,A_M_Y_Salton_01,A_M_Y_Skater_01,A_M_Y_Skater_02,A_M_Y_SmartCasPat_01,A_M_Y_SouCent_01,A_M_Y_SouCent_02,A_M_Y_SouCent_03,A_M_Y_SouCent_04,A_M_Y_StBla_01,A_M_Y_StBla_02,A_M_Y_StLat_01,A_M_Y_StudioParty_01,A_M_Y_StWhi_01,A_M_Y_StWhi_02,A_M_Y_Sunbathe_01,A_M_Y_Surfer_01,A_M_Y_TattooCust_01,A_M_Y_VinDouche_01,A_M_Y_Vinewood_01,A_M_Y_Vinewood_02,A_M_Y_Vinewood_03,A_M_Y_Vinewood_04,A_M_Y_Yoga_01"

    const-string v20, "A_M_M_BankRobber_01,A_M_Y_CarClub_02"

    const-string v12, "ambient_male"

    const-string v13, "Ambient Males"

    const-string v14, "Street, beach, business & suburban male pedestrians."

    const-string v15, "ambient male civilian street ped"

    const/16 v16, 0x0

    const/16 v17, 0x89

    const/16 v18, 0x2

    invoke-direct/range {v11 .. v20}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x9

    aput-object v11, v0, v1

    new-instance v12, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v20, "A_F_M_Beach_01,A_F_M_BevHills_01,A_F_M_BevHills_02,A_F_M_BodyBuild_01,A_F_M_Business_02,A_F_M_Downtown_01,A_F_M_EastSA_01,A_F_M_EastSA_02,A_F_M_FatBla_01,A_F_M_FatCult_01,A_F_M_FatWhite_01,A_F_M_GenBiker_01,A_F_M_KTown_01,A_F_M_KTown_02,A_F_M_ProlHost_01,A_F_M_Salton_01,A_F_M_SkidRow_01,A_F_M_SouCent_01,A_F_M_SouCent_02,A_F_M_SouCentMC_01,A_F_M_Tourist_01,A_F_M_Tramp_01,A_F_M_TrampBeac_01,A_F_O_GenStreet_01,A_F_O_Indian_01,A_F_O_KTown_01,A_F_O_Salton_01,A_F_O_SouCent_01,A_F_O_SouCent_02,A_F_Y_Beach_01,A_F_Y_Beach_02,A_F_Y_BevHills_01,A_F_Y_BevHills_02,A_F_Y_BevHills_03,A_F_Y_BevHills_04,A_F_Y_Bevhills_05,A_F_Y_Business_01,A_F_Y_Business_02,A_F_Y_Business_03,A_F_Y_Business_04,A_F_Y_CarClub_01,A_F_Y_ClubCust_01,A_F_Y_ClubCust_02,A_F_Y_ClubCust_03,A_F_Y_ClubCust_04,A_F_Y_EastSA_01,A_F_Y_EastSA_02,A_F_Y_EastSA_03,A_F_Y_Epsilon_01,A_F_Y_FemaleAgent,A_F_Y_Fitness_01,A_F_Y_Fitness_02,A_F_Y_GenCasPat_01,A_F_Y_GenHot_01,A_F_Y_Golfer_01,A_F_Y_Hiker_01,A_F_Y_Hippie_01,A_F_Y_Hipster_01,A_F_Y_Hipster_02,A_F_Y_Hipster_03,A_F_Y_Hipster_04,A_F_Y_Indian_01,A_F_Y_Juggalo_01,A_F_Y_Runner_01,A_F_Y_RurMeth_01,A_F_Y_SCDressy_01,A_F_Y_Skater_01,A_F_Y_SmartCasPat_01,A_F_Y_SouCent_01,A_F_Y_SouCent_02,A_F_Y_SouCent_03,A_F_Y_StudioParty_01,A_F_Y_StudioParty_02,A_F_Y_Tennis_01,A_F_Y_Topless_01,A_F_Y_Tourist_01,A_F_Y_Tourist_02,A_F_Y_Vinewood_01,A_F_Y_Vinewood_02,A_F_Y_Vinewood_03,A_F_Y_Vinewood_04,A_F_Y_Yoga_01"

    const-string v21, "A_F_M_GenStreet_01,A_F_Y_CarClub_02"

    const-string v13, "ambient_female"

    const-string v14, "Ambient Females"

    const-string v15, "Street, beach, business & suburban female pedestrians."

    const-string v16, "ambient female civilian street ped"

    const/16 v17, 0x0

    const/16 v18, 0x52

    const/16 v19, 0x2

    invoke-direct/range {v12 .. v21}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xa

    aput-object v12, v0, v1

    new-instance v2, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v10, "S_M_M_AmmuCountry,S_M_M_AutoShop_01,S_M_M_AutoShop_02,S_M_M_Autoshop_03,S_M_M_Bouncer_01,S_M_M_Bouncer_02,S_M_M_CCrew_01,S_M_M_ChemSec_01,S_M_M_CntryBar_01,S_M_M_DockWork_01,S_M_M_Doctor_01,S_M_M_DrugProcess_01,S_M_M_FieldWorker_01,S_M_M_Gaffer_01,S_M_M_Gardener_01,S_M_M_GenTransport,S_M_M_HairDress_01,S_M_M_Janitor,S_M_M_LatHandy_01,S_M_M_LifeInvad_01,S_M_M_Linecook,S_M_M_LSMetro_01,S_M_M_Mariachi_01,S_M_M_Migrant_01,S_M_M_MovPrem_01,S_M_M_Postal_01,S_M_M_Postal_02,S_M_M_RaceOrg_01,S_M_M_Scientist_01,S_M_M_StrPerf_01,S_M_M_StrPreach_01,S_M_M_StrVend_01,S_M_M_StudioAssist_02,S_M_M_StudioProd_01,S_M_M_StudioSouEng_02,S_M_M_Tattoo_01,S_M_M_Trucker_01,S_M_M_UPS_01,S_M_M_UPS_02,S_M_M_Warehouse_01,S_M_O_Busker_01,S_M_Y_AirWorker,S_M_Y_AmmuCity_01,S_M_Y_Barman_01,S_M_Y_BayWatch_01,S_M_Y_BusBoy_01,S_M_Y_Casino_01,S_M_Y_Chef_01,S_M_Y_ClubBar_01,S_M_Y_Construct_01,S_M_Y_Construct_02,S_M_Y_Dealer_01,S_M_Y_DevinSec_01,S_M_Y_DockWork_01,S_M_Y_Doorman_01,S_M_Y_DWService_01,S_M_Y_DWService_02,S_M_Y_Factory_01,S_M_Y_Garbage,S_M_Y_Grip_01,S_M_Y_PestCont_01,S_M_Y_PrisMuscl_01,S_M_Y_Prisoner_01,S_M_Y_Robber_01,S_M_Y_Shop_MASK,S_M_Y_StrVend_01,S_M_Y_Valet_01,S_M_Y_Waiter_01,S_M_Y_WareTech_01,S_M_Y_WestSec_01,S_M_Y_WestSec_02,S_M_Y_WinClean_01,S_M_Y_XMech_01,S_M_Y_XMech_02,S_M_Y_XMech_02_MP"

    const-string v11, "S_M_M_BailOffice_01,S_M_M_CCrew_02,S_M_M_CCrew_03,S_M_M_HazmatWorker_01,S_M_M_SubCrew_01"

    const-string v3, "scenario_male"

    const-string v4, "Scenario & Worker Males"

    const-string v5, "Workers, pilots, guards, mechanics & service males."

    const-string v6, "scenario worker male mechanic pilot guard dock"

    const/4 v7, 0x0

    const/16 v8, 0x4b

    const/4 v9, 0x5

    invoke-direct/range {v2 .. v11}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xb

    aput-object v2, v0, v1

    new-instance v3, Lcom/d4trainer/plus/PedCatalog$CatDef;

    const-string v11, "S_F_M_Autoshop_01,S_F_M_Fembarber,S_F_M_Maid_01,S_F_M_RetailStaff_01,S_F_M_Shop_HIGH,S_F_M_StudioAssist_01,S_F_M_SweatShop_01,S_F_M_Warehouse_01,S_F_Y_AirHostess_01,S_F_Y_Bartender_01,S_F_Y_Baywatch_01,S_F_Y_BeachBarStaff_01,S_F_Y_Casino_01,S_F_Y_ClubBar_01,S_F_Y_ClubBar_02,S_F_Y_Factory_01,S_F_Y_Hooker_01,S_F_Y_Hooker_02,S_F_Y_Hooker_03,S_F_Y_Migrant_01,S_F_Y_MovPrem_01,S_F_Y_Scrubs_01,S_F_Y_Shop_LOW,S_F_Y_Shop_MID,S_F_Y_Stripper_01,S_F_Y_Stripper_02,S_F_Y_StripperLite,S_F_Y_SweatShop_01"

    const-string v12, ""

    const-string v4, "scenario_female"

    const-string v5, "Scenario & Worker Females"

    const-string v6, "Workers, bartenders, strippers, staff & service females."

    const-string v7, "scenario worker female staff waitress maid"

    const/4 v8, 0x0

    const/16 v9, 0x1c

    const/4 v10, 0x0

    invoke-direct/range {v3 .. v12}, Lcom/d4trainer/plus/PedCatalog$CatDef;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZIILjava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0xc

    aput-object v3, v0, v1

    sput-object v0, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/PedCatalog;->sIsV173:I

    const-string v33, "hc_"

    const-string v34, "p_"

    const-string v1, "g_f_importexport_"

    const-string v2, "g_m_importexport_"

    const-string v3, "mp_m_g_"

    const-string v4, "mp_s_m_"

    const-string v5, "mp_g_m_"

    const-string v6, "a_m_m_"

    const-string v7, "a_m_o_"

    const-string v8, "a_m_y_"

    const-string v9, "a_f_m_"

    const-string v10, "a_f_o_"

    const-string v11, "a_f_y_"

    const-string v12, "s_m_m_"

    const-string v13, "s_m_o_"

    const-string v14, "s_m_y_"

    const-string v15, "s_f_m_"

    const-string v16, "s_f_y_"

    const-string v17, "g_m_m_"

    const-string v18, "g_m_y_"

    const-string v19, "g_f_y_"

    const-string v20, "g_f_m_"

    const-string v21, "u_m_m_"

    const-string v22, "u_m_o_"

    const-string v23, "u_m_y_"

    const-string v24, "u_f_m_"

    const-string v25, "u_f_o_"

    const-string v26, "u_f_y_"

    const-string v27, "mp_m_"

    const-string v28, "mp_f_"

    const-string v29, "a_c_"

    const-string v30, "csb_"

    const-string v31, "cs_"

    const-string v32, "ig_"

    filled-new-array/range {v1 .. v34}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/PedCatalog;->PED_PREFIXES:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static findCategory(Ljava/lang/String;)Lcom/d4trainer/plus/PedCatalog$CatDef;
    .locals 5

    sget-object v0, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    iget-object v4, v3, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private static formatLabel(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;
    .locals 11

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xa

    const/16 v2, 0x20

    const/4 v3, 0x0

    const/4 v4, 0x1

    sparse-switch v0, :sswitch_data_0

    :cond_0
    goto/16 :goto_0

    :sswitch_0
    const-string v0, "s_m_m_movalien_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "player_two"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "player_one"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v4

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "s_m_y_sheriff_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "s_f_y_cop_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "mp_m_freemode_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x5

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "s_m_y_mime"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "u_m_y_pogo_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "mp_m_claude_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "s_m_y_marine_03"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "s_f_y_sheriff_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "s_m_y_fireman_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "s_m_y_swat_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "mp_f_misty_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "s_m_y_clown_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "u_m_y_zombie_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "mp_m_niko_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x7

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "s_m_y_cop_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "a_c_mtlion"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "a_c_chop_02"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "player_zero"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v3

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "mp_m_marston_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "ig_orleans"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "u_m_y_rsranger_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v2

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "a_c_chimp_02"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "p_franklin_02"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "u_m_m_jesus_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "mp_f_freemode_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "u_m_y_juggernaut_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x23

    goto :goto_1

    :sswitch_1d
    const-string v0, "s_m_m_paramedic_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x19

    goto :goto_1

    :sswitch_1e
    const-string v0, "a_c_chimp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xf

    goto :goto_1

    :sswitch_1f
    const-string v0, "p_michael_02"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x4

    goto :goto_1

    :sswitch_20
    const-string v0, "a_c_panther"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x11

    goto :goto_1

    :sswitch_21
    const-string v0, "a_c_mtlion_02"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xe

    goto :goto_1

    :sswitch_22
    const-string v0, "a_c_chop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0xb

    goto :goto_1

    :sswitch_23
    const-string v0, "u_m_y_imporage"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1f

    goto :goto_1

    :sswitch_24
    const-string v0, "s_m_m_movspace_01"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x1b

    goto :goto_1

    :goto_0
    const/4 v0, -0x1

    :goto_1
    packed-switch v0, :pswitch_data_0

    if-eqz p2, :cond_2

    const-string p2, "mp_f_"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "s_f_"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "g_f_"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_1

    const-string p2, "u_f_"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_2

    :pswitch_0
    const-string p0, "Bigfoot (Orleans)"

    return-object p0

    :pswitch_1
    const-string p0, "Juggernaut"

    return-object p0

    :pswitch_2
    const-string p0, "Jesus (Jesse)"

    return-object p0

    :pswitch_3
    const-string p0, "Zombie"

    return-object p0

    :pswitch_4
    const-string p0, "Republican Space Ranger"

    return-object p0

    :pswitch_5
    const-string p0, "Impotent Rage"

    return-object p0

    :pswitch_6
    const-string p0, "Pogo the Space Monkey"

    return-object p0

    :pswitch_7
    const-string p0, "Mime"

    return-object p0

    :pswitch_8
    const-string p0, "Clown"

    return-object p0

    :pswitch_9
    const-string p0, "Astronaut"

    return-object p0

    :pswitch_a
    const-string p0, "Space Alien"

    return-object p0

    :pswitch_b
    const-string p0, "Paramedic"

    return-object p0

    :pswitch_c
    const-string p0, "Firefighter"

    return-object p0

    :pswitch_d
    const-string p0, "Sheriff (Female)"

    return-object p0

    :pswitch_e
    const-string p0, "Sheriff (Male)"

    return-object p0

    :pswitch_f
    const-string p0, "Army Marine 03"

    return-object p0

    :pswitch_10
    const-string p0, "NOOSE SWAT"

    return-object p0

    :pswitch_11
    const-string p0, "LSPD Officer (Female)"

    return-object p0

    :pswitch_12
    const-string p0, "LSPD Officer (Male)"

    return-object p0

    :pswitch_13
    const-string p0, "Panther"

    return-object p0

    :pswitch_14
    const-string p0, "Chimpanzee 02"

    return-object p0

    :pswitch_15
    const-string p0, "Chimpanzee"

    return-object p0

    :pswitch_16
    const-string p0, "Mountain Lion 02"

    return-object p0

    :pswitch_17
    const-string p0, "Mountain Lion"

    return-object p0

    :pswitch_18
    const-string p0, "Chop (Older)"

    return-object p0

    :pswitch_19
    const-string p0, "Chop (Rottweiler)"

    return-object p0

    :pswitch_1a
    const-string p0, "Misty (GTA III)"

    return-object p0

    :pswitch_1b
    const-string p0, "John Marston (RDR)"

    return-object p0

    :pswitch_1c
    const-string p0, "Claude Speed (GTA III)"

    return-object p0

    :pswitch_1d
    const-string p0, "Niko Bellic (GTA IV)"

    return-object p0

    :pswitch_1e
    const-string p0, "MP Female (Freemode)"

    return-object p0

    :pswitch_1f
    const-string p0, "MP Male (Freemode)"

    return-object p0

    :pswitch_20
    const-string p0, "Michael (2025)"

    return-object p0

    :pswitch_21
    const-string p0, "Franklin (The Contract)"

    return-object p0

    :pswitch_22
    const-string p0, "Trevor Philips"

    return-object p0

    :pswitch_23
    const-string p0, "Franklin Clinton"

    return-object p0

    :pswitch_24
    const-string p0, "Michael De Santa"

    return-object p0

    :cond_1
    :goto_2
    move p2, v4

    goto :goto_3

    :cond_2
    move p2, v3

    :goto_3
    invoke-static {p0, p1}, Lcom/d4trainer/plus/PedCatalog;->stripPedPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v5

    add-int/2addr v5, v1

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(I)V

    nop

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    move v5, v3

    move v6, v4

    :goto_4
    if-ge v5, v1, :cond_b

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x5f

    if-ne v7, v8, :cond_4

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    sub-int/2addr v6, v4

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v6

    if-eq v6, v2, :cond_3

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    nop

    move v6, v4

    goto :goto_8

    :cond_4
    if-nez v6, :cond_9

    if-lez v5, :cond_9

    invoke-static {v7}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v8

    if-eqz v8, :cond_9

    add-int/lit8 v8, v5, -0x1

    invoke-virtual {p1, v8}, Ljava/lang/String;->charAt(I)C

    move-result v8

    invoke-static {v8}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-static {v8}, Ljava/lang/Character;->isDigit(C)Z

    move-result v9

    if-eqz v9, :cond_5

    goto :goto_5

    :cond_5
    move v9, v3

    goto :goto_6

    :cond_6
    :goto_5
    move v9, v4

    :goto_6
    add-int/lit8 v10, v5, 0x1

    if-ge v10, v1, :cond_7

    invoke-virtual {p1, v10}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v10

    if-eqz v10, :cond_7

    move v10, v4

    goto :goto_7

    :cond_7
    move v10, v3

    :goto_7
    if-nez v9, :cond_8

    invoke-static {v8}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v8

    if-eqz v8, :cond_9

    if-eqz v10, :cond_9

    :cond_8
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_9

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    sub-int/2addr v8, v4

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->charAt(I)C

    move-result v8

    if-eq v8, v2, :cond_9

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_9
    if-eqz v6, :cond_a

    invoke-static {v7}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v7

    :cond_a
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move v6, v3

    :goto_8
    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_b
    if-eqz p2, :cond_c

    const-string p1, " (F)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_d

    goto :goto_9

    :cond_d
    move-object p0, p1

    :goto_9
    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6f52d602 -> :sswitch_24
        -0x5893246e -> :sswitch_23
        -0x53e4ef00 -> :sswitch_22
        -0x4bf3023c -> :sswitch_21
        -0x3a8c4dfc -> :sswitch_20
        -0x392e55b7 -> :sswitch_1f
        -0x28b90773 -> :sswitch_1e
        -0x28853436 -> :sswitch_1d
        -0x172498ec -> :sswitch_1c
        -0x10ab81c4 -> :sswitch_1b
        -0x5e1a228 -> :sswitch_1a
        -0x4bca2cd -> :sswitch_19
        0xbf78af4 -> :sswitch_18
        0x1b6e47a8 -> :sswitch_17
        0x1eb52ba9 -> :sswitch_16
        0x20bd33b0 -> :sswitch_15
        0x2137c146 -> :sswitch_14
        0x21c0b9a1 -> :sswitch_13
        0x2352f7bd -> :sswitch_12
        0x28747800 -> :sswitch_11
        0x33d78473 -> :sswitch_10
        0x391d7758 -> :sswitch_f
        0x3e3e0367 -> :sswitch_e
        0x3f2f81d9 -> :sswitch_d
        0x415bdcc5 -> :sswitch_c
        0x44d16020 -> :sswitch_b
        0x4de85764 -> :sswitch_a
        0x645415bc -> :sswitch_9
        0x6e58f854 -> :sswitch_8
        0x725aba37 -> :sswitch_7
        0x729b5a98 -> :sswitch_6
        0x74e9abc3 -> :sswitch_5
        0x7a726027 -> :sswitch_4
        0x7af8dabd -> :sswitch_3
        0x7cf12008 -> :sswitch_2
        0x7cf133ee -> :sswitch_1
        0x7d06209d -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_24
        :pswitch_23
        :pswitch_22
        :pswitch_21
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public static getCategoryLinkOrder()[Ljava/lang/String;
    .locals 4

    sget-object v0, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    array-length v0, v0

    add-int/lit8 v0, v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "ext_pl_model_mods_link"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const/4 v1, 0x1

    const-string v3, "pl_model_input"

    aput-object v3, v0, v1

    const/4 v1, 0x2

    const-string v3, "pl_model_rand"

    aput-object v3, v0, v1

    nop

    :goto_0
    sget-object v1, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    array-length v1, v1

    if-ge v2, v1, :cond_0

    add-int/lit8 v1, v2, 0x3

    sget-object v3, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    aget-object v3, v3, v2

    iget-object v3, v3, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    aput-object v3, v0, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private static isLegacyModelId(Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    sget-object v1, Lcom/d4trainer/plus/PedCatalog;->LEGACY_MODEL_IDS:[Ljava/lang/String;

    array-length v2, v1

    move v3, v0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v1, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method public static isV173(Landroid/content/Context;)Z
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/GameVersionDetector;->is173(Landroid/content/Context;)Z

    move-result p0

    sput p0, Lcom/d4trainer/plus/PedCatalog;->sIsV173:I

    return p0
.end method

.method public static onSubmenuOpening(Lc/v;Ljava/lang/String;)V
    .locals 3

    if-eqz p0, :cond_7

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->f:Lc/G;

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    if-eqz p1, :cond_6

    const-string v0, "ped_cat_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, p1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-eqz v0, :cond_5

    iget-object v1, v0, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v1, :cond_2

    iget-object v0, v0, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lcom/d4trainer/plus/PedCatalog;->findCategory(Ljava/lang/String;)Lcom/d4trainer/plus/PedCatalog$CatDef;

    move-result-object p1

    if-nez p1, :cond_3

    return-void

    :cond_3
    iget-object v0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v0}, Lcom/d4trainer/plus/PedCatalog;->isV173(Landroid/content/Context;)Z

    move-result v0

    nop

    iget-object v1, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->baseCsv:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p0, p1, v1, v2}, Lcom/d4trainer/plus/PedCatalog;->populateCsv(Lc/v;Lcom/d4trainer/plus/PedCatalog$CatDef;Ljava/lang/String;I)I

    move-result v1

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->extra173Csv:Ljava/lang/String;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->extra173Csv:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->extra173Csv:Ljava/lang/String;

    invoke-static {p0, p1, v0, v1}, Lcom/d4trainer/plus/PedCatalog;->populateCsv(Lc/v;Lcom/d4trainer/plus/PedCatalog$CatDef;Ljava/lang/String;I)I

    :cond_4
    iget-object p0, p0, Lc/v;->e:Le/i;

    const/4 p1, 0x0

    iput-object p1, p0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_5
    :goto_0
    return-void

    :cond_6
    :goto_1
    return-void

    :cond_7
    :goto_2
    return-void
.end method

.method private static populateCsv(Lc/v;Lcom/d4trainer/plus/PedCatalog$CatDef;Ljava/lang/String;I)I
    .locals 10

    if-eqz p2, :cond_5

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    nop

    iget-object v2, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Model Changer > "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " > "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_4

    const/16 v4, 0x2c

    invoke-virtual {p2, v4, v3}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-gez v4, :cond_1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    if-le v5, v3, :cond_2

    invoke-virtual {p2, v3, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->key:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "ext_pc_"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "_"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    add-int/lit8 p3, p3, 0x1

    iget-object v7, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v7, v6}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    iget-boolean v7, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->mixedGender:Z

    invoke-static {v3, v5, v7}, Lcom/d4trainer/plus/PedCatalog;->formatLabel(Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Le/b;

    iget-object v8, p1, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    const/4 v9, 0x3

    invoke-direct {v7, v6, v8, v3, v9}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v7, Le/b;->e:Ljava/lang/String;

    sget-object v8, Le/j;->a:Le/j;

    invoke-virtual {v7, v8}, Le/b;->a(Le/j;)V

    iput-object v5, v7, Le/b;->h:Ljava/lang/String;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "ped model skin "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, " "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v7, Le/b;->i:Ljava/lang/String;

    new-instance v3, Le/d;

    invoke-direct {v3, v7}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v3}, Le/i;->h(Le/d;)V

    iget-object v3, p0, Lc/v;->f:Lc/G;

    new-instance v7, Lcom/d4trainer/plus/PedCatalog$PedClick;

    invoke-direct {v7, p0, v5}, Lcom/d4trainer/plus/PedCatalog$PedClick;-><init>(Lc/v;Ljava/lang/String;)V

    invoke-virtual {v3, v6, v7}, Lc/G;->c(Ljava/lang/String;Le/a;)V

    :cond_2
    if-gez v4, :cond_3

    goto :goto_2

    :cond_3
    add-int/lit8 v3, v4, 0x1

    goto/16 :goto_0

    :cond_4
    :goto_2
    return p3

    :cond_5
    :goto_3
    return p3
.end method

.method public static rebuildForDataVersion(Lc/v;)V
    .locals 13

    if-eqz p0, :cond_8

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-nez v0, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/PedCatalog;->sIsV173:I

    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v1, "player_model"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/plus/PedCatalog;->isV173(Landroid/content/Context;)Z

    move-result p0

    sget-object v3, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_7

    aget-object v7, v3, v6

    invoke-virtual {v7, p0}, Lcom/d4trainer/plus/PedCatalog$CatDef;->count(Z)I

    move-result v8

    iget-object v9, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " ("

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v8

    const-string v9, ")"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iget-object v9, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-virtual {v0, v9}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v9

    if-eqz v9, :cond_3

    iget-object v10, v9, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v10, :cond_3

    iget-object v10, v9, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Le/d;

    if-eqz v11, :cond_1

    iget-object v12, v11, Le/d;->a:Ljava/lang/String;

    if-eqz v12, :cond_1

    iget-object v12, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v11, v11, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v12, v11}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    goto :goto_1

    :cond_2
    iget-object v9, v9, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->clear()V

    :cond_3
    iget-object v9, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    iget-object v10, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    new-instance v11, Le/l;

    iget-object v12, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-direct {v11, v12, v8, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v9, v10, v11}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v9, Le/b;

    iget-object v10, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    const/4 v11, 0x1

    invoke-direct {v9, v10, v1, v8, v11}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v8, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    iput-object v8, v9, Le/b;->f:Ljava/lang/String;

    iget-object v8, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Main > Player Options > Model Changer > "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Le/b;->e:Ljava/lang/String;

    sget-object v8, Le/j;->a:Le/j;

    invoke-virtual {v9, v8}, Le/b;->a(Le/j;)V

    iget-object v8, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->desc:Ljava/lang/String;

    iput-object v8, v9, Le/b;->h:Ljava/lang/String;

    iget-object v8, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->tags:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "model skin ped "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Le/b;->i:Ljava/lang/String;

    new-instance v8, Le/d;

    invoke-direct {v8, v9}, Le/d;-><init>(Le/b;)V

    iget-object v9, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v10, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    invoke-virtual {v9, v10, v8}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz v2, :cond_6

    iget-object v9, v2, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v9, :cond_6

    nop

    move v9, v5

    :goto_2
    iget-object v10, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v10}, Ljava/util/ArrayList;->size()I

    move-result v10

    if-ge v9, v10, :cond_5

    iget-object v10, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Le/d;

    if-eqz v10, :cond_4

    iget-object v12, v7, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    iget-object v10, v10, Le/d;->a:Ljava/lang/String;

    invoke-virtual {v12, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    iget-object v7, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, v9, v8}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    nop

    goto :goto_3

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_2

    :cond_5
    move v11, v5

    :goto_3
    if-nez v11, :cond_6

    iget-object v7, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_0

    :cond_7
    const/4 p0, 0x0

    iput-object p0, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_8
    :goto_4
    return-void
.end method

.method public static registerCategories(Lc/v;)V
    .locals 11

    if-eqz p0, :cond_7

    iget-object v0, p0, Lc/v;->e:Le/i;

    if-eqz v0, :cond_7

    iget-object v0, p0, Lc/v;->e:Le/i;

    const-string v1, "player_model"

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    :cond_0
    iget-object v0, p0, Lc/v;->e:Le/i;

    invoke-virtual {v0, v1}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v2

    sget-object v3, Lcom/d4trainer/plus/PedCatalog;->LEGACY_MODEL_IDS:[Ljava/lang/String;

    array-length v4, v3

    const/4 v5, 0x0

    move v6, v5

    :goto_0
    if-ge v6, v4, :cond_1

    aget-object v7, v3, v6

    iget-object v8, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    invoke-virtual {v8, v7}, Ljava/util/LinkedHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_1
    iget-object v3, v2, Le/l;->d:Ljava/util/ArrayList;

    if-eqz v3, :cond_3

    iget-object v2, v2, Le/l;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le/d;

    if-eqz v3, :cond_2

    iget-object v3, v3, Le/d;->a:Ljava/lang/String;

    invoke-static {v3}, Lcom/d4trainer/plus/PedCatalog;->isLegacyModelId(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    :cond_2
    goto :goto_1

    :cond_3
    iget-object p0, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {p0}, Lcom/d4trainer/plus/PedCatalog;->isV173(Landroid/content/Context;)Z

    move-result p0

    sget-object v2, Lcom/d4trainer/plus/PedCatalog;->CATEGORIES:[Lcom/d4trainer/plus/PedCatalog$CatDef;

    array-length v3, v2

    :goto_2
    if-ge v5, v3, :cond_6

    aget-object v4, v2, v5

    invoke-virtual {v4, p0}, Lcom/d4trainer/plus/PedCatalog$CatDef;->count(Z)I

    move-result v6

    iget-object v7, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, " ("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, ")"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-virtual {v0, v7}, Le/i;->f(Ljava/lang/String;)Le/l;

    move-result-object v7

    if-nez v7, :cond_4

    iget-object v7, v0, Le/i;->a:Ljava/util/LinkedHashMap;

    iget-object v8, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    new-instance v9, Le/l;

    iget-object v10, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    invoke-direct {v9, v10, v6, v1}, Le/l;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v7, v8, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object v7, v0, Le/i;->b:Ljava/util/LinkedHashMap;

    iget-object v8, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    new-instance v7, Le/b;

    iget-object v8, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->linkId:Ljava/lang/String;

    const/4 v9, 0x1

    invoke-direct {v7, v8, v1, v6, v9}, Le/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    iget-object v6, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->subId:Ljava/lang/String;

    iput-object v6, v7, Le/b;->f:Ljava/lang/String;

    iget-object v6, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Main > Player Options > Model Changer > "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    iput-object v6, v7, Le/b;->e:Ljava/lang/String;

    sget-object v6, Le/j;->a:Le/j;

    invoke-virtual {v7, v6}, Le/b;->a(Le/j;)V

    iget-object v6, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->desc:Ljava/lang/String;

    iput-object v6, v7, Le/b;->h:Ljava/lang/String;

    iget-object v4, v4, Lcom/d4trainer/plus/PedCatalog$CatDef;->tags:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "model skin ped "

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v7, Le/b;->i:Ljava/lang/String;

    new-instance v4, Le/d;

    invoke-direct {v4, v7}, Le/d;-><init>(Le/b;)V

    invoke-virtual {v0, v4}, Le/i;->h(Le/d;)V

    :cond_5
    add-int/lit8 v5, v5, 0x1

    goto/16 :goto_2

    :cond_6
    const/4 p0, 0x0

    iput-object p0, v0, Le/i;->c:Ljava/util/ArrayList;

    return-void

    :cond_7
    :goto_3
    return-void
.end method

.method public static resetVersionCache()V
    .locals 1

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/PedCatalog;->sIsV173:I

    return-void
.end method

.method private static stripPedPrefix(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    sget-object v0, Lcom/d4trainer/plus/PedCatalog;->PED_PREFIXES:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget-object v3, v0, v2

    invoke-virtual {p1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-le v4, v5, :cond_0

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object p0
.end method
