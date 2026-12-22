package com.d4trainer.plus;

import android.content.Context;
import android.os.IBinder;
import android.os.Parcel;
import android.util.Log;
import com.d4trainer.adapter.GameSessionBridge;
import com.d4trainer.adapter.NativeBridge;
import com.d4trainer.bodyguard.BodyguardNativeBridge;
import com.thegwchr.fuzzy.PedDlcSupport;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;

/**
 * Native bridge in :game process for libd4ext.so, 0ms-race early OpenIV mods/ GOT redirector,
 * garage-saveable vehicle spawn observer, and resilient OpenIV cold-start initializer.
 */
public final class D4ExtBridge {
    private static final String TAG = "D4ExtBridge";
    public static final String IFACE = "com.d4trainer.IGameSession";
    public static final int TX_SET_TOUCH = 101;
    public static final int TX_EXEC_SYNC = 102;
    public static final int TX_SET_ASPECT = 103;
    public static final int TX_REGISTER_GAMEPAD_CB = 104;
    public static final int TX_SET_GAMEPAD_CONFIG = 105;
    public static final int TX_SET_MENU_STATE = 106;
    public static final String GP_CB_IFACE = "com.d4trainer.IGamepadCallback";
    public static final int GP_CB_TX_EVENT = 1;
    public static final String MOD_POOL_PREF_KEY = "modPoolLimit";
    private static final String ONLINE_BLOCKED_REPLY = "-3|Disabled in Online session (SP-only)";
    private static final String MOD_POOL_FILE_NAME = "d4t_mod_pool_limit.txt";
    private static final String PREF_LAUNCHER = "launcher";

    private static volatile boolean sLoaded = false;
    private static volatile boolean sReady = false;
    private static volatile boolean sTrainerReady = false;
    private static volatile boolean sModsChecked = false;
    private static volatile String sLastLoadError = "";
    private static volatile IBinder sGamepadCb = null;
    private static volatile int sPendingAutoSit = 1;
    private static volatile int sPendingDeleteOld = 1;
    private static volatile int sPendingInvinc = 0;
    private static volatile int sPendingPreUp = 0;
    private static volatile int sPendingPersist = 0;
    private static volatile int sPendingAtPlayer = 1;
    private static volatile int sPendingSeatbelt = -1;
    private static volatile int sPendingNoRagdoll = -1;
    private static volatile String sPendingSpoonerSettings = null;
    private static volatile String sFilesDir = null;

    private D4ExtBridge() {}

    private static boolean isOnlineBlocked() {
        try {
            return GameSessionBridge.c();
        } catch (Throwable ignored) {
            return true;
        }
    }

    public static String[] modPoolOptionValues() {
        return new String[] { "", "high", "extreme" };
    }

    public static String[] modPoolOptionLabels() {
        return new String[] { "Standard", "High (8GB+ RAM)", "Extreme (12GB+ RAM)" };
    }

    public static int parseModPoolTier(String val) {
        if (val == null) return 0;
        String s = val.trim().toLowerCase(java.util.Locale.US);
        if ("extreme".equals(s) || "2".equals(s)) return 2;
        if ("high".equals(s) || "1".equals(s)) return 1;
        return 0;
    }

    public static void onModPoolOptionChanged(Context ctx, String val) {
        if (ctx == null) return;
        int tier = parseModPoolTier(val);
        try {
            File dir = ctx.getFilesDir();
            if (dir == null) return;
            File target = new File(dir, MOD_POOL_FILE_NAME);
            File tmp = new File(dir, MOD_POOL_FILE_NAME + ".tmp");
            byte[] data = String.valueOf(tier).getBytes(StandardCharsets.UTF_8);
            try (FileOutputStream fos = new FileOutputStream(tmp)) {
                fos.write(data);
                fos.flush();
            }
            if (!tmp.renameTo(target)) {
                try (FileOutputStream fos = new FileOutputStream(target)) {
                    fos.write(data);
                    fos.flush();
                }
                tmp.delete();
            }
        } catch (Throwable ignored) {}
    }

    // Standard may avoid unrelated pool expansion only for a verified single
    // replacement. Additional DLC, unreadable roots and user tiers keep full capacity.
    static int allocationTier(int tier, boolean heavy, boolean mods, boolean extraDlc,
                              java.util.List<String> dirs) {
        if (!mods && !extraDlc && !heavy && dirs.isEmpty()) return -1;
        if (tier != 0 || extraDlc) return tier;
        if (!heavy) return mods ? 0 : -1;
        if (dirs.isEmpty()) return mods ? 0 : -2;
        if (dirs.size() != 1) return 0;
        try {
            File dir = new File(dirs.get(0));
            String[] items = dir.list();
            if (items == null) return 0;
            boolean found = false;
            for (String n : items) {
                if (n.equals(".nomedia")) continue;
                if (found || !n.equalsIgnoreCase("androidv.rpf") || !new File(dir,n).isFile()) return 0;
                found = true;
            }
            return found ? -2 : 0;
        } catch (SecurityException inaccessible) { return 0; }
    }

    public static int readModPoolTier(Context ctx) {
        if (ctx == null) return 0;
        try {
            File dir = ctx.getFilesDir();
            if (dir != null) {
                File f = new File(dir, MOD_POOL_FILE_NAME);
                if (f.isFile()) {
                    try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                        String line = br.readLine();
                        if (line != null) return parseModPoolTier(line);
                    }
                }
            }
        } catch (Throwable ignored) {}
        try {
            android.content.SharedPreferences prefs = ctx.getSharedPreferences(PREF_LAUNCHER, Context.MODE_PRIVATE);
            if (prefs != null) {
                return parseModPoolTier(prefs.getString(MOD_POOL_PREF_KEY, ""));
            }
        } catch (Throwable ignored) {}
        return 0;
    }

    public static synchronized boolean ensureLoaded() {
        if (sLoaded) return true;
        try {
            System.loadLibrary("d4ext");
            sLoaded = true;
            sLastLoadError = "";
            Log.i(TAG, "libd4ext.so loaded in :game");
            return true;
        } catch (Throwable t) {
            sLastLoadError = t.getClass().getSimpleName() + ": " + t.getMessage();
            Log.e(TAG, "Failed to load libd4ext.so", t);
            return false;
        }
    }

    private static String describeModDir(File dir) {
        if (dir == null) return "null";
        try {
            if (!dir.exists()) return "missing";
            if (!dir.isDirectory()) return "not_dir";
            String[] items = dir.list();
            if (items == null) return "dir(unreadable)";
            return "dir(" + items.length + ")";
        } catch (Throwable t) {
            return "err:" + t.getClass().getSimpleName();
        }
    }

    private static void addAppGameModsFallback(Context ctx, String extFilesDir, ArrayList<String> modsDirs) {
        if (modsDirs == null) return;
        File[] candidates = new File[] {
                ctx != null ? ctx.getExternalFilesDir("game") : null,
                (extFilesDir != null && !extFilesDir.isEmpty()) ? new File(extFilesDir, "game") : null
        };
        for (File gameDir : candidates) {
            if (gameDir == null) continue;
            try {
                File mods = new File(gameDir, "mods");
                if (!mods.isDirectory()) {
                    String[] children = gameDir.list();
                    if (children != null) {
                        for (String name : children) {
                            if ("mods".equalsIgnoreCase(name)) {
                                mods = new File(gameDir, name);
                                break;
                            }
                        }
                    }
                }
                if (!mods.isDirectory()) continue;
                String[] entries = mods.list();
                boolean hasEntry = (entries == null); // unreadable FUSE dir still passed to native stat probe
                if (entries != null) {
                    for (String n : entries) {
                        if (n != null && !n.isEmpty() && !n.startsWith(".")) {
                            hasEntry = true;
                            break;
                        }
                    }
                }
                if (!hasEntry) continue;
                String path = mods.getAbsolutePath();
                String canon = path;
                try { canon = mods.getCanonicalPath(); } catch (Throwable ignored) {}
                boolean exists = false;
                for (String existing : modsDirs) {
                    String exCanon = existing;
                    try { exCanon = new File(existing).getCanonicalPath(); } catch (Throwable ignored) {}
                    if (existing.equals(path) || exCanon.equals(canon)) { exists = true; break; }
                }
                if (!exists) modsDirs.add(path);
            } catch (Throwable ignored) {}
        }
    }

    /**
     * Called synchronously from GTAVNativeActivity.onCreate() BEFORE super.onCreate().
     * Preloads libgtav.so and patches rage::fiDeviceLocal's vtable + libc file-I/O GOT slots
     * BEFORE GTA V opens a single .rpf file. Keeps actualGameDir intact while indexing active
     * mods/ folders (app files/game/mods AND custom gameDir/mods) with 0ms race and zero overhead.
     */
    public static void installEarlyOpenIVModsHook(Context ctx, String actualGameDir) {
        if (sModsChecked || actualGameDir == null || actualGameDir.isEmpty()) return;
        sModsChecked = true;
        try {
            if (ctx instanceof android.app.Activity) {
                GameVersionDetector.initForGameProcess((android.app.Activity) ctx, actualGameDir);
            } else if (ctx != null) {
                GameVersionDetector.getDetectedVersion(ctx);
            }
            String engineLib = GameVersionDetector.getEngineLibName(ctx);
            String internalFilesDir = "";
            String extFilesDir = "";
            if (ctx != null) {
                File inf = ctx.getFilesDir();
                if (inf != null) {
                    internalFilesDir = inf.getAbsolutePath();
                    if (!internalFilesDir.isEmpty()) sFilesDir = internalFilesDir;
                }
                File ef = ctx.getExternalFilesDir(null);
                if (ef != null) extFilesDir = ef.getAbsolutePath();
            }
            // Fast (<1ms) launch prep: ensures app-owned dirs, resets mods.log if >= 64 KB,
            // reconciles openiv.disabled, and cleans up any legacy .orig backups.
            boolean openIvDisabled = OpenIVModSync.prepareForGameLaunch(ctx, actualGameDir);

            // Collect active mods & custom DLC signals BEFORE arming PoolLimitGuard (<1ms) so
            // Standard tier uses RAM-saving Vanilla mode when zero mods/custom DLCs are present!
            ArrayList<String> modsDirs = openIvDisabled
                    ? new ArrayList<String>()
                    : OpenIVModSync.collectActiveModsDirs(ctx, actualGameDir);
            if (!openIvDisabled && modsDirs.isEmpty()) {
                addAppGameModsFallback(ctx, extFilesDir, modsDirs);
            }
            int legacyCount = modsDirs.size();
            if (!openIvDisabled) com.thegwchr.fuzzy.ModMethods.addRoots(ctx,new File(actualGameDir),modsDirs);
            boolean hasBaseX64Dlc = !openIvDisabled && hasBaseX64DlcDir(actualGameDir);
            boolean hasCustomAndroidDlc = !openIvDisabled && hasCustomAndroidDlcPack(actualGameDir);
            boolean hasAnyMods = !modsDirs.isEmpty() || hasBaseX64Dlc || hasCustomAndroidDlc;

            // Always preload active engine (libgtav.so or libgt61.so) + libd4ext.so and arm the
            // one-shot boot pool-limit guard BEFORE super.onCreate() / fwConfigManager::Load().
            boolean nativePreloaded = false;
            try {
                System.loadLibrary(engineLib);
                if (ensureLoaded()) {
                    nativePreloaded = true;
                    int poolTier = readModPoolTier(ctx);
                    boolean heavy = LaunchCheck.heavy(ctx);
                    int effectiveTier = allocationTier(poolTier, heavy, hasAnyMods, hasBaseX64Dlc || hasCustomAndroidDlc, modsDirs);
                    GamePressure.start(ctx, engineLib, effectiveTier, hasAnyMods);
                    nativeSetModPoolTier(effectiveTier, heavy);
                    boolean pgOk = nativeInstallEarlyBootHooks();
                    Log.i(TAG, "Early boot pool guard installed=" + pgOk + " engine=" + engineLib
                            + " poolTier=" + effectiveTier + " hasMods=" + hasAnyMods);
                }
            } catch (Throwable pt) {
                Log.w(TAG, "Early boot pool guard preload failed (non-fatal)", pt);
            }

            if (openIvDisabled) {
                Log.i(TAG, "OpenIV mods disabled via openiv.disabled marker");
                OpenIVModSync.appendLog(ctx, "[D4Ext-OpenIV] Disabled via openiv.disabled (Clean Launch)");
                return;
            }

            // Fast (<1ms no-op) one-shot repair for legacy _AUTOGEN addon-ped dlc.rpf packs missing peds.meta
            // Runs before nativeInstallModsRedirect indexes mods/ and before engine opens any RPF.
            try {
                int fixed = PedDlcSupport.repairLegacyAutogenPedPacks(ctx, actualGameDir, new ArrayList<>(modsDirs.subList(0,legacyCount)));
                if (fixed > 0) {
                    OpenIVModSync.appendLog(ctx, "[D4Ext-PedAutoRepair] Added missing peds.meta to " + fixed + " legacy addon ped dlc.rpf pack(s)");
                }
            } catch (Throwable ignored) {}

            if (modsDirs.isEmpty() && !hasBaseX64Dlc) {
                OpenIVModSync.appendLog(ctx, "[D4Ext-OpenIV] No mod files found in mods/ | gameDir=" + actualGameDir
                        + " | ext=" + extFilesDir
                        + " | gameMods=" + describeModDir(new File(actualGameDir, "mods"))
                        + " | appGameMods=" + (extFilesDir.isEmpty() ? "n/a" : describeModDir(new File(extFilesDir, "game/mods"))));
                return;
            }

            if (!nativePreloaded) {
                System.loadLibrary(engineLib);
                if (!ensureLoaded()) {
                    OpenIVModSync.appendLog(ctx, "[D4Ext-OpenIV] Failed to load libd4ext.so: " + sLastLoadError);
                    return;
                }
            }
            boolean ok = nativeInstallModsRedirect(
                    actualGameDir,
                    modsDirs.toArray(new String[modsDirs.size()]),
                    internalFilesDir,
                    extFilesDir);
            Log.i(TAG, "Early OpenIV mods/ hook result=" + ok + " gameDir=" + actualGameDir + " modsDirs=" + modsDirs);
            if (!ok) {
                OpenIVModSync.appendLog(ctx, "[D4Ext-OpenIV] Native hook returned false | gameDir="
                        + actualGameDir + " | modsDirs=" + modsDirs);
            }
        } catch (Throwable t) {
            Log.w(TAG, "Early OpenIV mods hook failed (non-fatal)", t);
            OpenIVModSync.appendLog(ctx, "[D4Ext-OpenIV] Early hook exception: " + t.getMessage());
        }
    }

    /**
     * Hooked from La/h.onTransact right before NativeBridge.b(...) executes.
     * - Intercepts PV Options (veh_pv_remember / veh_pv_tp_to / veh_pv_bring) and routes them
     *   through libd4ext.so's disk-backed Persistent Personal Vehicle engine so saved vehicles
     *   survive character switches, streaming purges, and full game restarts.
     * - Hard-blocks the 5 Gen9 stub vehicle models (preventing instant native crash from any
     *   entry point including manual "Spawn by Model Name") and routes hex/numeric model hashes
     *   through libd4ext.so's native hash spawner. Returns non-null reply string if intercepted.
     */
    public static String interceptNativeBridgeCommand(String id, int type, int intVal, String strVal) {
        if (id == null) return null;
        if ("misc_topdown".equals(id)) {
            String status = execCommand(intVal == 0 ? "ext_topdown:0" : "ext_topdown:1", true);
            if (status != null && (status.startsWith("0|") || status.startsWith("-"))) return status;
            return "-2|Top-Down View unavailable";
        }
        if ("veh_pv_remember".equals(id) || "veh_pv_tp_to".equals(id) || "veh_pv_bring".equals(id)) {
            if (!sReady) {
                initSafe();
            }
            if (!sReady) {
                return null;
            }
            String extOp = "veh_pv_remember".equals(id) ? "ext_pv_remember"
                    : ("veh_pv_tp_to".equals(id) ? "ext_pv_tp_to" : "ext_pv_bring");
            String res;
            try {
                res = nativeExecute(extOp, true);
            } catch (Throwable t) {
                Log.e(TAG, "Persistent PV command failed: " + extOp, t);
                return null;
            }
            if ("OK".equals(res)) {
                if ("veh_pv_remember".equals(id)) return "0|Personal vehicle saved";
                if ("veh_pv_tp_to".equals(id)) return "0|Teleported into Personal Vehicle";
                return "0|Personal Vehicle delivered nearby";
            }
            if ("NO_VEH".equals(res)) {
                return "-2|Enter a vehicle first";
            }
            if ("NO_PV".equals(res)) {
                return "-2|No saved Personal Vehicle found (use Remember Vehicle first)";
            }
            if ("MODEL_MISSING".equals(res)) {
                return "-2|Saved vehicle model is unavailable";
            }
            if ("BUSY".equals(res)) {
                return "-2|Cannot access Personal Vehicle right now";
            }
            return "-1|Personal Vehicle error (" + (res != null ? res : "unknown") + ")";
        }
        if (!"veh_spawn_input".equals(id) || strVal == null) return null;
        String clean = strVal.trim();
        if (clean.isEmpty()) return null;
        if (DualVehicleCatalog.isGen9StubCrashModel(clean)) {
            return "-2|Model unsupported on mobile (crash prevented): " + clean;
        }
        if (DualVehicleCatalog.isHexOrNumericHash(clean) && sReady) {
            int flags = (sPendingAutoSit != 0 ? 1 : 0)
                    | (sPendingDeleteOld != 0 ? 2 : 0)
                    | (sPendingInvinc != 0 ? 4 : 0)
                    | (sPendingPreUp != 0 ? 8 : 0)
                    | (sPendingPersist != 0 ? 16 : 0);
            String res = nativeExecute("ext_veh_spawn_hash:" + clean + ":" + flags, true);
            if ("OK".equals(res)) {
                return "0|Spawning vehicle: " + clean;
            }
            if ("GEN9_STUB".equals(res)) {
                return "-2|Model unsupported on mobile (crash prevented): " + clean;
            }
            if ("BUSY".equals(res)) return "-2|Vehicle spawn busy";
            if ("NO_SEAT".equals(res)) return "-2|No driver seat available";
            if (!"INVALID_MODEL".equals(res)) return "-2|Vehicle spawn unavailable";
            return "-2|Invalid vehicle model name";
        }
        return null;
    }

    /**
     * Hooked from La/h.onTransact right before NativeBridge.b(...) executes.
     * Observes vehicle spawn, seatbelt, and no-ragdoll toggles so libd4ext.so keeps them synced.
     */
    public static void onNativeBridgeCommand(String id, int type, int intVal, String strVal) {
        if (id == null) return;
        try {
            if ("sp_set_auto_sit".equals(id)) {
                sPendingAutoSit = intVal;
            } else if ("sp_set_del_old".equals(id)) {
                sPendingDeleteOld = intVal;
            } else if ("sp_set_invinc".equals(id)) {
                sPendingInvinc = intVal;
            } else if ("sp_set_pre_up".equals(id)) {
                sPendingPreUp = intVal;
            } else if ("sp_set_persist".equals(id)) {
                sPendingPersist = intVal;
                if (sReady) nativeExecute("ext_sp_persist_sync:" + intVal, false);
            } else if ("pl_seatbelt".equals(id)) {
                sPendingSeatbelt = intVal;
                if (sReady) nativeExecute("ext_seatbelt_sync:" + intVal, false);
            } else if ("pl_noragdoll".equals(id)) {
                sPendingNoRagdoll = intVal;
                if (sReady) nativeExecute("ext_noragdoll_sync:" + intVal, false);
            } else if (id.startsWith("veh_spawn")) {
                if (sReady) nativeExecute("ext_veh_spawn_pending", false);
            }
        } catch (Throwable ignored) {}
    }

    private static void flushPendingSyncedFlags() {
        try {
            int ap = sPendingAtPlayer;
            if (ap >= 0) nativeExecute("ext_sp_at_player:" + ap, false);
            int p = sPendingPersist;
            if (p >= 0) nativeExecute("ext_sp_persist_sync:" + p, false);
            int nr = sPendingNoRagdoll;
            if (nr >= 0) nativeExecute("ext_noragdoll_sync:" + nr, false);
            int sb = sPendingSeatbelt;
            if (sb >= 0) nativeExecute("ext_seatbelt_sync:" + sb, false);
            String spn = sPendingSpoonerSettings;
            if (spn != null && !spn.isEmpty()) nativeExecute(spn, false);
            String fdir = sFilesDir;
            if (fdir != null && !fdir.isEmpty()) nativeExecute("ext_pv_set_dir:" + fdir, false);
        } catch (Throwable ignored) {}
    }

    public static synchronized int initSafe() {
        if (isOnlineBlocked()) {
            return -3;
        }
        // CRITICAL: Never patch GtaThread vtable[4] before D4TrainerNative (libd4trainer.so) has
        // installed its own hook! D4TrainerNative checks vtable[4] == original and fails closed if
        // another library patched it first.
        if (!sTrainerReady) {
            try {
                if (NativeBridge.c() == 1) {
                    sTrainerReady = true;
                } else {
                    return 2; // Wait for D4TrainerNative to hook vtable[4] first
                }
            } catch (Throwable ignored) {
                return 2;
            }
        }
        if (!ensureLoaded()) return -1;
        try {
            int rc = nativeInit();
            if (rc == 0) {
                sReady = true;
                flushPendingSyncedFlags();
            }
            return rc;
        } catch (Throwable t) {
            Log.e(TAG, "nativeInit error", t);
            return -5;
        }
    }

    public static boolean isReady() {
        return sReady && sLoaded;
    }

    /**
     * Called from La/f.run() (D4T-NativeInit thread in :game).
     * Handles slow OpenIV cold-exec by retrying with backoff until libgtav.so is mapped
     * and all three native hooks (d4trainer, d4bodyguard, d4ext) attach cleanly.
     */
    public static void initAllWithRetry(String apkPath, String filesDir, boolean online) {
        if (filesDir != null && !filesDir.isEmpty()) {
            sFilesDir = filesDir;
        }
        if (!D4ServiceHelper.isTrainerEnabledFromDir(filesDir)) {
            a.i.p("D4T Trainer disabled via Launcher toggle (OFF) — skipping :trainer, libd4trainer & libd4bodyguard");
            initNonTrainerGameHelpersOnly(filesDir);
            return;
        }
        boolean trainerOk = false;
        boolean bodyguardOk = false;
        boolean extOk = online || isOnlineBlocked();

        for (int attempt = 0; attempt < 40; attempt++) {
            if (!trainerOk) {
                try {
                    if (!NativeBridge.b) {
                        NativeBridge.a = false;
                    }
                    int rc = NativeBridge.f(apkPath, filesDir, online);
                    int st = NativeBridge.c();
                    if (rc == 0 || st == 1) {
                        trainerOk = true;
                        sTrainerReady = true;
                        a.i.p("D4T NativeBridge ready on attempt " + attempt + " (" + NativeBridge.d() + ")");
                    }
                } catch (Throwable t) {
                    Log.w(TAG, "NativeBridge attempt " + attempt + " failed", t);
                }
            }

            // Wait until D4TrainerNative has hooked GtaThread vtable[4] (or fallback after 15 attempts)
            if (trainerOk || attempt >= 15) {
                if (!trainerOk && attempt >= 15 && !online && !isOnlineBlocked()) {
                    sTrainerReady = true;
                }
                if (!bodyguardOk) {
                    try {
                        int brc = BodyguardNativeBridge.initSafe(online);
                        if (brc == 0) {
                            bodyguardOk = true;
                            a.i.p("D4T Bodyguard ready on attempt " + attempt);
                        }
                    } catch (Throwable t) {
                        Log.w(TAG, "Bodyguard attempt " + attempt + " failed", t);
                    }
                }

                if (!extOk && !online && !isOnlineBlocked()) {
                    int erc = initSafe();
                    if (erc == 0) {
                        extOk = true;
                        a.i.p("D4Ext v2.6 engine ready on attempt " + attempt);
                        applySavedAspectRatio(filesDir);
                    }
                }
            }

            if (trainerOk && bodyguardOk && extOk) {
                break;
            }
            try {
                Thread.sleep(attempt < 10 ? 350L : 700L);
            } catch (InterruptedException ignored) {
                break;
            }
        }

        try {
            a.h.b(filesDir);
        } catch (Throwable ignored) {}
    }

    /**
     * Lightweight fallback when the user disables the Trainer toggle in the Launcher:
     * keeps Custom Aspect Ratio and Low Memory Mode working if configured, with zero Trainer
     * hooks, zero :trainer process, and zero speedometer SHM polling thread.
     */
    private static void initNonTrainerGameHelpersOnly(String filesDir) {
        if (filesDir == null || filesDir.isEmpty()) return;
        boolean hasRatio = new File(filesDir, "d4t_custom_ratio.txt").isFile();
        boolean hasLowMem = hasActiveLowMemoryMode(filesDir);
        if (!hasRatio && !hasLowMem) return;
        for (int attempt = 0; attempt < 25; attempt++) {
            if (hasLowMem) {
                sTrainerReady = true;
                if (initSafe() == 0) {
                    if (hasRatio) applySavedAspectRatio(filesDir);
                    return;
                }
            } else if (hasRatio && ensureLoaded()) {
                applySavedAspectRatio(filesDir);
                return;
            }
            try {
                Thread.sleep(attempt < 10 ? 350L : 700L);
            } catch (InterruptedException ignored) {
                break;
            }
        }
    }

    private static boolean hasActiveLowMemoryMode(String filesDir) {
        File f = new File(filesDir, "d4t_low_mem.txt");
        if (!f.isFile()) return false;
        try (BufferedReader br = new BufferedReader(new FileReader(f))) {
            String line = br.readLine();
            if (line != null) {
                String t = line.trim();
                return "1".equals(t) || "2".equals(t);
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static void applySavedAspectRatio(String filesDir) {
        if (filesDir == null || filesDir.isEmpty()) return;
        File f = new File(filesDir, "d4t_custom_ratio.txt");
        if (!f.exists()) return;
        try (BufferedReader br = new BufferedReader(new FileReader(f))) {
            String line = br.readLine();
            if (line != null) {
                float ratio = Float.parseFloat(line.trim());
                if (ratio >= 0.5f && ratio <= 4.5f) {
                    setAspectRatio(ratio);
                }
            }
        } catch (Throwable ignored) {}
    }

    public static String execCommand(String cmd, boolean waitReply) {
        if (isOnlineBlocked()) {
            return ONLINE_BLOCKED_REPLY;
        }
        if (cmd != null) {
            if (cmd.startsWith("ext_sp_flags_sync:")) {
                try {
                    int fl = Integer.parseInt(cmd.substring("ext_sp_flags_sync:".length()).trim());
                    sPendingAutoSit = (fl & 1) != 0 ? 1 : 0;
                    sPendingDeleteOld = (fl & 2) != 0 ? 1 : 0;
                    sPendingInvinc = (fl & 4) != 0 ? 1 : 0;
                    sPendingPreUp = (fl & 8) != 0 ? 1 : 0;
                    sPendingPersist = (fl & 16) != 0 ? 1 : 0;
                } catch (Throwable ignored) {}
                return "OK";
            }
            if (cmd.startsWith("ext_sp_at_player:")) {
                sPendingAtPlayer = "ext_sp_at_player:0".equals(cmd) ? 0 : 1;
            } else if (cmd.startsWith("ext_sp_persist_sync:")) {
                sPendingPersist = "ext_sp_persist_sync:0".equals(cmd) ? 0 : 1;
            } else if (cmd.startsWith("ext_spn_settings:")) {
                sPendingSpoonerSettings = cmd;
            }
        }
        if (!sReady) {
            if (initSafe() != 0) {
                return "-1|D4Ext waiting for game script thread";
            }
        }
        try {
            String res = nativeExecute(cmd, waitReply);
            return res != null ? res : "OK";
        } catch (Throwable t) {
            Log.e(TAG, "nativeExecute failed: " + cmd, t);
            return "-5|D4Ext execution error";
        }
    }

    public static String execBinderCommand(String id, int type, int intVal, float floatVal, String strVal, int extra) {
        StringBuilder sb = new StringBuilder();
        sb.append(id);
        if (strVal != null && !strVal.isEmpty()) {
            sb.append(':').append(strVal);
        } else if (type == 1) {
            sb.append(':').append(intVal);
        } else if (type == 2) {
            sb.append(':').append(floatVal);
        } else if (type == 3 || type == 4) {
            sb.append(':').append(intVal);
        }
        String r = execCommand(sb.toString(), false);
        if (r.startsWith("ERR:") || r.startsWith("-")) {
            return "-1|" + r;
        }
        return "0|" + r;
    }

    public static void setTouchInput(int mode, float mx, float my, float mz, float lx, float ly, float speed, int actions) {
        if (!sReady || isOnlineBlocked()) return;
        try {
            nativeSetTouchInput(mode, mx, my, mz, lx, ly, speed, actions);
        } catch (Throwable ignored) {}
    }

    public static void setAspectRatio(float ratio) {
        if (!sLoaded) ensureLoaded();
        if (!sLoaded) return;
        try {
            nativeSetAspectRatio(ratio);
        } catch (Throwable ignored) {}
    }

    public static void setTouchOffset(float offX, float offY) {
        if (!sLoaded) ensureLoaded();
        if (!sLoaded) return;
        try {
            nativeSetTouchOffset(offX, offY);
        } catch (Throwable ignored) {}
    }

    /**
     * Synchronizes both touch offset (Fit-mode black-bar margins) AND logical touch viewport
     * dimensions (physical screen in Stretch/CustomRes or centered frame in Fit) so libgtav.so's
     * on-screen touch controls never blow up when SurfaceHolder.setFixedSize() shrinks the render buffer.
     */
    public static void setTouchViewport(float offX, float offY, int winW, int winH) {
        if (!sLoaded) ensureLoaded();
        if (!sLoaded) return;
        try {
            nativeSetTouchViewport(offX, offY, winW, winH);
            GameWindow.viewport(offX,offY,winW,winH);
        } catch (Throwable ignored) {}
    }

    public static void setGamepadConfig(int[] cfg) {
        if (cfg == null || cfg.length < 5 || isOnlineBlocked()) return;
        if (!sLoaded) ensureLoaded();
        if (!sLoaded) return;
        try {
            nativeSetGamepadConfig(cfg);
        } catch (Throwable ignored) {}
    }

    public static void setMenuState(boolean open) {
        if (isOnlineBlocked()) return;
        if (!sLoaded) ensureLoaded();
        if (!sLoaded) return;
        try {
            nativeSetMenuState(open);
        } catch (Throwable ignored) {}
    }

    /**
     * Forwards Android ComponentCallbacks2.onTrimMemory(level) / onLowMemory() from GTAVNativeActivity
     * to libd4ext.so's lock-free LowMemoryEngine (debounce + stepped frame-budgeted eviction).
     */
    public static void onTrimMemory(int level) {
        if (!sLoaded) return;
        try {
            nativeOnTrimMemory(level);
        } catch (Throwable ignored) {}
    }

    public static void onNativeGamepadEvent(int eventType, int arg) {
        if (isOnlineBlocked()) return;
        IBinder cb = sGamepadCb;
        if (cb == null || !cb.isBinderAlive()) return;
        Parcel data = Parcel.obtain();
        try {
            data.writeInterfaceToken(GP_CB_IFACE);
            data.writeInt(eventType);
            data.writeInt(arg);
            cb.transact(GP_CB_TX_EVENT, data, null, IBinder.FLAG_ONEWAY);
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
        }
    }

    public static boolean handleExtraTransact(int code, Parcel data, Parcel reply) {
        if (code >= TX_SET_TOUCH && code <= TX_SET_MENU_STATE && isOnlineBlocked()) {
            data.enforceInterface(IFACE);
            if (reply != null) {
                reply.writeNoException();
                if (code == TX_EXEC_SYNC) {
                    reply.writeString(ONLINE_BLOCKED_REPLY);
                }
            }
            return true;
        }
        if (code == TX_SET_TOUCH) {
            data.enforceInterface(IFACE);
            int mode = data.readInt();
            float mx = data.readFloat();
            float my = data.readFloat();
            float mz = data.readFloat();
            float lx = data.readFloat();
            float ly = data.readFloat();
            float speed = data.readFloat();
            int actions = data.readInt();
            setTouchInput(mode, mx, my, mz, lx, ly, speed, actions);
            if (reply != null) reply.writeNoException();
            return true;
        }
        if (code == TX_EXEC_SYNC) {
            data.enforceInterface(IFACE);
            String cmd = data.readString();
            boolean waitReply = data.readInt() != 0;
            String out = execCommand(cmd, waitReply);
            if (reply != null) {
                reply.writeNoException();
                reply.writeString(out);
            }
            return true;
        }
        if (code == TX_SET_ASPECT) {
            data.enforceInterface(IFACE);
            float ratio = data.readFloat();
            setAspectRatio(ratio);
            if (reply != null) reply.writeNoException();
            return true;
        }
        if (code == TX_REGISTER_GAMEPAD_CB) {
            data.enforceInterface(IFACE);
            final IBinder cb = data.readStrongBinder();
            sGamepadCb = cb;
            if (cb != null) {
                try {
                    cb.linkToDeath(new IBinder.DeathRecipient() {
                        @Override
                        public void binderDied() {
                            if (sGamepadCb == cb) sGamepadCb = null;
                        }
                    }, 0);
                } catch (Throwable ignored) {}
            }
            if (reply != null) reply.writeNoException();
            return true;
        }
        if (code == TX_SET_GAMEPAD_CONFIG) {
            data.enforceInterface(IFACE);
            int[] cfg = data.createIntArray();
            setGamepadConfig(cfg);
            if (reply != null) reply.writeNoException();
            return true;
        }
        if (code == TX_SET_MENU_STATE) {
            data.enforceInterface(IFACE);
            boolean open = data.readInt() != 0;
            setMenuState(open);
            if (reply != null) reply.writeNoException();
            return true;
        }
        return false;
    }

    private static boolean hasCustomAndroidDlcPack(String gameDir) {
        if (gameDir == null || gameDir.isEmpty()) return false;
        try {
            File dir = new File(gameDir, "update/android/dlcpacks");
            if (!dir.isDirectory()) {
                File cur = new File(gameDir);
                String[] segs = { "update", "android", "dlcpacks" };
                for (int i = 0; i < segs.length; i++) {
                    File next = new File(cur, segs[i]);
                    if (next.isDirectory()) {
                        cur = next;
                        continue;
                    }
                    File[] kids = cur.listFiles();
                    File found = null;
                    if (kids != null) {
                        for (int k = 0; k < kids.length; k++) {
                            File c = kids[k];
                            if (c != null && c.isDirectory() && segs[i].equalsIgnoreCase(c.getName())) {
                                found = c;
                                break;
                            }
                        }
                    }
                    if (found == null) return false;
                    cur = found;
                }
                dir = cur;
            }
            File[] packs = dir.listFiles();
            if (packs == null) return false;
            for (int i = 0; i < packs.length; i++) {
                File p = packs[i];
                if (p == null || !p.isDirectory()) continue;
                String lo = p.getName().toLowerCase(java.util.Locale.ROOT);
                if (!PedDlcSupport.isStockDlcPackName(lo)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean hasBaseX64DlcDir(String gameDir) {
        if (gameDir == null || gameDir.isEmpty()) return false;
        try {
            File direct = new File(gameDir, "update/x64/dlcpacks");
            if (direct.isDirectory()) return true;
            File cur = new File(gameDir);
            String[] segs = { "update", "x64", "dlcpacks" };
            for (int i = 0; i < segs.length; i++) {
                File next = new File(cur, segs[i]);
                if (next.isDirectory()) {
                    cur = next;
                    continue;
                }
                File[] kids = cur.listFiles();
                File found = null;
                if (kids != null) {
                    for (int k = 0; k < kids.length; k++) {
                        File c = kids[k];
                        if (c != null && c.isDirectory() && segs[i].equalsIgnoreCase(c.getName())) {
                            found = c;
                            break;
                        }
                    }
                }
                if (found == null) return false;
                cur = found;
            }
            return cur.isDirectory();
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static native void nativeSetModPoolTier(int tier, boolean heavy);
    private static native boolean nativeInstallEarlyBootHooks();
    private static native boolean nativeInstallModsRedirect(String gameDir, String[] modsDirs, String internalFilesDir, String extFilesDir);
    private static native int nativeInit();
    private static native boolean nativeIsReady();
    private static native String nativeExecute(String cmd, boolean waitReply);
    private static native void nativeSetTouchInput(int mode, float mx, float my, float mz, float lx, float ly, float speed, int actions);
    private static native void nativeSetAspectRatio(float ratio);
    private static native void nativeSetTouchOffset(float offX, float offY);
    private static native void nativeSetTouchViewport(float offX, float offY, int winW, int winH);
    private static native void nativeSetGamepadConfig(int[] cfg);
    private static native void nativeSetMenuState(boolean open);
    private static native void nativeOnTrimMemory(int level);
    static native boolean nativePurgeIdleHeap();
}
