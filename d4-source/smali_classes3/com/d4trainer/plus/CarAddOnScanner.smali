.class public final Lcom/d4trainer/plus/CarAddOnScanner;
.super Ljava/lang/Object;
.source "CarAddOnScanner.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;,
        Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;,
        Lcom/d4trainer/plus/CarAddOnScanner$ScanCallback;
    }
.end annotation


# static fields
.field private static final EXTRA_STOCK_VEHICLES_173:[Ljava/lang/String;

.field private static final EXTRA_STOCK_VEHICLES_COMMON:[Ljava/lang/String;

.field private static final GAME_NAME_TAG:Ljava/util/regex/Pattern;

.field private static final INIT_DATAS_BLOCK:Ljava/util/regex/Pattern;

.field private static final MAIN:Landroid/os/Handler;

.field private static final MAKE_NAME_TAG:Ljava/util/regex/Pattern;

.field private static final MODEL_NAME_TAG:Ljava/util/regex/Pattern;

.field private static final PSO_ASCII_TOKEN:Ljava/util/regex/Pattern;

.field private static final SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

.field private static final SCAN_LOCK:Ljava/lang/Object;

.field private static final TUNING_PART_SUFFIX:Ljava/util/regex/Pattern;

.field private static final UPPER_CAR_TOKENS:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final XML_COMMENT:Ljava/util/regex/Pattern;

.field private static volatile sCachedCars:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sLastSigCheckMs:J

.field private static volatile sLastSignature:Ljava/lang/String;

.field private static final sPendingCallbacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$ScanCallback;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sPendingForceRescan:Z

.field private static volatile sScanning:Z

.field private static volatile sStockVehicleSet161:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sStockVehicleSet173:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$sfgetSCAN_LOCK()Ljava/lang/Object;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsLastSignature()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sLastSignature:Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingCallbacks()Ljava/util/List;
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetsPendingForceRescan()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingForceRescan:Z

    return v0
.end method

.method static bridge synthetic -$$Nest$sfputsCachedCars(Ljava/util/List;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/CarAddOnScanner;->sCachedCars:Ljava/util/List;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSigCheckMs(J)V
    .locals 0

    sput-wide p0, Lcom/d4trainer/plus/CarAddOnScanner;->sLastSigCheckMs:J

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsLastSignature(Ljava/lang/String;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/CarAddOnScanner;->sLastSignature:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsPendingForceRescan(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingForceRescan:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$sfputsScanning(Z)V
    .locals 0

    sput-boolean p0, Lcom/d4trainer/plus/CarAddOnScanner;->sScanning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$smdispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnScanner;->dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrunFullScanWorker(Landroid/content/Context;)V
    .locals 0

    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smscanAllAddOnCars(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 0

    invoke-static {p0, p1}, Lcom/d4trainer/plus/CarAddOnScanner;->scanAllAddOnCars(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 157

    const-string v0, "<!--.*?-->"

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->XML_COMMENT:Ljava/util/regex/Pattern;

    const-string v0, "<InitDatas\\b[^>]*>(.*?)</InitDatas>"

    const/16 v1, 0x22

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->INIT_DATAS_BLOCK:Ljava/util/regex/Pattern;

    const-string v0, "<modelName>\\s*([^<\\s]{2,48})\\s*</modelName>"

    const/4 v1, 0x2

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->MODEL_NAME_TAG:Ljava/util/regex/Pattern;

    const-string v0, "<gameName>\\s*([^<]{1,48})\\s*</gameName>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->GAME_NAME_TAG:Ljava/util/regex/Pattern;

    const-string v0, "<vehicleMakeName>\\s*([^<]{1,48})\\s*</vehicleMakeName>"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->MAKE_NAME_TAG:Ljava/util/regex/Pattern;

    const-string v0, "[a-zA-Z][a-zA-Z0-9_\\-]{1,47}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->PSO_ASCII_TOKEN:Ljava/util/regex/Pattern;

    const-string v0, ".*_(?:spl|bpr|exh|wng|skrt|diff|cage|bon|trnk|fend|arch|lvr|extra|int|eng|light|mirror|plate|tire|tyre|rim|caliper|dash|steer|boot|misc|mod|kit|bumper|spoiler|exhaust|skirt|hood|bonnet|roof|wing|grille|wheel|door|seat|chassis|rollcage|livery|bumf|bumr|fbumper|rbumper)(?:_[a-z0-9]{1,8}|[0-9]{1,3})?$"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->TUNING_PART_SUFFIX:Ljava/util/regex/Pattern;

    new-instance v0, Ljava/util/HashSet;

    const-string v142, "DUCATI"

    const-string v143, "APRILIA"

    const-string v1, "BMW"

    const-string v2, "AMG"

    const-string v3, "GT"

    const-string v4, "GTR"

    const-string v5, "GTS"

    const-string v6, "GTI"

    const-string v7, "GT3"

    const-string v8, "GT4"

    const-string v9, "RS"

    const-string v10, "SS"

    const-string v11, "ST"

    const-string v12, "STI"

    const-string v13, "WRX"

    const-string v14, "NSX"

    const-string v15, "RX7"

    const-string v16, "RX8"

    const-string v17, "S13"

    const-string v18, "S14"

    const-string v19, "S15"

    const-string v20, "R32"

    const-string v21, "R33"

    const-string v22, "R34"

    const-string v23, "R35"

    const-string v24, "E30"

    const-string v25, "E36"

    const-string v26, "E46"

    const-string v27, "E60"

    const-string v28, "E92"

    const-string v29, "F80"

    const-string v30, "F82"

    const-string v31, "G80"

    const-string v32, "G82"

    const-string v33, "M2"

    const-string v34, "M3"

    const-string v35, "M4"

    const-string v36, "M5"

    const-string v37, "M6"

    const-string v38, "M8"

    const-string v39, "X5"

    const-string v40, "X6"

    const-string v41, "Z4"

    const-string v42, "911"

    const-string v43, "GT2"

    const-string v44, "SV"

    const-string v45, "SVJ"

    const-string v46, "LP"

    const-string v47, "SLR"

    const-string v48, "SLS"

    const-string v49, "GLS"

    const-string v50, "GLE"

    const-string v51, "G63"

    const-string v52, "C63"

    const-string v53, "E63"

    const-string v54, "S63"

    const-string v55, "RS3"

    const-string v56, "RS4"

    const-string v57, "RS5"

    const-string v58, "RS6"

    const-string v59, "RS7"

    const-string v60, "R8"

    const-string v61, "TT"

    const-string v62, "TTRS"

    const-string v63, "VR4"

    const-string v64, "EVO"

    const-string v65, "SUV"

    const-string v66, "4X4"

    const-string v67, "AWD"

    const-string v68, "V6"

    const-string v69, "V8"

    const-string v70, "V10"

    const-string v71, "V12"

    const-string v72, "W16"

    const-string v73, "ZL1"

    const-string v74, "Z06"

    const-string v75, "ZR1"

    const-string v76, "SRT"

    const-string v77, "TRX"

    const-string v78, "HSV"

    const-string v79, "JDM"

    const-string v80, "VIP"

    const-string v81, "LBWK"

    const-string v82, "F40"

    const-string v83, "F50"

    const-string v84, "F12"

    const-string v85, "458"

    const-string v86, "488"

    const-string v87, "812"

    const-string v88, "SF90"

    const-string v89, "P1"

    const-string v90, "720S"

    const-string v91, "765LT"

    const-string v92, "600LT"

    const-string v93, "570S"

    const-string v94, "650S"

    const-string v95, "MP4"

    const-string v96, "CRX"

    const-string v97, "EK9"

    const-string v98, "EG6"

    const-string v99, "DC2"

    const-string v100, "DC5"

    const-string v101, "FK8"

    const-string v102, "FL5"

    const-string v103, "AP1"

    const-string v104, "AP2"

    const-string v105, "S2000"

    const-string v106, "350Z"

    const-string v107, "370Z"

    const-string v108, "240SX"

    const-string v109, "180SX"

    const-string v110, "AE86"

    const-string v111, "GR86"

    const-string v112, "BRZ"

    const-string v113, "MX5"

    const-string v114, "ND"

    const-string v115, "NA"

    const-string v116, "NB"

    const-string v117, "NC"

    const-string v118, "FD3S"

    const-string v119, "FC3S"

    const-string v120, "JZ"

    const-string v121, "2JZ"

    const-string v122, "RB26"

    const-string v123, "LS"

    const-string v124, "LT"

    const-string v125, "VW"

    const-string v126, "GMC"

    const-string v127, "RAM"

    const-string v128, "KTM"

    const-string v129, "YZF"

    const-string v130, "CBR"

    const-string v131, "GSX"

    const-string v132, "GSXR"

    const-string v133, "H2"

    const-string v134, "H2R"

    const-string v135, "ZX10R"

    const-string v136, "ZX6R"

    const-string v137, "R1"

    const-string v138, "R6"

    const-string v139, "S1000RR"

    const-string v140, "MT07"

    const-string v141, "MT09"

    filled-new-array/range {v1 .. v143}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->UPPER_CAR_TOKENS:Ljava/util/Set;

    const-string v155, "arbitergt"

    const-string v156, "astron2"

    const-string v2, "trailers"

    const-string v3, "trailers2"

    const-string v4, "trailers3"

    const-string v5, "trailers4"

    const-string v6, "trailers5"

    const-string v7, "boattrailer"

    const-string v8, "boattrailer2"

    const-string v9, "boattrailer3"

    const-string v10, "docktrailer"

    const-string v11, "graintrailer"

    const-string v12, "raketrailer"

    const-string v13, "baletrailer"

    const-string v14, "tanker"

    const-string v15, "tanker2"

    const-string v16, "tr2"

    const-string v17, "tr3"

    const-string v18, "tr4"

    const-string v19, "trflat"

    const-string v20, "tvtrailer"

    const-string v21, "tvtrailer2"

    const-string v22, "trailerlarge"

    const-string v23, "trailersmall"

    const-string v24, "trailersmall2"

    const-string v25, "armytrailer"

    const-string v26, "armytrailer2"

    const-string v27, "armytanker"

    const-string v28, "freighttrailer"

    const-string v29, "proptrailer"

    const-string v30, "freight"

    const-string v31, "freightcar"

    const-string v32, "freightcar2"

    const-string v33, "freightcar3"

    const-string v34, "freightcont1"

    const-string v35, "freightcont2"

    const-string v36, "freightgrain"

    const-string v37, "metrotrain"

    const-string v38, "tankercar"

    const-string v39, "cablecar"

    const-string v40, "rcbandito"

    const-string v41, "minitank"

    const-string v42, "kosatka"

    const-string v43, "avenger2"

    const-string v44, "cerberus2"

    const-string v45, "cerberus3"

    const-string v46, "dune2"

    const-string v47, "dune4"

    const-string v48, "dune5"

    const-string v49, "emperor3"

    const-string v50, "monster3"

    const-string v51, "monster4"

    const-string v52, "monster5"

    const-string v53, "rancherxl2"

    const-string v54, "ruiner3"

    const-string v55, "sadler2"

    const-string v56, "scarab2"

    const-string v57, "scarab3"

    const-string v58, "slamvan4"

    const-string v59, "slamvan5"

    const-string v60, "slamvan6"

    const-string v61, "stockade3"

    const-string v62, "tornado4"

    const-string v63, "tornado6"

    const-string v64, "tractor3"

    const-string v65, "voltic2"

    const-string v66, "bruiser"

    const-string v67, "bruiser2"

    const-string v68, "bruiser3"

    const-string v69, "brutus"

    const-string v70, "brutus2"

    const-string v71, "brutus3"

    const-string v72, "deathbike"

    const-string v73, "deathbike2"

    const-string v74, "deathbike3"

    const-string v75, "dominator4"

    const-string v76, "dominator5"

    const-string v77, "dominator6"

    const-string v78, "impaler2"

    const-string v79, "impaler3"

    const-string v80, "impaler4"

    const-string v81, "imperator"

    const-string v82, "imperator2"

    const-string v83, "imperator3"

    const-string v84, "issi4"

    const-string v85, "issi5"

    const-string v86, "issi6"

    const-string v87, "sasquatch"

    const-string v88, "sasquatch2"

    const-string v89, "sasquatch3"

    const-string v90, "zr380"

    const-string v91, "zr3802"

    const-string v92, "zr3803"

    const-string v93, "mesa2"

    const-string v94, "mesa3"

    const-string v95, "jb7002"

    const-string v96, "conada"

    const-string v97, "jb700"

    const-string v98, "dilettante2"

    const-string v99, "blista2"

    const-string v100, "blista3"

    const-string v101, "buffalo3"

    const-string v102, "dominator2"

    const-string v103, "gauntlet2"

    const-string v104, "stalion"

    const-string v105, "stalion2"

    const-string v106, "dukes2"

    const-string v107, "dukes3"

    const-string v108, "marshall"

    const-string v109, "dodo"

    const-string v110, "submersible2"

    const-string v111, "blimp2"

    const-string v112, "blimp3"

    const-string v113, "asea2"

    const-string v114, "bestiagts"

    const-string v115, "burrito5"

    const-string v116, "jester3"

    const-string v117, "khamelion"

    const-string v118, "lurcher"

    const-string v119, "raptor"

    const-string v120, "rrocket"

    const-string v121, "ruston"

    const-string v122, "seminole2"

    const-string v123, "streiter"

    const-string v124, "verlierer2"

    const-string v125, "taxi"

    const-string v126, "airtug"

    const-string v127, "caddy"

    const-string v128, "caddy2"

    const-string v129, "caddy3"

    const-string v130, "docktug"

    const-string v131, "mower"

    const-string v132, "ripley"

    const-string v133, "scrap"

    const-string v134, "towtruck"

    const-string v135, "towtruck2"

    const-string v136, "tractor"

    const-string v137, "tractor2"

    const-string v138, "utillitruck"

    const-string v139, "utillitruck2"

    const-string v140, "utillitruck3"

    const-string v141, "bmx"

    const-string v142, "cruiser"

    const-string v143, "fixter"

    const-string v144, "scorcher"

    const-string v145, "tribike"

    const-string v146, "tribike2"

    const-string v147, "tribike3"

    const-string v148, "formula"

    const-string v149, "formula2"

    const-string v150, "openwheel1"

    const-string v151, "openwheel2"

    const-string v152, "ignus2"

    const-string v153, "cyclone2"

    const-string v154, "s95"

    filled-new-array/range {v2 .. v156}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->EXTRA_STOCK_VEHICLES_COMMON:[Ljava/lang/String;

    const-string v152, "driftkeitora"

    const-string v153, "keitora"

    const-string v1, "avenger3"

    const-string v2, "avenger4"

    const-string v3, "boxville6"

    const-string v4, "brickade2"

    const-string v5, "cargoplane2"

    const-string v6, "journey2"

    const-string v7, "manchez3"

    const-string v8, "mule5"

    const-string v9, "phantom4"

    const-string v10, "speedo5"

    const-string v11, "stockade4"

    const-string v12, "surfer3"

    const-string v13, "titan2"

    const-string v14, "towtruck3"

    const-string v15, "towtruck4"

    const-string v16, "seasparrow3"

    const-string v17, "police5"

    const-string v18, "polgauntlet"

    const-string v19, "polimpaler5"

    const-string v20, "polimpaler6"

    const-string v21, "poldominator10"

    const-string v22, "poldorado"

    const-string v23, "polgreenwood"

    const-string v24, "polcaracara"

    const-string v25, "polcoquette4"

    const-string v26, "polfaction2"

    const-string v27, "polterminus"

    const-string v28, "policet3"

    const-string v29, "polbuffalo"

    const-string v30, "polbuffalo6"

    const-string v31, "dominator9"

    const-string v32, "dominator10"

    const-string v33, "baller8"

    const-string v34, "cavalcade3"

    const-string v35, "dorado"

    const-string v36, "fr36"

    const-string v37, "impaler5"

    const-string v38, "impaler6"

    const-string v39, "vivanite"

    const-string v40, "aleutian"

    const-string v41, "asterope2"

    const-string v42, "benson2"

    const-string v43, "turismo3"

    const-string v44, "vigero3"

    const-string v45, "terminus"

    const-string v46, "coquette5"

    const-string v47, "coquette6"

    const-string v48, "niobe"

    const-string v49, "paragon3"

    const-string v50, "envisage"

    const-string v51, "eurosx32"

    const-string v52, "pipistrello"

    const-string v53, "castigator"

    const-string v54, "vorschlaghammer"

    const-string v55, "yosemite1500"

    const-string v56, "pizza"

    const-string v57, "driftcypher"

    const-string v58, "driftnebula"

    const-string v59, "driftsentinel"

    const-string v60, "driftvorschlag"

    const-string v61, "driftfuto"

    const-string v62, "driftjester"

    const-string v63, "driftremus"

    const-string v64, "drifttampa"

    const-string v65, "driftyosemite"

    const-string v66, "driftzr350"

    const-string v67, "driftfr36"

    const-string v68, "drifteuros"

    const-string v69, "driftcheburek"

    const-string v70, "driftfuto2"

    const-string v71, "driftjester3"

    const-string v72, "banshee3"

    const-string v73, "chavosv6"

    const-string v74, "firebolt"

    const-string v75, "jester5"

    const-string v76, "duster2"

    const-string v77, "cargobob5"

    const-string v78, "uranus"

    const-string v79, "taco2"

    const-string v80, "hardy"

    const-string v81, "minimus"

    const-string v82, "sentinel5"

    const-string v83, "suzume"

    const-string v84, "tampa4"

    const-string v85, "woodlander"

    const-string v86, "everon3"

    const-string v87, "maverick2"

    const-string v88, "flatbed2"

    const-string v89, "cheetah3"

    const-string v90, "rapidgt4"

    const-string v91, "l35"

    const-string v92, "monstrociti"

    const-string v93, "ratel"

    const-string v94, "stinger2"

    const-string v95, "stingertt"

    const-string v96, "coureur"

    const-string v97, "buffalo5"

    const-string v98, "clique2"

    const-string v99, "brigham"

    const-string v100, "gauntlet6"

    const-string v101, "streamer216"

    const-string v102, "raiju"

    const-string v103, "conada2"

    const-string v104, "inductor"

    const-string v105, "inductor2"

    const-string v106, "issi8"

    const-string v107, "panthere"

    const-string v108, "r300"

    const-string v109, "tahomacoupe"

    const-string v110, "tulip2"

    const-string v111, "broadway"

    const-string v112, "eudora"

    const-string v113, "everon2"

    const-string v114, "boor"

    const-string v115, "virtue"

    const-string v116, "powersurge"

    const-string v117, "entity3"

    const-string v118, "pizzaboy"

    const-string v119, "tahoma"

    const-string v120, "velenogt"

    const-string v121, "lrcgt"

    const-string v122, "horus"

    const-string v123, "fmj2"

    const-string v124, "luiva"

    const-string v125, "xtreme"

    const-string v126, "cartuccia"

    const-string v127, "driftcoquette"

    const-string v128, "driftelegy"

    const-string v129, "driftrt3000"

    const-string v130, "astrale"

    const-string v131, "gt750"

    const-string v132, "itali2"

    const-string v133, "driftdominator8"

    const-string v134, "driftdominator9"

    const-string v135, "driftdominator10"

    const-string v136, "driftgauntlet4"

    const-string v137, "driftsentinel2"

    const-string v138, "merula"

    const-string v139, "sentinel6"

    const-string v140, "driftchavosv6"

    const-string v141, "drifthardy"

    const-string v142, "warden"

    const-string v143, "estride"

    const-string v144, "caracara3"

    const-string v145, "driftl352"

    const-string v146, "l352"

    const-string v147, "polignus"

    const-string v148, "policeb2"

    const-string v149, "vivanite2"

    const-string v150, "youga5"

    const-string v151, "laufer"

    filled-new-array/range {v1 .. v153}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->EXTRA_STOCK_VEHICLES_173:[Ljava/lang/String;

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->MAIN:Landroid/os/Handler;

    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->createScannerExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    const/4 v0, 0x0

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sStockVehicleSet161:Ljava/util/Set;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sStockVehicleSet173:Ljava/util/Set;

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sLastSignature:Ljava/lang/String;

    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/d4trainer/plus/CarAddOnScanner;->sLastSigCheckMs:J

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sCachedCars:Ljava/util/List;

    const/4 v0, 0x0

    sput-boolean v0, Lcom/d4trainer/plus/CarAddOnScanner;->sScanning:Z

    sput-boolean v0, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingForceRescan:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addCandidateCar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    if-lt v0, v1, :cond_a

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x30

    if-le v0, v1, :cond_1

    goto :goto_3

    :cond_1
    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidIdentifier(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnScanner;->isStockVehicleCode(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-static {p0}, Lcom/d4trainer/plus/DualVehicleCatalog;->isGen9StubCrashModel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const-string v0, "null"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "default"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    :cond_4
    invoke-interface {p5, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    if-eqz v0, :cond_5

    iget-boolean v0, v0, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;->fromFallback:Z

    if-eqz v0, :cond_7

    if-nez p4, :cond_7

    :cond_5
    invoke-static {p0, p1, p2}, Lcom/d4trainer/plus/CarAddOnScanner;->formatDisplayName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;

    if-eqz p3, :cond_6

    goto :goto_0

    :cond_6
    const-string p3, ""

    :goto_0
    invoke-direct {p2, p1, p0, p3, p4}, Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {p5, p0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_7
    return-void

    :cond_8
    :goto_1
    return-void

    :cond_9
    :goto_2
    return-void

    :cond_a
    :goto_3
    return-void
.end method

.method private static addContentXmlText(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/util/List;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p6

    mul-int/lit8 v1, p10, 0x10

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    add-int/lit8 v3, v1, 0x4

    invoke-static {v0, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    const v4, 0x7fffff00

    if-eq v3, v4, :cond_4

    if-gez v3, :cond_0

    goto :goto_1

    :cond_0
    const v4, 0xffff

    and-int v5, v2, v4

    shl-int v5, v5, p8

    move-object/from16 v6, p7

    invoke-static {v6, v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v5

    const-string v6, "content.xml"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_1

    return-void

    :cond_1
    ushr-int/lit8 v2, v2, 0x10

    and-int/2addr v2, v4

    and-int/lit16 v4, v3, 0xff

    shl-int/lit8 v4, v4, 0x10

    or-int v10, v2, v4

    ushr-int/lit8 v2, v3, 0x8

    const v3, 0x7fffff

    and-int/2addr v2, v3

    int-to-long v2, v2

    const-wide/16 v6, 0x200

    mul-long/2addr v2, v6

    add-long v8, p2, v2

    add-int/lit8 v2, v1, 0x8

    invoke-static {v0, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v11

    add-int/lit8 v1, v1, 0xc

    invoke-static {v0, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    move v15, v0

    add-long v12, p2, p4

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move/from16 v14, p9

    move-object/from16 v16, v5

    invoke-static/range {v6 .. v16}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    move-object/from16 v1, p11

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private static cleanMetaLabel(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x28

    if-le v1, v2, :cond_1

    goto/16 :goto_3

    :cond_1
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "NULL"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "NONE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "DEFAULT"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "CAR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "VEHICLE"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "TEST"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "0X"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "GXT_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_7

    const-string v2, "HASH_"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    nop

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_4

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x30

    if-lt v3, v4, :cond_5

    const/16 v4, 0x39

    if-le v3, v4, :cond_3

    goto :goto_1

    :cond_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    :cond_5
    :goto_1
    if-eqz v1, :cond_6

    return-object v0

    :cond_6
    return-object p0

    :cond_7
    :goto_2
    return-object v0

    :cond_8
    :goto_3
    return-object v0
.end method

.method public static clearPendingCallbacks()V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private static collectContentXmlTexts(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII)Ljava/util/List;
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII)",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    move-object/from16 v6, p6

    move/from16 v12, p8

    new-instance v11, Ljava/util/ArrayList;

    const/4 v0, 0x2

    invoke-direct {v11, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/16 v0, 0x8

    :try_start_0
    invoke-static {v6, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const/16 v1, 0xc

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    if-ltz v0, :cond_4

    if-lez v1, :cond_4

    add-int v13, v0, v1

    if-le v13, v12, :cond_0

    goto/16 :goto_3

    :cond_0
    move v14, v0

    :goto_0
    if-ge v14, v13, :cond_5

    mul-int/lit8 v0, v14, 0x10

    add-int/lit8 v1, v0, 0x4

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    const v2, 0x7fffff00

    if-ne v1, v2, :cond_3

    add-int/lit8 v1, v0, 0x8

    invoke-static {v6, v1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v1

    add-int/lit8 v0, v0, 0xc

    invoke-static {v6, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    if-ltz v1, :cond_2

    if-lez v0, :cond_2

    add-int v15, v1, v0

    if-gt v15, v12, :cond_2

    move v10, v1

    :goto_1
    if-ge v10, v15, :cond_1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v7, p7

    move/from16 v8, p9

    move/from16 v9, p10

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/CarAddOnScanner;->addContentXmlText(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/util/List;)V

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v6, p6

    goto :goto_1

    :cond_1
    move v10, v14

    goto :goto_2

    :cond_2
    move v10, v14

    goto :goto_2

    :cond_3
    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move-wide/from16 v4, p4

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p9

    move/from16 v9, p10

    move v10, v14

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/CarAddOnScanner;->addContentXmlText(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILjava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_2
    add-int/lit8 v14, v10, 0x1

    move-object/from16 v6, p6

    goto :goto_0

    :cond_4
    :goto_3
    return-object v11

    :catchall_0
    move-exception v0

    :cond_5
    nop

    return-object v11
.end method

.method private static collectPsoAsciiTokens([BLjava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_3

    array-length v0, p0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_3

    array-length v0, p0

    const/high16 v1, 0x1000000

    if-le v0, v1, :cond_0

    goto :goto_1

    :cond_0
    new-instance v0, Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    sget-object p0, Lcom/d4trainer/plus/CarAddOnScanner;->PSO_ASCII_TOKEN:Ljava/util/regex/Pattern;

    invoke-virtual {p0, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x30

    if-gt v1, v2, :cond_1

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_1
    goto :goto_0

    :cond_2
    return-void

    :cond_3
    :goto_1
    return-void
.end method

.method private static createScannerExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 8

    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->SECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Lcom/d4trainer/plus/CarAddOnScanner$1;

    invoke-direct {v7}, Lcom/d4trainer/plus/CarAddOnScanner$1;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x1e

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/ThreadFactory;)V

    invoke-virtual {v0, v1}, Ljava/util/concurrent/ThreadPoolExecutor;->allowCoreThreadTimeOut(Z)V

    return-object v0
.end method

.method private static dispatchCallbacksOnMain(Ljava/util/List;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$ScanCallback;",
            ">;",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_1

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->MAIN:Landroid/os/Handler;

    new-instance v1, Lcom/d4trainer/plus/CarAddOnScanner$2;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/CarAddOnScanner$2;-><init>(Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_1
    :goto_0
    return-void
.end method

.method static extractCarsFromMetaBytes([BLjava/lang/String;Ljava/util/Map;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p2}, Lcom/d4trainer/plus/CarAddOnScanner;->extractCarsFromMetaBytes([BLjava/lang/String;ZLjava/util/Map;)V

    return-void
.end method

.method static extractCarsFromMetaBytes([BLjava/lang/String;ZLjava/util/Map;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "<!--"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->XML_COMMENT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->INIT_DATAS_BLOCK:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    nop

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2, p1, p2, p3}, Lcom/d4trainer/plus/CarAddOnScanner;->extractCarsFromXmlScope(Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    goto :goto_0

    :cond_2
    if-nez v1, :cond_3

    invoke-static {p0, p1, p2, p3}, Lcom/d4trainer/plus/CarAddOnScanner;->extractCarsFromXmlScope(Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method private static extractCarsFromXmlScope(Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    goto/16 :goto_2

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->MODEL_NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    :goto_0
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_5

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit16 v5, v2, 0x384

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const-string v5, "</Item>"

    invoke-static {p0, v5, v2, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->indexOfIgnoreCase(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v5

    if-le v5, v2, :cond_1

    if-ge v5, v4, :cond_1

    move v4, v5

    :cond_1
    const-string v5, "<modelName>"

    invoke-static {p0, v5, v2, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->indexOfIgnoreCase(Ljava/lang/String;Ljava/lang/String;II)I

    move-result v5

    if-le v5, v2, :cond_2

    if-ge v5, v4, :cond_2

    move v4, v5

    :cond_2
    invoke-virtual {p0, v2, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    nop

    sget-object v4, Lcom/d4trainer/plus/CarAddOnScanner;->GAME_NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v4

    invoke-virtual {v4}, Ljava/util/regex/Matcher;->find()Z

    move-result v5

    const-string v6, ""

    if-eqz v5, :cond_3

    invoke-virtual {v4, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    move-object v5, v4

    goto :goto_1

    :cond_3
    move-object v5, v6

    :goto_1
    nop

    sget-object v4, Lcom/d4trainer/plus/CarAddOnScanner;->MAKE_NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v4, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-virtual {v2, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    :cond_4
    move-object v4, v6

    move-object v6, p1

    move v7, p2

    move-object v8, p3

    invoke-static/range {v3 .. v8}, Lcom/d4trainer/plus/CarAddOnScanner;->addCandidateCar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    goto :goto_0

    :cond_5
    return-void

    :cond_6
    :goto_2
    return-void
.end method

.method private static extractModelNamesFromVariations([BLjava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-static {p0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decodePlainXml([B)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-ge v0, v1, :cond_0

    goto :goto_1

    :cond_0
    const-string v0, "<!--"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->XML_COMMENT:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    const-string v0, ""

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->MODEL_NAME_TAG:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    :goto_0
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x30

    if-gt v1, v2, :cond_2

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidIdentifier(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isStockVehicleCode(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-static {v0}, Lcom/d4trainer/plus/DualVehicleCatalog;->isGen9StubCrashModel(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    goto :goto_0

    :cond_3
    return-void

    :cond_4
    :goto_1
    return-void
.end method

.method public static formatDisplayName(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnScanner;->cleanMetaLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p2}, Lcom/d4trainer/plus/CarAddOnScanner;->cleanMetaLabel(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ""

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    move-object p2, v1

    :goto_0
    invoke-static {p2}, Lcom/d4trainer/plus/CarAddOnScanner;->formatTokenSequence(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p1}, Lcom/d4trainer/plus/CarAddOnScanner;->formatTokenSequence(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    move-object v1, p2

    goto :goto_1

    :cond_3
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :cond_4
    :goto_1
    return-object v1
.end method

.method private static formatTokenSequence(Ljava/lang/String;)Ljava/lang/String;
    .locals 9

    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-object v0

    :cond_1
    const/16 v0, 0x2d

    const/16 v1, 0x5f

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x20

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, 0x4

    invoke-direct {v1, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    array-length p0, v0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, p0, :cond_7

    aget-object v5, v0, v4

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_2

    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v6

    if-lez v6, :cond_3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lcom/d4trainer/plus/CarAddOnScanner;->UPPER_CAR_TOKENS:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v8, 0x6

    if-gt v7, v8, :cond_4

    invoke-static {v6}, Lcom/d4trainer/plus/CarAddOnScanner;->hasDigit(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    goto :goto_1

    :cond_4
    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v6

    invoke-static {v6}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v6

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    const/4 v7, 0x1

    if-le v6, v7, :cond_6

    invoke-virtual {v5, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_2

    :cond_5
    :goto_1
    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getCachedCars()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sCachedCars:Ljava/util/List;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    :goto_0
    return-object v0
.end method

.method private static getStockVehicleSet()Ljava/util/Set;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sStockVehicleSet173:Ljava/util/Set;

    goto :goto_0

    :cond_0
    sget-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sStockVehicleSet161:Ljava/util/Set;

    :goto_0
    if-eqz v1, :cond_1

    return-object v1

    :cond_1
    new-instance v1, Ljava/util/HashSet;

    const/16 v2, 0x4b0

    invoke-direct {v1, v2}, Ljava/util/HashSet;-><init>(I)V

    const/4 v2, 0x0

    :try_start_0
    invoke-static {v0}, Lcom/d4trainer/plus/DualVehicleCatalog;->getUnfilteredCategories(Z)[Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_6

    array-length v4, v3

    move v5, v2

    :goto_1
    if-ge v5, v4, :cond_6

    aget-object v6, v3, v5

    if-nez v6, :cond_2

    goto :goto_3

    :cond_2
    const/16 v7, 0x7c

    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_5

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v8

    if-lt v7, v8, :cond_3

    goto :goto_3

    :cond_3
    invoke-virtual {v6, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, ","

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    move v8, v2

    :goto_2
    if-ge v8, v7, :cond_5

    aget-object v9, v6, v8

    const/16 v10, 0x3a

    invoke-virtual {v9, v10}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v10

    if-lez v10, :cond_4

    add-int/lit8 v10, v10, 0x1

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v11

    if-ge v10, v11, :cond_4

    invoke-virtual {v9, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_4

    invoke-virtual {v1, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_4
    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    :cond_5
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :catchall_0
    move-exception v3

    :cond_6
    nop

    sget-object v3, Lcom/d4trainer/plus/CarAddOnScanner;->EXTRA_STOCK_VEHICLES_COMMON:[Ljava/lang/String;

    array-length v4, v3

    move v5, v2

    :goto_4
    if-ge v5, v4, :cond_7

    aget-object v6, v3, v5

    invoke-virtual {v1, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    goto :goto_4

    :cond_7
    if-eqz v0, :cond_9

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->EXTRA_STOCK_VEHICLES_173:[Ljava/lang/String;

    array-length v3, v0

    :goto_5
    if-ge v2, v3, :cond_8

    aget-object v4, v0, v2

    invoke-virtual {v1, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    sput-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sStockVehicleSet173:Ljava/util/Set;

    goto :goto_6

    :cond_9
    sput-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sStockVehicleSet161:Ljava/util/Set;

    :goto_6
    return-object v1
.end method

.method private static hasDigit(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x30

    if-lt v2, v3, :cond_0

    const/16 v3, 0x39

    if-gt v2, v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method public static hasScannedOnce()Z
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->sCachedCars:Ljava/util/List;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method static inspectVehicleRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/util/Map;)V
    .locals 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    move/from16 v1, p3

    new-instance v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;

    move-object/from16 v14, p2

    invoke-direct {v9, v14, v1}, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;-><init>(Ljava/lang/String;Z)V

    :try_start_0
    new-instance v3, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    move-object/from16 v2, p1

    invoke-direct {v3, v2, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    :try_start_1
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->length()J

    move-result-wide v6

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v8
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/4 v11, 0x0

    const/4 v12, 0x0

    const-wide/16 v4, 0x0

    const/4 v10, 0x0

    move-object v2, p0

    move-object/from16 v13, p4

    :try_start_2
    invoke-static/range {v2 .. v13}, Lcom/d4trainer/plus/CarAddOnScanner;->parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;ZZILjava/util/Map;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v5, v13

    :try_start_3
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception v0

    goto :goto_2

    :catchall_1
    move-exception v0

    move-object v5, v13

    goto :goto_0

    :catchall_2
    move-exception v0

    move-object/from16 v5, p4

    :goto_0
    move-object p0, v0

    :try_start_4
    invoke-virtual {v3}, Ljava/io/RandomAccessFile;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    goto :goto_1

    :catchall_3
    move-exception v0

    :try_start_5
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    :catchall_4
    move-exception v0

    move-object/from16 v5, p4

    :goto_2
    if-eqz v1, :cond_0

    return-void

    :cond_0
    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hiYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_3
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->allYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v5, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    const-string v2, ""

    const/4 v4, 0x0

    const-string v1, ""

    move-object v3, v14

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnScanner;->addCandidateCar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_1
    move-object/from16 v14, p2

    goto :goto_3

    :cond_2
    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->variationModels:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_4
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v2, ""

    const/4 v4, 0x1

    const-string v1, ""

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnScanner;->addCandidateCar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_3
    goto :goto_4

    :cond_4
    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->psoTokens:Ljava/util/HashSet;

    invoke-virtual {p0}, Ljava/util/HashSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->allYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6

    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->allYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_5
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iget-object v1, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->psoTokens:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v5, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isFallbackNoiseName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const-string v2, ""

    const/4 v4, 0x0

    const-string v1, ""

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnScanner;->addCandidateCar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_5
    goto :goto_5

    :cond_6
    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->vehRpfYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_9

    iget-boolean p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasPedOrWeaponOnlySignal:Z

    if-eqz p0, :cond_7

    iget-boolean p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasVehicleMetaSignal:Z

    if-eqz p0, :cond_9

    :cond_7
    iget-object p0, v9, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->vehRpfYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {p0}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isFallbackNoiseName(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v2, ""

    const/4 v4, 0x1

    const-string v1, ""

    move-object/from16 v3, p2

    invoke-static/range {v0 .. v5}, Lcom/d4trainer/plus/CarAddOnScanner;->addCandidateCar(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_8
    move-object/from16 v5, p4

    goto :goto_6

    :cond_9
    return-void
.end method

.method private static isCarVariationsFilename(Ljava/lang/String;)Z
    .locals 1

    const-string v0, "carvariations.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "carvariations_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "_carvariations.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "carvariation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, ".meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, ".xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    :cond_0
    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method

.method private static isFallbackNoiseName(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto/16 :goto_1

    :cond_0
    const-string v1, "_hi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "+hi"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_l1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_l2"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_l3"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_lod"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_mods"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_bumper"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_hood"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_bonnet"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_spoiler"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_exhaust"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_skirt"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_roof"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_wing"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_grille"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_wheel"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_door"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_seat"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_chassis"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_rollcage"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "_livery"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->TUNING_PART_SUFFIX:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    return v0

    :cond_3
    :goto_1
    return v0
.end method

.method public static isScanning()Z
    .locals 1

    sget-boolean v0, Lcom/d4trainer/plus/CarAddOnScanner;->sScanning:Z

    return v0
.end method

.method public static isStockVehicleCode(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-eqz p0, :cond_6

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_2

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_5

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x30

    if-le v1, v2, :cond_1

    goto/16 :goto_1

    :cond_1
    invoke-static {}, Lcom/d4trainer/plus/CarAddOnScanner;->getStockVehicleSet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    return v0

    :cond_2
    const-string v1, "weapon_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "gadget_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_ar_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_pi_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_sr_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_sg_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_sb_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_mg_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_me_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_lr_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_ex_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_am_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "w_at_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "csb_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "a_c_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "a_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "a_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "g_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "g_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "s_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "s_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "u_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "u_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "mp_f_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "mp_m_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "mp_g_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "mp_s_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "prop_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "hei_prop_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "apa_mp_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "xm_prop_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "ch_prop_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "sf_prop_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_res_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_ind_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_ilev_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_ret_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_corp_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_med_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_serv_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_club_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    const-string v1, "v_misc_"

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

.method private static isVehicleMetaFilename(Ljava/lang/String;)Z
    .locals 2

    const-string v0, ".meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    const-string v0, ".xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "content.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "setup2.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "dlclist.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "extratitleupdatedata.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto/16 :goto_1

    :cond_1
    const-string v0, "layout"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "variation"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "carcols"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "handling"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "modelset"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "weapon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "ped"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "shop_vehicle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "audio"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "vehicleai"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    const-string v0, "vehicles.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "vehicle.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "vehicles.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "vehicle.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "vehicles_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "vehicle_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "_vehicles.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "_vehicle.meta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "_vehicles.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "_vehicle.xml"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "vehicle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_4

    :cond_3
    const/4 v1, 0x1

    :cond_4
    return v1

    :cond_5
    :goto_0
    return v1

    :cond_6
    :goto_1
    return v1
.end method

.method private static isVehiclesModelRpfName(Ljava/lang/String;)Z
    .locals 2

    const-string v0, ".rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    :cond_0
    const-string v0, "vehiclemods"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "_mods.rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "wheel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "tuning"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "weapon"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "ped"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    const-string v0, "prop"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "vehicles.rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "stream.rpf"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "vehicle"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "car"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v1, 0x1

    :cond_3
    return v1

    :cond_4
    :goto_0
    return v1
.end method

.method private static parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;ZZILjava/util/Map;)Z
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;",
            "ZZI",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)Z"
        }
    .end annotation

    move-object/from16 v1, p1

    move-wide/from16 v4, p4

    move-object/from16 v11, p7

    move/from16 v15, p10

    const/4 v0, 0x5

    const/4 v12, 0x0

    if-gt v15, v0, :cond_e

    const-wide/16 v2, 0x0

    cmp-long v0, p2, v2

    if-ltz v0, :cond_e

    const-wide/16 v2, 0x20

    cmp-long v0, v4, v2

    if-gez v0, :cond_0

    move/from16 v18, v12

    goto/16 :goto_5

    :cond_0
    const/16 v0, 0x10

    :try_start_0
    new-array v2, v0, [B

    invoke-virtual/range {p1 .. p3}, Ljava/io/RandomAccessFile;->seek(J)V

    invoke-static {v1, v2, v12, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v3

    if-ge v3, v0, :cond_1

    return v12

    :cond_1
    invoke-static {v2, v12}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const/4 v3, 0x4

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v8

    const/16 v3, 0x8

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v6

    const/16 v7, 0xc

    invoke-static {v2, v7}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v17

    const v2, 0x52504637

    if-ne v0, v2, :cond_d

    const/4 v13, 0x1

    if-lt v8, v13, :cond_d

    const v0, 0x30d40

    if-gt v8, v0, :cond_d

    if-lt v6, v13, :cond_d

    const/high16 v0, 0x2000000

    if-le v6, v0, :cond_2

    move/from16 v18, v12

    goto/16 :goto_3

    :cond_2
    invoke-static/range {v17 .. v17}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isSupportedEncryption(I)Z

    move-result v0

    if-nez v0, :cond_3

    return v12

    :cond_3
    int-to-long v9, v8

    const-wide/16 v18, 0x10

    mul-long v9, v9, v18

    add-long v18, v9, v18

    int-to-long v13, v6

    add-long v18, v18, v13

    cmp-long v0, v18, v4

    if-lez v0, :cond_4

    return v12

    :cond_4
    long-to-int v0, v9

    new-array v2, v0, [B

    new-array v7, v6, [B

    invoke-static {v1, v2, v12, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v9

    if-ge v9, v0, :cond_5

    return v12

    :cond_5
    invoke-static {v1, v7, v12, v6}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readFully(Ljava/io/RandomAccessFile;[BII)I

    move-result v0

    if-ge v0, v6, :cond_6

    return v12

    :cond_6
    long-to-int v0, v4

    move-object/from16 v16, p0

    move-object/from16 v20, p6

    move/from16 v21, v0

    move-object/from16 v18, v2

    move-object/from16 v19, v7

    invoke-static/range {v16 .. v21}, Lcom/d4trainer/plus/WeaponAddOnScanner;->decryptRpfTocTables(Landroid/content/Context;I[B[BLjava/lang/String;I)I

    move-result v10

    if-gez v10, :cond_7

    return v12

    :cond_7
    move v9, v12

    :goto_0
    ushr-int v0, v6, v9

    const/high16 v2, 0x10000

    if-le v0, v2, :cond_8

    if-ge v9, v3, :cond_8

    add-int/lit8 v9, v9, 0x1

    goto :goto_0

    :cond_8
    iget-boolean v0, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-nez v0, :cond_c

    if-nez v15, :cond_c

    move-object/from16 v0, p0

    move-wide/from16 v2, p2

    move-object/from16 v6, v18

    invoke-static/range {v0 .. v10}, Lcom/d4trainer/plus/CarAddOnScanner;->collectContentXmlTexts(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIII)Ljava/util/List;

    move-result-object v13

    nop

    nop

    const/4 v0, 0x0

    move-object v1, v0

    move v2, v12

    :goto_1
    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_9

    invoke-interface {v13, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "VEHICLE_METADATA_FILE"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v0, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->parseContentXmlFileTargets(Ljava/lang/String;Ljava/util/Set;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {v13, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "VEHICLE_VARIATION_FILE"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v1, v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->parseContentXmlFileTargets(Ljava/lang/String;Ljava/util/Set;[Ljava/lang/String;)Ljava/util/Set;

    move-result-object v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_9
    if-eqz v0, :cond_a

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_a

    iput-object v0, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->contentVehMetaTargets:Ljava/util/Set;

    const/4 v0, 0x1

    iput-boolean v0, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasVehicleMetaSignal:Z

    :cond_a
    if-eqz v1, :cond_b

    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    iput-object v1, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->contentVarMetaTargets:Ljava/util/Set;

    const/4 v0, 0x1

    iput-boolean v0, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasVehicleMetaSignal:Z

    goto :goto_2

    :cond_b
    const/4 v0, 0x1

    goto :goto_2

    :cond_c
    move-object/from16 v6, v18

    const/4 v0, 0x1

    :goto_2
    new-array v1, v8, [Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move v2, v12

    move v12, v10

    const/4 v10, 0x0

    move-wide/from16 v4, p4

    move/from16 v13, p8

    move/from16 v14, p9

    move-object/from16 v17, p11

    move/from16 v22, v0

    move-object/from16 v16, v1

    move/from16 v18, v2

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    :try_start_1
    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/CarAddOnScanner;->walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILcom/d4trainer/plus/CarAddOnScanner$PackScanState;IZZI[ZLjava/util/Map;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    return v22

    :catchall_0
    move-exception v0

    goto :goto_4

    :cond_d
    move/from16 v18, v12

    :goto_3
    return v18

    :catchall_1
    move-exception v0

    move/from16 v18, v12

    :goto_4
    return v18

    :cond_e
    move/from16 v18, v12

    :goto_5
    return v18
.end method

.method private static runFullScanWorker(Landroid/content/Context;)V
    .locals 2

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/d4trainer/plus/CarAddOnScanner$4;

    invoke-direct {v1, p0}, Lcom/d4trainer/plus/CarAddOnScanner$4;-><init>(Landroid/content/Context;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static scanAllAddOnCars(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;",
            ")",
            "Ljava/util/List<",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x0

    if-eqz p0, :cond_0

    invoke-static {p0}, Lcom/d4trainer/plus/OpenIVModSync;->isOpenIvDisabled(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0, v0}, Ljava/util/ArrayList;-><init>(I)V

    return-object p0

    :cond_0
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    invoke-static {p0, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectGameRoots(Landroid/content/Context;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModsDirs(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-static {p0, v3, v4, p1}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectAllDlcPacks(Landroid/content/Context;Ljava/util/List;Ljava/util/List;Lcom/d4trainer/plus/WeaponAddOnScanner$ManifestInfo;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;

    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    invoke-static {v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_0

    :cond_1
    iget-object v5, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->dlcRpf:Ljava/io/File;

    iget-object v3, v3, Lcom/d4trainer/plus/WeaponAddOnScanner$DlcPackCandidate;->packName:Ljava/lang/String;

    invoke-static {p0, v5, v3, v0, v1}, Lcom/d4trainer/plus/CarAddOnScanner;->inspectVehicleRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/util/Map;)V

    goto :goto_0

    :cond_2
    invoke-static {v4}, Lcom/d4trainer/plus/WeaponAddOnScanner;->collectModdedUpdateRpfs(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/io/File;

    invoke-static {v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->canonicalPath(Ljava/io/File;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v2, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    invoke-static {p0, v3, v5, v6, v1}, Lcom/d4trainer/plus/CarAddOnScanner;->inspectVehicleRpf(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;ZLjava/util/Map;)V

    :cond_3
    goto :goto_1

    :cond_4
    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v2, v0, v1}, Lcom/d4trainer/plus/CarAddOnScanner;->scanLooseVehicleMetas(Ljava/io/File;Ljava/lang/String;ILjava/util/Map;)V

    goto :goto_2

    :cond_5
    new-instance p0, Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    new-instance p1, Lcom/d4trainer/plus/CarAddOnScanner$5;

    invoke-direct {p1}, Lcom/d4trainer/plus/CarAddOnScanner$5;-><init>()V

    invoke-static {p0, p1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object p0
.end method

.method public static scanAsync(Landroid/content/Context;ZLcom/d4trainer/plus/CarAddOnScanner$ScanCallback;)V
    .locals 4

    if-nez p0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sget-object v0, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_LOCK:Ljava/lang/Object;

    monitor-enter v0

    if-eqz p2, :cond_1

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    sget-boolean p2, Lcom/d4trainer/plus/CarAddOnScanner;->sScanning:Z

    const/4 v1, 0x1

    if-eqz p2, :cond_3

    if-eqz p1, :cond_2

    sput-boolean v1, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingForceRescan:Z

    :cond_2
    monitor-exit v0

    return-void

    :cond_3
    if-nez p1, :cond_5

    sget-object p1, Lcom/d4trainer/plus/CarAddOnScanner;->sCachedCars:Ljava/util/List;

    if-eqz p1, :cond_5

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide p1

    sget-wide v2, Lcom/d4trainer/plus/CarAddOnScanner;->sLastSigCheckMs:J

    sub-long/2addr p1, v2

    const-wide/16 v2, 0xbb8

    cmp-long p1, p1, v2

    if-gez p1, :cond_4

    sget-object p0, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingCallbacks:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->clear()V

    monitor-exit v0

    return-void

    :cond_4
    sput-boolean v1, Lcom/d4trainer/plus/CarAddOnScanner;->sScanning:Z

    nop

    goto :goto_0

    :cond_5
    sput-boolean v1, Lcom/d4trainer/plus/CarAddOnScanner;->sScanning:Z

    const/4 v1, 0x0

    sput-boolean v1, Lcom/d4trainer/plus/CarAddOnScanner;->sPendingForceRescan:Z

    nop

    :goto_0
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_6

    sget-object p1, Lcom/d4trainer/plus/CarAddOnScanner;->SCAN_EXEC:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lcom/d4trainer/plus/CarAddOnScanner$3;

    invoke-direct {p2, p0}, Lcom/d4trainer/plus/CarAddOnScanner$3;-><init>(Landroid/content/Context;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_6
    invoke-static {p0}, Lcom/d4trainer/plus/CarAddOnScanner;->runFullScanWorker(Landroid/content/Context;)V

    return-void

    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static scanLooseVehicleMetas(Ljava/io/File;Ljava/lang/String;ILjava/util/Map;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/lang/String;",
            "I",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    if-eqz p0, :cond_9

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_9

    const/4 v0, 0x5

    if-le p2, v0, :cond_0

    goto/16 :goto_4

    :cond_0
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    if-nez p0, :cond_1

    return-void

    :cond_1
    array-length v0, p0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_8

    aget-object v2, p0, v1

    if-nez v2, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "dlcpacks"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_3

    :cond_3
    if-nez p2, :cond_4

    goto :goto_1

    :cond_4
    move-object v3, p1

    :goto_1
    add-int/lit8 v4, p2, 0x1

    invoke-static {v2, v3, v4, p3}, Lcom/d4trainer/plus/CarAddOnScanner;->scanLooseVehicleMetas(Ljava/io/File;Ljava/lang/String;ILjava/util/Map;)V

    goto :goto_2

    :cond_5
    invoke-virtual {v2}, Ljava/io/File;->isFile()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/16 v7, 0x10

    cmp-long v3, v5, v7

    if-lez v3, :cond_6

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v5

    const-wide/32 v7, 0x1000000

    cmp-long v3, v5, v7

    if-gtz v3, :cond_7

    invoke-static {v4}, Lcom/d4trainer/plus/CarAddOnScanner;->isVehicleMetaFilename(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_7

    const/high16 v3, 0x1000000

    invoke-static {v2, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readSmallBytes(Ljava/io/File;I)[B

    move-result-object v2

    if-eqz v2, :cond_7

    const/4 v3, 0x1

    invoke-static {v2, p1, v3, p3}, Lcom/d4trainer/plus/CarAddOnScanner;->extractCarsFromMetaBytes([BLjava/lang/String;ZLjava/util/Map;)V

    goto :goto_3

    :cond_6
    :goto_2
    nop

    :cond_7
    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_8
    return-void

    :cond_9
    :goto_4
    return-void
.end method

.method private static shouldSkipNestedRpfForCarScan(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    if-nez p0, :cond_0

    return v0

    :cond_0
    const-string v1, "dlc.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    return v0

    :cond_1
    const-string v1, "vehiclemods"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "vehmods.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "_mods.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weapons.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weapon_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "weapons_"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "peds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "streamedpeds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "componentpeds.rpf"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "audio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "sfx"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "radio"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_3

    const-string v1, "anim"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    :goto_0
    nop

    :goto_1
    return v0
.end method

.method private static walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILcom/d4trainer/plus/CarAddOnScanner$PackScanState;IZZI[ZLjava/util/Map;)V
    .locals 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/RandomAccessFile;",
            "JJ[B[BIII",
            "Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;",
            "IZZI[Z",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/d4trainer/plus/CarAddOnScanner$AddOnCar;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    move/from16 v0, p10

    move-object/from16 v11, p11

    if-ltz v0, :cond_2d

    if-ge v0, v8, :cond_2d

    aget-boolean v1, p16, v0

    if-eqz v1, :cond_0

    goto/16 :goto_13

    :cond_0
    const/4 v1, 0x1

    aput-boolean v1, p16, v0

    mul-int/lit8 v0, v0, 0x10

    add-int/lit8 v2, v0, 0x4

    invoke-static {v6, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    add-int/lit8 v3, v0, 0x8

    invoke-static {v6, v3}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v0, v0, 0xc

    invoke-static {v6, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v0

    const v4, 0x7fffff00

    if-eq v2, v4, :cond_1

    return-void

    :cond_1
    nop

    nop

    if-ltz v3, :cond_2c

    if-lez v0, :cond_2c

    add-int/2addr v0, v3

    if-le v0, v8, :cond_2

    goto/16 :goto_12

    :cond_2
    move v10, v3

    :goto_0
    if-ge v10, v0, :cond_2b

    mul-int/lit8 v2, v10, 0x10

    invoke-static {v6, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v3

    add-int/lit8 v5, v2, 0x4

    invoke-static {v6, v5}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v5

    add-int/lit8 v9, v2, 0x8

    invoke-static {v6, v9}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v9

    add-int/lit8 v2, v2, 0xc

    invoke-static {v6, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readLeInt([BI)I

    move-result v2

    const v12, 0xffff

    const/4 v13, 0x0

    if-ne v5, v4, :cond_8

    and-int v2, v3, v12

    shl-int v2, v2, p9

    invoke-static {v7, v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-eqz v3, :cond_3

    invoke-static {v2}, Lcom/thegwchr/fuzzy/PedDlcSupport;->isStockDlcPackName(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    move/from16 v22, v0

    move/from16 v23, v4

    move/from16 v24, v10

    move-object v7, v11

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_3
    const-string v3, "vehiclemods"

    invoke-virtual {v2, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "vehmods"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7

    const-string v3, "_mods"

    invoke-virtual {v2, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    move/from16 v22, v0

    move/from16 v23, v4

    move/from16 v24, v10

    move-object v7, v11

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_4
    if-nez p14, :cond_6

    const-string v3, "vehicles"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "vehicle"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    const-string v3, "veh"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    goto :goto_1

    :cond_5
    move v14, v13

    goto :goto_2

    :cond_6
    :goto_1
    move v14, v1

    :goto_2
    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    move/from16 v9, p9

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v15, p15

    move-object/from16 v16, p16

    move-object/from16 v17, p17

    move/from16 v22, v0

    move/from16 v23, v4

    move-object/from16 v0, p0

    move-wide/from16 v4, p4

    invoke-static/range {v0 .. v17}, Lcom/d4trainer/plus/CarAddOnScanner;->walkDir(Landroid/content/Context;Ljava/io/RandomAccessFile;JJ[B[BIIILcom/d4trainer/plus/CarAddOnScanner$PackScanState;IZZI[ZLjava/util/Map;)V

    move-object v14, v7

    move/from16 v24, v10

    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_7
    move/from16 v22, v0

    move/from16 v23, v4

    move-object v14, v7

    move/from16 v24, v10

    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_8
    move/from16 v22, v0

    move/from16 v23, v4

    move-object v14, v7

    move/from16 v24, v10

    and-int v0, v3, v12

    shl-int v0, v0, p9

    invoke-static {v14, v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readCString([BI)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_9
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    if-gez v5, :cond_10

    iget-boolean v1, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-nez v1, :cond_f

    const-string v1, ".yft"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x4

    invoke-virtual {v0, v13, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_hi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "+hi"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_3

    :cond_a
    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidIdentifier(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isStockVehicleCode(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->allYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    if-nez p13, :cond_b

    if-eqz p14, :cond_e

    :cond_b
    iget-object v1, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->vehRpfYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_c
    :goto_3
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {v0, v13, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/d4trainer/plus/WeaponAddOnScanner;->isValidIdentifier(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isStockVehicleCode(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hiYftStems:Ljava/util/LinkedHashSet;

    invoke-virtual {v1, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    :cond_d
    nop

    :cond_e
    :goto_4
    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_f
    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_10
    ushr-int/lit8 v1, v3, 0x10

    and-int/2addr v1, v12

    and-int/lit16 v3, v5, 0xff

    shl-int/lit8 v3, v3, 0x10

    or-int v15, v1, v3

    ushr-int/lit8 v1, v5, 0x8

    const v3, 0x7fffff

    and-int/2addr v1, v3

    int-to-long v3, v1

    const-wide/16 v7, 0x200

    mul-long/2addr v3, v7

    add-long v3, p2, v3

    nop

    if-eqz v2, :cond_11

    const/16 v20, 0x1

    goto :goto_5

    :cond_11
    move/from16 v20, v13

    :goto_5
    const-string v1, ".rpf"

    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1a

    iget-boolean v1, v11, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-eqz v1, :cond_12

    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_12
    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->shouldSkipNestedRpfForCarScan(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_13

    move-object v7, v11

    const/4 v1, 0x1

    move-object/from16 v11, p17

    goto/16 :goto_11

    :cond_13
    int-to-long v1, v9

    const-wide v7, 0xffffffffL

    and-long/2addr v1, v7

    move-wide/from16 v16, v7

    int-to-long v7, v15

    and-long v7, v7, v16

    const-wide/16 v16, 0x20

    cmp-long v5, v1, v16

    if-lez v5, :cond_14

    goto :goto_6

    :cond_14
    move-wide v1, v7

    :goto_6
    if-eqz v15, :cond_16

    if-ne v15, v9, :cond_15

    goto :goto_7

    :cond_15
    move v5, v13

    goto :goto_8

    :cond_16
    :goto_7
    const/4 v5, 0x1

    :goto_8
    if-nez v20, :cond_19

    if-eqz v5, :cond_19

    cmp-long v5, v1, v16

    if-lez v5, :cond_19

    add-long v7, v3, v1

    add-long v9, p2, p4

    cmp-long v5, v7, v9

    if-gtz v5, :cond_19

    if-nez p13, :cond_18

    if-nez p14, :cond_18

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isVehiclesModelRpfName(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_17

    goto :goto_9

    :cond_17
    move v8, v13

    goto :goto_a

    :cond_18
    :goto_9
    const/4 v8, 0x1

    :goto_a
    add-int/lit8 v10, p15, 0x1

    move-wide/from16 v25, v3

    move-wide v4, v1

    move-wide/from16 v2, v25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p14

    move-object v7, v11

    move-object/from16 v11, p17

    invoke-static/range {v0 .. v11}, Lcom/d4trainer/plus/CarAddOnScanner;->parseRpfToc(Landroid/content/Context;Ljava/io/RandomAccessFile;JJLjava/lang/String;Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;ZZILjava/util/Map;)Z

    const/4 v1, 0x1

    goto/16 :goto_11

    :cond_19
    move-object v7, v11

    move-object/from16 v11, p17

    const/4 v1, 0x1

    goto/16 :goto_11

    :cond_1a
    move-wide v2, v3

    move-object/from16 v21, v6

    move-object v7, v11

    iget-boolean v1, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-nez v1, :cond_1f

    const-string v1, "peds.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    const-string v1, "weapons.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    const/4 v1, 0x1

    goto :goto_c

    :cond_1b
    const-string v1, "handling.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    const-string v1, "carcols.meta"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_b

    :cond_1c
    const/4 v1, 0x1

    goto :goto_d

    :cond_1d
    :goto_b
    const/4 v1, 0x1

    iput-boolean v1, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasVehicleMetaSignal:Z

    goto :goto_d

    :cond_1e
    const/4 v1, 0x1

    :goto_c
    iput-boolean v1, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasPedOrWeaponOnlySignal:Z

    goto :goto_d

    :cond_1f
    const/4 v1, 0x1

    :goto_d
    iget-object v4, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->contentVehMetaTargets:Ljava/util/Set;

    if-eqz v4, :cond_20

    iget-object v4, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->contentVehMetaTargets:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_20

    move v4, v1

    goto :goto_e

    :cond_20
    move v4, v13

    :goto_e
    iget-object v5, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->contentVarMetaTargets:Ljava/util/Set;

    if-eqz v5, :cond_21

    iget-object v5, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->contentVarMetaTargets:Ljava/util/Set;

    invoke-interface {v5, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_21

    move v13, v1

    :cond_21
    if-nez v4, :cond_26

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isVehicleMetaFilename(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_22

    move/from16 v16, v9

    goto :goto_f

    :cond_22
    iget-boolean v4, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-nez v4, :cond_25

    if-nez v13, :cond_23

    invoke-static {v0}, Lcom/d4trainer/plus/CarAddOnScanner;->isCarVariationsFilename(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25

    :cond_23
    iput-boolean v1, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasVehicleMetaSignal:Z

    add-long v17, p2, p4

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move/from16 v19, p12

    move-wide v13, v2

    move/from16 v16, v9

    invoke-static/range {v11 .. v21}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v0

    if-eqz v0, :cond_24

    iget-object v2, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->variationModels:Ljava/util/LinkedHashSet;

    invoke-static {v0, v2}, Lcom/d4trainer/plus/CarAddOnScanner;->extractModelNamesFromVariations([BLjava/util/Set;)V

    move-object/from16 v11, p17

    goto :goto_11

    :cond_24
    move-object/from16 v11, p17

    goto :goto_11

    :cond_25
    move-object/from16 v11, p17

    goto :goto_11

    :cond_26
    move/from16 v16, v9

    :goto_f
    iput-boolean v1, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->hasVehicleMetaSignal:Z

    add-long v17, p2, p4

    move-object/from16 v11, p0

    move-object/from16 v12, p1

    move/from16 v19, p12

    move-wide v13, v2

    invoke-static/range {v11 .. v21}, Lcom/d4trainer/plus/WeaponAddOnScanner;->readBinaryPayload(Landroid/content/Context;Ljava/io/RandomAccessFile;JIIJIZLjava/lang/String;)[B

    move-result-object v2

    if-eqz v2, :cond_29

    invoke-static {v2}, Lcom/d4trainer/plus/WeaponAddOnScanner;->looksLikePso([B)Z

    move-result v3

    if-eqz v3, :cond_28

    iget-boolean v0, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->isUpdateRpf:Z

    if-nez v0, :cond_27

    iget-object v0, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->psoTokens:Ljava/util/HashSet;

    invoke-static {v2, v0}, Lcom/d4trainer/plus/CarAddOnScanner;->collectPsoAsciiTokens([BLjava/util/Set;)V

    :cond_27
    move-object/from16 v11, p17

    goto :goto_10

    :cond_28
    invoke-interface/range {p17 .. p17}, Ljava/util/Map;->size()I

    move-result v3

    iget-object v4, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->packName:Ljava/lang/String;

    move-object/from16 v11, p17

    invoke-static {v2, v4, v11}, Lcom/d4trainer/plus/CarAddOnScanner;->extractCarsFromMetaBytes([BLjava/lang/String;Ljava/util/Map;)V

    invoke-interface {v11}, Ljava/util/Map;->size()I

    move-result v2

    if-le v2, v3, :cond_2a

    iget-object v2, v7, Lcom/d4trainer/plus/CarAddOnScanner$PackScanState;->xmlAdded:Ljava/util/LinkedHashSet;

    invoke-virtual {v2, v0}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_29
    move-object/from16 v11, p17

    :cond_2a
    :goto_10
    nop

    :goto_11
    add-int/lit8 v10, v24, 0x1

    move-object/from16 v6, p6

    move/from16 v8, p8

    move-object v11, v7

    move/from16 v0, v22

    move/from16 v4, v23

    move-object/from16 v7, p7

    goto/16 :goto_0

    :cond_2b
    return-void

    :cond_2c
    :goto_12
    return-void

    :cond_2d
    :goto_13
    return-void
.end method
