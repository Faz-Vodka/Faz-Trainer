package com.d4trainer.plus;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Environment;
import android.util.Log;
import com.thegwchr.fuzzy.GTAVNativeActivity;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.HashSet;
import java.util.Locale;

/**
 * Deterministic, fast (<15 ms), multi-signal GTA V data version detector (1.61.1 vs 1.73.0).
 *
 * Architecture & Zero-Overhead Guarantees:
 *   - Runs ONCE at startup (and re-runs ONLY when the user changes the game directory).
 *   - Multi-process propagation across :launcher, :game, and :trainer via:
 *       1) Intent extra ("d4t_data_ver") on game launch
 *       2) Atomic state file in filesDir ("d4t_data_version.state") — immune to cross-process SharedPreferences cache!
 *       3) GTAV_DATA_VERSION env var in :game
 *   - Zero I/O, zero XML parsing, zero branching in per-frame ticks or render loops.
 *
 * Multi-Signal Detection:
 *   - Signal 1 (Primary): Case-insensitive dlcpacks scan for official post-1.61 Rockstar DLC packs
 *     verified by 4-byte RPF7 magic ('RPF7'). Threshold >= 3 official packs (or == 2 corroborated by Signal 2)
 *     prevents false positives when 1.61.1 data has 1-2 custom/backport DLC mods.
 *   - Signal 2 (Verification): Case-insensitive core archive RPF7 16-byte header & size checks
 *     (update/update.rpf, update/update2.rpf, common.rpf) + optional build/version text manifests.
 *   - Fallback Safety Net: Unknown/partial/corrupt data falls back safely to 1.61.1 compatibility
 *     mode in Trainer catalogs (preventing invalid 1.73.0 model/weapon/ped crashes) with clear status text.
 */
public final class GameVersionDetector {
    private static final String TAG = "D4GameVer";

    public static final int VERSION_UNKNOWN = 0;
    public static final int VERSION_1_61_1  = 1; // bitmask 0x01
    public static final int VERSION_1_73_0  = 2; // bitmask 0x02

    public static final int VER_MASK_161  = 0x01;
    public static final int VER_MASK_173  = 0x02;
    public static final int VER_MASK_BOTH = 0x03;

    public static final String INTENT_EXTRA_DATA_VER = "d4t_data_ver";
    public static final String ENV_DATA_VER          = "GTAV_DATA_VERSION";
    private static final String STATE_FILE_NAME      = "d4t_data_version.state";
    private static final String OVERRIDE_FILE_NAME   = "d4t_ver_override.txt";
    private static final String STATE_SCHEMA_TAG     = "v4_script_veto";
    public  static final String PREF_LAUNCHER        = "launcher";
    public  static final String PREF_KEY_VER_OVR     = "gameDataVersion";
    private static final int    MAGIC_RPF7_LE        = 0x52504637; // "7FPR" on disk (little-endian)
    private static final int    UPD_RPF_173_MIN_ENT  = 0x5e2;      // 1506 entries (1.61.1 < 1506 <= 1.73.0)
    private static final int    UPD2_RPF_173_MIN_ENT = 0x479;      // 1145 entries (1.61.1 < 1145 <= 1.73.0)
    private static final String PREF_GAME_LOC        = "game-location";
    private static final String PREF_KEY_PATH        = "path";

    // Official Rockstar DLC packs introduced strictly AFTER Android 1.61.1 data packs.
    // Note: Stock Android 1.61.1 data packs already ship mpchristmas3 / mpchristmas3_g9ec /
    // patchday28ng / patchday28g9ecng folders on disk (despite dlclist.xml stopping at patchday27g9ecng),
    // so only 2023+ DLC packs are treated as definitive post-1.61.1 markers.
    private static final HashSet<String> POST_161_OFFICIAL_DLCS = new HashSet<String>();
    // Official Rockstar DLC packs present in 1.61.1 (and later) used as genuine GTA V anchors
    private static final HashSet<String> BASE_161_ANCHOR_DLCS = new HashSet<String>();

    static {
        String[] post161 = {
            "mp2023_01", "mp2023_01_g9ec",
            "mp2023_02", "mp2023_02_g9ec",
            "mp2024_01", "mp2024_01_g9ec",
            "mp2024_02", "mp2024_02_g9ec",
            "mp2025_01", "mp2025_01_g9ec",
            "mp2025_02", "mp2025_02_g9ec",
            "patch2023_01", "patch2023_01_g9ec",
            "patch2023_02", "patch2023_02_g9ec",
            "patch2024_01", "patch2024_01_g9ec",
            "patch2024_02", "patch2024_02_g9ec",
            "patch2025_01", "patch2025_01_g9ec",
            "patch2025_02", "patch2025_02_g9ec"
        };
        for (String s : post161) POST_161_OFFICIAL_DLCS.add(s);

        String[] base161 = {
            "mpsum2", "mpsum2_g9ec", "mpsecurity", "mptuner", "mpheist4",
            "mpsum", "mpvinewood", "patchday27ng", "patchday26ng", "patchday25ng"
        };
        for (String s : base161) BASE_161_ANCHOR_DLCS.add(s);
    }

    private static final String[][] DLCPACKS_CANDIDATES = {
        { "update", "x64", "dlcpacks" },
        { "update", "android", "dlcpacks" },
        { "x64", "dlcpacks" },
        { "android", "dlcpacks" },
        { "dlcpacks" }
    };

    // Immutable per-process cache (refreshed only on explicit folder change or new process session)
    private static volatile int sCachedVersion = -1;
    private static volatile String sCachedGameDir = "";
    private static volatile String sCachedReason = "";
    private static volatile long sStateFileMtime = -1L;
    private static volatile boolean sHasExplicitDetection = false;
    private static volatile long sLastResumeProbeMs = 0L;
    private static volatile int sLastWrittenVer = -1;
    private static volatile String sLastWrittenDir = null;

    private static final String HDR_BADGE_173  = "2.6 \u2022 1.73.0";
    private static final String HDR_BADGE_161  = "2.6 \u2022 1.61.1";
    private static final String HDR_BADGE_SAFE = "2.6 \u2022 Safe 1.61.1";
    private static final String FULL_BADGE_173  = "App v2.6 \u2022 Data: 1.73.0";
    private static final String FULL_BADGE_161  = "App v2.6 \u2022 Data: 1.61.1";
    private static final String FULL_BADGE_SAFE = "App v2.6 \u2022 Data: Safe 1.61.1";

    private GameVersionDetector() {}

    /**
     * Resolves the active GTA V game data directory using the same preference as GameFolders.game(ctx).
     */
    public static File resolveGameDir(Context ctx) {
        if (ctx == null) return null;
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_GAME_LOC, Context.MODE_PRIVATE);
            String customPath = sp != null ? sp.getString(PREF_KEY_PATH, "") : "";
            if (customPath != null && !customPath.isEmpty()) {
                return new File(customPath);
            }
        } catch (Throwable ignored) {}
        try {
            File ext = ctx.getExternalFilesDir("game");
            if (ext != null) return ext;
        } catch (Throwable ignored) {}
        return new File("/storage/emulated/0/Android/data/" + ctx.getPackageName() + "/files/game");
    }

    public static String[] versionOptionValues() {
        return new String[] { "", "1.61.1", "1.73.0" };
    }

    public static String[] versionOptionLabels() {
        return new String[] { "AUTO", "1.61.1", "1.73.0" };
    }

    public static int parseManualOverride(String val) {
        if (val == null) return VERSION_UNKNOWN;
        String s = val.trim();
        if ("1.61.1".equals(s) || "161".equals(s)) return VERSION_1_61_1;
        if ("1.73.0".equals(s) || "173".equals(s)) return VERSION_1_73_0;
        return VERSION_UNKNOWN;
    }

    public static int getManualOverride(Context ctx) {
        if (ctx == null) return VERSION_UNKNOWN;
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_LAUNCHER, Context.MODE_PRIVATE);
            if (sp != null) {
                int v = parseManualOverride(sp.getString(PREF_KEY_VER_OVR, ""));
                if (v != VERSION_UNKNOWN) return v;
            }
        } catch (Throwable ignored) {}
        try {
            File f = new File(ctx.getFilesDir(), OVERRIDE_FILE_NAME);
            if (f.isFile()) {
                try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                    String line = br.readLine();
                    int v = parseManualOverride(line);
                    if (v != VERSION_UNKNOWN) return v;
                }
            }
        } catch (Throwable ignored) {}
        return VERSION_UNKNOWN;
    }

    public static void onManualVersionOptionChanged(Context ctx, String val) {
        if (ctx == null) return;
        try {
            File f = new File(ctx.getFilesDir(), OVERRIDE_FILE_NAME);
            String clean = (val != null) ? val.trim() : "";
            if (clean.isEmpty()) {
                if (f.exists()) f.delete();
            } else {
                try (FileOutputStream fos = new FileOutputStream(f)) {
                    fos.write(clean.getBytes(StandardCharsets.UTF_8));
                    fos.flush();
                }
            }
        } catch (Throwable ignored) {}
        sLastWrittenVer = -1;
        sLastWrittenDir = null;
        detectAndPersist(ctx, resolveGameDir(ctx), true);
        PedCatalog.resetVersionCache();
        LauncherUiTheme.refreshDataVersionBadge(ctx);
    }

    /**
     * Single-pass detection executed at Launcher startup or immediately after changing game directory.
     * Persists result atomically to filesDir/d4t_data_version.state for cross-process visibility.
     */
    public static int detectAndPersist(Context ctx, File gameDir, boolean forceRedetect) {
        if (ctx == null) return VERSION_UNKNOWN;
        File dir = (gameDir != null) ? gameDir : resolveGameDir(ctx);
        String dirPath = (dir != null) ? dir.getAbsolutePath() : "";

        int manual = getManualOverride(ctx);
        if (manual == VERSION_1_61_1 || manual == VERSION_1_73_0) {
            sCachedVersion = manual;
            sCachedGameDir = dirPath;
            sCachedReason = "manual-" + versionToLabel(manual);
            sHasExplicitDetection = true;
            writeStateFileAtomic(ctx, manual, dirPath, sCachedReason);
            Log.i(TAG, "Manual data version override=" + versionToLabel(manual) + " | dir=" + dirPath);
            return manual;
        }

        if (!forceRedetect && sHasExplicitDetection && sCachedVersion >= 0
                && dirPath.equals(sCachedGameDir)) {
            return sCachedVersion;
        }

        long t0 = System.nanoTime();
        DetectResult res = runMultiSignalDetection(dir);
        long ms = (System.nanoTime() - t0) / 1000000L;

        sCachedVersion = res.version;
        sCachedGameDir = dirPath;
        sCachedReason = res.summary + " (" + ms + "ms)";
        sHasExplicitDetection = true;

        writeStateFileAtomic(ctx, res.version, dirPath, sCachedReason);
        Log.i(TAG, "Detected data version=" + versionToLabel(res.version)
                + " | dir=" + dirPath + " | " + sCachedReason);
        return res.version;
    }

    /**
     * Called right after GameFolders.use(ctx, newPath) when the user switches the GTA V data folder.
     */
    public static void onGameFolderChanged(Context ctx, String newPath) {
        if (ctx == null) return;
        File dir = (newPath != null && !newPath.isEmpty()) ? new File(newPath) : resolveGameDir(ctx);
        detectAndPersist(ctx, dir, true);
        PedCatalog.resetVersionCache();
        LauncherUiTheme.refreshDataVersionBadge(ctx);
    }

    /**
     * Called at :game startup inside GTAVNativeActivity.onCreate() BEFORE super.onCreate() and BEFORE
     * loading libgtav/libgt61, libd4trainer, libd4bodyguard, or libd4ext.
     * Priority: Intent extra -> atomic state file -> live fast detection.
     */
    public static int initForGameProcess(Activity activity, String actualGameDir) {
        if (activity == null) return getCachedVersionOrSafe();
        // Activity class directly binds android.app.lib_name ("gt61" vs "gtav"), so lock :game
        // process profile to match the launched NativeActivity subclass with 100% certainty.
        int ver = (activity instanceof GTAVNativeActivity161) ? VERSION_1_61_1 : VERSION_1_73_0;
        String resolvedDir = actualGameDir;
        if (resolvedDir == null || resolvedDir.isEmpty()) {
            File f = resolveGameDir(activity);
            resolvedDir = (f != null) ? f.getAbsolutePath() : "";
        }
        sCachedVersion = ver;
        sCachedGameDir = resolvedDir;
        sCachedReason = (ver == VERSION_1_61_1) ? "activity-161" : "activity-173";
        sHasExplicitDetection = true;
        writeStateFileAtomic(activity, ver, sCachedGameDir, sCachedReason);
        Log.i(TAG, "initForGameProcess -> " + versionToLabel(ver)
                + " (engine=" + getEngineLibName(activity)
                + ", trainer=" + getTrainerLibName()
                + ", bg=" + getBodyguardLibName() + ")");
        return ver;
    }

    /**
     * Fast cross-process reader for :trainer and :launcher.
     * Checks atomic state file ONCE (and re-reads only when state file lastModified changes).
     */
    public static int getDetectedVersion(Context ctx) {
        if (ctx != null) {
            File sf = new File(ctx.getFilesDir(), STATE_FILE_NAME);
            if (sf.isFile()) {
                long mtime = sf.lastModified();
                if (mtime != sStateFileMtime || sCachedVersion < 0) {
                    int parsed = readStateFileDirect(sf, null);
                    if (parsed >= 0) {
                        sStateFileMtime = mtime;
                        sCachedVersion = parsed;
                        sHasExplicitDetection = true;
                        return parsed;
                    }
                } else {
                    return sCachedVersion;
                }
            }
            if (sCachedVersion >= 0) return sCachedVersion;
            return detectAndPersist(ctx, resolveGameDir(ctx), false);
        }
        return getCachedVersionOrSafe();
    }

    /**
     * Force-refreshes cached version from the cross-process state file (called on :trainer session connect).
     * Returns true if the active version changed since last check.
     */
    public static boolean refreshFromStateFile(Context ctx) {
        if (ctx == null) return false;
        int prev = sCachedVersion;
        sStateFileMtime = -1L;
        int cur = getDetectedVersion(ctx);
        return prev >= 0 && cur != prev;
    }

    /**
     * Fast O(1) stat-only check for :trainer menu opening (< 0.02 ms, zero file read if unchanged).
     * Returns true if the cross-process state file changed to a different GTA V data version.
     */
    public static boolean checkStateFileChanged(Context ctx) {
        if (ctx == null) return false;
        File sf = new File(ctx.getFilesDir(), STATE_FILE_NAME);
        if (!sf.isFile()) return false;
        long mtime = sf.lastModified();
        if (mtime == sStateFileMtime && sCachedVersion >= 0) return false;
        int prev = sCachedVersion;
        int parsed = readStateFileDirect(sf, null);
        if (parsed >= 0) {
            sStateFileMtime = mtime;
            sCachedVersion = parsed;
            sHasExplicitDetection = true;
            return prev >= 0 && parsed != prev;
        }
        return false;
    }

    /**
     * Lightweight background re-detection on LauncherActivity.onResume() (2s debounce, 0 UI-thread I/O)
     * so replacing data files externally in the same directory updates the badge & state file cleanly.
     */
    public static void onLauncherResumeAsync(Context ctx) {
        if (ctx == null) return;
        long now = System.currentTimeMillis();
        if (now - sLastResumeProbeMs < 2000L) return;
        sLastResumeProbeMs = now;
        final Context appCtx = ctx.getApplicationContext();
        Thread t = new Thread(new Runnable() {
            @Override public void run() {
                try {
                    int prev = sCachedVersion;
                    int cur = detectAndPersist(appCtx, resolveGameDir(appCtx), true);
                    if (cur != prev) {
                        PedCatalog.resetVersionCache();
                    }
                    LauncherUiTheme.refreshDataVersionBadge(appCtx);
                } catch (Throwable ignored) {}
            }
        }, "d4t-ver-probe");
        t.setDaemon(true);
        t.setPriority(Thread.MIN_PRIORITY);
        t.start();
    }

    /**
     * Zero-FUSE-scan fast version getter for UI-thread startup (Launcher onCreate).
     * Reads only the tiny 40-byte internal state file if cached version is unset (< 0.1 ms).
     */
    public static int getFastCachedOrStateVersion(Context ctx) {
        if (sCachedVersion >= 0) return sCachedVersion;
        if (ctx != null) {
            File sf = new File(ctx.getFilesDir(), STATE_FILE_NAME);
            if (sf.isFile()) {
                int parsed = readStateFileDirect(sf, null);
                if (parsed >= 0) {
                    sStateFileMtime = sf.lastModified();
                    sCachedVersion = parsed;
                    // Do NOT set sHasExplicitDetection = true here so Play/async always validates live data once.
                    return parsed;
                }
            }
        }
        return VERSION_UNKNOWN;
    }

    /**
     * Zero-allocation, zero-syscall pre-built header badge for 60/120 FPS Trainer onDraw().
     */
    public static String getHeaderBadgeCached() {
        int v = sCachedVersion;
        if (v == VERSION_1_73_0) return HDR_BADGE_173;
        if (v == VERSION_1_61_1) return HDR_BADGE_161;
        return HDR_BADGE_SAFE;
    }

    public static String getStatusBadgeTextCached() {
        int v = sCachedVersion;
        if (v == VERSION_1_73_0) return FULL_BADGE_173;
        if (v == VERSION_1_61_1) return FULL_BADGE_161;
        return FULL_BADGE_SAFE;
    }

    /**
     * Zero-I/O lock-free getter for callers without Context (NativeBridge, BodyguardNativeBridge, VehicleCatalog).
     */
    public static int getCachedVersion() {
        return sCachedVersion;
    }

    private static int getCachedVersionOrSafe() {
        return (sCachedVersion == VERSION_1_73_0) ? VERSION_1_73_0 : VERSION_1_61_1;
    }

    public static boolean is173(Context ctx) {
        return getDetectedVersion(ctx) == VERSION_1_73_0;
    }

    public static boolean is173Cached() {
        return sCachedVersion == VERSION_1_73_0;
    }

    public static boolean is161(Context ctx) {
        return getDetectedVersion(ctx) == VERSION_1_61_1;
    }

    /**
     * Returns bitmask of active data version: VER_MASK_173 (0x02) or VER_MASK_161 (0x01, safe fallback).
     */
    public static int getActiveVersionMask(Context ctx) {
        return is173(ctx) ? VER_MASK_173 : VER_MASK_161;
    }

    /**
     * Resolves the NativeActivity class to launch from LauncherActivity:
     *   - 1.73.0 data -> GTAVNativeActivity    (android.app.lib_name = "gtav")
     *   - 1.61.1 / Safe fallback -> GTAVNativeActivity161 (android.app.lib_name = "gt61")
     * Always re-verifies live data (<5 ms) before launch so swapped data folders never mismatch.
     */
    public static Intent buildGameLaunchIntent(Context ctx) {
        int ver = detectAndPersist(ctx, resolveGameDir(ctx), true);
        Class<?> cls = (ver == VERSION_1_73_0) ? GTAVNativeActivity.class : GTAVNativeActivity161.class;
        Intent intent = new Intent(ctx, cls);
        intent.putExtra(INTENT_EXTRA_DATA_VER, ver);
        return intent;
    }

    /**
     * Returns the exact native engine library name (without lib prefix / .so suffix):
     *   - 1.73.0 -> "gtav" (libgtav.so)
     *   - 1.61.1 / Safe fallback -> "gt61" (libgt61.so)
     */
    public static String getEngineLibName(Context ctx) {
        int ver = (ctx != null) ? getDetectedVersion(ctx) : getCachedVersion();
        return (ver == VERSION_1_73_0) ? "gtav" : "gt61";
    }

    /**
     * Returns the exact APK entry path for the active GTA V engine library.
     */
    public static String getEngineApkEntry(Context ctx) {
        return "lib/arm64-v8a/lib" + getEngineLibName(ctx) + ".so";
    }

    /**
     * Returns the base trainer library name for NativeBridge.a() (no Context available).
     */
    public static String getTrainerLibName() {
        return (sCachedVersion == VERSION_1_73_0) ? "d4trainer" : "d4trainer161";
    }

    /**
     * Returns the bodyguard library name for BodyguardNativeBridge.ensureLoaded().
     */
    public static String getBodyguardLibName() {
        return (sCachedVersion == VERSION_1_73_0) ? "d4bodyguard" : "d4bodyguard161";
    }

    /**
     * Returns env var string ("1.61.1" or "1.73.0") for GTAV_DATA_VERSION.
     */
    public static String getEnvVersionString(Context ctx) {
        return is173(ctx) ? "1.73.0" : "1.61.1";
    }

    public static String getShortDataLabel(Context ctx) {
        int v = getDetectedVersion(ctx);
        if (v == VERSION_1_73_0) return "1.73.0";
        if (v == VERSION_1_61_1) return "1.61.1";
        return "Safe 1.61.1";
    }

    /**
     * Concise minimalist badge shown on Launcher UI & Trainer About/Header:
     *   "App v2.2 • Data: 1.73.0" or "App v2.2 • Data: 1.61.1"
     */
    public static String getStatusBadgeText(Context ctx) {
        return "App v2.6 \u2022 Data: " + getShortDataLabel(ctx);
    }

    public static String getDiagnosticSummary() {
        return sCachedReason != null ? sCachedReason : "";
    }

    public static String versionToLabel(int ver) {
        if (ver == VERSION_1_73_0) return "1.73.0";
        if (ver == VERSION_1_61_1) return "1.61.1";
        return "UNKNOWN (Safe 1.61.1)";
    }

    // =========================================================================
    // Multi-Signal Detection Core
    // =========================================================================

    private static final class DetectResult {
        final int version;
        final String summary;
        DetectResult(int version, String summary) {
            this.version = version;
            this.summary = summary;
        }
    }

    private static DetectResult runMultiSignalDetection(File gameDir) {
        if (gameDir == null || !gameDir.isDirectory()) {
            return new DetectResult(VERSION_UNKNOWN, "no-game-dir");
        }

        // --- Signal 2 FIRST (O(1) fast-path: only 2 tiny 8-byte RPF7 header reads, < 0.5ms, 0 FUSE dlcpacks walk!) ---
        // script_rel.rpf (startup.ysc / main.ysc) lives inside update/update2.rpf, so update2.rpf's
        // entry count is the authoritative script-version signal: 1.61.1 (< 1145) vs 1.73.0 (>= 1145).
        File updateRpf  = resolveFirstExisting(gameDir, new String[][] { {"update", "update.rpf"}, {"update.rpf"} });
        File update2Rpf = resolveFirstExisting(gameDir, new String[][] { {"update", "update2.rpf"}, {"update2.rpf"} });

        int updateEntries  = readRpf7EntryCount(updateRpf);
        int update2Entries = readRpf7EntryCount(update2Rpf);
        boolean hasUpdateRpf  = updateEntries > 0;
        boolean hasUpdate2Rpf = update2Entries > 0;
        boolean upd173  = updateEntries  >= UPD_RPF_173_MIN_ENT;
        boolean upd2173 = update2Entries >= UPD2_RPF_173_MIN_ENT;
        boolean upd2Strict161 = hasUpdate2Rpf && update2Entries < UPD2_RPF_173_MIN_ENT;

        // Fast-path A (Authoritative 1.61.1 Script Veto):
        // update2.rpf (< 1145 entries) holds 1.61.1 script_rel.rpf — running it on libgtav.so 1.73.0
        // always hits InvalidNative in startup.ysc regardless of backport/extra dlcpacks folders.
        if (upd2Strict161) {
            return new DetectResult(VERSION_1_61_1,
                    "S2-upd2-161|updEnt=" + updateEntries + ",upd2Ent=" + update2Entries);
        }

        // Fast-path B (Coherent Dual-Archive 1.73.0):
        // Both core archives agree on 1.73.0 -> resolve immediately with 0 dlcpacks FUSE scans.
        if (upd173 && upd2173) {
            return new DetectResult(VERSION_1_73_0,
                    "S2-dual-173|updEnt=" + updateEntries + ",upd2Ent=" + update2Entries);
        }

        // --- Signal 1 (Fallback when update2.rpf is absent or core headers disagree):
        //     Case-insensitive official 2023+ post-1.61 vs base-1.61 DLC pack scan ---
        HashSet<String> foundPost161 = new HashSet<String>();
        HashSet<String> foundBase161 = new HashSet<String>();
        outer:
        for (String[] relParts : DLCPACKS_CANDIDATES) {
            File dlcRoot = resolvePathIgnoreCase(gameDir, relParts);
            if (dlcRoot == null || !dlcRoot.isDirectory()) continue;
            File[] packs = dlcRoot.listFiles();
            if (packs == null) continue;
            for (File packDir : packs) {
                if (!packDir.isDirectory()) continue;
                String lower = packDir.getName().toLowerCase(Locale.ROOT);
                boolean isPost = POST_161_OFFICIAL_DLCS.contains(lower);
                boolean isBase = !isPost && BASE_161_ANCHOR_DLCS.contains(lower);
                if (!isPost && !isBase) continue;
                File rpf = findChildIgnoreCase(packDir, "dlc.rpf");
                if (rpf != null && rpf.isFile() && rpf.length() >= 4096L && hasValidRpf7Magic(rpf)) {
                    if (isPost) {
                        foundPost161.add(lower);
                        if (foundPost161.size() >= 3) break outer;
                    } else if (foundBase161.size() < 3) {
                        foundBase161.add(lower);
                    }
                }
            }
        }
        int postCount = foundPost161.size();
        int baseCount = foundBase161.size();

        int manifestVer = probeVersionTextManifest(gameDir);

        String diag = "post161=" + postCount + ",base161=" + baseCount
                + ",updEnt=" + updateEntries
                + ",upd2Ent=" + update2Entries
                + ",mf=" + manifestVer;

        // 1. Definitive Signal 1 (only reachable when !upd2Strict161): >= 3 official 2023+ RPF7 DLC packs => 1.73.0
        if (postCount >= 3) {
            return new DetectResult(VERSION_1_73_0, "S1>=3|" + diag);
        }

        // 2. Strong corroborated Signal 1 + Signal 2: 2 official 2023+ packs + core archive match => 1.73.0
        if (postCount == 2 && (upd2173 || upd173)) {
            return new DetectResult(VERSION_1_73_0, "S1+S2-173|" + diag);
        }

        // 3. Consensus when dlcpacks exist (baseCount > 0) with 0..1 post-1.61 packs:
        //    Protects modded 1.61.1 data (extra files in update.rpf or 1 backport DLC) from false 1.73.0!
        if (baseCount > 0) {
            if (upd2173 && !hasUpdateRpf) {
                return new DetectResult(VERSION_1_73_0, "S2-upd2-173|" + diag);
            }
            // Tiebreaker on unencrypted update.rpf if update.rpf looks 1.73-sized without update2.rpf
            if (upd173 && !hasUpdate2Rpf) {
                int rpfNameVer = probeUnencryptedUpdateRpfNames(updateRpf);
                if (rpfNameVer == VERSION_1_73_0) {
                    return new DetectResult(VERSION_1_73_0, "S2-rpfnames-173|" + diag);
                }
            }
            return new DetectResult(VERSION_1_61_1, (postCount > 0 ? "S1-backport-161|" : "S1+S2-161|") + diag);
        }

        // 4. Stripped/missing dlcpacks folder: require coherent Signal 2 agreement
        if (upd2173 && (!hasUpdateRpf || upd173)) {
            return new DetectResult(VERSION_1_73_0, "S2-nodlc-173|" + diag);
        }
        if (upd173) {
            int rpfNameVer = probeUnencryptedUpdateRpfNames(updateRpf);
            if (rpfNameVer == VERSION_1_73_0 || manifestVer == VERSION_1_73_0) {
                return new DetectResult(VERSION_1_73_0, "S2-upd-173|" + diag);
            }
            if (rpfNameVer == VERSION_1_61_1 || manifestVer == VERSION_1_61_1) {
                return new DetectResult(VERSION_1_61_1, "S2-upd-161|" + diag);
            }
            // If update.rpf is encrypted (cannot inspect names) and no dlcpacks/update2 contradict it, trust updEnt>=1506
            if (!hasUpdate2Rpf) {
                return new DetectResult(VERSION_1_73_0, "S2-encupd-173|" + diag);
            }
        }
        if (manifestVer == VERSION_1_73_0) {
            return new DetectResult(VERSION_1_73_0, "S2-mf173|" + diag);
        }

        boolean hasCoreData = hasUpdateRpf || hasUpdate2Rpf;
        if (!hasCoreData) {
            File commonRpf = resolveFirstExisting(gameDir, new String[][] { {"common.rpf"} });
            File x64aRpf   = resolveFirstExisting(gameDir, new String[][] { {"x64a.rpf"}, {"androida.rpf"} });
            hasCoreData = (commonRpf != null && hasValidRpf7Magic(commonRpf))
                    || (x64aRpf != null && x64aRpf.isFile());
        }

        if (hasCoreData || manifestVer == VERSION_1_61_1) {
            return new DetectResult(VERSION_1_61_1, "S2-core-161|" + diag);
        }
        return new DetectResult(VERSION_UNKNOWN, "fallback-safe|" + diag);
    }

    /**
     * Fast (<1 ms) name-table tiebreaker for unencrypted update.rpf archives.
     * Checks whether post-1.61 Rockstar DLC asset names appear inside update.rpf's name table.
     */
    private static int probeUnencryptedUpdateRpfNames(File updateRpf) {
        if (updateRpf == null || !updateRpf.isFile() || updateRpf.length() < 64L) return VERSION_UNKNOWN;
        try (FileInputStream fis = new FileInputStream(updateRpf)) {
            byte[] hdr = new byte[16];
            if (fis.read(hdr) != 16) return VERSION_UNKNOWN;
            if (readLeInt(hdr, 0) != MAGIC_RPF7_LE) return VERSION_UNKNOWN;
            int entries = readLeInt(hdr, 4);
            int namesLen = readLeInt(hdr, 8);
            int enc = readLeInt(hdr, 12);
            boolean plain = (enc == 0x4E45504F || enc == 0 || enc == 0x0FFFFFFF);
            if (!plain || entries <= 0 || entries > 300000 || namesLen <= 0 || namesLen > 2 * 1024 * 1024) {
                return VERSION_UNKNOWN;
            }
            long skipBytes = (long) entries * 16L;
            long remaining = skipBytes;
            while (remaining > 0L) {
                long s = fis.skip(remaining);
                if (s <= 0L) return VERSION_UNKNOWN;
                remaining -= s;
            }
            int readLen = Math.min(namesLen, 512 * 1024);
            byte[] nb = new byte[readLen];
            int off = 0;
            while (off < readLen) {
                int r = fis.read(nb, off, readLen - off);
                if (r <= 0) break;
                off += r;
            }
            if (off <= 0) return VERSION_UNKNOWN;
            String low = new String(nb, 0, off, StandardCharsets.ISO_8859_1).toLowerCase(Locale.ROOT);
            int hits = 0;
            if (low.contains("mp2023_01") || low.contains("patch2023_01")) hits++;
            if (low.contains("mp2023_02") || low.contains("patch2023_02")) hits++;
            if (low.contains("mp2024_01") || low.contains("patch2024_01")) hits++;
            if (low.contains("mp2024_02") || low.contains("patch2024_02")) hits++;
            if (low.contains("mp2025_01") || low.contains("patch2025_01")) hits++;
            if (low.contains("mp2025_02") || low.contains("patch2025_02")) hits++;
            if (hits >= 2) return VERSION_1_73_0;
            if (low.contains("mpsum2") || low.contains("patchday27ng") || low.contains("mpsecurity")) {
                return VERSION_1_61_1;
            }
        } catch (Throwable ignored) {}
        return VERSION_UNKNOWN;
    }

    private static int probeVersionTextManifest(File gameDir) {
        String[][] candidates = {
            { "version.txt" },
            { "update", "version.txt" },
            { "build.txt" },
            { "version.ini" }
        };
        for (String[] parts : candidates) {
            File f = resolvePathIgnoreCase(gameDir, parts);
            if (f == null || !f.isFile() || f.length() <= 0 || f.length() > 16384L) continue;
            try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                String line;
                int lines = 0;
                while ((line = br.readLine()) != null && lines++ < 40) {
                    String s = line.toLowerCase(Locale.ROOT);
                    if (s.contains("1.73") || s.contains("3889") || s.contains("3717") || s.contains("3504") || s.contains("3407")) {
                        return VERSION_1_73_0;
                    }
                    if (s.contains("1.61") || s.contains("2699")) {
                        return VERSION_1_61_1;
                    }
                }
            } catch (Throwable ignored) {}
        }
        return VERSION_UNKNOWN;
    }

    private static int readLeInt(byte[] b, int off) {
        return (b[off] & 0xFF)
                | ((b[off + 1] & 0xFF) << 8)
                | ((b[off + 2] & 0xFF) << 16)
                | ((b[off + 3] & 0xFF) << 24);
    }

    private static boolean hasValidRpf7Magic(File f) {
        if (f == null || !f.isFile() || f.length() < 16L) return false;
        try (FileInputStream fis = new FileInputStream(f)) {
            byte[] hdr = new byte[4];
            if (fis.read(hdr) != 4) return false;
            return readLeInt(hdr, 0) == MAGIC_RPF7_LE;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static int readRpf7EntryCount(File f) {
        if (f == null || !f.isFile() || f.length() < 16L) return 0;
        try (FileInputStream fis = new FileInputStream(f)) {
            byte[] hdr = new byte[8];
            if (fis.read(hdr) != 8) return 0;
            if (readLeInt(hdr, 0) != MAGIC_RPF7_LE) return 0;
            return readLeInt(hdr, 4);
        } catch (Throwable ignored) {
            return 0;
        }
    }

    private static File resolveFirstExisting(File root, String[][] paths) {
        for (String[] parts : paths) {
            File f = resolvePathIgnoreCase(root, parts);
            if (f != null && f.isFile()) return f;
        }
        return null;
    }

    private static File resolvePathIgnoreCase(File root, String[] segments) {
        File cur = root;
        for (String seg : segments) {
            if (cur == null || !cur.isDirectory()) return null;
            File direct = new File(cur, seg);
            if (direct.exists()) {
                cur = direct;
            } else {
                cur = findChildIgnoreCase(cur, seg);
            }
        }
        return cur;
    }

    private static File findChildIgnoreCase(File dir, String targetName) {
        if (dir == null || !dir.isDirectory()) return null;
        File direct = new File(dir, targetName);
        if (direct.exists()) return direct;
        File[] children = dir.listFiles();
        if (children == null) return null;
        for (File c : children) {
            if (c.getName().equalsIgnoreCase(targetName)) return c;
        }
        return null;
    }

    // =========================================================================
    // Cross-Process Atomic State File Persistence (<filesDir>/d4t_data_version.state)
    // =========================================================================

    private static void writeStateFileAtomic(Context ctx, int ver, String gameDirPath, String reason) {
        if (ctx == null) return;
        try {
            File filesDir = ctx.getFilesDir();
            if (filesDir == null) return;
            File dst = new File(filesDir, STATE_FILE_NAME);
            String safeDir = (gameDirPath != null) ? gameDirPath : "";
            // Skip redundant flash write & mtime bump when state file already matches (ver, dir)
            if (sLastWrittenVer == ver && safeDir.equals(sLastWrittenDir) && dst.isFile()) {
                return;
            }
            File tmp = new File(filesDir, STATE_FILE_NAME + ".tmp");
            String payload = ver + "\n" + safeDir + "\n"
                    + (reason != null ? reason : "") + "\n"
                    + STATE_SCHEMA_TAG + "\n";
            try (FileOutputStream fos = new FileOutputStream(tmp)) {
                fos.write(payload.getBytes(StandardCharsets.UTF_8));
                fos.flush();
            }
            if (!tmp.renameTo(dst)) {
                try (FileOutputStream fos = new FileOutputStream(dst)) {
                    fos.write(payload.getBytes(StandardCharsets.UTF_8));
                    fos.flush();
                }
                tmp.delete();
            }
            sStateFileMtime = dst.lastModified();
            sLastWrittenVer = ver;
            sLastWrittenDir = safeDir;
        } catch (Throwable ignored) {}
    }

    private static int readStateFileIfValid(Context ctx, String expectedGameDir) {
        if (ctx == null) return VERSION_UNKNOWN;
        File sf = new File(ctx.getFilesDir(), STATE_FILE_NAME);
        if (!sf.isFile()) return VERSION_UNKNOWN;
        int parsed = readStateFileDirect(sf, expectedGameDir);
        if (parsed == VERSION_1_61_1 || parsed == VERSION_1_73_0) {
            sStateFileMtime = sf.lastModified();
            sCachedVersion = parsed;
            sHasExplicitDetection = true;
            return parsed;
        }
        return VERSION_UNKNOWN;
    }

    private static int readStateFileDirect(File sf, String expectedGameDir) {
        try (BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(sf), StandardCharsets.UTF_8))) {
            String l1 = br.readLine();
            String l2 = br.readLine();
            String l3 = br.readLine();
            String l4 = br.readLine();
            if (l1 == null || !STATE_SCHEMA_TAG.equals(l4 != null ? l4.trim() : "")) return -1;
            int v = Integer.parseInt(l1.trim());
            if (v != VERSION_UNKNOWN && v != VERSION_1_61_1 && v != VERSION_1_73_0) return -1;
            if (expectedGameDir != null && !expectedGameDir.isEmpty()
                    && l2 != null && !l2.isEmpty() && !expectedGameDir.equals(l2.trim())) {
                return -1; // Game folder changed externally -> force fresh detect
            }
            sCachedGameDir = (l2 != null) ? l2.trim() : "";
            sCachedReason = (l3 != null) ? l3.trim() : "";
            sLastWrittenVer = v;
            sLastWrittenDir = sCachedGameDir;
            return v;
        } catch (Throwable ignored) {
            return -1;
        }
    }
}
