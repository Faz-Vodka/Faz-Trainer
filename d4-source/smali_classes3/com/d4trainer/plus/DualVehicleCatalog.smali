.class public final Lcom/d4trainer/plus/DualVehicleCatalog;
.super Ljava/lang/Object;
.source "DualVehicleCatalog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/d4trainer/plus/DualVehicleCatalog$ModelValidator;,
        Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;
    }
.end annotation


# static fields
.field private static final BASE_161_ITEMS:[Ljava/lang/String;

.field private static final CAT_NAMES:[Ljava/lang/String;

.field private static final EXTRA_173_ITEMS:[Ljava/lang/String;

.field private static volatile sActiveCats:[Ljava/lang/String;

.field private static volatile sActiveItems:[[Ljava/lang/String;

.field private static volatile sBuiltFor173:I

.field private static volatile sExtra173Codes:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile sHashSpawner:Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;

.field private static volatile sLiveFilteredFor173:I

.field private static volatile sLiveValidator:Lcom/d4trainer/plus/DualVehicleCatalog$ModelValidator;

.field private static volatile sUnfilteredCats:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 23

    const-string v21, "Cycles"

    const-string v22, "Open Wheel"

    const-string v1, "Super"

    const-string v2, "Sports"

    const-string v3, "Sports Classics"

    const-string v4, "Muscle"

    const-string v5, "Coupes"

    const-string v6, "Sedans"

    const-string v7, "SUVs"

    const-string v8, "Off-Road"

    const-string v9, "Compacts"

    const-string v10, "Motorcycles"

    const-string v11, "Helicopters"

    const-string v12, "Planes"

    const-string v13, "Military"

    const-string v14, "Emergency"

    const-string v15, "Service"

    const-string v16, "Boats"

    const-string v17, "Industrial"

    const-string v18, "Commercial"

    const-string v19, "Vans"

    const-string v20, "Utility"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    const-string v21, "BMX:bmx,Cruiser:cruiser,Fixter:fixter,Scorcher:scorcher,Whippet Race Bike:tribike,Endurex Race Bike:tribike2,Tri-Cycles Race Bike:tribike3"

    const-string v22, "BR8:openwheel1,DR1:openwheel2,PR4:formula,R88:formula2"

    const-string v1, "Torero XO:torero2,LM87:lm87,Deveste Eight:deveste,Emerus:emerus,Krieger:krieger,Ignus:ignus,Zeno:zeno,Champion:champion,Vigilante:vigilante,Scramjet:scramjet,Furia:furia,Tigon:tigon,S80RR:s80,Thrax:thrax,Zorrusso:zorrusso,X80 Proto:prototipo,Adder:adder,Zentorno:zentorno,Turismo R:turismor,T20:t20,Osiris:osiris,Entity XF:entityxf,Entity XXR:entity2,Cheetah:cheetah,Infernus:infernus,Vacca:vacca,Bullet:bullet,FMJ:fmj,Reaper:reaper,Tempesta:tempesta,Voltic:voltic,Banshee 900R:banshee2,Sultan RS:sultanrs,811:pfister811,Tyrus:tyrus,RE-7B:le7b,ETR1:sheava,Penetrator:penetrator,Itali GTB:italigtb,Itali GTB Custom:italigtb2,Nero:nero,Nero Custom:nero2,GP1:gp1,Vagner:vagner,XA-21:xa21,Visione:visione,Autarch:autarch,Taipan:taipan,Tezeract:tezeract,Tyrant:tyrant,Cyclone:cyclone,SC1:sc1"

    const-string v2, "Pariah:pariah,Itali RSX:italirsx,Itali GTO:italigto,Corsita:corsita,10F:tenf,10F Widebody:tenf2,SM722:sm722,Omnis e-GT:omnisegt,Sentinel Classic Widebody:sentinel4,Comet S2:comet6,Comet S2 Cabrio:comet7,Jester RR:jester4,Calico GTF:calico,Growler:growler,Vectre:vectre,Cypher:cypher,Euros:euros,ZR350:zr350,Remus:remus,RT3000:rt3000,Futo GTX:futo2,Sultan Classic:sultan2,Sultan RS Classic:sultan3,Coquette D10:coquette4,Penumbra FF:penumbra2,8F Drafter:drafter,Paragon R:paragon,Paragon R Armored:paragon2,Locust:locust,Issi Sport:issi7,V-STR:vstr,Sugoi:sugoi,Veto Classic:veto,Veto Modern:veto2,Hotring Sabre:hotring,Omnis:omnis,Tropos Rallye:tropos,Elegy RH8:elegy2,Elegy Retro Custom:elegy,Jester:jester,Jester Racecar:jester2,Massacro:massacro,Massacro Racecar:massacro2,Feltzer:feltzer2,Comet:comet2,Comet Retro Custom:comet3,Comet Safari:comet4,Comet SR:comet5,Carbonizzare:carbonizzare,Coquette:coquette,9F:ninef,9F Cabrio:ninef2,Banshee:banshee,Buffalo:buffalo,Buffalo S:buffalo2,Sprunk Buffalo:buffalo3,Rapid GT:rapidgt,Rapid GT Cabrio:rapidgt2,Surano:surano,Alpha:alpha,Furore GT:furoregt,Kuruma:kuruma,Kuruma Armored:kuruma2,Sultan:sultan,Futo:futo,Penumbra:penumbra,Fusilade:fusilade,Schwartzer:schwarzer,Schafter V12:schafter3,Schafter LWB:schafter4,Seven-70:seven70,Lynx:lynx,Drift Tampa:tampa2,Specter:specter,Specter Custom:specter2,Neon:neon,Raiden:raiden,Revolter:revolter,Flash GT:flashgt,GB200:gb200,Schlagen GT:schlagen,Jugular:jugular,Neo:neo,Komoda:komoda,Imorgon:imorgon,Bestia GTS:bestiagts,Khamelion:khamelion,Raptor:raptor,Ruston:ruston,Streiter:streiter,Verlierer:verlierer2"

    const-string v3, "Toreador:toreador,JB 700W:jb7002,Peyote Custom:peyote3,Manana Custom:manana2,Sentinel Classic:sentinel3,Z-Type:ztype,Stinger:stinger,Stinger GT:stingergt,Monroe:monroe,JB 700:jb700,Coquette Classic:coquette2,Casco:casco,Stirling GT:feltzer3,Pigalle:pigalle,Peyote:peyote,Tornado:tornado,Tornado Convertible:tornado2,Tornado Rusty:tornado3,Tornado Custom:tornado5,Manana:manana,Roosevelt:btype,Franken Stange:btype2,Roosevelt Valor:btype3,Mamba:mamba,Infernus Classic:infernus2,Turismo Classic:turismo2,Cheetah Classic:cheetah2,Torero:torero,Ardent:ardent,Rapid GT Classic:rapidgt3,Retinue:retinue,Savestra:savestra,GT500:gt500,Viseris:viseris,190z:z190,Stromberg:stromberg,Deluxo:deluxo,Swinger:swinger,Cheburek:cheburek,Michelli GT:michelli,Fagaloa:fagaloa,Nebula Turbo:nebula,Zion Classic:zion3,Dynasty:dynasty,Retinue Mk II:retinue2,Jester Classic:jester3"

    const-string v4, "Weevil Custom:weevil2,Vigero ZX:vigero2,Buffalo STX:buffalo4,Ruiner ZZ-8:ruiner4,Greenwood:greenwood,Dominator ASP:dominator7,Dominator GTT:dominator8,Gauntlet Classic Custom:gauntlet5,Drift Yosemite:yosemite2,Dominator:dominator,Pisswasser Dominator:dominator2,Dominator GTX:dominator3,Gauntlet:gauntlet,Redwood Gauntlet:gauntlet2,Gauntlet Classic:gauntlet3,Gauntlet Hellfire:gauntlet4,Sabre Turbo:sabregt,Sabre Turbo Custom:sabregt2,Vigero:vigero,Dukes:dukes,Duke O\'Death:dukes2,Stallion:stalion,Burger Shot Stallion:stalion2,Phoenix:phoenix,Ruiner:ruiner,Ruiner 2000:ruiner2,Buccaneer:buccaneer,Buccaneer Custom:buccaneer2,Chino:chino,Chino Custom:chino2,Coquette BlackFin:coquette3,Faction:faction,Faction Custom:faction2,Faction Donk:faction3,Moonbeam:moonbeam,Moonbeam Custom:moonbeam2,Nightshade:nightshade,Tampa:tampa,Weaponized Tampa:tampa3,Virgo:virgo,Virgo Classic Custom:virgo2,Virgo Classic:virgo3,Voodoo Custom:voodoo,Voodoo:voodoo2,Blade:blade,Hotknife:hotknife,Picador:picador,Rat-Loader:ratloader,Rat-Truck:ratloader2,Slamvan:slamvan,Lost Slamvan:slamvan2,Slamvan Custom:slamvan3,Hermes:hermes,Hustler:hustler,Yosemite:yosemite,Ellie:ellie,Clique:clique,Deviant:deviant,Impaler:impaler,Tulip:tulip,Vamos:vamos,Peyote Gasser:peyote2,Lurcher:lurcher"

    const-string v5, "Previon:previon,Kanjo SJ:kanjosj,Postlude:postlude,Cognoscenti Cabrio:cogcabrio,Exemplar:exemplar,F620:f620,Felon:felon,Felon GT:felon2,Jackal:jackal,Oracle XS:oracle,Oracle:oracle2,Sentinel XS:sentinel,Sentinel:sentinel2,Windsor:windsor,Windsor Drop:windsor2,Zion:zion,Zion Cabrio:zion2"

    const-string v6, "Rhinehart:rhinehart,Tailgater S:tailgater2,Cinquemila:cinquemila,Deity:deity,Warrener HKR:warrener2,Glendale Custom:glendale2,Asea:asea,Asea Snow:asea2,Asterope:asterope,Cognoscenti:cognoscenti,Cognoscenti Armored:cognoscenti2,Cognoscenti 55:cog55,Cognoscenti 55 Armored:cog552,Emperor:emperor,Emperor Rusty:emperor2,Fugitive:fugitive,Glendale:glendale,Ingot:ingot,Intruder:intruder,Turreted Limo:limo2,Premier:premier,Primo:primo,Primo Custom:primo2,Regina:regina,Romero Hearse:romero,Schafter:schafter2,Schafter V12 Armored:schafter5,Schafter LWB Armored:schafter6,Stafford:stafford,Stanier:stanier,Stratum:stratum,Stretch:stretch,Super Diamond:superd,Surge:surge,Tailgater:tailgater,Warrener:warrener,Washington:washington"

    const-string v7, "Astron:astron,Jubilee:jubilee,Baller ST:baller7,Granger 3600LX:granger2,I-Wagen:iwagen,Landstalker XL:landstalker2,Squaddie:squaddie,Toros:toros,Rebla GTS:rebla,Novak:novak,Baller:baller,Baller 2:baller2,Baller LE:baller3,Baller LE LWB:baller4,Baller LE Armored:baller5,Baller LE LWB Armored:baller6,BeeJay XL:bjxl,Cavalcade:cavalcade,Cavalcade 2:cavalcade2,Contender:contender,Dubsta:dubsta,Dubsta Custom:dubsta2,FQ 2:fq2,Granger:granger,Gresley:gresley,Habanero:habanero,Huntley S:huntley,Landstalker:landstalker,Mesa:mesa,Mesa Snow:mesa2,Patriot:patriot,Patriot Stretch:patriot2,Radius:radi,Rocoto:rocoto,Seminole:seminole,Seminole Frontier:seminole2,Serrano:serrano,XLS:xls,XLS Armored:xls2"

    const-string v8, "Draugur:draugur,Patriot Mil-Spec:patriot3,Yosemite Rancher:yosemite3,Verus:verus,Winky:winky,Injection:bfinjection,Bifta:bifta,Blazer:blazer,Blazer Lifeguard:blazer2,Hot Rod Blazer:blazer3,Street Blazer:blazer4,Blazer Aqua:blazer5,Bodhi:bodhi2,Brawler:brawler,Caracara:caracara,Caracara 4x4:caracara2,Duneloader:dloader,Dubsta 6x6:dubsta3,Dune Buggy:dune,Dune FAV:dune3,Everon:everon,Freecrawler:freecrawler,Hellion:hellion,Insurgent Pick-Up:insurgent,Insurgent:insurgent2,Insurgent Custom:insurgent3,Kalahari:kalahari,Kamacho:kamacho,Marshall:marshall,Menacer:menacer,Mesa Merryweather:mesa3,Liberator:monster,Nightshark:nightshark,Outlaw:outlaw,Rancher XL:rancherxl,Rusty Rebel:rebel,Rebel:rebel2,Riata:riata,Sandking XL:sandking,Sandking SWB:sandking2,Technical:technical,Technical Aqua:technical2,Technical Custom:technical3,Trophy Truck:trophytruck,Desert Raid:trophytruck2,Vagrant:vagrant,Zhaba:zhaba"

    const-string v9, "Brioso 300 Widebody:brioso3,Brioso 300:brioso2,Club:club,Weevil:weevil,Asbo:asbo,Blista:blista,Brioso R/A:brioso,Dilettante:dilettante,Issi:issi2,Issi Classic:issi3,Blista Kanjo:kanjo,Panto:panto,Prairie:prairie,Rhapsody:rhapsody"

    const-string v10, "Shinobi:shinobi,Reever:reever,Manchez Scout:manchez2,Akuma:akuma,Avarus:avarus,Bagger:bagger,Bati 801:bati,Bati 801RR:bati2,BF400:bf400,Carbon RS:carbonrs,Chimera:chimera,Cliffhanger:cliffhanger,Daemon:daemon,Daemon Custom:daemon2,Defiler:defiler,Diabolus:diablous,Diabolus Custom:diablous2,Double-T:double,Enduro:enduro,Esskey:esskey,Faggio Sport:faggio,Faggio:faggio2,Faggio Mod:faggio3,FCR 1000:fcr,FCR 1000 Custom:fcr2,Gargoyle:gargoyle,Hakuchou:hakuchou,Hakuchou Drag:hakuchou2,Hexer:hexer,Innovation:innovation,Lectro:lectro,Manchez:manchez,Nemesis:nemesis,Nightblade:nightblade,Oppressor:oppressor,Oppressor Mk II:oppressor2,PCJ 600:pcj,Rampant Rocket:rrocket,Rat Bike:ratbike,Ruffian:ruffian,Sanchez Livery:sanchez,Sanchez:sanchez2,Sanctus:sanctus,Shotaro:shotaro,Sovereign:sovereign,Stryder:stryder,Thrust:thrust,Vader:vader,Vindicator:vindicator,Vortex:vortex,Wolfsbane:wolfsbane,Zombie Bobber:zombiea,Zombie Chopper:zombieb"

    const-string v11, "Conada:conada,Sparrow:seasparrow2,Annihilator Stealth:annihilator2,Akula:akula,Annihilator:annihilator,Buzzard Attack:buzzard,Buzzard:buzzard2,Cargobob:cargobob,Cargobob Jetsam:cargobob2,Cargobob 3:cargobob3,Cargobob 4:cargobob4,Frogger:frogger,Frogger TPI:frogger2,Havok:havok,FH-1 Hunter:hunter,Maverick:maverick,Police Maverick:polmav,Savage:savage,Sea Sparrow:seasparrow,Skylift:skylift,SuperVolito:supervolito,SuperVolito Carbon:supervolito2,Swift:swift,Swift Deluxe:swift2,Valkyrie:valkyrie,Valkyrie MOD.0:valkyrie2,Volatus:volatus"

    const-string v12, "RO-86 Alkonost:alkonost,Alpha-Z1:alphaz1,Avenger:avenger,Besra:besra,Atomic Blimp:blimp,Xero Blimp:blimp2,Blimp:blimp3,RM-10 Bombushka:bombushka,Cargo Plane:cargoplane,Cuban 800:cuban800,Dodo:dodo,Duster:duster,Howard NX-25:howard,Hydra:hydra,Jet:jet,P-996 LAZER:lazer,Luxor:luxor,Luxor Deluxe:luxor2,Mammatus:mammatus,Ultralight:microlight,Miljet:miljet,Mogul:mogul,V-65 Molotok:molotok,Nimbus:nimbus,P-45 Nokota:nokota,Pyro:pyro,Rogue:rogue,Seabreeze:seabreeze,Shamal:shamal,LF-22 Starling:starling,B-11 Strikeforce:strikeforce,Mallard:stunt,Titan:titan,Tula:tula,Velum:velum,Velum 5-Seater:velum2,Vestra:vestra,Volatol:volatol"

    const-string v13, "Vetir:vetir,APC:apc,Barrage:barrage,Barracks:barracks,Barracks Semi:barracks2,Barracks 3:barracks3,Chernobog:chernobog,Crusader:crusader,Half-track:halftrack,TM-02 Khanjali:khanjali,Invade and Persuade Tank:minitank,Rhino Tank:rhino,Scarab:scarab,Thruster:thruster"

    const-string v14, "Ambulance:ambulance,FIB:fbi,FIB Granger:fbi2,Fire Truck:firetruk,Lifeguard:lguard,Prison Bus:pbus,Police Cruiser:police,Police Buffalo:police2,Police Interceptor:police3,Unmarked Cruiser:police4,Police Bike:policeb,Police Rancher:policeold1,Police Roadcruiser:policeold2,Police Transporter:policet,Park Ranger:pranger,Police Riot:riot,RCV:riot2,Sheriff Cruiser:sheriff,Sheriff SUV:sheriff2"

    const-string v15, "Airport Bus:airbus,Brickade:brickade,Bus:bus,Dashound:coach,Festival Bus:pbus2,Dune:rallytruck,Rental Shuttle Bus:rentalbus,Taxi:taxi,Tourbus:tourbus,Trashmaster:trash,Trashmaster 2:trash2,Wastelander:wastelander"

    const-string v16, "Longfin:longfin,Kurtz 31 Patrol Boat:patrolboat,Weaponized Dinghy:dinghy5,Kraken Avisa:avisa,Dinghy:dinghy,Dinghy 2:dinghy2,Dinghy 3:dinghy3,Dinghy 4:dinghy4,Jetmax:jetmax,Marquis:marquis,Police Predator:predator,Seashark:seashark,Seashark Lifeguard:seashark2,Seashark Yacht:seashark3,Speeder:speeder,Speeder Yacht:speeder2,Squalo:squalo,Submersible:submersible,Kraken:submersible2,Suntrap:suntrap,Toro:toro,Toro Yacht:toro2,Tropic:tropic,Tropic Yacht:tropic2,Tug:tug"

    const-string v17, "Dozer:bulldozer,Cutter:cutter,Dump:dump,Flatbed:flatbed,Guardian:guardian,Dock Handler:handler,Mixer:mixer,Mixer 2:mixer2,Rubble:rubble,Tipper:tiptruck,Tipper 2:tiptruck2"

    const-string v18, "Benson:benson,Biff:biff,Cerberus:cerberus,Hauler:hauler,Hauler Custom:hauler2,Mule:mule,Mule 2:mule2,Mule 3:mule3,Mule Custom:mule4,Packer:packer,Phantom:phantom,Phantom Wedge:phantom2,Phantom Custom:phantom3,Pounder:pounder,Pounder Custom:pounder2,Stockade:stockade,Terrorbyte:terbyte"

    const-string v19, "Youga Classic 4x4:youga3,Youga Custom:youga4,Bison:bison,Bison McGill:bison2,Bison Construction:bison3,Bobcat XL:bobcatxl,Boxville LSDWP:boxville,Boxville Post OP:boxville2,Boxville Humane:boxville3,Boxville GoPostal:boxville4,Armored Boxville:boxville5,Burrito:burrito,Bugstars Burrito:burrito2,Burrito 3:burrito3,Burrito 4:burrito4,Burrito Snow:burrito5,Camper:camper,Gang Burrito:gburrito,Gang Burrito 2:gburrito2,Journey:journey,Minivan:minivan,Minivan Custom:minivan2,Paradise:paradise,Pony:pony,Pony Smoke:pony2,Rumpo:rumpo,Rumpo Deludamol:rumpo2,Rumpo Custom:rumpo3,Speedo:speedo,Clown Van:speedo2,Speedo Custom:speedo4,Surfer:surfer,Surfer Rusty:surfer2,Taco Van:taco,Youga:youga,Youga Classic:youga2"

    const-string v20, "Slamtruck:slamtruck,Airtug:airtug,Caddy:caddy,Caddy 2:caddy2,Caddy Bunker:caddy3,Docktug:docktug,Forklift:forklift,Lawn Mower:mower,Ripley:ripley,Sadler:sadler,Scrap Truck:scrap,Towtruck:towtruck,Towtruck Small:towtruck2,Tractor:tractor,Fieldmaster:tractor2,Utility Truck:utillitruck,Utility Truck 2:utillitruck2,Utility Truck 3:utillitruck3"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->BASE_161_ITEMS:[Ljava/lang/String;

    const-string v21, "Inductor:inductor,Junk Energy Inductor:inductor2"

    const-string v22, ""

    const-string v1, "Veleno GT:velenogt,LRC GT:lrcgt,Horus:horus,FMJ MK V:fmj2,Luiva:luiva,X-treme:xtreme,Suzume:suzume,Pipistrello:pipistrello,Turismo Omaggio:turismo3,Entity MT:entity3,Virtue:virtue"

    const-string v2, "Cartuccia GT:cartuccia,Coquette (Drift):driftcoquette,Elegy Retro Custom (Drift):driftelegy,RT3000 (Drift):driftrt3000,Rapid GT X:rapidgt4,Sentinel GTS:sentinel5,Banshee GTS:banshee3,Coquette D5:coquette6,Futo (Drift):driftfuto2,Jester RR Widebody:jester5,Cypher (Drift):driftcypher,Envisage:envisage,Niobe:niobe,Paragon S:paragon3,Sentinel Classic Widebody (Drift):driftsentinel,Drift Tampa (Drift Tune):drifttampa,Euros (Drift):drifteuros,Futo GTX (Drift):driftfuto,Jester RR (Drift):driftjester,Remus (Drift):driftremus,ZR350 (Drift):driftzr350,Hotring Hellfire:gauntlet6,Itali GTO Stinger TT:stingertt,La Coureuse:coureur,300R:r300,Hotring Everon:everon2,Panthere:panthere"

    const-string v3, "Astrale:astrale,GT750:gt750,Itali Classic:itali2,LSCM Cheetah Classic:cheetah3,Cheburek (Drift):driftcheburek,Jester Classic (Drift):driftjester3,Uranus LozSpeed:uranus,Coquette D1:coquette5,Nebula Turbo (Drift):driftnebula"

    const-string v4, "Dominator GTT (Drift):driftdominator8,Dominator GT (Drift):driftdominator9,Dominator FX (Drift):driftdominator10,Gauntlet Hellfire (Drift):driftgauntlet4,Tampa GT:tampa4,Dominator FX:dominator10,Dominator GT:dominator9,Drift Yosemite (Drift Tune):driftyosemite,Impaler LX:impaler6,Impaler SZ:impaler5,Vigero ZX Convertible:vigero3,Brigham:brigham,Buffalo EVX:buffalo5,Clique Wagon:clique2,Broadway:broadway,Eudora:eudora,Tahoma Coupe:tahoma,Tulip M-100:tulip2"

    const-string v5, "Sentinel XS (Drift):driftsentinel2,Euros X32:eurosx32,FR36 (Drift):driftfr36,FR36:fr36"

    const-string v6, "Merula:merula,Sentinel XS4:sentinel6,Chavos V6 (Drift):driftchavosv6,Hardy (Drift):drifthardy,Hardy:hardy,Minimus:minimus,Chavos V6:chavosv6,Vorschlaghammer (Drift):driftvorschlag,Vorschlaghammer:vorschlaghammer,Asterope GZ:asterope2"

    const-string v7, "Warden:warden,E-Stride:estride,Everon RS:everon3,Woodlander:woodlander,Castigator:castigator,Aleutian:aleutian,Baller ST-D:baller8,Cavalcade XL:cavalcade3,Dorado:dorado,Vivanite:vivanite,Issi Rally:issi8"

    const-string v8, "Caracara (Armored):caracara3,Drift Walton L35:driftl352,Walton L35 Stock:l352,Firebolt ASP:firebolt,Yosemite 1500:yosemite1500,Terminus:terminus,MonstroCiti:monstrociti,Ratel:ratel,Walton L35:l35,Boor:boor"

    const-string v9, ""

    const-string v10, "Pizza Boy:pizzaboy,Manchez Scout C:manchez3,Powersurge:powersurge"

    const-string v11, "Higgins Helitours Maverick:maverick2,DH-7 Iron Mule:cargobob5,Weaponized Conada:conada2"

    const-string v12, "Duster 300-H:duster2,Titan 250 D:titan2,Avenger (Operations):avenger3,Avenger (Thruster):avenger4,F-160 Raiju:raiju,Streamer216:streamer216,Cargo Plane (Drug Wars):cargoplane2"

    const-string v13, ""

    const-string v14, "Ignus Pursuit:polignus,Buffalo Cruiser:polbuffalo,Buffalo STX Pursuit:polbuffalo6,Police Bike (Modern):policeb2,Caracara Pursuit:polcaracara,Coquette D10 Pursuit:polcoquette4,Outreach Faction:polfaction2,Terminus Patrol:polterminus,Burrito (Bail Enforcement):policet3,Dominator FX Interceptor:poldominator10,Dorado Cruiser:poldorado,Greenwood Cruiser:polgreenwood,Impaler LX Cruiser:polimpaler6,Impaler SZ Cruiser:polimpaler5,Gauntlet Interceptor:polgauntlet,Stanier LE Cruiser:police5"

    const-string v15, "Vivanite (Service):vivanite2,Brickade 6x6:brickade2"

    const-string v16, ""

    const-string v17, "Custom Flatbed:flatbed2"

    const-string v18, "Bobcat Security Stockade:stockade4,Benson (Cluckin\' Bell):benson2,Phantom (Holiday Hauler):phantom4"

    const-string v19, "L\u00e4ufer:laufer,Youga Custom (Sabotage):youga5,Boxville (LSDS):boxville6,Speedo Custom (Mercenaries):speedo5,Journey II:journey2,Surfer Custom:surfer3"

    const-string v20, "Keitora (Drift):driftkeitora,Keitora:keitora,Tow Truck (Salvage):towtruck3,Tow Truck (Salvage Beater):towtruck4"

    filled-new-array/range {v1 .. v22}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->EXTRA_173_ITEMS:[Ljava/lang/String;

    const/4 v0, -0x1

    sput v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    sput v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveFilteredFor173:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized applyLiveValidMask(Ljava/lang/String;)Z
    .locals 18

    move-object/from16 v0, p0

    const-class v1, Lcom/d4trainer/plus/DualVehicleCatalog;

    monitor-enter v1

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    move/from16 v16, v2

    goto/16 :goto_c

    :cond_0
    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategories()[Ljava/lang/String;

    sget-object v3, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-nez v3, :cond_1

    monitor-exit v1

    return v2

    :cond_1
    nop

    move v4, v2

    move v5, v4

    :goto_0
    :try_start_1
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v6

    const/16 v7, 0x31

    if-ge v4, v6, :cond_3

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-ne v6, v7, :cond_2

    add-int/lit8 v5, v5, 0x1

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    const/16 v4, 0x32

    if-ge v5, v4, :cond_4

    monitor-exit v1

    return v2

    :cond_4
    :try_start_2
    array-length v4, v3

    new-array v5, v4, [Ljava/lang/String;

    nop

    nop

    move v6, v2

    move v8, v6

    move v9, v8

    :goto_1
    if-ge v6, v4, :cond_f

    aget-object v11, v3, v6

    const/16 v12, 0x7c

    invoke-virtual {v11, v12}, Ljava/lang/String;->indexOf(I)I

    move-result v13

    if-ltz v13, :cond_e

    add-int/lit8 v13, v13, 0x1

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v14

    if-lt v13, v14, :cond_5

    move/from16 v16, v2

    goto/16 :goto_8

    :cond_5
    new-instance v14, Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v15

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(I)V

    sget-object v15, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    aget-object v15, v15, v6

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v15

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    nop

    nop

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    const/4 v15, 0x1

    :goto_2
    if-ge v13, v12, :cond_d

    move/from16 v16, v2

    const/16 v2, 0x2c

    invoke-virtual {v11, v2, v13}, Ljava/lang/String;->indexOf(II)I

    move-result v17

    if-gez v17, :cond_6

    move v10, v12

    goto :goto_3

    :cond_6
    move/from16 v10, v17

    :goto_3
    add-int/lit8 v2, v10, -0x1

    const/16 v7, 0x3a

    invoke-virtual {v11, v7, v2}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v2

    if-le v2, v13, :cond_b

    add-int/lit8 v2, v2, 0x1

    if-ge v2, v10, :cond_b

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v8, v2, :cond_8

    invoke-virtual {v0, v8}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v7, 0x31

    if-ne v2, v7, :cond_7

    goto :goto_4

    :cond_7
    move/from16 v2, v16

    goto :goto_5

    :cond_8
    const/16 v7, 0x31

    :goto_4
    const/4 v2, 0x1

    :goto_5
    add-int/lit8 v8, v8, 0x1

    if-eqz v2, :cond_a

    if-nez v15, :cond_9

    const/16 v2, 0x2c

    invoke-virtual {v14, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_9
    invoke-virtual {v14, v11, v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    move/from16 v15, v16

    goto :goto_6

    :cond_a
    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_b
    const/16 v7, 0x31

    :goto_6
    if-gez v17, :cond_c

    goto :goto_7

    :cond_c
    add-int/lit8 v13, v17, 0x1

    move/from16 v2, v16

    goto :goto_2

    :cond_d
    move/from16 v16, v2

    :goto_7
    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v6

    goto :goto_9

    :cond_e
    move/from16 v16, v2

    :goto_8
    sget-object v2, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    aget-object v2, v2, v6

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v10, "|"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v5, v6

    nop

    :goto_9
    add-int/lit8 v6, v6, 0x1

    move/from16 v2, v16

    goto/16 :goto_1

    :cond_f
    move/from16 v16, v2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eq v8, v0, :cond_10

    monitor-exit v1

    return v16

    :cond_10
    :try_start_3
    sput-object v5, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    new-array v0, v4, [[Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveItems:[[Ljava/lang/String;

    sget v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    sput v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveFilteredFor173:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    if-lez v9, :cond_11

    :try_start_4
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->clearVehicleCache()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    goto :goto_a

    :catchall_0
    move-exception v0

    :cond_11
    :goto_a
    if-lez v9, :cond_12

    const/4 v2, 0x1

    goto :goto_b

    :cond_12
    move/from16 v2, v16

    :goto_b
    monitor-exit v1

    return v2

    :catchall_1
    move-exception v0

    :try_start_5
    monitor-exit v1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    throw v0

    :cond_13
    move/from16 v16, v2

    :goto_c
    monitor-exit v1

    return v16
.end method

.method private static buildFor(I)V
    .locals 9

    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne p0, v3, :cond_0

    goto :goto_0

    :cond_0
    move v3, v2

    :goto_0
    nop

    :goto_1
    if-ge v2, v0, :cond_2

    sget-object v4, Lcom/d4trainer/plus/DualVehicleCatalog;->EXTRA_173_ITEMS:[Ljava/lang/String;

    aget-object v4, v4, v2

    const-string v5, "|"

    if-eqz v3, :cond_1

    if-eqz v4, :cond_1

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_1

    sget-object v6, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    aget-object v6, v6, v2

    sget-object v7, Lcom/d4trainer/plus/DualVehicleCatalog;->BASE_161_ITEMS:[Ljava/lang/String;

    aget-object v7, v7, v2

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    goto :goto_2

    :cond_1
    sget-object v4, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v2

    sget-object v6, Lcom/d4trainer/plus/DualVehicleCatalog;->BASE_161_ITEMS:[Ljava/lang/String;

    aget-object v6, v6, v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v1, v2

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    sput-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    new-array v0, v0, [[Ljava/lang/String;

    sput-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveItems:[[Ljava/lang/String;

    sput p0, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    const/4 p0, -0x1

    sput p0, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveFilteredFor173:I

    return-void
.end method

.method public static declared-synchronized collectActiveCodesCsv()Ljava/lang/String;
    .locals 12

    const-class v0, Lcom/d4trainer/plus/DualVehicleCatalog;

    monitor-enter v0

    :try_start_0
    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategories()[Ljava/lang/String;

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;

    if-nez v1, :cond_0

    const-string v1, ""
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object v1

    :cond_0
    :try_start_1
    new-instance v2, Ljava/lang/StringBuilder;

    const/16 v3, 0x2000

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v3, 0x0

    :goto_0
    array-length v4, v1

    if-ge v3, v4, :cond_7

    aget-object v4, v1, v3

    const/16 v5, 0x7c

    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-ltz v5, :cond_6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-lt v5, v6, :cond_1

    goto :goto_3

    :cond_1
    nop

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    :goto_1
    if-ge v5, v6, :cond_6

    const/16 v7, 0x2c

    invoke-virtual {v4, v7, v5}, Ljava/lang/String;->indexOf(II)I

    move-result v8

    if-gez v8, :cond_2

    move v9, v6

    goto :goto_2

    :cond_2
    move v9, v8

    :goto_2
    add-int/lit8 v10, v9, -0x1

    const/16 v11, 0x3a

    invoke-virtual {v4, v11, v10}, Ljava/lang/String;->lastIndexOf(II)I

    move-result v10

    if-le v10, v5, :cond_4

    add-int/lit8 v10, v10, 0x1

    if-ge v10, v9, :cond_4

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    if-lez v5, :cond_3

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_3
    invoke-virtual {v2, v4, v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;II)Ljava/lang/StringBuilder;

    :cond_4
    if-gez v8, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v5, v8, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_7
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object v1

    :catchall_0
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v1
.end method

.method public static getCategories()[Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v0

    sget v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    if-ne v1, v0, :cond_0

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    if-nez v1, :cond_3

    :cond_0
    const-class v1, Lcom/d4trainer/plus/DualVehicleCatalog;

    monitor-enter v1

    :try_start_0
    sget v2, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    if-ne v2, v0, :cond_1

    sget-object v2, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    if-nez v2, :cond_2

    :cond_1
    invoke-static {v0}, Lcom/d4trainer/plus/DualVehicleCatalog;->buildFor(I)V

    :cond_2
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_3
    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    return-object v0

    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public static getCategoryCount()I
    .locals 1

    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public static getCategoryItems(I)[Ljava/lang/String;
    .locals 5

    invoke-static {}, Lcom/d4trainer/plus/DualVehicleCatalog;->getCategories()[Ljava/lang/String;

    const/4 v0, 0x0

    if-ltz p0, :cond_5

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    array-length v1, v1

    if-lt p0, v1, :cond_0

    goto :goto_2

    :cond_0
    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveItems:[[Ljava/lang/String;

    if-nez v1, :cond_1

    new-array p0, v0, [Ljava/lang/String;

    return-object p0

    :cond_1
    aget-object v2, v1, p0

    if-eqz v2, :cond_2

    return-object v2

    :cond_2
    sget-object v2, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    aget-object v2, v2, p0

    const/16 v3, 0x7c

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(I)I

    move-result v3

    if-ltz v3, :cond_4

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    if-lt v3, v4, :cond_3

    goto :goto_0

    :cond_3
    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_4
    :goto_0
    new-array v0, v0, [Ljava/lang/String;

    :goto_1
    aput-object v0, v1, p0

    return-object v0

    :cond_5
    :goto_2
    new-array p0, v0, [Ljava/lang/String;

    return-object p0
.end method

.method public static getCategoryName(I)Ljava/lang/String;
    .locals 1

    if-ltz p0, :cond_1

    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    array-length v0, v0

    if-lt p0, v0, :cond_0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    aget-object p0, v0, p0

    return-object p0

    :cond_1
    :goto_0
    const-string p0, ""

    return-object p0
.end method

.method public static getUnfilteredCategories(Z)[Ljava/lang/String;
    .locals 6

    nop

    sget v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    if-ne v0, p0, :cond_0

    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;

    if-eqz v0, :cond_0

    sget-object p0, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;

    return-object p0

    :cond_0
    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    array-length v0, v0

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    sget-object v3, Lcom/d4trainer/plus/DualVehicleCatalog;->BASE_161_ITEMS:[Ljava/lang/String;

    aget-object v3, v3, v2

    if-eqz p0, :cond_1

    sget-object v4, Lcom/d4trainer/plus/DualVehicleCatalog;->EXTRA_173_ITEMS:[Ljava/lang/String;

    aget-object v4, v4, v2

    goto :goto_1

    :cond_1
    const-string v4, ""

    :goto_1
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    move-object v3, v4

    goto :goto_2

    :cond_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    nop

    :goto_2
    sget-object v4, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    aget-object v4, v4, v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "|"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_4
    return-object v1
.end method

.method public static guardSpawnCode(Lc/v;Ljava/lang/String;)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_6

    if-nez p1, :cond_0

    goto/16 :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    invoke-static {p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->isGen9StubCrashModel(Ljava/lang/String;)Z

    move-result v1

    const-string v2, ": "

    const/4 v3, 0x1

    if-eqz v1, :cond_2

    const-string v0, "Model unsupported on mobile (crash prevented)"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return v3

    :cond_2
    invoke-static {p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->isHexOrNumericHash(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {p0, p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->spawnAddOn(Lc/v;Ljava/lang/String;)V

    return v3

    :cond_3
    invoke-static {p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->isBlockedExclusive173Model(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_4

    return v0

    :cond_4
    invoke-static {}, Lcom/d4trainer/plus/D4ExtClient;->isConnected()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "Model not available on"

    const-string v1, "Model tidak tersedia di"

    invoke-static {v0, v1}, Lcom/d4trainer/plus/D4TLocale;->pick(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lc/v;->a:Lcom/d4trainer/overlay/TrainerOverlayService;

    invoke-static {v1}, Lcom/d4trainer/plus/GameVersionDetector;->getShortDataLabel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return v3

    :cond_5
    nop

    nop

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ext_veh_is_valid:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/d4trainer/plus/DualVehicleCatalog$1;

    invoke-direct {v1, p0, p1}, Lcom/d4trainer/plus/DualVehicleCatalog$1;-><init>(Lc/v;Ljava/lang/String;)V

    const-class p0, Lcom/d4trainer/plus/DualVehicleCatalog;

    invoke-static {p0, v0, v1}, Lcom/d4trainer/plus/D4ExtClient;->sendLatest(Ljava/lang/Object;Ljava/lang/String;Lcom/d4trainer/plus/D4ExtClient$ReplyCallback;)V

    return v3

    :cond_6
    :goto_0
    return v0
.end method

.method public static isBlockedExclusive173Model(Ljava/lang/String;)Z
    .locals 12

    const/4 v0, 0x0

    if-eqz p0, :cond_a

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_5

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sExtra173Codes:Ljava/util/HashSet;

    if-nez v1, :cond_9

    const-class v2, Lcom/d4trainer/plus/DualVehicleCatalog;

    monitor-enter v2

    :try_start_0
    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sExtra173Codes:Ljava/util/HashSet;

    if-nez v1, :cond_8

    new-instance v1, Ljava/util/HashSet;

    const/16 v3, 0x100

    invoke-direct {v1, v3}, Ljava/util/HashSet;-><init>(I)V

    sget-object v3, Lcom/d4trainer/plus/DualVehicleCatalog;->EXTRA_173_ITEMS:[Ljava/lang/String;

    array-length v4, v3

    move v5, v0

    :goto_0
    if-ge v5, v4, :cond_7

    aget-object v6, v3, v5

    if-eqz v6, :cond_6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_2

    goto :goto_3

    :cond_2
    nop

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v7

    move v8, v0

    :goto_1
    if-ge v8, v7, :cond_6

    const/16 v9, 0x2c

    invoke-virtual {v6, v9, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v9

    if-gez v9, :cond_3

    move v10, v7

    goto :goto_2

    :cond_3
    move v10, v9

    :goto_2
    const/16 v11, 0x3a

    invoke-virtual {v6, v11, v8}, Ljava/lang/String;->indexOf(II)I

    move-result v11

    if-le v11, v8, :cond_4

    if-ge v11, v10, :cond_4

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v6, v11, v10}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_4
    if-gez v9, :cond_5

    goto :goto_3

    :cond_5
    add-int/lit8 v8, v9, 0x1

    goto :goto_1

    :cond_6
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_7
    sput-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sExtra173Codes:Ljava/util/HashSet;

    :cond_8
    monitor-exit v2

    goto :goto_4

    :catchall_0
    move-exception p0

    monitor-exit v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0

    :cond_9
    :goto_4
    invoke-virtual {v1, p0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0

    :cond_a
    :goto_5
    return v0
.end method

.method public static isGen9StubCrashModel(Ljava/lang/String;)Z
    .locals 2

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return v0

    :cond_1
    const-string v1, "ignus2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "cyclone2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "s95"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "arbitergt"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "astron2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "0x39085f47"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "0x170341c2"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "0x438f6593"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "0x5c54030c"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "0xa71d0d4f"

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_3

    :cond_2
    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method public static isHexOrNumericHash(Ljava/lang/String;)Z
    .locals 8

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x39

    const/16 v3, 0x30

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-le v1, v4, :cond_8

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-ne v6, v3, :cond_8

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x78

    if-eq v6, v7, :cond_1

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    const/16 v7, 0x58

    if-ne v6, v7, :cond_8

    :cond_1
    nop

    :goto_0
    if-ge v4, v1, :cond_7

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v3, :cond_2

    if-le v6, v2, :cond_4

    :cond_2
    const/16 v7, 0x61

    if-lt v6, v7, :cond_3

    const/16 v7, 0x66

    if-le v6, v7, :cond_4

    :cond_3
    const/16 v7, 0x41

    if-lt v6, v7, :cond_5

    const/16 v7, 0x46

    if-gt v6, v7, :cond_5

    :cond_4
    move v6, v5

    goto :goto_1

    :cond_5
    move v6, v0

    :goto_1
    if-nez v6, :cond_6

    return v0

    :cond_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_7
    return v5

    :cond_8
    const/16 v6, 0x2d

    if-lt v1, v4, :cond_9

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v6, :cond_a

    :cond_9
    const/4 v4, 0x7

    if-lt v1, v4, :cond_11

    :cond_a
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    if-eq v4, v6, :cond_c

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v6, 0x2b

    if-ne v4, v6, :cond_b

    goto :goto_2

    :cond_b
    move v4, v0

    goto :goto_3

    :cond_c
    :goto_2
    move v4, v5

    :goto_3
    if-lt v4, v1, :cond_d

    return v0

    :cond_d
    nop

    :goto_4
    if-ge v4, v1, :cond_10

    invoke-virtual {p0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v6

    if-lt v6, v3, :cond_f

    if-le v6, v2, :cond_e

    goto :goto_5

    :cond_e
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    :cond_f
    :goto_5
    return v0

    :cond_10
    return v5

    :cond_11
    return v0
.end method

.method public static isLiveFiltered()Z
    .locals 2

    invoke-static {}, Lcom/d4trainer/plus/GameVersionDetector;->is173Cached()Z

    move-result v0

    sget v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveFilteredFor173:I

    if-ne v1, v0, :cond_0

    sget v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    if-ne v1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public static declared-synchronized resetLiveFilter()V
    .locals 3

    const-class v0, Lcom/d4trainer/plus/DualVehicleCatalog;

    monitor-enter v0

    :try_start_0
    sget v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveFilteredFor173:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    sput v2, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveFilteredFor173:I

    if-eqz v1, :cond_1

    sget v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    if-eq v1, v2, :cond_1

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sUnfilteredCats:[Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->CAT_NAMES:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [[Ljava/lang/String;

    sput-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveItems:[[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    :try_start_1
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->clearVehicleCache()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v1

    :cond_1
    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method public static setHashSpawner(Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/DualVehicleCatalog;->sHashSpawner:Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;

    return-void
.end method

.method public static setLiveValidator(Lcom/d4trainer/plus/DualVehicleCatalog$ModelValidator;)V
    .locals 0

    sput-object p0, Lcom/d4trainer/plus/DualVehicleCatalog;->sLiveValidator:Lcom/d4trainer/plus/DualVehicleCatalog$ModelValidator;

    return-void
.end method

.method public static spawnAddOn(Lc/v;Ljava/lang/String;)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    const-string p1, ""

    goto :goto_0

    :cond_1
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    const/16 v0, 0x3a

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_6

    const/16 v0, 0x2c

    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-ltz v0, :cond_2

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lcom/d4trainer/plus/DualVehicleCatalog;->isGen9StubCrashModel(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "Model unsupported on mobile (crash prevented)"

    invoke-static {v0}, Lcom/d4trainer/plus/D4TLocale;->tr(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void

    :cond_3
    sget-object v0, Lcom/d4trainer/plus/DualVehicleCatalog;->sHashSpawner:Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;

    if-eqz v0, :cond_4

    invoke-interface {v0, p0, p1}, Lcom/d4trainer/plus/DualVehicleCatalog$HashSpawner;->trySpawnHash(Lc/v;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5

    :cond_4
    const-string p1, "Vehicle spawn unavailable"

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    :cond_5
    return-void

    :cond_6
    :goto_1
    const-string p1, "Invalid vehicle model name"

    invoke-virtual {p0, p1}, Lc/v;->w(Ljava/lang/String;)V

    return-void
.end method

.method public static declared-synchronized syncVersion(Z)V
    .locals 2

    const-class v0, Lcom/d4trainer/plus/DualVehicleCatalog;

    monitor-enter v0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    :try_start_0
    sget v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sBuiltFor173:I

    if-ne v1, p0, :cond_1

    sget-object v1, Lcom/d4trainer/plus/DualVehicleCatalog;->sActiveCats:[Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    :cond_1
    :try_start_1
    invoke-static {p0}, Lcom/d4trainer/plus/DualVehicleCatalog;->buildFor(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    :try_start_2
    invoke-static {}, Lcom/d4trainer/perf/PerfRuntime;->clearVehicleCache()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception p0

    :goto_1
    monitor-exit v0

    return-void

    :catchall_1
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    throw p0
.end method
