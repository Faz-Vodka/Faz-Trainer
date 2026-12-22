package com.d4trainer.plus;

import com.d4trainer.perf.PerfRuntime;
import java.util.HashSet;
import java.util.Locale;

/**
 * Memory-efficient Dual-Version Vehicle Catalog (687 base 1.61.1 + 147 delta 1.73.0 = 834 total).
 * Builds the active catalog ONCE at init for the detected GTA V data version, excludes the 5 Gen9
 * stub models that crash on mobile, and supports one-shot session-cached live filtering against
 * the user's loaded game data (zero per-frame overhead).
 */
public final class DualVehicleCatalog {
    public interface ModelValidator {
        boolean isVehicleValidLive(String code);
    }

    public interface HashSpawner {
        boolean trySpawnHash(c.v host, String code);
    }
    private static final String[] CAT_NAMES = {
        "Super",
        "Sports",
        "Sports Classics",
        "Muscle",
        "Coupes",
        "Sedans",
        "SUVs",
        "Off-Road",
        "Compacts",
        "Motorcycles",
        "Helicopters",
        "Planes",
        "Military",
        "Emergency",
        "Service",
        "Boats",
        "Industrial",
        "Commercial",
        "Vans",
        "Utility",
        "Cycles",
        "Open Wheel",
    };

    private static final String[] BASE_161_ITEMS = {
        "Torero XO:torero2,LM87:lm87,Deveste Eight:deveste,Emerus:emerus,Krieger:krieger,Ignus:ignus,Zeno:zeno,Champion:champion,Vigilante:vigilante,Scramjet:scramjet,Furia:furia,Tigon:tigon,S80RR:s80,Thrax:thrax,Zorrusso:zorrusso,X80 Proto:prototipo,Adder:adder,Zentorno:zentorno,Turismo R:turismor,T20:t20,Osiris:osiris,Entity XF:entityxf,Entity XXR:entity2,Cheetah:cheetah,Infernus:infernus,Vacca:vacca,Bullet:bullet,FMJ:fmj,Reaper:reaper,Tempesta:tempesta,Voltic:voltic,Banshee 900R:banshee2,Sultan RS:sultanrs,811:pfister811,Tyrus:tyrus,RE-7B:le7b,ETR1:sheava,Penetrator:penetrator,Itali GTB:italigtb,Itali GTB Custom:italigtb2,Nero:nero,Nero Custom:nero2,GP1:gp1,Vagner:vagner,XA-21:xa21,Visione:visione,Autarch:autarch,Taipan:taipan,Tezeract:tezeract,Tyrant:tyrant,Cyclone:cyclone,SC1:sc1",
        "Pariah:pariah,Itali RSX:italirsx,Itali GTO:italigto,Corsita:corsita,10F:tenf,10F Widebody:tenf2,SM722:sm722,Omnis e-GT:omnisegt,Sentinel Classic Widebody:sentinel4,Comet S2:comet6,Comet S2 Cabrio:comet7,Jester RR:jester4,Calico GTF:calico,Growler:growler,Vectre:vectre,Cypher:cypher,Euros:euros,ZR350:zr350,Remus:remus,RT3000:rt3000,Futo GTX:futo2,Sultan Classic:sultan2,Sultan RS Classic:sultan3,Coquette D10:coquette4,Penumbra FF:penumbra2,8F Drafter:drafter,Paragon R:paragon,Paragon R Armored:paragon2,Locust:locust,Issi Sport:issi7,V-STR:vstr,Sugoi:sugoi,Veto Classic:veto,Veto Modern:veto2,Hotring Sabre:hotring,Omnis:omnis,Tropos Rallye:tropos,Elegy RH8:elegy2,Elegy Retro Custom:elegy,Jester:jester,Jester Racecar:jester2,Massacro:massacro,Massacro Racecar:massacro2,Feltzer:feltzer2,Comet:comet2,Comet Retro Custom:comet3,Comet Safari:comet4,Comet SR:comet5,Carbonizzare:carbonizzare,Coquette:coquette,9F:ninef,9F Cabrio:ninef2,Banshee:banshee,Buffalo:buffalo,Buffalo S:buffalo2,Sprunk Buffalo:buffalo3,Rapid GT:rapidgt,Rapid GT Cabrio:rapidgt2,Surano:surano,Alpha:alpha,Furore GT:furoregt,Kuruma:kuruma,Kuruma Armored:kuruma2,Sultan:sultan,Futo:futo,Penumbra:penumbra,Fusilade:fusilade,Schwartzer:schwarzer,Schafter V12:schafter3,Schafter LWB:schafter4,Seven-70:seven70,Lynx:lynx,Drift Tampa:tampa2,Specter:specter,Specter Custom:specter2,Neon:neon,Raiden:raiden,Revolter:revolter,Flash GT:flashgt,GB200:gb200,Schlagen GT:schlagen,Jugular:jugular,Neo:neo,Komoda:komoda,Imorgon:imorgon,Bestia GTS:bestiagts,Khamelion:khamelion,Raptor:raptor,Ruston:ruston,Streiter:streiter,Verlierer:verlierer2",
        "Toreador:toreador,JB 700W:jb7002,Peyote Custom:peyote3,Manana Custom:manana2,Sentinel Classic:sentinel3,Z-Type:ztype,Stinger:stinger,Stinger GT:stingergt,Monroe:monroe,JB 700:jb700,Coquette Classic:coquette2,Casco:casco,Stirling GT:feltzer3,Pigalle:pigalle,Peyote:peyote,Tornado:tornado,Tornado Convertible:tornado2,Tornado Rusty:tornado3,Tornado Custom:tornado5,Manana:manana,Roosevelt:btype,Franken Stange:btype2,Roosevelt Valor:btype3,Mamba:mamba,Infernus Classic:infernus2,Turismo Classic:turismo2,Cheetah Classic:cheetah2,Torero:torero,Ardent:ardent,Rapid GT Classic:rapidgt3,Retinue:retinue,Savestra:savestra,GT500:gt500,Viseris:viseris,190z:z190,Stromberg:stromberg,Deluxo:deluxo,Swinger:swinger,Cheburek:cheburek,Michelli GT:michelli,Fagaloa:fagaloa,Nebula Turbo:nebula,Zion Classic:zion3,Dynasty:dynasty,Retinue Mk II:retinue2,Jester Classic:jester3",
        "Weevil Custom:weevil2,Vigero ZX:vigero2,Buffalo STX:buffalo4,Ruiner ZZ-8:ruiner4,Greenwood:greenwood,Dominator ASP:dominator7,Dominator GTT:dominator8,Gauntlet Classic Custom:gauntlet5,Drift Yosemite:yosemite2,Dominator:dominator,Pisswasser Dominator:dominator2,Dominator GTX:dominator3,Gauntlet:gauntlet,Redwood Gauntlet:gauntlet2,Gauntlet Classic:gauntlet3,Gauntlet Hellfire:gauntlet4,Sabre Turbo:sabregt,Sabre Turbo Custom:sabregt2,Vigero:vigero,Dukes:dukes,Duke O'Death:dukes2,Stallion:stalion,Burger Shot Stallion:stalion2,Phoenix:phoenix,Ruiner:ruiner,Ruiner 2000:ruiner2,Buccaneer:buccaneer,Buccaneer Custom:buccaneer2,Chino:chino,Chino Custom:chino2,Coquette BlackFin:coquette3,Faction:faction,Faction Custom:faction2,Faction Donk:faction3,Moonbeam:moonbeam,Moonbeam Custom:moonbeam2,Nightshade:nightshade,Tampa:tampa,Weaponized Tampa:tampa3,Virgo:virgo,Virgo Classic Custom:virgo2,Virgo Classic:virgo3,Voodoo Custom:voodoo,Voodoo:voodoo2,Blade:blade,Hotknife:hotknife,Picador:picador,Rat-Loader:ratloader,Rat-Truck:ratloader2,Slamvan:slamvan,Lost Slamvan:slamvan2,Slamvan Custom:slamvan3,Hermes:hermes,Hustler:hustler,Yosemite:yosemite,Ellie:ellie,Clique:clique,Deviant:deviant,Impaler:impaler,Tulip:tulip,Vamos:vamos,Peyote Gasser:peyote2,Lurcher:lurcher",
        "Previon:previon,Kanjo SJ:kanjosj,Postlude:postlude,Cognoscenti Cabrio:cogcabrio,Exemplar:exemplar,F620:f620,Felon:felon,Felon GT:felon2,Jackal:jackal,Oracle XS:oracle,Oracle:oracle2,Sentinel XS:sentinel,Sentinel:sentinel2,Windsor:windsor,Windsor Drop:windsor2,Zion:zion,Zion Cabrio:zion2",
        "Rhinehart:rhinehart,Tailgater S:tailgater2,Cinquemila:cinquemila,Deity:deity,Warrener HKR:warrener2,Glendale Custom:glendale2,Asea:asea,Asea Snow:asea2,Asterope:asterope,Cognoscenti:cognoscenti,Cognoscenti Armored:cognoscenti2,Cognoscenti 55:cog55,Cognoscenti 55 Armored:cog552,Emperor:emperor,Emperor Rusty:emperor2,Fugitive:fugitive,Glendale:glendale,Ingot:ingot,Intruder:intruder,Turreted Limo:limo2,Premier:premier,Primo:primo,Primo Custom:primo2,Regina:regina,Romero Hearse:romero,Schafter:schafter2,Schafter V12 Armored:schafter5,Schafter LWB Armored:schafter6,Stafford:stafford,Stanier:stanier,Stratum:stratum,Stretch:stretch,Super Diamond:superd,Surge:surge,Tailgater:tailgater,Warrener:warrener,Washington:washington",
        "Astron:astron,Jubilee:jubilee,Baller ST:baller7,Granger 3600LX:granger2,I-Wagen:iwagen,Landstalker XL:landstalker2,Squaddie:squaddie,Toros:toros,Rebla GTS:rebla,Novak:novak,Baller:baller,Baller 2:baller2,Baller LE:baller3,Baller LE LWB:baller4,Baller LE Armored:baller5,Baller LE LWB Armored:baller6,BeeJay XL:bjxl,Cavalcade:cavalcade,Cavalcade 2:cavalcade2,Contender:contender,Dubsta:dubsta,Dubsta Custom:dubsta2,FQ 2:fq2,Granger:granger,Gresley:gresley,Habanero:habanero,Huntley S:huntley,Landstalker:landstalker,Mesa:mesa,Mesa Snow:mesa2,Patriot:patriot,Patriot Stretch:patriot2,Radius:radi,Rocoto:rocoto,Seminole:seminole,Seminole Frontier:seminole2,Serrano:serrano,XLS:xls,XLS Armored:xls2",
        "Draugur:draugur,Patriot Mil-Spec:patriot3,Yosemite Rancher:yosemite3,Verus:verus,Winky:winky,Injection:bfinjection,Bifta:bifta,Blazer:blazer,Blazer Lifeguard:blazer2,Hot Rod Blazer:blazer3,Street Blazer:blazer4,Blazer Aqua:blazer5,Bodhi:bodhi2,Brawler:brawler,Caracara:caracara,Caracara 4x4:caracara2,Duneloader:dloader,Dubsta 6x6:dubsta3,Dune Buggy:dune,Dune FAV:dune3,Everon:everon,Freecrawler:freecrawler,Hellion:hellion,Insurgent Pick-Up:insurgent,Insurgent:insurgent2,Insurgent Custom:insurgent3,Kalahari:kalahari,Kamacho:kamacho,Marshall:marshall,Menacer:menacer,Mesa Merryweather:mesa3,Liberator:monster,Nightshark:nightshark,Outlaw:outlaw,Rancher XL:rancherxl,Rusty Rebel:rebel,Rebel:rebel2,Riata:riata,Sandking XL:sandking,Sandking SWB:sandking2,Technical:technical,Technical Aqua:technical2,Technical Custom:technical3,Trophy Truck:trophytruck,Desert Raid:trophytruck2,Vagrant:vagrant,Zhaba:zhaba",
        "Brioso 300 Widebody:brioso3,Brioso 300:brioso2,Club:club,Weevil:weevil,Asbo:asbo,Blista:blista,Brioso R/A:brioso,Dilettante:dilettante,Issi:issi2,Issi Classic:issi3,Blista Kanjo:kanjo,Panto:panto,Prairie:prairie,Rhapsody:rhapsody",
        "Shinobi:shinobi,Reever:reever,Manchez Scout:manchez2,Akuma:akuma,Avarus:avarus,Bagger:bagger,Bati 801:bati,Bati 801RR:bati2,BF400:bf400,Carbon RS:carbonrs,Chimera:chimera,Cliffhanger:cliffhanger,Daemon:daemon,Daemon Custom:daemon2,Defiler:defiler,Diabolus:diablous,Diabolus Custom:diablous2,Double-T:double,Enduro:enduro,Esskey:esskey,Faggio Sport:faggio,Faggio:faggio2,Faggio Mod:faggio3,FCR 1000:fcr,FCR 1000 Custom:fcr2,Gargoyle:gargoyle,Hakuchou:hakuchou,Hakuchou Drag:hakuchou2,Hexer:hexer,Innovation:innovation,Lectro:lectro,Manchez:manchez,Nemesis:nemesis,Nightblade:nightblade,Oppressor:oppressor,Oppressor Mk II:oppressor2,PCJ 600:pcj,Rampant Rocket:rrocket,Rat Bike:ratbike,Ruffian:ruffian,Sanchez Livery:sanchez,Sanchez:sanchez2,Sanctus:sanctus,Shotaro:shotaro,Sovereign:sovereign,Stryder:stryder,Thrust:thrust,Vader:vader,Vindicator:vindicator,Vortex:vortex,Wolfsbane:wolfsbane,Zombie Bobber:zombiea,Zombie Chopper:zombieb",
        "Conada:conada,Sparrow:seasparrow2,Annihilator Stealth:annihilator2,Akula:akula,Annihilator:annihilator,Buzzard Attack:buzzard,Buzzard:buzzard2,Cargobob:cargobob,Cargobob Jetsam:cargobob2,Cargobob 3:cargobob3,Cargobob 4:cargobob4,Frogger:frogger,Frogger TPI:frogger2,Havok:havok,FH-1 Hunter:hunter,Maverick:maverick,Police Maverick:polmav,Savage:savage,Sea Sparrow:seasparrow,Skylift:skylift,SuperVolito:supervolito,SuperVolito Carbon:supervolito2,Swift:swift,Swift Deluxe:swift2,Valkyrie:valkyrie,Valkyrie MOD.0:valkyrie2,Volatus:volatus",
        "RO-86 Alkonost:alkonost,Alpha-Z1:alphaz1,Avenger:avenger,Besra:besra,Atomic Blimp:blimp,Xero Blimp:blimp2,Blimp:blimp3,RM-10 Bombushka:bombushka,Cargo Plane:cargoplane,Cuban 800:cuban800,Dodo:dodo,Duster:duster,Howard NX-25:howard,Hydra:hydra,Jet:jet,P-996 LAZER:lazer,Luxor:luxor,Luxor Deluxe:luxor2,Mammatus:mammatus,Ultralight:microlight,Miljet:miljet,Mogul:mogul,V-65 Molotok:molotok,Nimbus:nimbus,P-45 Nokota:nokota,Pyro:pyro,Rogue:rogue,Seabreeze:seabreeze,Shamal:shamal,LF-22 Starling:starling,B-11 Strikeforce:strikeforce,Mallard:stunt,Titan:titan,Tula:tula,Velum:velum,Velum 5-Seater:velum2,Vestra:vestra,Volatol:volatol",
        "Vetir:vetir,APC:apc,Barrage:barrage,Barracks:barracks,Barracks Semi:barracks2,Barracks 3:barracks3,Chernobog:chernobog,Crusader:crusader,Half-track:halftrack,TM-02 Khanjali:khanjali,Invade and Persuade Tank:minitank,Rhino Tank:rhino,Scarab:scarab,Thruster:thruster",
        "Ambulance:ambulance,FIB:fbi,FIB Granger:fbi2,Fire Truck:firetruk,Lifeguard:lguard,Prison Bus:pbus,Police Cruiser:police,Police Buffalo:police2,Police Interceptor:police3,Unmarked Cruiser:police4,Police Bike:policeb,Police Rancher:policeold1,Police Roadcruiser:policeold2,Police Transporter:policet,Park Ranger:pranger,Police Riot:riot,RCV:riot2,Sheriff Cruiser:sheriff,Sheriff SUV:sheriff2",
        "Airport Bus:airbus,Brickade:brickade,Bus:bus,Dashound:coach,Festival Bus:pbus2,Dune:rallytruck,Rental Shuttle Bus:rentalbus,Taxi:taxi,Tourbus:tourbus,Trashmaster:trash,Trashmaster 2:trash2,Wastelander:wastelander",
        "Longfin:longfin,Kurtz 31 Patrol Boat:patrolboat,Weaponized Dinghy:dinghy5,Kraken Avisa:avisa,Dinghy:dinghy,Dinghy 2:dinghy2,Dinghy 3:dinghy3,Dinghy 4:dinghy4,Jetmax:jetmax,Marquis:marquis,Police Predator:predator,Seashark:seashark,Seashark Lifeguard:seashark2,Seashark Yacht:seashark3,Speeder:speeder,Speeder Yacht:speeder2,Squalo:squalo,Submersible:submersible,Kraken:submersible2,Suntrap:suntrap,Toro:toro,Toro Yacht:toro2,Tropic:tropic,Tropic Yacht:tropic2,Tug:tug",
        "Dozer:bulldozer,Cutter:cutter,Dump:dump,Flatbed:flatbed,Guardian:guardian,Dock Handler:handler,Mixer:mixer,Mixer 2:mixer2,Rubble:rubble,Tipper:tiptruck,Tipper 2:tiptruck2",
        "Benson:benson,Biff:biff,Cerberus:cerberus,Hauler:hauler,Hauler Custom:hauler2,Mule:mule,Mule 2:mule2,Mule 3:mule3,Mule Custom:mule4,Packer:packer,Phantom:phantom,Phantom Wedge:phantom2,Phantom Custom:phantom3,Pounder:pounder,Pounder Custom:pounder2,Stockade:stockade,Terrorbyte:terbyte",
        "Youga Classic 4x4:youga3,Youga Custom:youga4,Bison:bison,Bison McGill:bison2,Bison Construction:bison3,Bobcat XL:bobcatxl,Boxville LSDWP:boxville,Boxville Post OP:boxville2,Boxville Humane:boxville3,Boxville GoPostal:boxville4,Armored Boxville:boxville5,Burrito:burrito,Bugstars Burrito:burrito2,Burrito 3:burrito3,Burrito 4:burrito4,Burrito Snow:burrito5,Camper:camper,Gang Burrito:gburrito,Gang Burrito 2:gburrito2,Journey:journey,Minivan:minivan,Minivan Custom:minivan2,Paradise:paradise,Pony:pony,Pony Smoke:pony2,Rumpo:rumpo,Rumpo Deludamol:rumpo2,Rumpo Custom:rumpo3,Speedo:speedo,Clown Van:speedo2,Speedo Custom:speedo4,Surfer:surfer,Surfer Rusty:surfer2,Taco Van:taco,Youga:youga,Youga Classic:youga2",
        "Slamtruck:slamtruck,Airtug:airtug,Caddy:caddy,Caddy 2:caddy2,Caddy Bunker:caddy3,Docktug:docktug,Forklift:forklift,Lawn Mower:mower,Ripley:ripley,Sadler:sadler,Scrap Truck:scrap,Towtruck:towtruck,Towtruck Small:towtruck2,Tractor:tractor,Fieldmaster:tractor2,Utility Truck:utillitruck,Utility Truck 2:utillitruck2,Utility Truck 3:utillitruck3",
        "BMX:bmx,Cruiser:cruiser,Fixter:fixter,Scorcher:scorcher,Whippet Race Bike:tribike,Endurex Race Bike:tribike2,Tri-Cycles Race Bike:tribike3",
        "BR8:openwheel1,DR1:openwheel2,PR4:formula,R88:formula2",
    };

    private static final String[] EXTRA_173_ITEMS = {
        "Veleno GT:velenogt,LRC GT:lrcgt,Horus:horus,FMJ MK V:fmj2,Luiva:luiva,X-treme:xtreme,Suzume:suzume,Pipistrello:pipistrello,Turismo Omaggio:turismo3,Entity MT:entity3,Virtue:virtue",
        "Cartuccia GT:cartuccia,Coquette (Drift):driftcoquette,Elegy Retro Custom (Drift):driftelegy,RT3000 (Drift):driftrt3000,Rapid GT X:rapidgt4,Sentinel GTS:sentinel5,Banshee GTS:banshee3,Coquette D5:coquette6,Futo (Drift):driftfuto2,Jester RR Widebody:jester5,Cypher (Drift):driftcypher,Envisage:envisage,Niobe:niobe,Paragon S:paragon3,Sentinel Classic Widebody (Drift):driftsentinel,Drift Tampa (Drift Tune):drifttampa,Euros (Drift):drifteuros,Futo GTX (Drift):driftfuto,Jester RR (Drift):driftjester,Remus (Drift):driftremus,ZR350 (Drift):driftzr350,Hotring Hellfire:gauntlet6,Itali GTO Stinger TT:stingertt,La Coureuse:coureur,300R:r300,Hotring Everon:everon2,Panthere:panthere",
        "Astrale:astrale,GT750:gt750,Itali Classic:itali2,LSCM Cheetah Classic:cheetah3,Cheburek (Drift):driftcheburek,Jester Classic (Drift):driftjester3,Uranus LozSpeed:uranus,Coquette D1:coquette5,Nebula Turbo (Drift):driftnebula",
        "Dominator GTT (Drift):driftdominator8,Dominator GT (Drift):driftdominator9,Dominator FX (Drift):driftdominator10,Gauntlet Hellfire (Drift):driftgauntlet4,Tampa GT:tampa4,Dominator FX:dominator10,Dominator GT:dominator9,Drift Yosemite (Drift Tune):driftyosemite,Impaler LX:impaler6,Impaler SZ:impaler5,Vigero ZX Convertible:vigero3,Brigham:brigham,Buffalo EVX:buffalo5,Clique Wagon:clique2,Broadway:broadway,Eudora:eudora,Tahoma Coupe:tahoma,Tulip M-100:tulip2",
        "Sentinel XS (Drift):driftsentinel2,Euros X32:eurosx32,FR36 (Drift):driftfr36,FR36:fr36",
        "Merula:merula,Sentinel XS4:sentinel6,Chavos V6 (Drift):driftchavosv6,Hardy (Drift):drifthardy,Hardy:hardy,Minimus:minimus,Chavos V6:chavosv6,Vorschlaghammer (Drift):driftvorschlag,Vorschlaghammer:vorschlaghammer,Asterope GZ:asterope2",
        "Warden:warden,E-Stride:estride,Everon RS:everon3,Woodlander:woodlander,Castigator:castigator,Aleutian:aleutian,Baller ST-D:baller8,Cavalcade XL:cavalcade3,Dorado:dorado,Vivanite:vivanite,Issi Rally:issi8",
        "Caracara (Armored):caracara3,Drift Walton L35:driftl352,Walton L35 Stock:l352,Firebolt ASP:firebolt,Yosemite 1500:yosemite1500,Terminus:terminus,MonstroCiti:monstrociti,Ratel:ratel,Walton L35:l35,Boor:boor",
        "",
        "Pizza Boy:pizzaboy,Manchez Scout C:manchez3,Powersurge:powersurge",
        "Higgins Helitours Maverick:maverick2,DH-7 Iron Mule:cargobob5,Weaponized Conada:conada2",
        "Duster 300-H:duster2,Titan 250 D:titan2,Avenger (Operations):avenger3,Avenger (Thruster):avenger4,F-160 Raiju:raiju,Streamer216:streamer216,Cargo Plane (Drug Wars):cargoplane2",
        "",
        "Ignus Pursuit:polignus,Buffalo Cruiser:polbuffalo,Buffalo STX Pursuit:polbuffalo6,Police Bike (Modern):policeb2,Caracara Pursuit:polcaracara,Coquette D10 Pursuit:polcoquette4,Outreach Faction:polfaction2,Terminus Patrol:polterminus,Burrito (Bail Enforcement):policet3,Dominator FX Interceptor:poldominator10,Dorado Cruiser:poldorado,Greenwood Cruiser:polgreenwood,Impaler LX Cruiser:polimpaler6,Impaler SZ Cruiser:polimpaler5,Gauntlet Interceptor:polgauntlet,Stanier LE Cruiser:police5",
        "Vivanite (Service):vivanite2,Brickade 6x6:brickade2",
        "",
        "Custom Flatbed:flatbed2",
        "Bobcat Security Stockade:stockade4,Benson (Cluckin' Bell):benson2,Phantom (Holiday Hauler):phantom4",
        "L\u00e4ufer:laufer,Youga Custom (Sabotage):youga5,Boxville (LSDS):boxville6,Speedo Custom (Mercenaries):speedo5,Journey II:journey2,Surfer Custom:surfer3",
        "Keitora (Drift):driftkeitora,Keitora:keitora,Tow Truck (Salvage):towtruck3,Tow Truck (Salvage Beater):towtruck4",
        "Inductor:inductor,Junk Energy Inductor:inductor2",
        "",
    };

    private static volatile int sBuiltFor173 = -1;
    private static volatile int sLiveFilteredFor173 = -1;
    private static volatile String[] sUnfilteredCats;
    private static volatile String[] sActiveCats;
    private static volatile String[][] sActiveItems;
    private static volatile HashSet<String> sExtra173Codes;
    private static volatile ModelValidator sLiveValidator;
    private static volatile HashSpawner sHashSpawner;

    private DualVehicleCatalog() {}

    public static void setLiveValidator(ModelValidator validator) {
        sLiveValidator = validator;
    }

    // The native hash path resolves ASCII model names too. It owns the exact
    // returned handle instead of guessing from traffic around the player.
    public static void spawnAddOn(c.v host, String code) {
        if (host == null) return;
        String clean = code == null ? "" : code.trim();
        if (clean.isEmpty() || clean.indexOf(':') >= 0 || clean.indexOf(',') >= 0) {
            host.w("Invalid vehicle model name");
            return;
        }
        if (isGen9StubCrashModel(clean)) {
            host.w(D4TLocale.tr("Model unsupported on mobile (crash prevented)") + ": " + clean);
            return;
        }
        HashSpawner hs = sHashSpawner;
        if (hs == null || !hs.trySpawnHash(host, clean)) host.w("Vehicle spawn unavailable");
    }

    public static void setHashSpawner(HashSpawner spawner) {
        sHashSpawner = spawner;
    }

    public static synchronized void syncVersion(boolean is173) {
        int target = is173 ? 1 : 0;
        if (sBuiltFor173 == target && sActiveCats != null) return;
        buildFor(target);
        try { PerfRuntime.clearVehicleCache(); } catch (Throwable ignored) {}
    }

    public static boolean isLiveFiltered() {
        int target = GameVersionDetector.is173Cached() ? 1 : 0;
        return sLiveFilteredFor173 == target && sBuiltFor173 == target;
    }

    public static synchronized void resetLiveFilter() {
        boolean wasFiltered = (sLiveFilteredFor173 != -1);
        sLiveFilteredFor173 = -1;
        if (wasFiltered && sBuiltFor173 != -1 && sUnfilteredCats != null) {
            sActiveCats = sUnfilteredCats;
            sActiveItems = new String[CAT_NAMES.length][];
            try { PerfRuntime.clearVehicleCache(); } catch (Throwable ignored) {}
        }
    }

    /**
     * Collects all model codes from the unfiltered catalog for the active data version in
     * deterministic (category, item) order for a one-shot native IS_MODEL_IN_CDIMAGE check.
     */
    public static synchronized String collectActiveCodesCsv() {
        getCategories();
        String[] src = sUnfilteredCats;
        if (src == null) return "";
        StringBuilder sb = new StringBuilder(8192);
        for (int i = 0; i < src.length; i++) {
            String raw = src[i];
            int bar = raw.indexOf('|');
            if (bar < 0 || bar + 1 >= raw.length()) continue;
            int start = bar + 1;
            int len = raw.length();
            while (start < len) {
                int comma = raw.indexOf(',', start);
                int end = (comma < 0) ? len : comma;
                int colon = raw.lastIndexOf(':', end - 1);
                if (colon > start && colon + 1 < end) {
                    if (sb.length() > 0) sb.append(',');
                    sb.append(raw, colon + 1, end);
                }
                if (comma < 0) break;
                start = comma + 1;
            }
        }
        return sb.toString();
    }

    /**
     * Applies a '0'/'1' bitmask returned by ext_veh_filter_models to hide any vehicle model not
     * present in the user's loaded game data (e.g. stripped repacks or older 1.7x DLC sets).
     * Returns true if the catalog changed.
     */
    public static synchronized boolean applyLiveValidMask(String mask) {
        if (mask == null || mask.isEmpty()) return false;
        getCategories();
        String[] src = sUnfilteredCats;
        if (src == null) return false;

        int ones = 0;
        for (int k = 0; k < mask.length(); k++) {
            if (mask.charAt(k) == '1') ones++;
        }
        // Sanity floor: never wipe the catalog if the game hadn't finished model registration yet
        if (ones < 50) return false;

        int n = src.length;
        String[] filtered = new String[n];
        int maskPos = 0;
        int removed = 0;
        for (int i = 0; i < n; i++) {
            String raw = src[i];
            int bar = raw.indexOf('|');
            if (bar < 0 || bar + 1 >= raw.length()) {
                filtered[i] = CAT_NAMES[i] + "|";
                continue;
            }
            StringBuilder sb = new StringBuilder(raw.length());
            sb.append(CAT_NAMES[i]).append('|');
            boolean first = true;
            int start = bar + 1;
            int len = raw.length();
            while (start < len) {
                int comma = raw.indexOf(',', start);
                int end = (comma < 0) ? len : comma;
                int colon = raw.lastIndexOf(':', end - 1);
                if (colon > start && colon + 1 < end) {
                    boolean keep = (maskPos < mask.length()) ? (mask.charAt(maskPos) == '1') : true;
                    maskPos++;
                    if (keep) {
                        if (!first) sb.append(',');
                        sb.append(raw, start, end);
                        first = false;
                    } else {
                        removed++;
                    }
                }
                if (comma < 0) break;
                start = comma + 1;
            }
            filtered[i] = sb.toString();
        }
        if (maskPos != mask.length()) return false;
        sActiveCats = filtered;
        sActiveItems = new String[n][];
        sLiveFilteredFor173 = sBuiltFor173;
        if (removed > 0) {
            try { PerfRuntime.clearVehicleCache(); } catch (Throwable ignored) {}
        }
        return removed > 0;
    }

    public static String[] getCategories() {
        int target = GameVersionDetector.is173Cached() ? 1 : 0;
        if (sBuiltFor173 != target || sActiveCats == null) {
            synchronized (DualVehicleCatalog.class) {
                if (sBuiltFor173 != target || sActiveCats == null) {
                    buildFor(target);
                }
            }
        }
        return sActiveCats;
    }

    /**
     * Returns the complete unfiltered stock vehicle catalog for the requested GTA V version,
     * unaffected by live session filtering (used by CarAddOnScanner to exclude stock vehicles).
     */
    public static String[] getUnfilteredCategories(boolean is173) {
        int target = is173 ? 1 : 0;
        if (sBuiltFor173 == target && sUnfilteredCats != null) {
            return sUnfilteredCats;
        }
        int n = CAT_NAMES.length;
        String[] cats = new String[n];
        for (int i = 0; i < n; i++) {
            String base = BASE_161_ITEMS[i];
            String extra = is173 ? EXTRA_173_ITEMS[i] : "";
            String combined = (extra != null && !extra.isEmpty())
                    ? (base.isEmpty() ? extra : (extra + "," + base))
                    : base;
            cats[i] = CAT_NAMES[i] + "|" + combined;
        }
        return cats;
    }

    public static int getCategoryCount() {
        return CAT_NAMES.length;
    }

    public static String getCategoryName(int idx) {
        if (idx < 0 || idx >= CAT_NAMES.length) return "";
        return CAT_NAMES[idx];
    }

    public static String[] getCategoryItems(int idx) {
        getCategories();
        if (idx < 0 || idx >= CAT_NAMES.length) return new String[0];
        String[][] cache = sActiveItems;
        if (cache == null) return new String[0];
        String[] arr = cache[idx];
        if (arr != null) return arr;
        String raw = sActiveCats[idx];
        int bar = raw.indexOf('|');
        if (bar < 0 || bar + 1 >= raw.length()) {
            arr = new String[0];
        } else {
            arr = raw.substring(bar + 1).split(",");
        }
        cache[idx] = arr;
        return arr;
    }

    /**
     * Returns true for the 5 Gen9/HSW stub vehicle archetypes present in PC Legacy / Android libgtav.so
     * whose empty CVehicleModelInfo causes an immediate native crash on REQUEST_MODEL / CREATE_VEHICLE.
     */
    public static boolean isGen9StubCrashModel(String code) {
        if (code == null) return false;
        String clean = code.trim().toLowerCase(Locale.ROOT);
        if (clean.isEmpty()) return false;
        return "ignus2".equals(clean)
                || "cyclone2".equals(clean)
                || "s95".equals(clean)
                || "arbitergt".equals(clean)
                || "astron2".equals(clean)
                || "0x39085f47".equals(clean)
                || "0x170341c2".equals(clean)
                || "0x438f6593".equals(clean)
                || "0x5c54030c".equals(clean)
                || "0xa71d0d4f".equals(clean);
    }

    /**
     * Returns true if the input is a hex hash ("0x...") or signed/unsigned 32-bit decimal hash.
     */
    public static boolean isHexOrNumericHash(String code) {
        if (code == null) return false;
        String s = code.trim();
        int len = s.length();
        if (len > 2 && s.charAt(0) == '0' && (s.charAt(1) == 'x' || s.charAt(1) == 'X')) {
            for (int i = 2; i < len; i++) {
                char c = s.charAt(i);
                boolean hex = (c >= '0' && c <= '9') || (c >= 'a' && c <= 'f') || (c >= 'A' && c <= 'F');
                if (!hex) return false;
            }
            return true;
        }
        if ((len >= 2 && s.charAt(0) == '-') || len >= 7) {
            int start = (s.charAt(0) == '-' || s.charAt(0) == '+') ? 1 : 0;
            if (start >= len) return false;
            for (int i = start; i < len; i++) {
                char c = s.charAt(i);
                if (c < '0' || c > '9') return false;
            }
            return true;
        }
        return false;
    }

    /**
     * Guards vehicle spawn requests:
     *   1. Always blocks the 5 Gen9 stub models that crash natively on both 1.61.1 & 1.73.0.
     *   2. Routes hex/numeric hash codes through native ext_veh_spawn_hash (libd4trainer only hashes ASCII).
     *   3. On 1.61.1, blocks 1.73.0-exclusive stock vehicles UNLESS a backport add-on mod is live-loaded.
     * Returns true if handled/blocked (caller should skip legacy NativeBridge spawn).
     */
    public static boolean guardSpawnCode(c.v host, String code) {
        if (host == null || code == null) return false;
        String clean = code.trim();
        if (clean.isEmpty()) return false;
        if (isGen9StubCrashModel(clean)) {
            host.w(D4TLocale.tr("Model unsupported on mobile (crash prevented)") + ": " + clean);
            return true;
        }
        if (isHexOrNumericHash(clean)) {
            spawnAddOn(host, clean);
            return true;
        }
        if (!isBlockedExclusive173Model(clean)) return false;
        if (!D4ExtClient.isConnected()) {
            host.w(D4TLocale.pick("Model not available on", "Model tidak tersedia di")
                    + " " + GameVersionDetector.getShortDataLabel(host.a) + ": " + clean);
            return true;
        }
        // Non-blocking live validation: never wait on Binder from the UI thread.
        final c.v h = host;
        final String fcode = clean;
        D4ExtClient.sendLatest(DualVehicleCatalog.class, "ext_veh_is_valid:" + clean, new D4ExtClient.ReplyCallback() {
            @Override public void onReply(String res) {
                if ("1".equals(res)) {
                    spawnAddOn(h, fcode);
                } else {
                    h.w(D4TLocale.pick("Model not available on", "Model tidak tersedia di")
                            + " " + GameVersionDetector.getShortDataLabel(h.a) + ": " + fcode);
                }
            }
        });
        return true;
    }

    /**
     * Returns true if the given vehicle spawn code is a 1.73.0-exclusive stock vehicle
     * while 1.61.1 data is active (prevents invalid-model spawn from old favorites/manual input).
     */
    public static boolean isBlockedExclusive173Model(String code) {
        if (code == null || GameVersionDetector.is173Cached()) return false;
        String clean = code.trim().toLowerCase(Locale.ROOT);
        if (clean.isEmpty()) return false;
        HashSet<String> set = sExtra173Codes;
        if (set == null) {
            synchronized (DualVehicleCatalog.class) {
                set = sExtra173Codes;
                if (set == null) {
                    set = new HashSet<String>(256);
                    for (String csv : EXTRA_173_ITEMS) {
                        if (csv == null || csv.isEmpty()) continue;
                        int start = 0;
                        int len = csv.length();
                        while (start < len) {
                            int comma = csv.indexOf(',', start);
                            int end = (comma < 0) ? len : comma;
                            int colon = csv.indexOf(':', start);
                            if (colon > start && colon < end) {
                                set.add(csv.substring(colon + 1, end).trim().toLowerCase(Locale.ROOT));
                            }
                            if (comma < 0) break;
                            start = comma + 1;
                        }
                    }
                    sExtra173Codes = set;
                }
            }
        }
        return set.contains(clean);
    }

    private static void buildFor(int target173) {
        int n = CAT_NAMES.length;
        String[] cats = new String[n];
        boolean include173 = (target173 == 1);
        for (int i = 0; i < n; i++) {
            String extra = EXTRA_173_ITEMS[i];
            if (include173 && extra != null && !extra.isEmpty()) {
                cats[i] = CAT_NAMES[i] + "|" + extra + "," + BASE_161_ITEMS[i];
            } else {
                cats[i] = CAT_NAMES[i] + "|" + BASE_161_ITEMS[i];
            }
        }
        sUnfilteredCats = cats;
        sActiveCats = cats;
        sActiveItems = new String[n][];
        sBuiltFor173 = target173;
        sLiveFilteredFor173 = -1;
    }
}
