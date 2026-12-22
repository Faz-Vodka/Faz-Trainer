package com.d4trainer.plus;

import android.content.Context;
import java.util.Iterator;
import java.util.Locale;

/**
 * Complete categorized GTA V ped catalog for Model Changer:
 *   - Build 1.61.1 (b2699): 986 playable ped models (including GTA Online)
 *   - Build 1.73.0 (b3889): 1105 playable ped models (+119 newer DLC models)
 *
 * Zero-lag architecture:
 *   - Registers only 13 category links at trainer startup (< 0.2 ms, 0 disk I/O).
 *   - Lazily populates each category on first open (< 0.5 ms) using a single reusable click listener.
 *   - Automatically resolves active GTA V data version (1.61.1 vs 1.73.0) via GameVersionDetector.
 */
public final class PedCatalog {
    public static final String CAT_PREFIX  = "ped_cat_";
    public static final String LINK_PREFIX = "ext_pedcat_";
    public static final String ITEM_PREFIX = "ext_pc_";

    private static final int TYPE_SUBMENU = 1;
    private static final int TYPE_ACTION  = 3;

    private static final String[] LEGACY_MODEL_IDS = {
        "pl_model_michael", "pl_model_franklin", "pl_model_trevor",
        "pl_model_cop", "pl_model_swat", "pl_model_marine",
        "pl_model_chop", "pl_model_lion", "pl_model_chimp", "pl_model_alien"
    };

    private static final class CatDef {
        final String key;
        final String subId;
        final String linkId;
        final String title;
        final String desc;
        final String tags;
        final boolean mixedGender;
        final int baseCount;
        final int extra173Count;
        final String baseCsv;
        final String extra173Csv;

        CatDef(String key, String title, String desc, String tags, boolean mixedGender,
               int baseCount, int extra173Count, String baseCsv, String extra173Csv) {
            this.key = key;
            this.subId = CAT_PREFIX + key;
            this.linkId = LINK_PREFIX + key;
            this.title = title;
            this.desc = desc;
            this.tags = tags;
            this.mixedGender = mixedGender;
            this.baseCount = baseCount;
            this.extra173Count = extra173Count;
            this.baseCsv = baseCsv;
            this.extra173Csv = extra173Csv;
        }

        int count(boolean v173) {
            return v173 ? (baseCount + extra173Count) : baseCount;
        }
    }

    private static final class PedClick implements e.a {
        private final c.v host;
        private final String modelLower;

        PedClick(c.v host, String modelLower) {
            this.host = host;
            this.modelLower = modelLower;
        }

        @Override
        public void a() {
            D4TMenuRegistrar.applyPlayerModelChecked(host, modelLower);
        }
    }

    private static final CatDef[] CATEGORIES = new CatDef[] {
        new CatDef("story_protags", "Story Protagonists", "Michael, Franklin, Trevor & Story variants.", "story michael franklin trevor protagonist player", false, 4, 1,
            "Player_Zero,Player_One,Player_Two,P_Franklin_02",
            "P_Michael_02"),
        new CatDef("gta_online", "GTA Online / Multiplayer", "GTA Online Freemode (Male & Female) and Multiplayer peds.", "gta online mp freemode multiplayer niko claude marston", true, 40, 0,
            "MP_M_Freemode_01,MP_F_Freemode_01,MP_M_Niko_01,MP_M_Claude_01,MP_M_Marston_01,MP_F_Misty_01,MP_F_BennyMech_01,MP_F_BoatStaff_01,MP_F_CarDesign_01,MP_F_CHBar_01,MP_F_Cocaine_01,MP_F_Counterfeit_01,MP_F_DeadHooker,MP_F_ExecPA_01,MP_F_ExecPA_02,MP_F_Forgery_01,MP_F_HeliStaff_01,MP_F_Meth_01,MP_F_StripperLite,MP_F_Weed_01,MP_G_M_Pros_01,MP_M_AvonGoon,MP_M_BoatStaff_01,MP_M_BogdanGoon,MP_M_Cocaine_01,MP_M_Counterfeit_01,MP_M_ExArmy_01,MP_M_ExecPA_01,MP_M_FamDD_01,MP_M_FIBSec_01,MP_M_Forgery_01,MP_M_G_VagFun_01,MP_M_Meth_01,MP_M_SecuroGuard_01,MP_M_ShopKeep_01,MP_M_WareMech_01,MP_M_WeapExp_01,MP_M_WeapWork_01,MP_M_Weed_01,MP_S_M_Armoured_01",
            ""),
        new CatDef("animals", "Animals", "Playable dogs, wild animals, birds & sea creatures.", "animal dog chop cat lion chimp shark bird panther", false, 34, 9,
            "A_C_Chop,A_C_Chop_02,A_C_MtLion,A_C_Chimp,A_C_Panther,A_C_Husky,A_C_shepherd,A_C_Rottweiler,A_C_Boar,A_C_Cat_01,A_C_Chickenhawk,A_C_Cormorant,A_C_Cow,A_C_Coyote,A_C_Crow,A_C_Deer,A_C_Dolphin,A_C_Fish,A_C_Hen,A_C_HumpBack,A_C_KillerWhale,A_C_Pig,A_C_Pigeon,A_C_Poodle,A_C_Pug,A_C_Rabbit_01,A_C_Rat,A_C_Retriever,A_C_Rhesus,A_C_Seagull,A_C_SharkHammer,A_C_SharkTiger,A_C_Stingray,A_C_Westy",
            "A_C_Boar_02,A_C_Cat_02,A_C_Chimp_02,A_C_Coyote_02,A_C_Deer_02,A_C_MtLion_02,A_C_Pug_02,A_C_Rabbit_02,A_C_Rottweiler_02"),
        new CatDef("emergency_mil", "Police, Emergency & Military", "LSPD, Sheriff, NOOSE SWAT, FIB, Army, Fire & EMS.", "police cop swat sheriff fib army marine military fire paramedic", true, 38, 2,
            "S_M_Y_Cop_01,S_F_Y_Cop_01,S_M_Y_Swat_01,S_M_Y_Marine_03,S_M_Y_Sheriff_01,S_F_Y_Sheriff_01,S_M_Y_Fireman_01,S_M_M_Paramedic_01,S_F_Y_Ranger_01,S_M_M_Armoured_01,S_M_M_Armoured_02,S_M_M_CIASec_01,S_M_M_FIBOffice_01,S_M_M_FIBOffice_02,S_M_M_FIBSec_01,S_M_M_HighSec_01,S_M_M_HighSec_02,S_M_M_HighSec_03,S_M_M_HighSec_04,S_M_M_HighSec_05,S_M_M_Marine_01,S_M_M_Marine_02,S_M_M_Pilot_01,S_M_M_Pilot_02,S_M_M_PrisGuard_01,S_M_M_Security_01,S_M_M_SnowCop_01,S_M_Y_ArmyMech_01,S_M_Y_Autopsy_01,S_M_Y_BlackOps_01,S_M_Y_BlackOps_02,S_M_Y_BlackOps_03,S_M_Y_HwayCop_01,S_M_Y_Marine_01,S_M_Y_Marine_02,S_M_Y_Pilot_01,S_M_Y_Ranger_01,S_M_Y_USCG_01",
            "S_M_M_Cop_01,S_M_M_HighSec_06"),
        new CatDef("story_chars", "Story & Mission Characters", "In-game story & GTA Online DLC characters (ig_*).", "story mission character npc lamar lester pavel rubio dre", false, 203, 55,
            "IG_Abigail,IG_Agatha,IG_Agent,IG_Agent_02,IG_AmandaTownley,IG_Andreas,IG_ARY,IG_ARY_02,IG_Ashley,IG_Avery,IG_AviSchwartzman_02,IG_Avon,IG_Ballas_Leader,IG_BallasOG,IG_Bankman,IG_Barry,IG_Benny,IG_Benny_02,IG_BestMen,IG_Beverly,IG_Billionaire,IG_Brad,IG_Bride,IG_Brucie2,IG_Car3guy1,IG_Car3guy2,IG_Casey,IG_Celeb_01,IG_Chef,IG_Chef2,IG_ChengSr,IG_ChrisFormage,IG_Clay,IG_ClayPain,IG_Cletus,IG_Dale,IG_DaveNorton,IG_Denise,IG_Devin,IG_Dix,IG_DJBlaMadon,IG_DJBlamRupert,IG_DJBlamRyanH,IG_DJBlamRyanS,IG_DJDixManager,IG_DJGeneric_01,IG_DJSolFotios,IG_DJSolJakob,IG_DJSolManager,IG_DJSolMike,IG_DJSolRobT,IG_DJTalAurelia,IG_DJTalIgnazio,IG_Dom,IG_Dreyfuss,IG_DrFriedlander,IG_DrugDealer,IG_EnglishDave,IG_EnglishDave_02,IG_Entourage_A,IG_Entourage_B,IG_Fabien,IG_FBISuit_01,IG_Floyd,IG_G,IG_GeorginaCheng,IG_Golfer_A,IG_Golfer_B,IG_Groom,IG_Gustavo,IG_Hao,IG_Hao_02,IG_HelmsmanPavel,IG_Huang,IG_Hunter,IG_Imani,IG_IslDJ_00,IG_IslDJ_01,IG_IslDJ_02,IG_IslDJ_03,IG_IslDJ_04,IG_ISLDJ_04_D_01,IG_ISLDJ_04_D_02,IG_ISLDJ_04_E_01,IG_Jackie,IG_Janet,ig_JAY_Norris,IG_JewelAss,IG_JimmyBoston,IG_JimmyBoston_02,IG_JimmyDiSanto,IG_JimmyDiSanto2,IG_JIO,IG_JIO_02,IG_JoeMinuteMan,IG_Johnny_Guns,ig_JohnnyKlebitz,IG_Josef,IG_Josh,IG_JuanStrickler,IG_Karen_Daniels,IG_Kaylee,IG_KerryMcIntosh,IG_KerryMcIntosh_02,IG_Lacey_Jones_02,IG_LamarDavis,IG_LamarDavis_02,IG_Lazlow,IG_Lazlow_2,IG_LesterCrest,IG_LesterCrest_2,IG_LesterCrest_3,IG_LifeInvad_01,IG_LifeInvad_02,IG_LilDee,IG_Magenta,IG_Malc,IG_Manuel,IG_Marnie,IG_MaryAnn,IG_Mason_Duggan,IG_Maude,IG_Michelle,IG_MiguelMadrazo,IG_Milton,IG_Mimi,IG_MJO,IG_MJO_02,IG_Molly,IG_Money,IG_Moodyman_02,IG_MP_Agent14,IG_MRK,IG_MRS_Thornhill,IG_MrsPhillips,IG_Musician_00,IG_Natalia,IG_NervousRon,IG_Nigel,IG_Old_Man1A,IG_Old_Man2,IG_OldRichGuy,IG_Omega,IG_ONeil,IG_Orleans,IG_Ortega,IG_Paige,IG_Paper,IG_Party_Promo,IG_Patricia,IG_Patricia_02,IG_Pilot,IG_Popov,IG_Priest,IG_ProlSec_02,IG_Ramp_Gang,IG_Ramp_Hic,IG_Ramp_Hipster,IG_Ramp_Mex,IG_Rashcosvki,IG_Req_Officer,IG_RoccoPelosi,IG_RussianDrunk,IG_Sacha,IG_Screen_Writer,IG_Security_A,IG_Sessanta,IG_SiemonYetarian,IG_Sol,IG_Solomon,IG_SoundEng_00,IG_SSS,IG_SteveHains,IG_Stretch,IG_TalCC,IG_Talina,IG_TalMM,IG_Tanisha,IG_TaoCheng,IG_TaoCheng2,IG_TaosTranslator,IG_TaosTranslator2,ig_TennisCoach,IG_Terry,IG_Thornton,IG_TomCasino,IG_TomEpsilon,IG_Tonya,IG_TonyPrince,IG_TracyDiSanto,IG_TrafficWarden,IG_TylerDix,IG_TylerDix_02,IG_Vagos_Leader,IG_VagSpeak,IG_Vernon,IG_Vincent,IG_Vincent_2,IG_Vincent_3,IG_Wade,IG_WarehouseBoss,IG_Wendy,IG_Zimbor",
            "IG_AcidLabCook,IG_Agent14_02,IG_AhronWard,IG_AmandaTownley_02,IG_ArmsManufac_01,IG_Avi_04,IG_AviSchwartzman_03,IG_BountyTarget_01,IG_BountyTarget_02,IG_BountyTarget_03,IG_BountyTarget_04,IG_BountyTarget_05,IG_BountyTarget_06,IG_CallGirl_01,IG_CallGirl_02,IG_Charlie_Reed,IG_Chef_03,IG_Dax,IG_DrFriedlander_02,IG_Faber_02,IG_FIBLeader_01,IG_Fooliganz_01,IG_Fooliganz_02,IG_Furry,IG_Guadalope,IG_GunVanSeller,IG_Gustavo_02,IG_HelmsmanPavel_02,IG_HippyLeader,IG_JamalAmir,IG_Jaywalker,IG_JenetteE,IG_JodiMarshall,IG_Labrat,IG_Luchadora,IG_MadrazoDriver_01,IG_MartinMadrazo_02,IG_MaudeBF,IG_Mechanic_01,IG_Mechanic_02,IG_Mechanic_03,IG_NervousRon_02,IG_Oscar_02,IG_Pernell_Moss,IG_Pilot_02,IG_RafDeAngelis,IG_RoosterMcCraw,IG_Skeleton_01,IG_SubCrewHead,IG_ValenCheat,IG_Valentina,IG_Vincent_4,IG_Weiss,IG_YusufAmir,IG_Zombie_DJ_01"),
        new CatDef("gangs", "Gangs & Cartels", "Families, Ballas, Vagos, Lost MC, Cartel & street gangs.", "gang ballas fam vagos lost cartel mafia triad", true, 48, 14,
            "G_F_ImportExport_01,G_F_Y_ballas_01,G_F_Y_Families_01,G_F_Y_Lost_01,G_F_Y_Vagos_01,G_M_ImportExport_01,G_M_M_ArmBoss_01,G_M_M_ArmGoon_01,G_M_M_ArmLieut_01,G_M_M_CasRN_01,G_M_M_ChemWork_01,G_M_M_ChiBoss_01,G_M_M_ChiCold_01,G_M_M_ChiGoon_01,G_M_M_ChiGoon_02,G_M_M_GenThug_01,G_M_M_Goons_01,G_M_M_KorBoss_01,G_M_M_MexBoss_01,G_M_M_MexBoss_02,G_M_M_Prisoners_01,G_M_M_Slasher_01,G_M_Y_ArmGoon_02,G_M_Y_Azteca_01,G_M_Y_BallaEast_01,G_M_Y_BallaOrig_01,G_M_Y_BallaSout_01,G_M_Y_FamCA_01,G_M_Y_FamDNF_01,G_M_Y_FamFor_01,G_M_Y_Korean_01,G_M_Y_Korean_02,G_M_Y_KorLieut_01,G_M_Y_Lost_01,G_M_Y_Lost_02,G_M_Y_Lost_03,G_M_Y_MexGang_01,G_M_Y_MexGoon_01,G_M_Y_MexGoon_02,G_M_Y_MexGoon_03,G_M_Y_PoloGoon_01,G_M_Y_PoloGoon_02,G_M_Y_SalvaBoss_01,G_M_Y_SalvaGoon_01,G_M_Y_SalvaGoon_02,G_M_Y_SalvaGoon_03,G_M_Y_StrPunk_01,G_M_Y_StrPunk_02",
            "G_F_M_Fooliganz_01,G_F_M_UndeadMage,G_M_M_CartelGoons_01,G_M_M_CartelGuards_01,G_M_M_CartelGuards_02,G_M_M_Fooliganz_01,G_M_M_FriedlanderGoons_01,G_M_M_KnoWay_01,G_M_M_MaraGrande_01,G_M_M_Zombie_01,G_M_M_Zombie_02,G_M_M_Zombie_03,G_M_M_Zombie_04,G_M_M_Zombie_05"),
        new CatDef("heist_crew", "Heist Crew", "Playable Story Mode heist crew specialists.", "heist crew driver gunman hacker", false, 3, 0,
            "HC_Driver,HC_Gunman,HC_Hacker",
            ""),
        new CatDef("special_unique", "Special & Unique", "Alien, Astronaut, Clown, Zombie, Juggernaut & unique peds.", "special unique alien space clown zombie bigfoot superhero", true, 97, 3,
            "S_M_M_MovAlien_01,S_M_M_MovSpace_01,S_M_Y_Clown_01,S_M_Y_Mime,U_M_Y_Pogo_01,U_M_Y_ImpoRage,U_M_Y_RSRanger_01,U_M_Y_Zombie_01,U_M_M_Jesus_01,U_M_Y_Juggernaut_01,U_F_M_CasinoCash_01,U_F_M_CasinoShop_01,U_F_M_Corpse_01,U_F_M_Debbie_01,U_F_M_Drowned_01,U_F_M_Miranda,U_F_M_Miranda_02,U_F_M_ProMourn_01,U_F_O_Carol,U_F_O_Eileen,U_F_O_MovieStar,U_F_O_ProlHost_01,U_F_Y_Beth,U_F_Y_BikerChic,U_F_Y_COMJane,U_F_Y_corpse_01,U_F_Y_corpse_02,U_F_Y_DanceBurl_01,U_F_Y_DanceLthr_01,U_F_Y_DanceRave_01,U_F_Y_HotPosh_01,U_F_Y_JewelAss_01,U_F_Y_Lauren,U_F_Y_Mistress,U_F_Y_PoppyMich,U_F_Y_PoppyMich_02,U_F_Y_Princess,U_F_Y_SpyActress,U_F_Y_Taylor,U_M_M_Aldinapoli,U_M_M_BankMan,U_M_M_BikeHire_01,U_M_M_Blane,U_M_M_Curtis,U_M_M_DOA_01,U_M_M_EdToh,U_M_M_FIBArchitect,U_M_M_FilmDirector,U_M_M_GlenStank_01,U_M_M_Griff_01,U_M_M_JewelSec_01,U_M_M_JewelThief,U_M_M_MarkFost,U_M_M_PartyTarget,U_M_M_ProlSec_01,U_M_M_ProMourn_01,U_M_M_RivalPap,U_M_M_SpyActor,U_M_M_StreetArt_01,U_M_M_Vince,U_M_M_WillyFist,U_M_O_Dean,U_M_O_FilmNoir,U_M_O_FinGuru_01,U_M_O_TapHillBilly,U_M_O_Tramp_01,U_M_Y_Abner,U_M_Y_AntonB,U_M_Y_BabyD,U_M_Y_Baygor,U_M_Y_BurgerDrug_01,U_M_Y_Caleb,U_M_Y_Chip,U_M_Y_Corpse_01,U_M_Y_CroupThief_01,U_M_Y_Cyclist_01,U_M_Y_DanceBurl_01,U_M_Y_DanceLthr_01,U_M_Y_DanceRave_01,U_M_Y_FIBMugger_01,U_M_Y_Gabriel,U_M_Y_Guido_01,U_M_Y_GunVend_01,U_M_Y_Hippie_01,U_M_Y_Juggernaut_02,U_M_Y_Justin,U_M_Y_Mani,U_M_Y_MilitaryBum,U_M_Y_Paparazzi,U_M_Y_Party_01,U_M_Y_Prisoner_01,U_M_Y_ProlDriver_01,U_M_Y_SBike,U_M_Y_SmugMech_01,U_M_Y_StagGrm_01,U_M_Y_Tattoo_01,U_M_Y_Ushi",
            "U_M_M_Juggernaut_03,U_M_M_Yeti,U_M_M_YuleMonster"),
        new CatDef("cutscene", "Cutscene Characters", "High-detail cutscene character models (cs_* / csb_*).", "cutscene character story high detail cs csb", false, 197, 26,
            "CS_AmandaTownley,CS_Andreas,cs_ashley,CS_Bankman,CS_Barry,CS_Beverly,CS_Brad,CS_BradCadaver,CS_Carbuyer,CS_Casey,CS_ChengSr,CS_ChrisFormage,CS_Clay,CS_Dale,CS_DaveNorton,cs_debra,cs_denise,CS_Devin,CS_Dom,CS_Dreyfuss,CS_DrFriedlander,CS_Fabien,CS_FBISuit_01,CS_Floyd,CS_Guadalope,cs_gurk,CS_Hunter,CS_Janet,CS_JewelAss,CS_JimmyBoston,CS_JimmyDiSanto,CS_JimmyDiSanto2,CS_JoeMinuteMan,CS_JohnnyKlebitz,CS_Josef,CS_Josh,CS_Karen_Daniels,CS_LamarDavis,CS_LamarDavis_02,CS_Lazlow,CS_Lazlow_2,CS_LesterCrest,CS_LesterCrest_2,CS_LesterCrest_3,CS_LifeInvad_01,CS_Magenta,CS_Manuel,CS_Marnie,CS_MartinMadrazo,CS_MaryAnn,CS_Michelle,CS_Milton,CS_Molly,CS_MovPremF_01,CS_MovPremMale,CS_MRK,CS_MRS_Thornhill,CS_MrsPhillips,CS_Natalia,CS_NervousRon,CS_Nigel,CS_Old_Man1A,CS_Old_Man2,CS_Omega,CS_Orleans,CS_Paper,CS_Patricia,CS_Patricia_02,CS_Priest,CS_ProlSec_02,CS_RussianDrunk,CS_SiemonYetarian,CS_Solomon,CS_SteveHains,CS_Stretch,CS_Tanisha,CS_TaoCheng,CS_TaoCheng2,CS_TaosTranslator,CS_TaosTranslator2,CS_TennisCoach,CS_Terry,CS_Tom,CS_TomEpsilon,CS_TracyDiSanto,CS_Wade,CS_Zimbor,CSB_Abigail,CSB_Agatha,CSB_Agent,CSB_Alan,CSB_Anita,CSB_Anton,CSB_ARY,CSB_ARY_02,CSB_Avery,CSB_AviSchwartzman_02,CSB_Avon,CSB_Ballas_Leader,CSB_BallasOG,CSB_Billionaire,CSB_Bogdan,CSB_Bride,CSB_Brucie2,CSB_Bryony,CSB_BurgerDrug,CSB_Car3guy1,CSB_Car3guy2,CSB_Celeb_01,CSB_Chef,CSB_Chef2,CSB_Chin_goon,CSB_Cletus,CSB_Cop,CSB_Customer,CSB_Denise_friend,CSB_Dix,CSB_DJBlaMadon,CSB_DrugDealer,CSB_EnglishDave,CSB_EnglishDave_02,CSB_FOS_rep,CSB_G,CSB_GeorginaCheng,CSB_Golfer_A,CSB_Golfer_B,CSB_Groom,CSB_Grove_str_dlr,CSB_Gustavo,CSB_Hao,CSB_Hao_02,CSB_HelmsmanPavel,CSB_Huang,CSB_Hugh,CSB_Imani,CSB_Imran,CSB_IslDJ_00,CSB_IslDJ_01,CSB_ISLDJ_02,CSB_IslDJ_03,CSB_IslDJ_04,CSB_JackHowitzer,CSB_Janitor,CSB_JIO,CSB_JIO_02,CSB_Johnny_Guns,CSB_JuanStrickler,CSB_Maude,CSB_MiguelMadrazo,CSB_Mimi,CSB_MJO,CSB_MJO_02,CSB_Money,CSB_Moodyman_02,CSB_MP_Agent14,CSB_Mrs_R,CSB_Musician_00,CSB_MWeather,CSB_Ortega,CSB_Oscar,CSB_Paige,CSB_Party_Promo,CSB_Popov,CSB_PornDudes,CSB_PrologueDriver,CSB_ProlSec,CSB_Ramp_gang,CSB_Ramp_hic,CSB_Ramp_hipster,CSB_Ramp_marine,CSB_Ramp_mex,CSB_Rashcosvki,CSB_Reporter,CSB_Req_Officer,CSB_RoccoPelosi,CSB_Screen_Writer,CSB_Security_A,CSB_Sessanta,CSB_Sol,CSB_SoundEng_00,CSB_SSS,CSB_Stripper_01,CSB_Stripper_02,CSB_TalCC,CSB_TalMM,CSB_Thornton,CSB_TomCasino,CSB_Tonya,CSB_TonyPrince,CSB_TrafficWarden,CSB_Undercover,CSB_Vagos_Leader,CSB_VagSpeak,CSB_Vernon,CSB_Vincent,CSB_Vincent_2,CSB_Wendy",
            "CS_AmandaTownley_02,CS_DrFriedlander_02,CS_MartinMadrazo_02,CS_NervousRon_02,CSB_Agent14_02,CSB_Avi_04,CSB_AviSchwartzman_03,CSB_CallGirl_01,CSB_CallGirl_02,CSB_Charlie_Reed,CSB_Chef_03,CSB_Dax,CSB_Faber_02,CSB_HelmsmanPavel_02,CSB_JamalAmir,CSB_JenetteE,CSB_JodiMarshall,CSB_Labrat,CSB_Luchadora,CSB_Maude_02,CSB_Oscar_02,CSB_RafDeAngelis,CSB_Valentina,CSB_Vincent_4,CSB_Weiss,CSB_YusufAmir"),
        new CatDef("ambient_male", "Ambient Males", "Street, beach, business & suburban male pedestrians.", "ambient male civilian street ped", false, 137, 2,
            "A_M_M_ACult_01,A_M_M_AfriAmer_01,A_M_M_Beach_01,A_M_M_Beach_02,A_M_M_BevHills_01,A_M_M_BevHills_02,A_M_M_Business_01,A_M_M_EastSA_01,A_M_M_EastSA_02,A_M_M_Farmer_01,A_M_M_FatLatin_01,A_M_M_GenBiker_01,A_M_M_GenFat_01,A_M_M_GenFat_02,A_M_M_Golfer_01,A_M_M_HasJew_01,A_M_M_Hillbilly_01,A_M_M_Hillbilly_02,A_M_M_Indian_01,A_M_M_KTown_01,A_M_M_Malibu_01,A_M_M_MexCntry_01,A_M_M_MexLabor_01,A_M_M_MLCrisis_01,A_M_M_OG_Boss_01,A_M_M_Paparazzi_01,A_M_M_Polynesian_01,A_M_M_ProlHost_01,A_M_M_RurMeth_01,A_M_M_Salton_01,A_M_M_Salton_02,A_M_M_Salton_03,A_M_M_Salton_04,A_M_M_Skater_01,A_M_M_Skidrow_01,A_M_M_SoCenLat_01,A_M_M_SouCent_01,A_M_M_SouCent_02,A_M_M_SouCent_03,A_M_M_SouCent_04,A_M_M_StLat_02,A_M_M_StudioParty_01,A_M_M_Tennis_01,A_M_M_Tourist_01,A_M_M_Tramp_01,A_M_M_TrampBeac_01,A_M_M_TranVest_01,A_M_M_TranVest_02,A_M_O_ACult_01,A_M_O_ACult_02,A_M_O_Beach_01,A_M_O_Beach_02,A_M_O_GenStreet_01,A_M_O_KTown_01,A_M_O_Salton_01,A_M_O_SouCent_01,A_M_O_SouCent_02,A_M_O_SouCent_03,A_M_O_Tramp_01,A_M_Y_ACult_01,A_M_Y_ACult_02,A_M_Y_Beach_01,A_M_Y_Beach_02,A_M_Y_Beach_03,A_M_Y_Beach_04,A_M_Y_BeachVesp_01,A_M_Y_BeachVesp_02,A_M_Y_BevHills_01,A_M_Y_BevHills_02,A_M_Y_BreakDance_01,A_M_Y_BusiCas_01,A_M_Y_Business_01,A_M_Y_Business_02,A_M_Y_Business_03,A_M_Y_CarClub_01,A_M_Y_ClubCust_01,A_M_Y_ClubCust_02,A_M_Y_ClubCust_03,A_M_Y_ClubCust_04,A_M_Y_Cyclist_01,A_M_Y_DHill_01,A_M_Y_Downtown_01,A_M_Y_EastSA_01,A_M_Y_EastSA_02,A_M_Y_Epsilon_01,A_M_Y_Epsilon_02,A_M_Y_Gay_01,A_M_Y_Gay_02,A_M_Y_GenCasPat_01,A_M_Y_GenStreet_01,A_M_Y_GenStreet_02,A_M_Y_Golfer_01,A_M_Y_HasJew_01,A_M_Y_Hiker_01,A_M_Y_Hippy_01,A_M_Y_Hipster_01,A_M_Y_Hipster_02,A_M_Y_Hipster_03,A_M_Y_Indian_01,A_M_Y_Jetski_01,A_M_Y_Juggalo_01,A_M_Y_KTown_01,A_M_Y_KTown_02,A_M_Y_Latino_01,A_M_Y_MethHead_01,A_M_Y_MexThug_01,A_M_Y_MotoX_01,A_M_Y_MotoX_02,A_M_Y_MusclBeac_01,A_M_Y_MusclBeac_02,A_M_Y_Polynesian_01,A_M_Y_RoadCyc_01,A_M_Y_Runner_01,A_M_Y_Runner_02,A_M_Y_Salton_01,A_M_Y_Skater_01,A_M_Y_Skater_02,A_M_Y_SmartCasPat_01,A_M_Y_SouCent_01,A_M_Y_SouCent_02,A_M_Y_SouCent_03,A_M_Y_SouCent_04,A_M_Y_StBla_01,A_M_Y_StBla_02,A_M_Y_StLat_01,A_M_Y_StudioParty_01,A_M_Y_StWhi_01,A_M_Y_StWhi_02,A_M_Y_Sunbathe_01,A_M_Y_Surfer_01,A_M_Y_TattooCust_01,A_M_Y_VinDouche_01,A_M_Y_Vinewood_01,A_M_Y_Vinewood_02,A_M_Y_Vinewood_03,A_M_Y_Vinewood_04,A_M_Y_Yoga_01",
            "A_M_M_BankRobber_01,A_M_Y_CarClub_02"),
        new CatDef("ambient_female", "Ambient Females", "Street, beach, business & suburban female pedestrians.", "ambient female civilian street ped", false, 82, 2,
            "A_F_M_Beach_01,A_F_M_BevHills_01,A_F_M_BevHills_02,A_F_M_BodyBuild_01,A_F_M_Business_02,A_F_M_Downtown_01,A_F_M_EastSA_01,A_F_M_EastSA_02,A_F_M_FatBla_01,A_F_M_FatCult_01,A_F_M_FatWhite_01,A_F_M_GenBiker_01,A_F_M_KTown_01,A_F_M_KTown_02,A_F_M_ProlHost_01,A_F_M_Salton_01,A_F_M_SkidRow_01,A_F_M_SouCent_01,A_F_M_SouCent_02,A_F_M_SouCentMC_01,A_F_M_Tourist_01,A_F_M_Tramp_01,A_F_M_TrampBeac_01,A_F_O_GenStreet_01,A_F_O_Indian_01,A_F_O_KTown_01,A_F_O_Salton_01,A_F_O_SouCent_01,A_F_O_SouCent_02,A_F_Y_Beach_01,A_F_Y_Beach_02,A_F_Y_BevHills_01,A_F_Y_BevHills_02,A_F_Y_BevHills_03,A_F_Y_BevHills_04,A_F_Y_Bevhills_05,A_F_Y_Business_01,A_F_Y_Business_02,A_F_Y_Business_03,A_F_Y_Business_04,A_F_Y_CarClub_01,A_F_Y_ClubCust_01,A_F_Y_ClubCust_02,A_F_Y_ClubCust_03,A_F_Y_ClubCust_04,A_F_Y_EastSA_01,A_F_Y_EastSA_02,A_F_Y_EastSA_03,A_F_Y_Epsilon_01,A_F_Y_FemaleAgent,A_F_Y_Fitness_01,A_F_Y_Fitness_02,A_F_Y_GenCasPat_01,A_F_Y_GenHot_01,A_F_Y_Golfer_01,A_F_Y_Hiker_01,A_F_Y_Hippie_01,A_F_Y_Hipster_01,A_F_Y_Hipster_02,A_F_Y_Hipster_03,A_F_Y_Hipster_04,A_F_Y_Indian_01,A_F_Y_Juggalo_01,A_F_Y_Runner_01,A_F_Y_RurMeth_01,A_F_Y_SCDressy_01,A_F_Y_Skater_01,A_F_Y_SmartCasPat_01,A_F_Y_SouCent_01,A_F_Y_SouCent_02,A_F_Y_SouCent_03,A_F_Y_StudioParty_01,A_F_Y_StudioParty_02,A_F_Y_Tennis_01,A_F_Y_Topless_01,A_F_Y_Tourist_01,A_F_Y_Tourist_02,A_F_Y_Vinewood_01,A_F_Y_Vinewood_02,A_F_Y_Vinewood_03,A_F_Y_Vinewood_04,A_F_Y_Yoga_01",
            "A_F_M_GenStreet_01,A_F_Y_CarClub_02"),
        new CatDef("scenario_male", "Scenario & Worker Males", "Workers, pilots, guards, mechanics & service males.", "scenario worker male mechanic pilot guard dock", false, 75, 5,
            "S_M_M_AmmuCountry,S_M_M_AutoShop_01,S_M_M_AutoShop_02,S_M_M_Autoshop_03,S_M_M_Bouncer_01,S_M_M_Bouncer_02,S_M_M_CCrew_01,S_M_M_ChemSec_01,S_M_M_CntryBar_01,S_M_M_DockWork_01,S_M_M_Doctor_01,S_M_M_DrugProcess_01,S_M_M_FieldWorker_01,S_M_M_Gaffer_01,S_M_M_Gardener_01,S_M_M_GenTransport,S_M_M_HairDress_01,S_M_M_Janitor,S_M_M_LatHandy_01,S_M_M_LifeInvad_01,S_M_M_Linecook,S_M_M_LSMetro_01,S_M_M_Mariachi_01,S_M_M_Migrant_01,S_M_M_MovPrem_01,S_M_M_Postal_01,S_M_M_Postal_02,S_M_M_RaceOrg_01,S_M_M_Scientist_01,S_M_M_StrPerf_01,S_M_M_StrPreach_01,S_M_M_StrVend_01,S_M_M_StudioAssist_02,S_M_M_StudioProd_01,S_M_M_StudioSouEng_02,S_M_M_Tattoo_01,S_M_M_Trucker_01,S_M_M_UPS_01,S_M_M_UPS_02,S_M_M_Warehouse_01,S_M_O_Busker_01,S_M_Y_AirWorker,S_M_Y_AmmuCity_01,S_M_Y_Barman_01,S_M_Y_BayWatch_01,S_M_Y_BusBoy_01,S_M_Y_Casino_01,S_M_Y_Chef_01,S_M_Y_ClubBar_01,S_M_Y_Construct_01,S_M_Y_Construct_02,S_M_Y_Dealer_01,S_M_Y_DevinSec_01,S_M_Y_DockWork_01,S_M_Y_Doorman_01,S_M_Y_DWService_01,S_M_Y_DWService_02,S_M_Y_Factory_01,S_M_Y_Garbage,S_M_Y_Grip_01,S_M_Y_PestCont_01,S_M_Y_PrisMuscl_01,S_M_Y_Prisoner_01,S_M_Y_Robber_01,S_M_Y_Shop_MASK,S_M_Y_StrVend_01,S_M_Y_Valet_01,S_M_Y_Waiter_01,S_M_Y_WareTech_01,S_M_Y_WestSec_01,S_M_Y_WestSec_02,S_M_Y_WinClean_01,S_M_Y_XMech_01,S_M_Y_XMech_02,S_M_Y_XMech_02_MP",
            "S_M_M_BailOffice_01,S_M_M_CCrew_02,S_M_M_CCrew_03,S_M_M_HazmatWorker_01,S_M_M_SubCrew_01"),
        new CatDef("scenario_female", "Scenario & Worker Females", "Workers, bartenders, strippers, staff & service females.", "scenario worker female staff waitress maid", false, 28, 0,
            "S_F_M_Autoshop_01,S_F_M_Fembarber,S_F_M_Maid_01,S_F_M_RetailStaff_01,S_F_M_Shop_HIGH,S_F_M_StudioAssist_01,S_F_M_SweatShop_01,S_F_M_Warehouse_01,S_F_Y_AirHostess_01,S_F_Y_Bartender_01,S_F_Y_Baywatch_01,S_F_Y_BeachBarStaff_01,S_F_Y_Casino_01,S_F_Y_ClubBar_01,S_F_Y_ClubBar_02,S_F_Y_Factory_01,S_F_Y_Hooker_01,S_F_Y_Hooker_02,S_F_Y_Hooker_03,S_F_Y_Migrant_01,S_F_Y_MovPrem_01,S_F_Y_Scrubs_01,S_F_Y_Shop_LOW,S_F_Y_Shop_MID,S_F_Y_Stripper_01,S_F_Y_Stripper_02,S_F_Y_StripperLite,S_F_Y_SweatShop_01",
            "")
    };

    private static volatile int sIsV173 = -1;

    private PedCatalog() {}

    public static void resetVersionCache() {
        sIsV173 = -1;
    }

    public static boolean isV173(Context ctx) {
        boolean v173 = GameVersionDetector.is173(ctx);
        sIsV173 = v173 ? 1 : 0;
        return v173;
    }

    /**
     * Rebuilds PedCatalog category counts and clears lazily-populated submenus if data version switched.
     * Note: e.l.b and e.d.d are final in the obfuscated host classes, so we replace entries cleanly in-place.
     */
    public static void rebuildForDataVersion(c.v host) {
        if (host == null || host.e == null) return;
        sIsV173 = -1;
        e.i reg = host.e;
        e.l pm = reg.f("player_model");
        boolean v173 = isV173(host.a);
        for (CatDef cat : CATEGORIES) {
            int cnt = cat.count(v173);
            String titleWithCount = cat.title + " (" + cnt + ")";
            e.l oldSub = reg.f(cat.subId);
            if (oldSub != null && oldSub.d != null) {
                for (e.d it : oldSub.d) {
                    if (it != null && it.a != null) reg.b.remove(it.a);
                }
                oldSub.d.clear();
            }
            reg.a.put(cat.subId, new e.l(cat.subId, titleWithCount, "player_model"));

            e.b b = new e.b(cat.linkId, "player_model", titleWithCount, TYPE_SUBMENU);
            b.f = cat.subId;
            b.e = "Main > Player Options > Model Changer > " + cat.title;
            b.a(e.j.a);
            b.h = cat.desc;
            b.i = "model skin ped " + cat.tags;
            e.d newLink = new e.d(b);
            reg.b.put(cat.linkId, newLink);
            if (pm != null && pm.d != null) {
                boolean replaced = false;
                for (int i = 0; i < pm.d.size(); i++) {
                    e.d cur = pm.d.get(i);
                    if (cur != null && cat.linkId.equals(cur.a)) {
                        pm.d.set(i, newLink);
                        replaced = true;
                        break;
                    }
                }
                if (!replaced) {
                    pm.d.add(newLink);
                }
            }
        }
        reg.c = null;
    }

    public static String[] getCategoryLinkOrder() {
        String[] out = new String[CATEGORIES.length + 3];
        out[0] = "ext_pl_model_mods_link";
        out[1] = "pl_model_input";
        out[2] = "pl_model_rand";
        for (int i = 0; i < CATEGORIES.length; i++) {
            out[i + 3] = CATEGORIES[i].linkId;
        }
        return out;
    }

    /**
     * Replaces the 10 legacy flat model presets in player_model with 13 clean categorized
     * submenus (zero upfront item creation — models populate lazily when a category opens).
     */
    public static void registerCategories(c.v host) {
        if (host == null || host.e == null || host.e.f("player_model") == null) return;
        e.i reg = host.e;
        e.l pm = reg.f("player_model");

        // Remove the 10 legacy flat presets so player_model stays crisp and duplicate-free
        for (String legacyId : LEGACY_MODEL_IDS) {
            reg.b.remove(legacyId);
        }
        if (pm.d != null) {
            Iterator<e.d> it = pm.d.iterator();
            while (it.hasNext()) {
                e.d item = it.next();
                if (item != null && isLegacyModelId(item.a)) {
                    it.remove();
                }
            }
        }

        boolean v173 = isV173(host.a);
        for (CatDef cat : CATEGORIES) {
            int cnt = cat.count(v173);
            String titleWithCount = cat.title + " (" + cnt + ")";
            if (reg.f(cat.subId) == null) {
                reg.a.put(cat.subId, new e.l(cat.subId, titleWithCount, "player_model"));
            }
            if (!reg.b.containsKey(cat.linkId)) {
                e.b b = new e.b(cat.linkId, "player_model", titleWithCount, TYPE_SUBMENU);
                b.f = cat.subId;
                b.e = "Main > Player Options > Model Changer > " + cat.title;
                b.a(e.j.a);
                b.h = cat.desc;
                b.i = "model skin ped " + cat.tags;
                reg.h(new e.d(b));
            }
        }
        reg.c = null;
    }

    /**
     * O(1) lazy population triggered right before a category submenu renders.
     */
    public static void onSubmenuOpening(c.v host, String submenuId) {
        if (host == null || host.e == null || host.f == null) return;
        if (submenuId == null || !submenuId.startsWith(CAT_PREFIX)) return;

        e.l sub = host.e.f(submenuId);
        if (sub == null || (sub.d != null && !sub.d.isEmpty())) return;

        CatDef cat = findCategory(submenuId);
        if (cat == null) return;

        boolean v173 = isV173(host.a);
        int idx = 0;
        idx = populateCsv(host, cat, cat.baseCsv, idx);
        if (v173 && cat.extra173Csv != null && !cat.extra173Csv.isEmpty()) {
            populateCsv(host, cat, cat.extra173Csv, idx);
        }
        host.e.c = null;
    }

    private static int populateCsv(c.v host, CatDef cat, String csv, int idx) {
        if (csv == null || csv.isEmpty()) return idx;
        e.i reg = host.e;
        int len = csv.length();
        int start = 0;
        String pathPrefix = "Model Changer > " + cat.title + " > ";
        while (start < len) {
            int comma = csv.indexOf(',', start);
            int end = (comma < 0) ? len : comma;
            if (end > start) {
                String raw = csv.substring(start, end);
                String lower = raw.toLowerCase(Locale.ROOT);
                String itemId = ITEM_PREFIX + cat.key + "_" + idx;
                idx++;
                if (!reg.b.containsKey(itemId)) {
                    String label = formatLabel(raw, lower, cat.mixedGender);
                    e.b b = new e.b(itemId, cat.subId, label, TYPE_ACTION);
                    b.e = pathPrefix + label;
                    b.a(e.j.a);
                    b.h = lower;
                    b.i = "ped model skin " + lower + " " + label.toLowerCase(Locale.ROOT);
                    reg.h(new e.d(b));
                    host.f.c(itemId, new PedClick(host, lower));
                }
            }
            if (comma < 0) break;
            start = comma + 1;
        }
        return idx;
    }

    private static CatDef findCategory(String subId) {
        for (CatDef cat : CATEGORIES) {
            if (cat.subId.equals(subId)) return cat;
        }
        return null;
    }

    private static boolean isLegacyModelId(String id) {
        if (id == null) return false;
        for (String lid : LEGACY_MODEL_IDS) {
            if (lid.equals(id)) return true;
        }
        return false;
    }

    private static String formatLabel(String raw, String lower, boolean mixedGender) {
        // Curated friendly labels for iconic GTA V & GTA Online characters
        switch (lower) {
            case "player_zero":        return "Michael De Santa";
            case "player_one":         return "Franklin Clinton";
            case "player_two":         return "Trevor Philips";
            case "p_franklin_02":      return "Franklin (The Contract)";
            case "p_michael_02":       return "Michael (2025)";
            case "mp_m_freemode_01":   return "MP Male (Freemode)";
            case "mp_f_freemode_01":   return "MP Female (Freemode)";
            case "mp_m_niko_01":       return "Niko Bellic (GTA IV)";
            case "mp_m_claude_01":     return "Claude Speed (GTA III)";
            case "mp_m_marston_01":    return "John Marston (RDR)";
            case "mp_f_misty_01":      return "Misty (GTA III)";
            case "a_c_chop":           return "Chop (Rottweiler)";
            case "a_c_chop_02":        return "Chop (Older)";
            case "a_c_mtlion":         return "Mountain Lion";
            case "a_c_mtlion_02":      return "Mountain Lion 02";
            case "a_c_chimp":          return "Chimpanzee";
            case "a_c_chimp_02":       return "Chimpanzee 02";
            case "a_c_panther":        return "Panther";
            case "s_m_y_cop_01":       return "LSPD Officer (Male)";
            case "s_f_y_cop_01":       return "LSPD Officer (Female)";
            case "s_m_y_swat_01":      return "NOOSE SWAT";
            case "s_m_y_marine_03":    return "Army Marine 03";
            case "s_m_y_sheriff_01":   return "Sheriff (Male)";
            case "s_f_y_sheriff_01":   return "Sheriff (Female)";
            case "s_m_y_fireman_01":   return "Firefighter";
            case "s_m_m_paramedic_01": return "Paramedic";
            case "s_m_m_movalien_01":  return "Space Alien";
            case "s_m_m_movspace_01":  return "Astronaut";
            case "s_m_y_clown_01":     return "Clown";
            case "s_m_y_mime":         return "Mime";
            case "u_m_y_pogo_01":      return "Pogo the Space Monkey";
            case "u_m_y_imporage":     return "Impotent Rage";
            case "u_m_y_rsranger_01":  return "Republican Space Ranger";
            case "u_m_y_zombie_01":    return "Zombie";
            case "u_m_m_jesus_01":     return "Jesus (Jesse)";
            case "u_m_y_juggernaut_01":return "Juggernaut";
            case "ig_orleans":         return "Bigfoot (Orleans)";
            default: break;
        }

        boolean isFemale = mixedGender && (
            lower.startsWith("mp_f_") || lower.startsWith("s_f_") ||
            lower.startsWith("g_f_")  || lower.startsWith("u_f_")
        );

        String body = stripPedPrefix(raw, lower);
        StringBuilder sb = new StringBuilder(body.length() + 10);
        boolean capNext = true;
        int n = body.length();
        for (int i = 0; i < n; i++) {
            char c = body.charAt(i);
            if (c == '_') {
                if (sb.length() > 0 && sb.charAt(sb.length() - 1) != ' ') {
                    sb.append(' ');
                }
                capNext = true;
                continue;
            }
            if (!capNext && i > 0 && Character.isUpperCase(c)) {
                char prev = body.charAt(i - 1);
                boolean prevLowerOrDigit = Character.isLowerCase(prev) || Character.isDigit(prev);
                boolean nextLower = (i + 1 < n) && Character.isLowerCase(body.charAt(i + 1));
                if ((prevLowerOrDigit || (Character.isUpperCase(prev) && nextLower))
                        && sb.length() > 0 && sb.charAt(sb.length() - 1) != ' ') {
                    sb.append(' ');
                }
            }
            sb.append(capNext ? Character.toUpperCase(c) : c);
            capNext = false;
        }
        if (isFemale) {
            sb.append(" (F)");
        }
        String res = sb.toString().trim();
        return res.isEmpty() ? raw : res;
    }

    private static final String[] PED_PREFIXES = {
        "g_f_importexport_", "g_m_importexport_",
        "mp_m_g_", "mp_s_m_", "mp_g_m_",
        "a_m_m_", "a_m_o_", "a_m_y_", "a_f_m_", "a_f_o_", "a_f_y_",
        "s_m_m_", "s_m_o_", "s_m_y_", "s_f_m_", "s_f_y_",
        "g_m_m_", "g_m_y_", "g_f_y_", "g_f_m_",
        "u_m_m_", "u_m_o_", "u_m_y_", "u_f_m_", "u_f_o_", "u_f_y_",
        "mp_m_", "mp_f_", "a_c_", "csb_", "cs_", "ig_", "hc_", "p_"
    };

    private static String stripPedPrefix(String raw, String lower) {
        for (String p : PED_PREFIXES) {
            if (lower.startsWith(p) && raw.length() > p.length()) {
                return raw.substring(p.length());
            }
        }
        return raw;
    }
}
