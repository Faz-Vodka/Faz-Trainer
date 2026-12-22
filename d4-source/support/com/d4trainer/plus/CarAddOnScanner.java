package com.d4trainer.plus;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.d4trainer.spawner.VehicleCatalog;
import com.thegwchr.fuzzy.PedDlcSupport;

import java.io.File;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * High-speed, zero-lag automatic scanner for installed GTA V Add-On vehicle mods.
 *
 * Scans on a single low-priority background thread (0 UI-thread disk I/O) with folder-signature
 * caching (0 ms reopen, 3 s TTL):
 *   1. Custom dlc.rpf packs across active mods/ and game dlcpacks/ roots (OPEN & NG TFIT2 RPF7,
 *      nested RPFs), skipping all official Rockstar stock DLC packs.
 *   2. Direct custom dlc.rpf entries in Launcher's mods/manifest.json.
 *   3. Modded mods/update/update.rpf ONLY (never touches stock update.rpf).
 *   4. Loose *vehicles*.meta files inside active mods/ directories.
 *   5. Parses <modelName> (+ optional <vehicleMakeName> / <gameName>) from vehicles*.meta
 *      (plain XML & deflate-compressed XML), with a safe nested vehicles.rpf .yft fallback
 *      for binary PSO packs, while filtering out all stock GTA V vehicles.
 */
public final class CarAddOnScanner {
    private static final Pattern XML_COMMENT = Pattern.compile("<!--.*?-->", Pattern.DOTALL);
    private static final Pattern INIT_DATAS_BLOCK = Pattern.compile(
            "<InitDatas\\b[^>]*>(.*?)</InitDatas>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);
    private static final Pattern MODEL_NAME_TAG = Pattern.compile(
            "<modelName>\\s*([^<\\s]{2,48})\\s*</modelName>", Pattern.CASE_INSENSITIVE);
    private static final Pattern GAME_NAME_TAG = Pattern.compile(
            "<gameName>\\s*([^<]{1,48})\\s*</gameName>", Pattern.CASE_INSENSITIVE);
    private static final Pattern MAKE_NAME_TAG = Pattern.compile(
            "<vehicleMakeName>\\s*([^<]{1,48})\\s*</vehicleMakeName>", Pattern.CASE_INSENSITIVE);
    private static final Pattern PSO_ASCII_TOKEN = Pattern.compile("[a-zA-Z][a-zA-Z0-9_\\-]{1,47}");
    private static final Pattern TUNING_PART_SUFFIX = Pattern.compile(
            ".*_(?:spl|bpr|exh|wng|skrt|diff|cage|bon|trnk|fend|arch|lvr|extra|int|eng|light|mirror|"
            + "plate|tire|tyre|rim|caliper|dash|steer|boot|misc|mod|kit|bumper|spoiler|exhaust|skirt|"
            + "hood|bonnet|roof|wing|grille|wheel|door|seat|chassis|rollcage|livery|bumf|bumr|fbumper|"
            + "rbumper)(?:_[a-z0-9]{1,8}|[0-9]{1,3})?$",
            Pattern.CASE_INSENSITIVE);

    private static final Set<String> UPPER_CAR_TOKENS = new HashSet<>(Arrays.asList(
            "BMW", "AMG", "GT", "GTR", "GTS", "GTI", "GT3", "GT4", "RS", "SS", "ST", "STI",
            "WRX", "NSX", "RX7", "RX8", "S13", "S14", "S15", "R32", "R33", "R34", "R35",
            "E30", "E36", "E46", "E60", "E92", "F80", "F82", "G80", "G82", "M2", "M3", "M4",
            "M5", "M6", "M8", "X5", "X6", "Z4", "911", "GT2", "SV", "SVJ", "LP", "SLR",
            "SLS", "GLS", "GLE", "G63", "C63", "E63", "S63", "RS3", "RS4", "RS5", "RS6",
            "RS7", "R8", "TT", "TTRS", "VR4", "EVO", "SUV", "4X4", "AWD", "V6", "V8", "V10",
            "V12", "W16", "ZL1", "Z06", "ZR1", "SRT", "TRX", "HSV", "JDM", "VIP", "LBWK",
            "F40", "F50", "F12", "458", "488", "812", "SF90", "P1", "720S", "765LT", "600LT",
            "570S", "650S", "MP4", "CRX", "EK9", "EG6", "DC2", "DC5", "FK8", "FL5", "AP1",
            "AP2", "S2000", "350Z", "370Z", "240SX", "180SX", "AE86", "GR86", "BRZ", "MX5",
            "ND", "NA", "NB", "NC", "FD3S", "FC3S", "JZ", "2JZ", "RB26", "LS", "LT", "VW",
            "GMC", "RAM", "KTM", "YZF", "CBR", "GSX", "GSXR", "H2", "H2R", "ZX10R", "ZX6R",
            "R1", "R6", "S1000RR", "MT07", "MT09", "DUCATI", "APRILIA"
    ));

    // Built-in GTA V vehicles present in BOTH 1.61.1 and 1.73.0 (trailers, trains, Arena War, story/base variants)
    private static final String[] EXTRA_STOCK_VEHICLES_COMMON = {
        "trailers", "trailers2", "trailers3", "trailers4", "trailers5",
        "boattrailer", "boattrailer2", "boattrailer3", "docktrailer", "graintrailer",
        "raketrailer", "baletrailer", "tanker", "tanker2", "tr2", "tr3", "tr4", "trflat",
        "tvtrailer", "tvtrailer2", "trailerlarge", "trailersmall", "trailersmall2",
        "armytrailer", "armytrailer2", "armytanker", "freighttrailer", "proptrailer",
        "freight", "freightcar", "freightcar2", "freightcar3", "freightcont1", "freightcont2",
        "freightgrain", "metrotrain", "tankercar", "cablecar",
        "rcbandito", "minitank", "kosatka", "avenger2",
        "cerberus2", "cerberus3",
        "dune2", "dune4", "dune5", "emperor3",
        "monster3", "monster4", "monster5", "rancherxl2",
        "ruiner3", "sadler2", "scarab2", "scarab3", "slamvan4", "slamvan5", "slamvan6",
        "stockade3", "tornado4", "tornado6",
        "tractor3", "voltic2",
        "bruiser", "bruiser2", "bruiser3", "brutus", "brutus2", "brutus3",
        "deathbike", "deathbike2", "deathbike3", "dominator4", "dominator5", "dominator6",
        "impaler2", "impaler3", "impaler4", "imperator", "imperator2", "imperator3",
        "issi4", "issi5", "issi6", "sasquatch", "sasquatch2", "sasquatch3",
        "zr380", "zr3802", "zr3803", "mesa2", "mesa3", "jb7002",
        "conada", "jb700", "dilettante2", "blista2", "blista3",
        "buffalo3", "dominator2", "gauntlet2", "stalion", "stalion2", "dukes2", "dukes3",
        "marshall", "dodo", "submersible2", "blimp2", "blimp3",
        "asea2", "bestiagts", "burrito5", "jester3", "khamelion", "lurcher",
        "raptor", "rrocket", "ruston", "seminole2", "streiter", "verlierer2",
        "taxi", "airtug", "caddy", "caddy2", "caddy3", "docktug", "mower", "ripley",
        "scrap", "towtruck", "towtruck2", "tractor", "tractor2", "utillitruck",
        "utillitruck2", "utillitruck3", "bmx", "cruiser", "fixter", "scorcher",
        "tribike", "tribike2", "tribike3", "formula", "formula2", "openwheel1", "openwheel2",
        "ignus2", "cyclone2", "s95", "arbitergt", "astron2"
    };

    // Additional built-in GTAO variants ONLY in 1.73.0 (never block on 1.61.1 so backport DLC car mods are detected!)
    private static final String[] EXTRA_STOCK_VEHICLES_173 = {
        "avenger3", "avenger4", "boxville6", "brickade2", "cargoplane2",
        "journey2", "manchez3", "mule5", "phantom4", "speedo5", "stockade4",
        "surfer3", "titan2", "towtruck3", "towtruck4", "seasparrow3",
        "police5", "polgauntlet", "polimpaler5", "polimpaler6", "poldominator10",
        "poldorado", "polgreenwood", "polcaracara", "polcoquette4", "polfaction2",
        "polterminus", "policet3", "polbuffalo", "polbuffalo6",
        "dominator9", "dominator10", "baller8", "cavalcade3", "dorado", "fr36",
        "impaler5", "impaler6", "vivanite", "aleutian", "asterope2", "benson2",
        "turismo3", "vigero3", "terminus", "coquette5", "coquette6", "niobe",
        "paragon3", "envisage", "eurosx32", "pipistrello", "castigator", "vorschlaghammer",
        "yosemite1500", "pizza", "driftcypher", "driftnebula", "driftsentinel",
        "driftvorschlag", "driftfuto", "driftjester", "driftremus", "drifttampa",
        "driftyosemite", "driftzr350", "driftfr36", "drifteuros", "driftcheburek",
        "driftfuto2", "driftjester3", "banshee3", "chavosv6", "firebolt", "jester5",
        "duster2", "cargobob5", "uranus", "taco2", "hardy", "minimus", "sentinel5",
        "suzume", "tampa4", "woodlander", "everon3", "maverick2", "flatbed2", "cheetah3",
        "rapidgt4", "l35", "monstrociti", "ratel", "stinger2", "stingertt", "coureur",
        "buffalo5", "clique2", "brigham", "gauntlet6", "streamer216", "raiju", "conada2",
        "inductor", "inductor2", "issi8", "panthere", "r300", "tahomacoupe", "tulip2",
        "broadway", "eudora", "everon2", "boor", "virtue", "powersurge", "entity3",
        "pizzaboy", "tahoma", "velenogt", "lrcgt", "horus", "fmj2", "luiva", "xtreme",
        "cartuccia", "driftcoquette", "driftelegy", "driftrt3000", "astrale", "gt750", "itali2",
        "driftdominator8", "driftdominator9", "driftdominator10", "driftgauntlet4", "driftsentinel2",
        "merula", "sentinel6", "driftchavosv6", "drifthardy", "warden", "estride", "caracara3",
        "driftl352", "l352", "polignus", "policeb2", "vivanite2", "youga5", "laufer",
        "driftkeitora", "keitora"
    };

    public static final class AddOnCar {
        public final String displayName;
        public final String modelCode;
        public final String sourcePack;
        public final boolean fromFallback;

        AddOnCar(String displayName, String modelCode, String sourcePack, boolean fromFallback) {
            this.displayName = displayName;
            this.modelCode = modelCode;
            this.sourcePack = sourcePack;
            this.fromFallback = fromFallback;
        }
    }

    public interface ScanCallback {
        void onScanComplete(List<AddOnCar> cars);
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService SCAN_EXEC = createScannerExecutor();

    private static ExecutorService createScannerExecutor() {
        ThreadPoolExecutor exec = new ThreadPoolExecutor(
                1, 1, 30L, TimeUnit.SECONDS, new LinkedBlockingQueue<Runnable>(),
                new ThreadFactory() {
                    @Override
                    public Thread newThread(Runnable r) {
                        Thread t = new Thread(r, "d4-carmod-scan");
                        t.setDaemon(true);
                        t.setPriority(Thread.NORM_PRIORITY - 1);
                        return t;
                    }
                });
        exec.allowCoreThreadTimeOut(true);
        return exec;
    }

    private static final Object SCAN_LOCK = new Object();
    private static volatile Set<String> sStockVehicleSet161 = null;
    private static volatile Set<String> sStockVehicleSet173 = null;
    private static volatile String sLastSignature = null;
    private static volatile long sLastSigCheckMs = 0L;
    private static volatile List<AddOnCar> sCachedCars = null;
    private static volatile boolean sScanning = false;
    private static volatile boolean sPendingForceRescan = false;
    private static final List<ScanCallback> sPendingCallbacks = new ArrayList<>();

    private CarAddOnScanner() {}

    public static void clearPendingCallbacks() {
        synchronized (SCAN_LOCK) {
            sPendingCallbacks.clear();
        }
    }

    public static List<AddOnCar> getCachedCars() {
        List<AddOnCar> cached = sCachedCars;
        return cached != null ? cached : Collections.<AddOnCar>emptyList();
    }

    public static boolean hasScannedOnce() {
        return sCachedCars != null;
    }

    public static boolean isScanning() {
        return sScanning;
    }

    private static void dispatchCallbacksOnMain(final List<ScanCallback> cbs, final List<AddOnCar> res) {
        if (cbs == null || cbs.isEmpty()) return;
        MAIN.post(new Runnable() {
            @Override public void run() {
                for (int i = 0; i < cbs.size(); i++) {
                    try { cbs.get(i).onScanComplete(res); } catch (Throwable ignored) {}
                }
            }
        });
    }

    /**
     * Triggers an async background scan (or 3s TTL signature check if cached) and invokes
     * callback on the main thread when fresh results are ready.
     */
    public static void scanAsync(Context ctx, final boolean forceRescan, final ScanCallback cb) {
        if (ctx == null) return;
        final Context appCtx = ctx.getApplicationContext();

        final boolean runSigCheckOnly;
        synchronized (SCAN_LOCK) {
            if (cb != null && !sPendingCallbacks.contains(cb)) {
                sPendingCallbacks.add(cb);
            }
            if (sScanning) {
                if (forceRescan) sPendingForceRescan = true;
                return;
            }
            if (!forceRescan && sCachedCars != null) {
                long now = SystemClock.uptimeMillis();
                if ((now - sLastSigCheckMs) < WeaponAddOnScanner.SIG_RECHECK_TTL_MS) {
                    sPendingCallbacks.clear();
                    return;
                }
                sScanning = true;
                runSigCheckOnly = true;
            } else {
                sScanning = true;
                sPendingForceRescan = false;
                runSigCheckOnly = false;
            }
        }

        if (runSigCheckOnly) {
            SCAN_EXEC.execute(new Runnable() {
                @Override
                public void run() {
                    List<AddOnCar> updated = null;
                    try {
                        WeaponAddOnScanner.ManifestInfo mi = WeaponAddOnScanner.readManifestInfo(appCtx);
                        String sig = WeaponAddOnScanner.computeQuickSignature(appCtx, mi);
                        sLastSigCheckMs = SystemClock.uptimeMillis();
                        if (!sig.equals(sLastSignature)) {
                            updated = scanAllAddOnCars(appCtx, mi);
                            sCachedCars = updated;
                            sLastSignature = sig;
                        }
                    } catch (Throwable ignored) {
                    }
                    boolean relaunchForce;
                    List<ScanCallback> cbs = null;
                    synchronized (SCAN_LOCK) {
                        relaunchForce = sPendingForceRescan;
                        if (relaunchForce) {
                            sPendingForceRescan = false;
                        } else {
                            sScanning = false;
                            if (!sPendingCallbacks.isEmpty()) {
                                cbs = new ArrayList<>(sPendingCallbacks);
                                sPendingCallbacks.clear();
                            }
                        }
                    }
                    if (relaunchForce) {
                        runFullScanWorker(appCtx);
                        return;
                    }
                    if (updated != null && cbs != null) {
                        dispatchCallbacksOnMain(cbs, updated);
                    }
                }
            });
            return;
        }

        runFullScanWorker(appCtx);
    }

    private static void runFullScanWorker(final Context appCtx) {
        SCAN_EXEC.execute(new Runnable() {
            @Override
            public void run() {
                while (true) {
                    List<AddOnCar> found = Collections.emptyList();
                    String sig = "";
                    try {
                        WeaponAddOnScanner.ManifestInfo mi = WeaponAddOnScanner.readManifestInfo(appCtx);
                        sig = WeaponAddOnScanner.computeQuickSignature(appCtx, mi);
                        found = scanAllAddOnCars(appCtx, mi);
                    } catch (Throwable ignored) {
                    }
                    sCachedCars = found;
                    sLastSignature = sig;
                    sLastSigCheckMs = SystemClock.uptimeMillis();

                    List<ScanCallback> cbs = null;
                    synchronized (SCAN_LOCK) {
                        if (sPendingForceRescan) {
                            sPendingForceRescan = false;
                            continue;
                        }
                        sScanning = false;
                        if (!sPendingCallbacks.isEmpty()) {
                            cbs = new ArrayList<>(sPendingCallbacks);
                            sPendingCallbacks.clear();
                        }
                    }
                    if (cbs != null) {
                        dispatchCallbacksOnMain(cbs, found);
                    }
                    return;
                }
            }
        });
    }

    /**
     * Authoritative O(1) check whether a vehicle model code belongs to stock GTA V for the
     * active data version (1.61.1 vs 1.73.0) or unmistakable non-vehicle engine assets.
     * Deliberately NEVER blocks valid add-on car prefixes like p_911, v_class, w_211,
     * ch_charger, sf_90, xm_bmw, cs_m4, or mp_4_12c!
     */
    public static boolean isStockVehicleCode(String code) {
        if (code == null || code.isEmpty()) return true;
        String lo = code.trim().toLowerCase(Locale.ROOT);
        if (lo.length() < 2 || lo.length() > 48) return true;
        if (getStockVehicleSet().contains(lo)) return true;

        // Guard ONLY against unmistakable non-vehicle engine asset prefixes
        if (lo.startsWith("weapon_") || lo.startsWith("gadget_")
                || lo.startsWith("w_ar_") || lo.startsWith("w_pi_") || lo.startsWith("w_sr_")
                || lo.startsWith("w_sg_") || lo.startsWith("w_sb_") || lo.startsWith("w_mg_")
                || lo.startsWith("w_me_") || lo.startsWith("w_lr_") || lo.startsWith("w_ex_")
                || lo.startsWith("w_am_") || lo.startsWith("w_at_")
                || lo.startsWith("csb_")
                || lo.startsWith("a_c_") || lo.startsWith("a_f_") || lo.startsWith("a_m_")
                || lo.startsWith("g_f_") || lo.startsWith("g_m_") || lo.startsWith("s_f_")
                || lo.startsWith("s_m_") || lo.startsWith("u_f_") || lo.startsWith("u_m_")
                || lo.startsWith("mp_f_") || lo.startsWith("mp_m_") || lo.startsWith("mp_g_")
                || lo.startsWith("mp_s_") || lo.startsWith("prop_") || lo.startsWith("hei_prop_")
                || lo.startsWith("apa_mp_") || lo.startsWith("xm_prop_") || lo.startsWith("ch_prop_")
                || lo.startsWith("sf_prop_")
                || lo.startsWith("v_res_") || lo.startsWith("v_ind_") || lo.startsWith("v_ilev_")
                || lo.startsWith("v_ret_") || lo.startsWith("v_corp_") || lo.startsWith("v_med_")
                || lo.startsWith("v_serv_") || lo.startsWith("v_club_") || lo.startsWith("v_misc_")) {
            return true;
        }
        return false;
    }

    /**
     * Heuristic noise filter applied ONLY to unconfirmed single-.yft fallback names
     * (never applied to authoritative vehicles.meta <modelName> or _hi.yft-paired vehicles).
     */
    private static boolean isFallbackNoiseName(String lo) {
        if (lo == null || lo.length() < 2) return true;
        if (lo.endsWith("_hi") || lo.endsWith("+hi") || lo.endsWith("_l1") || lo.endsWith("_l2")
                || lo.endsWith("_l3") || lo.endsWith("_lod") || lo.endsWith("_mods")
                || lo.endsWith("_bumper") || lo.endsWith("_hood") || lo.endsWith("_bonnet")
                || lo.endsWith("_spoiler") || lo.endsWith("_exhaust") || lo.endsWith("_skirt")
                || lo.endsWith("_roof") || lo.endsWith("_wing") || lo.endsWith("_grille")
                || lo.endsWith("_wheel") || lo.endsWith("_door") || lo.endsWith("_seat")
                || lo.endsWith("_chassis") || lo.endsWith("_rollcage") || lo.endsWith("_livery")) {
            return true;
        }
        return TUNING_PART_SUFFIX.matcher(lo).matches();
    }

    private static Set<String> getStockVehicleSet() {
        boolean v173 = GameVersionDetector.is173Cached();
        Set<String> cached = v173 ? sStockVehicleSet173 : sStockVehicleSet161;
        if (cached != null) return cached;
        HashSet<String> set = new HashSet<>(1200);
        try {
            String[] cats = DualVehicleCatalog.getUnfilteredCategories(v173);
            if (cats != null) {
                for (String cat : cats) {
                    if (cat == null) continue;
                    int pipe = cat.indexOf('|');
                    if (pipe < 0 || pipe + 1 >= cat.length()) continue;
                    String[] items = cat.substring(pipe + 1).split(",");
                    for (String item : items) {
                        int colon = item.lastIndexOf(':');
                        if (colon > 0 && colon + 1 < item.length()) {
                            String model = item.substring(colon + 1).trim().toLowerCase(Locale.ROOT);
                            if (!model.isEmpty()) set.add(model);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        for (String extra : EXTRA_STOCK_VEHICLES_COMMON) {
            set.add(extra);
        }
        if (v173) {
            for (String extra : EXTRA_STOCK_VEHICLES_173) {
                set.add(extra);
            }
            sStockVehicleSet173 = set;
        } else {
            sStockVehicleSet161 = set;
        }
        return set;
    }

    /**
     * Formats a raw GTA V vehicle spawn code (and optional make/gameName from vehicles.meta)
     * into a clean, readable display name.
     */
    public static String formatDisplayName(String modelCode, String makeName, String gameName) {
        String make = cleanMetaLabel(makeName);
        String game = cleanMetaLabel(gameName);
        String base = !game.isEmpty() ? game : (modelCode != null ? modelCode.trim() : "");

        String formattedBase = formatTokenSequence(base);
        if (!make.isEmpty()) {
            String formattedMake = formatTokenSequence(make);
            if (!formattedMake.isEmpty()
                    && !formattedBase.toLowerCase(Locale.ROOT).startsWith(formattedMake.toLowerCase(Locale.ROOT))) {
                return formattedMake + " " + formattedBase;
            }
        }
        return !formattedBase.isEmpty() ? formattedBase : (modelCode != null ? modelCode.trim() : "");
    }

    private static String cleanMetaLabel(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        if (s.isEmpty() || s.length() > 40) return "";
        String up = s.toUpperCase(Locale.ROOT);
        if (up.equals("NULL") || up.equals("NONE") || up.equals("DEFAULT") || up.equals("CAR")
                || up.equals("VEHICLE") || up.equals("TEST") || up.startsWith("0X")
                || up.startsWith("GXT_") || up.startsWith("HASH_")) {
            return "";
        }
        // Ignore pure numeric hash strings
        boolean allDigits = true;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c < '0' || c > '9') { allDigits = false; break; }
        }
        if (allDigits) return "";
        return s;
    }

    private static String formatTokenSequence(String raw) {
        if (raw == null) return "";
        String s = raw.trim();
        if (s.isEmpty()) return "";
        String[] parts = s.replace('-', '_').replace(' ', '_').split("_+");
        StringBuilder sb = new StringBuilder(s.length() + 4);
        for (String p : parts) {
            if (p.isEmpty()) continue;
            if (sb.length() > 0) sb.append(' ');
            String pu = p.toUpperCase(Locale.ROOT);
            if (UPPER_CAR_TOKENS.contains(pu) || (pu.length() <= 6 && hasDigit(pu))) {
                sb.append(pu);
            } else {
                sb.append(Character.toUpperCase(p.charAt(0)));
                if (p.length() > 1) {
                    sb.append(p.substring(1).toLowerCase(Locale.ROOT));
                }
            }
        }
        return sb.toString();
    }

    private static boolean hasDigit(String s) {
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c >= '0' && c <= '9') return true;
        }
        return false;
    }

    // -------------------------------------------------------------------------
    // Core Scan Pipeline
    // -------------------------------------------------------------------------

    private static List<AddOnCar> scanAllAddOnCars(Context ctx, WeaponAddOnScanner.ManifestInfo mi) {
        if (ctx != null && OpenIVModSync.isOpenIvDisabled(ctx)) {
            return new ArrayList<>(0);
        }
        // key = lowercase modelCode -> AddOnCar (deduplicated across packs/roots)
        LinkedHashMap<String, AddOnCar> found = new LinkedHashMap<>();
        Set<String> scannedRpfPaths = new HashSet<>();

        List<File> gameRoots = WeaponAddOnScanner.collectGameRoots(ctx, mi);
        List<File> modsDirs = WeaponAddOnScanner.collectModsDirs(ctx, gameRoots);

        // 1 & 2. Scan all custom dlc.rpf packs (1-level & 2-level dlcpacks, mods/ overrides, manifest.json)
        for (WeaponAddOnScanner.DlcPackCandidate cand : WeaponAddOnScanner.collectAllDlcPacks(ctx, gameRoots, modsDirs, mi)) {
            String canon = WeaponAddOnScanner.canonicalPath(cand.dlcRpf);
            if (!scannedRpfPaths.add(canon)) continue;
            inspectVehicleRpf(ctx, cand.dlcRpf, cand.packName, false, found);
        }

        // 3. Scan modded mods/update/update2.rpf & update.rpf ONLY (never touches stock update*.rpf)
        for (File updRpf : WeaponAddOnScanner.collectModdedUpdateRpfs(modsDirs)) {
            String canon = WeaponAddOnScanner.canonicalPath(updRpf);
            if (scannedRpfPaths.add(canon)) {
                inspectVehicleRpf(ctx, updRpf, updRpf.getName(), true, found);
            }
        }

        // 4. Scan loose *vehicle*.meta / *vehicle*.xml files inside mods/ directories (depth <= 5)
        for (File md : modsDirs) {
            scanLooseVehicleMetas(md, md.getName(), 0, found);
        }

        List<AddOnCar> out = new ArrayList<>(found.values());
        Collections.sort(out, new Comparator<AddOnCar>() {
            @Override
            public int compare(AddOnCar a, AddOnCar b) {
                return a.displayName.compareToIgnoreCase(b.displayName);
            }
        });
        return out;
    }

    private static void scanLooseVehicleMetas(File dir, String packHint, int depth, Map<String, AddOnCar> out) {
        if (dir == null || !dir.isDirectory() || depth > 5) return;
        File[] kids = dir.listFiles();
        if (kids == null) return;
        for (File f : kids) {
            if (f == null) continue;
            String name = f.getName();
            String lower = name.toLowerCase(Locale.ROOT);
            if (f.isDirectory()) {
                if (lower.equals("dlcpacks")) continue;
                String nextHint = (depth == 0) ? name : packHint;
                scanLooseVehicleMetas(f, nextHint, depth + 1, out);
            } else if (f.isFile() && f.length() > 16
                    && f.length() <= WeaponAddOnScanner.MAX_XML_BYTES
                    && isVehicleMetaFilename(lower)) {
                byte[] raw = WeaponAddOnScanner.readSmallBytes(f, WeaponAddOnScanner.MAX_XML_BYTES);
                if (raw != null) {
                    // Loose non-RPF .meta files are heuristic until live-verified by the game engine
                    extractCarsFromMetaBytes(raw, packHint, true, out);
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // RPF7 TOC & Vehicle Metadata Inspection (OPEN + NG TFIT2 + AES + content.xml + Fallbacks)
    // -------------------------------------------------------------------------

    private static final class PackScanState {
        final String packName;
        final boolean isUpdateRpf;
        Set<String> contentVehMetaTargets;
        Set<String> contentVarMetaTargets;
        boolean hasVehicleMetaSignal;
        boolean hasPedOrWeaponOnlySignal;
        final LinkedHashSet<String> xmlAdded = new LinkedHashSet<>();
        final LinkedHashSet<String> variationModels = new LinkedHashSet<>();
        final LinkedHashSet<String> allYftStems = new LinkedHashSet<>();
        final LinkedHashSet<String> hiYftStems = new LinkedHashSet<>();
        final LinkedHashSet<String> vehRpfYftStems = new LinkedHashSet<>();
        final HashSet<String> psoTokens = new HashSet<>();

        PackScanState(String packName, boolean isUpdateRpf) {
            this.packName = packName;
            this.isUpdateRpf = isUpdateRpf;
        }
    }

    static void inspectVehicleRpf(Context ctx, File rpfFile, String packName, boolean isUpdateRpf,
                                  Map<String, AddOnCar> out) {
        PackScanState ps = new PackScanState(packName, isUpdateRpf);
        try (RandomAccessFile raf = new RandomAccessFile(rpfFile, "r")) {
            long fileLen = raf.length();
            parseRpfToc(ctx, raf, 0L, fileLen, rpfFile.getName(), ps, false, false, 0, out);
        } catch (Throwable ignored) {}

        if (isUpdateRpf) return;

        // Fallback 1 (100% authoritative vehicle signature): <model>.yft + <model>_hi.yft pair anywhere in dlc.rpf!
        for (String stem : ps.hiYftStems) {
            if (ps.allYftStems.contains(stem) && !out.containsKey(stem)) {
                addCandidateCar(stem, "", "", packName, false, out);
            }
        }

        // Fallback 2: carvariations.meta <modelName> entries (heuristic: some packs bundle unused
        // template entries, so mark fromFallback=true — kept if live-mounted, dropped if phantom)
        for (String model : ps.variationModels) {
            if (!out.containsKey(model)) {
                addCandidateCar(model, "", "", packName, true, out);
            }
        }

        // Fallback 3: Binary PSO/RBF vehicles.meta ASCII strings intersected with actual .yft models in this pack
        if (!ps.psoTokens.isEmpty() && !ps.allYftStems.isEmpty()) {
            for (String stem : ps.allYftStems) {
                if (ps.psoTokens.contains(stem) && !out.containsKey(stem) && !isFallbackNoiseName(stem)) {
                    addCandidateCar(stem, "", "", packName, false, out);
                }
            }
        }

        // Fallback 4: Single-.yft models inside vehicles*.rpf / vehicles/ dir / stream.rpf (when no ped/weapon conflict)
        if (!ps.vehRpfYftStems.isEmpty() && (!ps.hasPedOrWeaponOnlySignal || ps.hasVehicleMetaSignal)) {
            for (String stem : ps.vehRpfYftStems) {
                if (!out.containsKey(stem) && !isFallbackNoiseName(stem)) {
                    addCandidateCar(stem, "", "", packName, true, out);
                }
            }
        }
    }

    private static boolean parseRpfToc(
            Context ctx,
            RandomAccessFile raf,
            long rpfBase,
            long rpfLen,
            String rpfName,
            PackScanState ps,
            boolean inVehiclesRpf,
            boolean inVehiclesDir,
            int depth,
            Map<String, AddOnCar> out) {
        if (depth > 5 || rpfBase < 0 || rpfLen < 32) return false;
        try {
            byte[] hdr = new byte[16];
            raf.seek(rpfBase);
            if (WeaponAddOnScanner.readFully(raf, hdr, 0, 16) < 16) return false;
            int magic = WeaponAddOnScanner.readLeInt(hdr, 0);
            int entryCount = WeaponAddOnScanner.readLeInt(hdr, 4);
            int namesLen = WeaponAddOnScanner.readLeInt(hdr, 8);
            int enc = WeaponAddOnScanner.readLeInt(hdr, 12);

            if (magic != WeaponAddOnScanner.MAGIC_RPF7
                    || entryCount < 1 || entryCount > WeaponAddOnScanner.MAX_RPF_ENTRIES
                    || namesLen < 1 || namesLen > WeaponAddOnScanner.MAX_RPF_NAMES) {
                return false;
            }
            if (!WeaponAddOnScanner.isSupportedEncryption(enc)) return false;

            long tocBytes = (long) entryCount * 16L;
            if (16L + tocBytes + namesLen > rpfLen) return false;

            byte[] entries = new byte[(int) tocBytes];
            byte[] names = new byte[namesLen];
            if (WeaponAddOnScanner.readFully(raf, entries, 0, entries.length) < entries.length) return false;
            if (WeaponAddOnScanner.readFully(raf, names, 0, names.length) < names.length) return false;

            int encMode = WeaponAddOnScanner.decryptRpfTocTables(ctx, enc, entries, names, rpfName, (int) rpfLen);
            if (encMode < 0) return false;

            int nameShift = 0;
            while ((namesLen >>> nameShift) > 0x10000 && nameShift < 8) {
                nameShift++;
            }

            // Pass 1 (in-memory TOC): extract declared VEHICLE_METADATA_FILE & VEHICLE_VARIATION_FILE from content.xml
            if (!ps.isUpdateRpf && depth == 0) {
                List<String> xmls = collectContentXmlTexts(ctx, raf, rpfBase, rpfLen, entries, names,
                        entryCount, nameShift, encMode);
                Set<String> vTargets = null;
                Set<String> varTargets = null;
                for (int xi = 0; xi < xmls.size(); xi++) {
                    vTargets = WeaponAddOnScanner.parseContentXmlFileTargets(xmls.get(xi), vTargets,
                            "VEHICLE_METADATA_FILE");
                    varTargets = WeaponAddOnScanner.parseContentXmlFileTargets(xmls.get(xi), varTargets,
                            "VEHICLE_VARIATION_FILE");
                }
                if (vTargets != null && !vTargets.isEmpty()) {
                    ps.contentVehMetaTargets = vTargets;
                    ps.hasVehicleMetaSignal = true;
                }
                if (varTargets != null && !varTargets.isEmpty()) {
                    ps.contentVarMetaTargets = varTargets;
                    ps.hasVehicleMetaSignal = true;
                }
            }

            boolean[] visited = new boolean[entryCount];
            walkDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, 0,
                    ps, encMode, inVehiclesRpf, inVehiclesDir, depth, visited, out);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /** Reads/decodes every root/1-level content.xml once so both target types share one pass. */
    private static List<String> collectContentXmlTexts(
            Context ctx, RandomAccessFile raf, long rpfBase, long rpfLen,
            byte[] entries, byte[] names, int entryCount, int nameShift, int parentEncMode) {
        List<String> res = new ArrayList<>(2);
        try {
            int rootFirst = WeaponAddOnScanner.readLeInt(entries, 8);
            int rootCount = WeaponAddOnScanner.readLeInt(entries, 12);
            if (rootFirst < 0 || rootCount <= 0 || rootFirst + rootCount > entryCount) return res;
            for (int c = rootFirst; c < rootFirst + rootCount; c++) {
                int co = c * 16;
                int cw1 = WeaponAddOnScanner.readLeInt(entries, co + 4);
                if (cw1 == WeaponAddOnScanner.DIR_MARKER) {
                    int sf = WeaponAddOnScanner.readLeInt(entries, co + 8);
                    int sc = WeaponAddOnScanner.readLeInt(entries, co + 12);
                    if (sf >= 0 && sc > 0 && sf + sc <= entryCount) {
                        for (int k = sf; k < sf + sc; k++) {
                            addContentXmlText(ctx, raf, rpfBase, rpfLen, entries, names, nameShift, parentEncMode, k, res);
                        }
                    }
                    continue;
                }
                addContentXmlText(ctx, raf, rpfBase, rpfLen, entries, names, nameShift, parentEncMode, c, res);
            }
        } catch (Throwable ignored) {}
        return res;
    }

    private static void addContentXmlText(
            Context ctx, RandomAccessFile raf, long rpfBase, long rpfLen,
            byte[] entries, byte[] names, int nameShift, int parentEncMode, int idx, List<String> res) {
        int co = idx * 16;
        int cw0 = WeaponAddOnScanner.readLeInt(entries, co);
        int cw1 = WeaponAddOnScanner.readLeInt(entries, co + 4);
        if (cw1 == WeaponAddOnScanner.DIR_MARKER || cw1 < 0) return;
        int nameOff = (cw0 & 0xFFFF) << nameShift;
        String leaf = WeaponAddOnScanner.readCString(names, nameOff);
        if (!"content.xml".equalsIgnoreCase(leaf)) return;
        int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
        long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
        int uncompSz = WeaponAddOnScanner.readLeInt(entries, co + 8);
        boolean encrypted = (WeaponAddOnScanner.readLeInt(entries, co + 12) != 0);
        byte[] plain = WeaponAddOnScanner.readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                rpfBase + rpfLen, parentEncMode, encrypted, leaf);
        String xml = WeaponAddOnScanner.decodePlainXml(plain);
        if (xml != null && !xml.isEmpty()) res.add(xml);
    }

    private static void walkDir(
            Context ctx,
            RandomAccessFile raf,
            long rpfBase,
            long rpfLen,
            byte[] entries,
            byte[] names,
            int entryCount,
            int nameShift,
            int idx,
            PackScanState ps,
            int parentEncMode,
            boolean inVehiclesRpf,
            boolean inVehiclesDir,
            int depth,
            boolean[] visited,
            Map<String, AddOnCar> out) {
        if (idx < 0 || idx >= entryCount || visited[idx]) return;
        visited[idx] = true;

        int off = idx * 16;
        int w1 = WeaponAddOnScanner.readLeInt(entries, off + 4);
        int w2 = WeaponAddOnScanner.readLeInt(entries, off + 8);
        int w3 = WeaponAddOnScanner.readLeInt(entries, off + 12);
        if (w1 != WeaponAddOnScanner.DIR_MARKER) return;

        int first = w2;
        int count = w3;
        if (first < 0 || count <= 0 || first + count > entryCount) return;

        for (int c = first; c < first + count; c++) {
            int co = c * 16;
            int cw0 = WeaponAddOnScanner.readLeInt(entries, co);
            int cw1 = WeaponAddOnScanner.readLeInt(entries, co + 4);
            int cw2 = WeaponAddOnScanner.readLeInt(entries, co + 8);
            int cw3 = WeaponAddOnScanner.readLeInt(entries, co + 12);

            if (cw1 == WeaponAddOnScanner.DIR_MARKER) {
                int dirNameOff = (cw0 & 0xFFFF) << nameShift;
                String subDirName = WeaponAddOnScanner.readCString(names, dirNameOff).toLowerCase(Locale.ROOT);
                if (ps.isUpdateRpf && PedDlcSupport.isStockDlcPackName(subDirName)) {
                    continue;
                }
                if (subDirName.contains("vehiclemods") || subDirName.equals("vehmods") || subDirName.endsWith("_mods")) {
                    continue;
                }
                boolean nextInVehDir = inVehiclesDir || subDirName.equals("vehicles")
                        || subDirName.equals("vehicle") || subDirName.equals("veh");
                walkDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, c,
                        ps, parentEncMode, inVehiclesRpf, nextInVehDir, depth, visited, out);
                continue;
            }

            int nameOff = (cw0 & 0xFFFF) << nameShift;
            String leaf = WeaponAddOnScanner.readCString(names, nameOff);
            if (leaf.isEmpty()) continue;
            String leafLower = leaf.toLowerCase(Locale.ROOT);

            // Resource entry (bit 31 of cw1 set): track .yft & _hi.yft vehicle pairs
            if (cw1 < 0) {
                if (!ps.isUpdateRpf && leafLower.endsWith(".yft")) {
                    String stem = leafLower.substring(0, leafLower.length() - 4);
                    if (stem.endsWith("_hi") || stem.endsWith("+hi")) {
                        String base = stem.substring(0, stem.length() - 3);
                        if (WeaponAddOnScanner.isValidIdentifier(base) && !isStockVehicleCode(base)) {
                            ps.hiYftStems.add(base);
                        }
                    } else if (WeaponAddOnScanner.isValidIdentifier(stem) && !isStockVehicleCode(stem)) {
                        ps.allYftStems.add(stem);
                        if (inVehiclesRpf || inVehiclesDir) {
                            ps.vehRpfYftStems.add(stem);
                        }
                    }
                }
                continue;
            }

            int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
            long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
            int uncompSz = cw2;
            boolean encrypted = (cw3 != 0);

            if (leafLower.endsWith(".rpf")) {
                if (ps.isUpdateRpf) continue;
                if (shouldSkipNestedRpfForCarScan(leafLower)) {
                    continue;
                }
                long uncompU = uncompSz & 0xFFFFFFFFL;
                long compU = compSz & 0xFFFFFFFFL;
                long childLen = (uncompU > 32L) ? uncompU : compU;
                boolean isStored = (compSz == 0 || compSz == uncompSz);
                if (!encrypted && isStored && childLen > 32L && dataOff + childLen <= rpfBase + rpfLen) {
                    boolean childIsVehRpf = inVehiclesRpf || inVehiclesDir || isVehiclesModelRpfName(leafLower);
                    parseRpfToc(ctx, raf, dataOff, childLen, leaf, ps, childIsVehRpf, inVehiclesDir, depth + 1, out);
                }
                continue;
            }

            if (!ps.isUpdateRpf) {
                if (leafLower.equals("peds.meta") || leafLower.equals("weapons.meta")) {
                    ps.hasPedOrWeaponOnlySignal = true;
                } else if (leafLower.equals("handling.meta") || leafLower.equals("carcols.meta")) {
                    ps.hasVehicleMetaSignal = true;
                }
            }

            boolean declaredVehMeta = (ps.contentVehMetaTargets != null && ps.contentVehMetaTargets.contains(leafLower));
            boolean declaredVarMeta = (ps.contentVarMetaTargets != null && ps.contentVarMetaTargets.contains(leafLower));

            if (declaredVehMeta || isVehicleMetaFilename(leafLower)) {
                ps.hasVehicleMetaSignal = true;
                byte[] plain = WeaponAddOnScanner.readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                        rpfBase + rpfLen, parentEncMode, encrypted, leaf);
                if (plain != null) {
                    if (WeaponAddOnScanner.looksLikePso(plain)) {
                        if (!ps.isUpdateRpf) collectPsoAsciiTokens(plain, ps.psoTokens);
                    } else {
                        int before = out.size();
                        extractCarsFromMetaBytes(plain, ps.packName, out);
                        if (out.size() > before) ps.xmlAdded.add(leafLower);
                    }
                }
            } else if (!ps.isUpdateRpf && (declaredVarMeta || isCarVariationsFilename(leafLower))) {
                ps.hasVehicleMetaSignal = true;
                byte[] plain = WeaponAddOnScanner.readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                        rpfBase + rpfLen, parentEncMode, encrypted, leaf);
                if (plain != null) {
                    extractModelNamesFromVariations(plain, ps.variationModels);
                }
            }
        }
    }

    private static boolean shouldSkipNestedRpfForCarScan(String leafLower) {
        if (leafLower == null) return true;
        // Skip language packs (americandlc.rpf..spanishdlc.rpf), tuning mods, audio, anims, pure ped/weapon RPFs
        if (leafLower.endsWith("dlc.rpf") && !leafLower.equals("dlc.rpf")) return true;
        return leafLower.contains("vehiclemods")
                || leafLower.equals("vehmods.rpf")
                || leafLower.endsWith("_mods.rpf")
                || leafLower.equals("weapons.rpf")
                || leafLower.startsWith("weapon_")
                || leafLower.startsWith("weapons_")
                || leafLower.equals("peds.rpf")
                || leafLower.equals("streamedpeds.rpf")
                || leafLower.equals("componentpeds.rpf")
                || leafLower.contains("audio")
                || leafLower.contains("sfx")
                || leafLower.contains("radio")
                || leafLower.contains("anim");
    }

    private static boolean isVehiclesModelRpfName(String lower) {
        if (!lower.endsWith(".rpf")) return false;
        if (lower.contains("vehiclemods") || lower.endsWith("_mods.rpf")
                || lower.contains("wheel") || lower.contains("tuning")
                || lower.contains("weapon") || lower.contains("ped") || lower.contains("prop")) {
            return false;
        }
        return lower.equals("vehicles.rpf")
                || lower.equals("stream.rpf")
                || lower.contains("vehicle")
                || lower.contains("car");
    }

    private static boolean isCarVariationsFilename(String lower) {
        return lower.equals("carvariations.meta")
                || lower.startsWith("carvariations_")
                || lower.endsWith("_carvariations.meta")
                || (lower.contains("carvariation") && (lower.endsWith(".meta") || lower.endsWith(".xml")));
    }

    private static boolean isVehicleMetaFilename(String lower) {
        if (!lower.endsWith(".meta") && !lower.endsWith(".xml")) return false;
        if (lower.equals("content.xml") || lower.equals("setup2.xml")
                || lower.equals("dlclist.xml") || lower.equals("extratitleupdatedata.meta")) {
            return false;
        }
        if (lower.contains("layout") || lower.contains("variation") || lower.contains("carcols")
                || lower.contains("handling") || lower.contains("modelset") || lower.contains("weapon")
                || lower.contains("ped") || lower.contains("shop_vehicle") || lower.contains("audio")
                || lower.contains("vehicleai")) {
            return false;
        }
        return lower.equals("vehicles.meta")
                || lower.equals("vehicle.meta")
                || lower.equals("vehicles.xml")
                || lower.equals("vehicle.xml")
                || lower.startsWith("vehicles_")
                || lower.startsWith("vehicle_")
                || lower.endsWith("_vehicles.meta")
                || lower.endsWith("_vehicle.meta")
                || lower.endsWith("_vehicles.xml")
                || lower.endsWith("_vehicle.xml")
                || lower.contains("vehicle");
    }

    private static void collectPsoAsciiTokens(byte[] pso, Set<String> out) {
        if (pso == null || pso.length < 16 || pso.length > WeaponAddOnScanner.MAX_XML_BYTES) return;
        String ascii = new String(pso, StandardCharsets.ISO_8859_1);
        Matcher m = PSO_ASCII_TOKEN.matcher(ascii);
        while (m.find()) {
            String tok = m.group().toLowerCase(Locale.ROOT);
            if (tok.length() >= 2 && tok.length() <= 48) {
                out.add(tok);
            }
        }
    }

    private static void extractModelNamesFromVariations(byte[] plain, Set<String> out) {
        String xml = WeaponAddOnScanner.decodePlainXml(plain);
        if (xml == null || xml.length() < 16) return;
        if (xml.indexOf("<!--") >= 0) {
            xml = XML_COMMENT.matcher(xml).replaceAll("");
        }
        Matcher mn = MODEL_NAME_TAG.matcher(xml);
        while (mn.find()) {
            String model = mn.group(1).trim().toLowerCase(Locale.ROOT);
            if (model.length() >= 2 && model.length() <= 48
                    && WeaponAddOnScanner.isValidIdentifier(model)
                    && !isStockVehicleCode(model)
                    && !DualVehicleCatalog.isGen9StubCrashModel(model)) {
                out.add(model);
            }
        }
    }

    /**
     * Extracts Add-On vehicle spawn codes (+ optional make/gameName display titles) from plain XML
     * vehicles*.meta bytes (UTF-8 / UTF-16) while stripping XML comments, supporting multiple
     * <InitDatas> blocks (including attributes), and filtering out stock GTA V vehicles.
     */
    static void extractCarsFromMetaBytes(byte[] plain, String packName, Map<String, AddOnCar> out) {
        extractCarsFromMetaBytes(plain, packName, false, out);
    }

    static void extractCarsFromMetaBytes(byte[] plain, String packName, boolean fromFallback,
                                         Map<String, AddOnCar> out) {
        String xml = WeaponAddOnScanner.decodePlainXml(plain);
        if (xml == null || xml.length() < 16) return;
        if (xml.indexOf("<!--") >= 0) {
            xml = XML_COMMENT.matcher(xml).replaceAll("");
        }
        // Scope to ALL <InitDatas ...>...</InitDatas> blocks when present (supports merged multi-block files!)
        Matcher im = INIT_DATAS_BLOCK.matcher(xml);
        boolean matchedBlock = false;
        while (im.find()) {
            matchedBlock = true;
            extractCarsFromXmlScope(im.group(1), packName, fromFallback, out);
        }
        if (!matchedBlock) {
            extractCarsFromXmlScope(xml, packName, fromFallback, out);
        }
    }

    private static void extractCarsFromXmlScope(String xml, String packName, boolean fromFallback,
                                                Map<String, AddOnCar> out) {
        if (xml == null || xml.length() < 16) return;
        Matcher mn = MODEL_NAME_TAG.matcher(xml);
        while (mn.find()) {
            String model = mn.group(1).trim();
            // Look ahead inside the same <Item> block (bounded window <= 900 chars) for make & gameName
            int winStart = mn.end();
            int winEnd = Math.min(xml.length(), winStart + 900);
            int nextItem = WeaponAddOnScanner.indexOfIgnoreCase(xml, "</Item>", winStart, winEnd);
            if (nextItem > winStart && nextItem < winEnd) {
                winEnd = nextItem;
            }
            int nextModel = WeaponAddOnScanner.indexOfIgnoreCase(xml, "<modelName>", winStart, winEnd);
            if (nextModel > winStart && nextModel < winEnd) {
                winEnd = nextModel;
            }
            String snippet = xml.substring(winStart, winEnd);

            String gameName = "";
            Matcher gm = GAME_NAME_TAG.matcher(snippet);
            if (gm.find()) gameName = gm.group(1).trim();

            String makeName = "";
            Matcher mk = MAKE_NAME_TAG.matcher(snippet);
            if (mk.find()) makeName = mk.group(1).trim();

            addCandidateCar(model, makeName, gameName, packName, fromFallback, out);
        }
    }

    private static void addCandidateCar(String rawModel, String makeName, String gameName,
                                        String packName, boolean fromFallback, Map<String, AddOnCar> out) {
        if (rawModel == null) return;
        String model = rawModel.trim().toLowerCase(Locale.ROOT);
        if (model.length() < 2 || model.length() > 48) return;
        if (!WeaponAddOnScanner.isValidIdentifier(model)) return;
        if (isStockVehicleCode(model) || DualVehicleCatalog.isGen9StubCrashModel(model)) return;
        if (model.equals("null") || model.equals("none") || model.equals("default")) return;

        AddOnCar prev = out.get(model);
        if (prev == null || (prev.fromFallback && !fromFallback)) {
            String title = formatDisplayName(model, makeName, gameName);
            out.put(model, new AddOnCar(title, model, packName != null ? packName : "", fromFallback));
        }
    }
}
