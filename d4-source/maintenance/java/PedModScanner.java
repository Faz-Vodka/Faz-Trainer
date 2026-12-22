package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.thegwchr.fuzzy.PedDlcSupport;

import java.io.File;
import java.io.FileInputStream;
import java.io.RandomAccessFile;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.BitSet;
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
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.Inflater;

/**
 * Ultra-fast, zero-lag scanner for installed character / skin dlc.rpf mods.
 * Inspects only small RPF7 TOC headers (and small peds.meta / content.xml entries)
 * on a background thread and caches results by directory + file signature so reopening is 0 ms.
 */
public final class PedModScanner {
    public static final String SUBMENU_ID = "player_model_mods";
    public static final String DYNAMIC_PACK_PREFIX = "ped_mod_pack_";
    public static final String DYNAMIC_ITEM_PREFIX = "ext_pm_";

    private static final int MAGIC_RPF7 = 0x52504637;
    private static final int DIR_MARKER = 0x7FFFFF00;
    private static final int MAX_XML_BYTES = 8 * 1024 * 1024;
    private static final int MAX_RPF_ENTRIES = 200000;
    private static final int MAX_RPF_NAMES = 32 * 1024 * 1024;

    private static final Pattern XML_COMMENT = Pattern.compile("<!--.*?-->", Pattern.DOTALL);
    private static final Pattern INIT_DATAS_BLOCK = Pattern.compile(
            "<InitDatas\\b[^>]*>(.*?)</InitDatas>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);
    private static final Pattern PED_NAME_TAG = Pattern.compile("<(?:Name|ModelName)>\\s*([^<\\s]{2,64})\\s*</(?:Name|ModelName)>", Pattern.CASE_INSENSITIVE);
    private static final Pattern MANIFEST_PACK_PAT = Pattern.compile("\"dlcPackNames\"\\s*:\\s*\\[([^\\]]*)\\]");
    private static final Pattern MANIFEST_FILES_PAT = Pattern.compile("\"installedFiles\"\\s*:\\s*\\[([^\\]]*)\\]");
    private static final Pattern MANIFEST_GAME_PAT = Pattern.compile("\"gameFolder\"\\s*:\\s*\"([^\"]+)\"");
    private static final Pattern PREF_PATH_PAT = Pattern.compile("<string\\s+name=\"path\"[^>]*>([^<]*)</string>");
    private static final Pattern QUOTED_STR_PAT = Pattern.compile("\"([^\"]+)\"");

    private static final String[] PED_LEAF_PREFIXES = {
        "head_", "berd_", "hair_", "uppr_", "lowr_", "hand_", "feet_",
        "teef_", "accs_", "task_", "decl_", "jbib_",
        "p_head_", "p_eyes_", "p_ears_", "p_mouth_",
        "p_lhand_", "p_rhand_", "p_lwrist_", "p_rwrist_",
        "p_lhip_", "p_hip_", "p_lfoot_", "p_rfoot_"
    };

    private static final Set<String> IGNORED_DIR_NAMES = new HashSet<>(Arrays.asList(
        "peds", "streamedpeds", "componentpeds", "pedprops", "stream",
        "x64", "android", "common", "data", "models", "cdimages", "levels", "gta5"
    ));

    public static final class PedModPack {
        public final String packName;
        public final String relPath;
        public final File dlcFile;
        public final List<String> modelNames;

        PedModPack(String packName, String relPath, File dlcFile, List<String> modelNames) {
            this.packName = packName;
            this.relPath = relPath;
            this.dlcFile = dlcFile;
            this.modelNames = modelNames;
        }
    }

    private static final class ManifestInfo {
        final Set<String> dlcPackNames = new HashSet<>();
        final LinkedHashSet<String> gameFolders = new LinkedHashSet<>();
        final LinkedHashSet<File> directDlcFiles = new LinkedHashSet<>();
        long lastModified = 0L;
        long fileLength = 0L;
    }

    private static final class ScanRoot {
        final File dir;
        final boolean isModsDir;

        ScanRoot(File dir, boolean isModsDir) {
            this.dir = dir;
            this.isModsDir = isModsDir;
        }
    }

    private static final long SIG_RECHECK_TTL_MS = 3000L;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService SCAN_EXEC = ModScanQueue.WORKER;
    private static final Object SCAN_LOCK = new Object();
    private static volatile String sLastSignature = null;
    private static volatile long sLastSigCheckMs = 0L;
    private static volatile List<PedModPack> sCachedPacks = null;
    private static volatile boolean sScanning = false;
    private static volatile boolean sPendingForceRescan = false;
    private static volatile int sLastLang = 0;
    private static WeakReference<c.v> sPendingHostRef = null;

    private PedModScanner() {}

    public static void clearPendingCallbacks() {
        synchronized (SCAN_LOCK) {
            sPendingHostRef = null;
        }
    }

    /**
     * Instantly re-localizes dynamic Mods submenu entries from RAM cache (0 ms, zero disk I/O)
     * whenever the user switches Trainer language between English and Bahasa Indonesia.
     */
    public static void onLanguageChanged(c.v host) {
        if (host == null || host.e == null || host.f == null) return;
        int curLanguage = D4TLocale.languageIndex();
        if (sCachedPacks != null) {
            if (sLastLang != curLanguage) {
                applyPacksToMenu(host, sCachedPacks);
            }
        } else if (sScanning) {
            showScanningPlaceholder(host);
        } else {
            e.l sub = host.e.f(SUBMENU_ID);
            if (sub != null && sub.d != null && !sub.d.isEmpty() && sLastLang != curLanguage) {
                clearDynamicEntries(host.e);
                sLastLang = curLanguage;
            }
        }
    }

    public static void populateSubmenuAsync(final c.v host, final boolean forceRescan) {
        if (host == null || host.e == null || host.a == null) return;
        final Context ctx = host.a.getApplicationContext();
        final int curLanguage = D4TLocale.languageIndex();

        // Zero main-thread disk I/O fast path: serve RAM cache immediately, then verify folder signature off-thread if TTL elapsed
        if (!forceRescan && sCachedPacks != null) {
            e.l sub = host.e.f(SUBMENU_ID);
            if (sub == null || sub.d == null || sub.d.isEmpty() || sLastLang != curLanguage) {
                applyPacksToMenu(host, sCachedPacks);
            }
            final boolean startSigCheck;
            synchronized (SCAN_LOCK) {
                sPendingHostRef = new WeakReference<>(host);
                long now = SystemClock.uptimeMillis();
                if (!sScanning && (now - sLastSigCheckMs) >= SIG_RECHECK_TTL_MS) {
                    sScanning = true;
                    startSigCheck = true;
                } else {
                    startSigCheck = false;
                }
            }
            if (startSigCheck) {
                SCAN_EXEC.execute(new Runnable() {
                    @Override
                    public void run() {
                        List<PedModPack> updated = null;
                        try {
                            ManifestInfo mi = readManifestInfo(ctx);
                            String sig = computeQuickSignature(ctx, mi);
                            sLastSigCheckMs = SystemClock.uptimeMillis();
                            if (!sig.equals(sLastSignature)) {
                                updated = scanAllPedDlcPacks(ctx, mi);
                                sCachedPacks = updated;
                                sLastSignature = sig;
                            }
                        } catch (Throwable ignored) {
                        }
                        boolean relaunchForce;
                        WeakReference<c.v> hostRef = null;
                        synchronized (SCAN_LOCK) {
                            relaunchForce = sPendingForceRescan;
                            if (relaunchForce) {
                                sPendingForceRescan = false;
                            } else {
                                sScanning = false;
                                hostRef = sPendingHostRef;
                                sPendingHostRef = null;
                            }
                        }
                        if (relaunchForce) {
                            runFullPedScanWorker(ctx);
                            return;
                        }
                        if (updated != null && hostRef != null) {
                            final c.v targetHost = hostRef.get();
                            final List<PedModPack> result = updated;
                            if (targetHost != null) {
                                MAIN.post(new Runnable() {
                                    @Override
                                    public void run() {
                                        try {
                                            applyPacksToMenu(targetHost, result);
                                            if (SUBMENU_ID.equals(targetHost.h)) {
                                                targetHost.p();
                                                targetHost.q(false);
                                            }
                                        } catch (Throwable ignored) {}
                                    }
                                });
                            }
                        }
                    }
                });
            }
            return;
        }

        synchronized (SCAN_LOCK) {
            sPendingHostRef = new WeakReference<>(host);
            if (sScanning) {
                if (forceRescan) sPendingForceRescan = true;
                return;
            }
            sScanning = true;
            sPendingForceRescan = false;
        }

        // Show non-blocking status row immediately while background scan completes (~10 ms, 0 UI-thread I/O)
        showScanningPlaceholder(host);
        runFullPedScanWorker(ctx);
    }

    private static void runFullPedScanWorker(final Context ctx) {
        SCAN_EXEC.execute(new Runnable() {
            @Override
            public void run() {
                while (true) {
                    List<PedModPack> found = Collections.emptyList();
                    String sig = "";
                    try {
                        ManifestInfo mi = readManifestInfo(ctx);
                        sig = computeQuickSignature(ctx, mi);
                        found = scanAllPedDlcPacks(ctx, mi);
                    } catch (Throwable ignored) {
                    }
                    sCachedPacks = found;
                    sLastSignature = sig;
                    sLastSigCheckMs = SystemClock.uptimeMillis();

                    WeakReference<c.v> hostRef;
                    synchronized (SCAN_LOCK) {
                        if (sPendingForceRescan) {
                            sPendingForceRescan = false;
                            continue;
                        }
                        sScanning = false;
                        hostRef = sPendingHostRef;
                        sPendingHostRef = null;
                    }
                    final c.v targetHost = hostRef != null ? hostRef.get() : null;
                    if (targetHost != null) {
                        final List<PedModPack> result = found;
                        MAIN.post(new Runnable() {
                            @Override
                            public void run() {
                                try {
                                    applyPacksToMenu(targetHost, result);
                                    if (SUBMENU_ID.equals(targetHost.h)) {
                                        targetHost.p();
                                        targetHost.q(false);
                                    }
                                } catch (Throwable ignored) {}
                            }
                        });
                    }
                    return;
                }
            }
        });
    }

    private static void showScanningPlaceholder(c.v host) {
        clearDynamicEntries(host.e);
        sLastLang = D4TLocale.languageIndex();
        e.l sub = host.e.f(SUBMENU_ID);
        if (sub == null) return;
        addInfo(host, DYNAMIC_ITEM_PREFIX + "scanning", SUBMENU_ID,
                D4TLocale.tr("Scanning dlc.rpf mods..."), "",
                D4TLocale.tr("Looking for installed character & skin dlc.rpf folders."));
        host.e.c = null;
    }

    private static void applyPacksToMenu(final c.v host, List<PedModPack> packs) {
        if (host == null || host.e == null || host.f == null) return;
        clearDynamicEntries(host.e);
        sLastLang = D4TLocale.languageIndex();

        if (packs == null || packs.isEmpty()) {
            addInfo(host, DYNAMIC_ITEM_PREFIX + "empty", SUBMENU_ID,
                    D4TLocale.tr("No character/skin dlc.rpf mods found"), "",
                    D4TLocale.tr("Install character or skin dlc.rpf mods via Launcher Mods Manager or mods/ folder."));
        } else {
            int idx = 0;
            for (final PedModPack pack : packs) {
                idx++;
                String title = pack.packName + " (dlc.rpf)";
                int count = pack.modelNames.size();
                if (count <= 1) {
                    final String model = count == 1 ? pack.modelNames.get(0) : pack.packName;
                    String desc = D4TLocale.tr("Model") + ": " + model + "  •  " + pack.relPath;
                    addAction(host, DYNAMIC_ITEM_PREFIX + "p_" + idx, SUBMENU_ID,
                            title, desc, "mod dlc rpf ped skin " + pack.packName + " " + model,
                            new e.a() {
                                @Override public void a() {
                                    applyModModel(host, model);
                                }
                            });
                } else {
                    String packSubId = DYNAMIC_PACK_PREFIX + idx;
                    host.e.a.put(packSubId, new e.l(packSubId, title, SUBMENU_ID));
                    String desc = count + " " + D4TLocale.tr("character models") + "  •  " + pack.relPath;
                    addSubLink(host, DYNAMIC_ITEM_PREFIX + "l_" + idx, SUBMENU_ID, packSubId,
                            title, desc, "mod dlc rpf ped skin " + pack.packName);
                    int mIdx = 0;
                    for (final String model : pack.modelNames) {
                        mIdx++;
                        addAction(host, DYNAMIC_ITEM_PREFIX + "m_" + idx + "_" + mIdx, packSubId,
                                model,
                                D4TLocale.tr("Apply character model from") + " " + pack.packName + "/dlc.rpf",
                                "mod ped skin " + pack.packName + " " + model,
                                new e.a() {
                                    @Override public void a() {
                                        applyModModel(host, model);
                                    }
                                });
                    }
                }
            }
        }

        addAction(host, DYNAMIC_ITEM_PREFIX + "refresh", SUBMENU_ID,
                D4TLocale.tr("Refresh Mods List"),
                D4TLocale.tr("Rescan dlc.rpf folders for newly installed character & skin mods."),
                "refresh rescan mods dlc rpf",
                new e.a() {
                    @Override public void a() {
                        populateSubmenuAsync(host, true);
                    }
                });

        host.e.c = null;
    }

    private static void applyModModel(final c.v host, final String modelName) {
        if (host == null || modelName == null || modelName.isEmpty()) return;
        D4ExtClient.execAsync("ext_player_set_model:" + modelName, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(String res) {
                if (res == null) return;
                if ("INVALID_MODEL".equals(res)) {
                    host.w(D4TLocale.tr("Model unavailable") + ": " + modelName);
                } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                } else {
                    host.w(D4TLocale.tr("Model") + ": " + modelName);
                    D4TMenuRegistrar.scheduleWardrobeSync(host);
                }
            }
        });
    }

    private static void clearDynamicEntries(e.i reg) {
        if (reg == null) return;
        e.l sub = reg.f(SUBMENU_ID);
        if (sub != null && sub.d != null) {
            for (e.d item : sub.d) {
                if (item != null && item.a != null) reg.b.remove(item.a);
            }
            sub.d.clear();
        }
        List<String> oldSubIds = new ArrayList<>();
        for (String key : reg.a.keySet()) {
            if (key != null && key.startsWith(DYNAMIC_PACK_PREFIX)) {
                oldSubIds.add(key);
            }
        }
        for (String key : oldSubIds) {
            e.l psub = reg.a.remove(key);
            if (psub != null && psub.d != null) {
                for (e.d item : psub.d) {
                    if (item != null && item.a != null) reg.b.remove(item.a);
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // Cross-Process Game Directory, Mods Manifest & Case-Insensitive Root Discovery
    // -------------------------------------------------------------------------

    private static String readGameLocationDirect(Context ctx) {
        // Direct XML read bypasses Android cross-process SharedPreferences cache between Launcher and :trainer
        try {
            File dataDir = ctx.getApplicationInfo() != null && ctx.getApplicationInfo().dataDir != null
                    ? new File(ctx.getApplicationInfo().dataDir)
                    : ctx.getFilesDir().getParentFile();
            if (dataDir != null) {
                File prefXml = new File(dataDir, "shared_prefs/game-location.xml");
                if (prefXml.isFile() && prefXml.length() > 0 && prefXml.length() <= 65536) {
                    String xml = readSmallTextFile(prefXml, 65536);
                    if (xml != null) {
                        Matcher m = PREF_PATH_PAT.matcher(xml);
                        if (m.find()) {
                            String val = unescapeXml(m.group(1)).trim();
                            if (!val.isEmpty()) return val;
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        try {
            SharedPreferences sp = ctx.getSharedPreferences("game-location", Context.MODE_PRIVATE);
            String custom = sp != null ? sp.getString("path", "") : "";
            if (custom != null && !custom.trim().isEmpty()) return custom.trim();
        } catch (Throwable ignored) {}
        return "";
    }

    private static long getGameLocationPrefMtime(Context ctx) {
        try {
            File dataDir = ctx.getApplicationInfo() != null && ctx.getApplicationInfo().dataDir != null
                    ? new File(ctx.getApplicationInfo().dataDir)
                    : ctx.getFilesDir().getParentFile();
            if (dataDir != null) {
                File prefXml = new File(dataDir, "shared_prefs/game-location.xml");
                if (prefXml.isFile()) return prefXml.lastModified();
            }
        } catch (Throwable ignored) {}
        return 0L;
    }

    private static boolean isDisabledStashPath(File f) {
        if (f == null) return false;
        String norm = canonicalPath(f).replace('\\', '/').toLowerCase(Locale.ROOT);
        return norm.contains("/.d4t_mods_disabled/") || norm.endsWith("/.d4t_mods_disabled");
    }

    private static String canonicalPath(File f) {
        try { return f.getCanonicalPath(); } catch (Throwable t) { return f.getAbsolutePath(); }
    }

    private static List<File> collectGameRoots(Context ctx, ManifestInfo mi) {
        LinkedHashMap<String, File> map = new LinkedHashMap<>();
        // Strictly scope to the ACTIVE game folder (matches WeaponAddOnScanner & what the running
        // GTA V engine mounts), preventing inactive dual-version or historical manifest folders
        // from leaking unmounted ped mods into Model Changer > Mods.
        String customPath = readGameLocationDirect(ctx);
        if (!customPath.isEmpty()) {
            File customDir = new File(customPath);
            if (customDir.isDirectory()) {
                addUniqueDir(map, customDir);
                return new ArrayList<>(map.values());
            }
        }
        try {
            File def = ctx.getExternalFilesDir("game");
            if (def != null && def.isDirectory()) {
                addUniqueDir(map, def);
                return new ArrayList<>(map.values());
            }
        } catch (Throwable ignored) {}
        try {
            File[] extVols = ctx.getExternalFilesDirs(null);
            if (extVols != null) {
                for (File vol : extVols) {
                    if (vol == null) continue;
                    File g = findChildIgnoreCase(vol, "game");
                    File cand = g != null ? g : new File(vol, "game");
                    if (cand.isDirectory()) {
                        addUniqueDir(map, cand);
                        break;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return new ArrayList<>(map.values());
    }

    private static List<File> collectModsDirs(Context ctx, List<File> gameRoots) {
        LinkedHashMap<String, File> modsDirs = new LinkedHashMap<>();
        String primaryGamePath = gameRoots.isEmpty() ? "" : gameRoots.get(0).getAbsolutePath();
        try {
            ArrayList<String> activeMods = OpenIVModSync.collectActiveModsDirs(ctx, primaryGamePath);
            if (activeMods != null) {
                for (String mp : activeMods) {
                    if (mp != null && !mp.isEmpty()) {
                        File f = new File(mp);
                        if (!isDisabledStashPath(f)) addUniqueDir(modsDirs, f);
                    }
                }
            }
        } catch (Throwable ignored) {}
        for (File gr : gameRoots) {
            File m = findChildIgnoreCase(gr, "mods");
            if (m != null && !isDisabledStashPath(m)) addUniqueDir(modsDirs, m);
        }
        return new ArrayList<>(modsDirs.values());
    }

    private static List<ScanRoot> collectScanRoots(Context ctx, List<File> gameRoots, List<File> modsDirs) {
        LinkedHashMap<String, ScanRoot> roots = new LinkedHashMap<>();
        // 1. Scan ALL active mods/ directories FIRST (mods/ overrides are never treated as stock!)
        for (File md : modsDirs) {
            if (md == null || isDisabledStashPath(md)) continue;
            addDlcRootsUnder(roots, md, true);
            // Also allow direct mods/<packName>/dlc.rpf layout
            addScanRoot(roots, md, true);
        }
        // 2. Scan active game directory (update/android/dlcpacks, update/x64/dlcpacks, etc.)
        for (File gr : gameRoots) {
            addDlcRootsUnder(roots, gr, false);
        }
        return new ArrayList<>(roots.values());
    }

    private static List<ScanRoot> collectScanRoots(Context ctx, ManifestInfo mi) {
        List<File> gameRoots = collectGameRoots(ctx, mi);
        List<File> modsDirs = collectModsDirs(ctx, gameRoots);
        return collectScanRoots(ctx, gameRoots, modsDirs);
    }

    private static void addDlcRootsUnder(Map<String, ScanRoot> roots, File baseDir, boolean isModsDir) {
        if (baseDir == null || !baseDir.isDirectory()) return;
        addScanRoot(roots, resolvePathIgnoreCase(baseDir, "update", "android", "dlcpacks"), isModsDir);
        addScanRoot(roots, resolvePathIgnoreCase(baseDir, "update", "x64", "dlcpacks"), isModsDir);
        addScanRoot(roots, resolvePathIgnoreCase(baseDir, "android", "dlcpacks"), isModsDir);
        addScanRoot(roots, resolvePathIgnoreCase(baseDir, "x64", "dlcpacks"), isModsDir);
        addScanRoot(roots, resolvePathIgnoreCase(baseDir, "dlcpacks"), isModsDir);
    }

    private static File resolvePathIgnoreCase(File base, String... segs) {
        File cur = base;
        for (String seg : segs) {
            if (cur == null || !cur.isDirectory()) return null;
            File direct = new File(cur, seg);
            if (direct.isDirectory()) {
                cur = direct;
            } else {
                cur = findChildIgnoreCase(cur, seg);
            }
        }
        return (cur != null && cur.isDirectory()) ? cur : null;
    }

    private static File findChildIgnoreCase(File parent, String target) {
        if (parent == null || target == null || !parent.isDirectory()) return null;
        File direct = new File(parent, target);
        if (direct.exists()) return direct;
        File[] kids = parent.listFiles();
        if (kids == null) return null;
        for (File k : kids) {
            if (k != null && target.equalsIgnoreCase(k.getName())) return k;
        }
        return null;
    }

    private static void addUniqueDir(Map<String, File> map, File d) {
        if (d == null || !d.exists() || !d.isDirectory()) return;
        String key;
        try { key = d.getCanonicalPath(); } catch (Throwable t) { key = d.getAbsolutePath(); }
        if (!map.containsKey(key)) map.put(key, d);
    }

    private static void addScanRoot(Map<String, ScanRoot> map, File d, boolean isModsDir) {
        if (d == null || !d.exists() || !d.isDirectory()) return;
        String key;
        try { key = d.getCanonicalPath(); } catch (Throwable t) { key = d.getAbsolutePath(); }
        ScanRoot existing = map.get(key);
        if (existing == null || (!existing.isModsDir && isModsDir)) {
            map.put(key, new ScanRoot(d, isModsDir));
        }
    }

    private static File findDlcRpfFile(File packDir) {
        if (packDir == null || !packDir.isDirectory()) return null;
        File direct = new File(packDir, "dlc.rpf");
        if (direct.isFile() && direct.length() >= 32) return direct;
        File[] kids = packDir.listFiles();
        if (kids == null) return null;
        for (File k : kids) {
            if (k != null && k.isFile() && "dlc.rpf".equalsIgnoreCase(k.getName()) && k.length() >= 32) {
                return k;
            }
        }
        return null;
    }

    private static String computeQuickSignature(Context ctx, ManifestInfo mi) {
        StringBuilder sb = new StringBuilder(512);
        boolean modsOff = ctx != null && OpenIVModSync.isOpenIvDisabled(ctx);
        sb.append("oiv:").append(modsOff ? '0' : '1').append('|');
        if (modsOff) return sb.toString();
        sb.append("v:").append(GameVersionDetector.is173Cached() ? '1' : '0').append('|');
        sb.append("pref:").append(getGameLocationPrefMtime(ctx)).append('|');
        if (mi != null) {
            sb.append("mf:").append(mi.lastModified).append(':').append(mi.fileLength).append('|');
        }
        Set<String> manifestPacks = mi != null ? mi.dlcPackNames : Collections.<String>emptySet();
        for (ScanRoot sr : collectScanRoots(ctx, mi)) {
            sb.append(sr.dir.getAbsolutePath()).append(':').append(sr.dir.lastModified()).append('|');
            File[] kids = sr.dir.listFiles();
            if (kids != null) {
                sb.append(kids.length).append(';');
                for (File k : kids) {
                    if (k == null || !k.isDirectory()) continue;
                    String lower = k.getName().toLowerCase(Locale.ROOT);
                    if (lower.equals(".d4t_mods_disabled")) continue;
                    if (!sr.isModsDir && isStockPackName(lower)) continue;
                    File dlc = findDlcRpfFile(k);
                    if (dlc != null) {
                        sb.append(lower).append('=').append(dlc.length()).append('@').append(dlc.lastModified()).append(',');
                        continue;
                    }
                    if (IGNORED_DIR_NAMES.contains(lower) || lower.equals("update") || lower.equals("dlcpacks")) continue;
                    File[] subKids = k.listFiles();
                    if (subKids != null) {
                        for (File sk : subKids) {
                            if (sk == null || !sk.isDirectory()) continue;
                            String sl = sk.getName().toLowerCase(Locale.ROOT);
                            if (sl.equals(".d4t_mods_disabled")) continue;
                            if (!sr.isModsDir && isStockPackName(sl)) continue;
                            File sdlc = findDlcRpfFile(sk);
                            if (sdlc != null) {
                                sb.append(lower).append('/').append(sl).append('=').append(sdlc.length()).append('@').append(sdlc.lastModified()).append(',');
                            }
                        }
                    }
                }
            }
        }
        return sb.toString();
    }

    private static ManifestInfo readManifestInfo(Context ctx) {
        ManifestInfo info = new ManifestInfo();
        File extFiles = null;
        try { extFiles = ctx.getExternalFilesDir(null); } catch (Throwable ignored) {}
        File[] candidates = new File[]{
            new File(ctx.getFilesDir(), "mods/manifest.json"),
            new File(ctx.getFilesDir(), "mods_manifest.json"),
            extFiles != null ? new File(extFiles, "mods/manifest.json") : null,
            extFiles != null ? new File(extFiles, "mods_manifest.json") : null
        };
        for (File f : candidates) {
            if (f == null || !f.isFile() || f.length() <= 0 || f.length() > 4 * 1024 * 1024) continue;
            info.lastModified ^= f.lastModified();
            info.fileLength += f.length();
            String txt = readSmallTextFile(f, 4 * 1024 * 1024);
            if (txt == null) continue;

            // Collect gameFolder paths
            List<String> gfs = new ArrayList<>();
            Matcher gm = MANIFEST_GAME_PAT.matcher(txt);
            while (gm.find()) {
                String gf = unescapeJsonString(gm.group(1)).trim();
                if (!gf.isEmpty()) {
                    info.gameFolders.add(gf);
                    gfs.add(gf);
                }
            }

            // Collect dlcPackNames
            Matcher pm = MANIFEST_PACK_PAT.matcher(txt);
            while (pm.find()) {
                Matcher q = QUOTED_STR_PAT.matcher(pm.group(1));
                while (q.find()) {
                    String n = unescapeJsonString(q.group(1)).trim().toLowerCase(Locale.ROOT);
                    if (!n.isEmpty()) info.dlcPackNames.add(n);
                }
            }

            // Collect direct installed dlc.rpf paths
            Matcher fm = MANIFEST_FILES_PAT.matcher(txt);
            while (fm.find()) {
                Matcher q = QUOTED_STR_PAT.matcher(fm.group(1));
                while (q.find()) {
                    String rel = unescapeJsonString(q.group(1)).trim();
                    if (rel.toLowerCase(Locale.ROOT).endsWith("dlc.rpf")) {
                        File abs = new File(rel);
                        if (abs.isAbsolute() && abs.isFile()) {
                            info.directDlcFiles.add(abs);
                        } else {
                            for (String gf : gfs) {
                                File cand = new File(gf, rel);
                                if (cand.isFile()) info.directDlcFiles.add(cand);
                            }
                        }
                    }
                }
            }
        }
        return info;
    }

    private static String readSmallTextFile(File f, int maxBytes) {
        try (FileInputStream fis = new FileInputStream(f)) {
            int len = (int) Math.min(f.length(), maxBytes);
            byte[] data = new byte[len];
            int off = 0;
            while (off < len) {
                int r = fis.read(data, off, len - off);
                if (r <= 0) break;
                off += r;
            }
            return new String(data, 0, off, StandardCharsets.UTF_8);
        } catch (Throwable t) {
            return null;
        }
    }

    private static String unescapeJsonString(String s) {
        if (s == null || s.indexOf('\\') < 0) return s == null ? "" : s;
        return s.replace("\\/", "/").replace("\\\\", "\\").replace("\\\"", "\"");
    }

    private static String unescapeXml(String s) {
        if (s == null || s.indexOf('&') < 0) return s == null ? "" : s;
        return s.replace("&amp;", "&").replace("&lt;", "<").replace("&gt;", ">")
                .replace("&quot;", "\"").replace("&apos;", "'");
    }

    private static boolean isStockPackName(String lowerName) {
        return PedDlcSupport.isStockDlcPackName(lowerName);
    }

    // -------------------------------------------------------------------------
    // Core Scan & RPF7 Header Inspection
    // -------------------------------------------------------------------------

    private static List<PedModPack> scanAllPedDlcPacks(Context ctx, ManifestInfo mi) {
        if (ctx != null && OpenIVModSync.isOpenIvDisabled(ctx)) {
            return new ArrayList<>(0);
        }
        List<File> gameRoots = collectGameRoots(ctx, mi);
        List<File> modsDirs = collectModsDirs(ctx, gameRoots);
        String gamePrefix = gameRoots.isEmpty() ? "" : gameRoots.get(0).getAbsolutePath();

        Map<String, PedModPack> byLowerName = new LinkedHashMap<>();

        // 1. Scan discovered dlcpacks roots (mods/ roots first, then active game root; supports 1-level & 2-level nested)
        // Only skip stock DLC pack folders in base game roots; inside mods/ scan modded overrides too (stock peds are filtered by model name).
        for (ScanRoot sr : collectScanRoots(ctx, gameRoots, modsDirs)) {
            File[] kids = sr.dir.listFiles();
            if (kids == null) continue;
            for (File packDir : kids) {
                if (packDir == null || !packDir.isDirectory()) continue;
                String packName = packDir.getName();
                String lower = packName.toLowerCase(Locale.ROOT);
                if (lower.equals(".d4t_mods_disabled")) continue;
                if (!sr.isModsDir && isStockPackName(lower)) continue;

                File dlcRpf = findDlcRpfFile(packDir);
                if (dlcRpf != null) {
                    if (!byLowerName.containsKey(lower)) {
                        inspectAndRegisterPack(ctx, dlcRpf, packName, lower, sr.isModsDir, gamePrefix, byLowerName);
                    }
                    continue;
                }
                // 2-level nested dlcpacks (e.g. dlcpacks/pedpack/anime/dlc.rpf)
                if (IGNORED_DIR_NAMES.contains(lower) || lower.equals("update") || lower.equals("dlcpacks")) continue;
                File[] subKids = packDir.listFiles();
                if (subKids == null) continue;
                for (File subDir : subKids) {
                    if (subDir == null || !subDir.isDirectory()) continue;
                    String subName = subDir.getName();
                    String subLower = subName.toLowerCase(Locale.ROOT);
                    if (subLower.equals(".d4t_mods_disabled")) continue;
                    if (byLowerName.containsKey(subLower)) continue;
                    if (!sr.isModsDir && isStockPackName(subLower)) continue;
                    File subDlc = findDlcRpfFile(subDir);
                    if (subDlc == null) continue;
                    inspectAndRegisterPack(ctx, subDlc, subName, subLower, sr.isModsDir, gamePrefix, byLowerName);
                }
            }
        }

        // 2. Also inspect direct custom dlc.rpf entries recorded in files/mods/manifest.json,
        // strictly scoped to active game/mods roots and excluding /.d4t_mods_disabled/ stash dirs
        // (matching WeaponAddOnScanner.collectAllDlcPacks).
        if (mi != null && !mi.directDlcFiles.isEmpty()) {
            ArrayList<String> activeRootPrefixes = new ArrayList<>();
            for (File gr : gameRoots) {
                if (gr != null) {
                    String cp = canonicalPath(gr).replace('\\', '/').toLowerCase(Locale.ROOT);
                    if (!cp.endsWith("/")) cp = cp + "/";
                    activeRootPrefixes.add(cp);
                }
            }
            for (File md : modsDirs) {
                if (md != null) {
                    String cp = canonicalPath(md).replace('\\', '/').toLowerCase(Locale.ROOT);
                    if (!cp.endsWith("/")) cp = cp + "/";
                    activeRootPrefixes.add(cp);
                }
            }
            for (File dlcRpf : mi.directDlcFiles) {
                if (dlcRpf == null || !dlcRpf.isFile() || dlcRpf.length() < 32) continue;
                File parent = dlcRpf.getParentFile();
                if (parent == null) continue;
                String packName = parent.getName();
                String lower = packName.toLowerCase(Locale.ROOT);
                if (byLowerName.containsKey(lower)) continue;
                String canonNorm = canonicalPath(dlcRpf).replace('\\', '/').toLowerCase(Locale.ROOT);
                // Never scan stashed/disabled mods or historical manifest files from an inactive game folder
                if (canonNorm.contains("/.d4t_mods_disabled/")) continue;
                boolean underActive = false;
                for (String pref : activeRootPrefixes) {
                    if (canonNorm.startsWith(pref)) {
                        underActive = true;
                        break;
                    }
                }
                if (!underActive) continue;
                boolean inMods = canonNorm.contains("/mods/");
                if (!inMods && isStockPackName(lower)) continue;
                inspectAndRegisterPack(ctx, dlcRpf, packName, lower, inMods, gamePrefix, byLowerName);
            }
        }

        List<PedModPack> out = new ArrayList<>(byLowerName.values());
        Collections.sort(out, new Comparator<PedModPack>() {
            @Override
            public int compare(PedModPack a, PedModPack b) {
                return a.packName.compareToIgnoreCase(b.packName);
            }
        });
        return out;
    }

    private static void inspectAndRegisterPack(
            Context ctx,
            File dlcRpf,
            String packName,
            String lower,
            boolean fromModsDir,
            String gamePrefix,
            Map<String, PedModPack> byLowerName) {
        PedInspectResult res = inspectDlcRpf(ctx, dlcRpf, lower, fromModsDir);
        if (res != null && res.isPedMod) {
            List<String> models = new ArrayList<>(res.models.values());
            Collections.sort(models, String.CASE_INSENSITIVE_ORDER);
            String rel = dlcRpf.getAbsolutePath();
            if (!gamePrefix.isEmpty() && rel.startsWith(gamePrefix)) {
                rel = rel.substring(gamePrefix.length());
                if (rel.startsWith("/") || rel.startsWith("\\")) rel = rel.substring(1);
            }
            byLowerName.put(lower, new PedModPack(packName, rel, dlcRpf, models));
        }
    }

    static final class PedInspectResult {
        boolean isPedMod;
        boolean hasPedSignal;
        boolean hasVehicleOrWeaponSignal;
        Set<String> contentPedMetaTargets;
        // Case-insensitive maps: lowerName -> displayName
        final LinkedHashMap<String, String> metaModels = new LinkedHashMap<>();
        final LinkedHashMap<String, String> streamedDirModels = new LinkedHashMap<>();
        final LinkedHashMap<String, String> pedRpfModels = new LinkedHashMap<>();
        final LinkedHashMap<String, String> yftBases = new LinkedHashMap<>();
        final LinkedHashMap<String, String> ymtBases = new LinkedHashMap<>();
        final LinkedHashMap<String, String> yddBases = new LinkedHashMap<>();
        final LinkedHashMap<String, String> models = new LinkedHashMap<>();

        void addUnique(Map<String, String> target, String name) {
            if (name == null) return;
            String trimmed = name.trim();
            if (!isValidModelName(trimmed)) return;
            String key = trimmed.toLowerCase(Locale.ROOT);
            if (!target.containsKey(key)) target.put(key, trimmed);
        }
    }

    static PedInspectResult inspectDlcRpf(File dlcRpf, String packLower) {
        return inspectDlcRpf(null, dlcRpf, packLower, false);
    }

    static PedInspectResult inspectDlcRpf(Context ctx, File dlcRpf, String packLower) {
        return inspectDlcRpf(ctx, dlcRpf, packLower, false);
    }

    static PedInspectResult inspectDlcRpf(Context ctx, File dlcRpf, String packLower, boolean fromModsDir) {
        PedInspectResult res = new PedInspectResult();
        if (!fromModsDir && isStockPackName(packLower)) {
            return res;
        }
        try (RandomAccessFile raf = new RandomAccessFile(dlcRpf, "r")) {
            long fileLen = raf.length();
            String rpfName = dlcRpf.getName();
            boolean parsed = parseRpfToc(ctx, raf, 0L, fileLen, rpfName, "", false, 0, res);
            if (!parsed) {
                // Header encrypted or unreadable: only include if non-stock pack name unambiguously signals a custom ped mod
                if (looksLikePedPackName(packLower)) {
                    res.isPedMod = true;
                }
                return res;
            }
        } catch (Throwable t) {
            return null;
        }

        // Order-independent post-walk resolution:
        // 1. <model>.yft + <model>.ymt pair anywhere in dlc.rpf is a 100% unique GTA V ped signature!
        for (Map.Entry<String, String> e : res.ymtBases.entrySet()) {
            String key = e.getKey();
            if (res.yftBases.containsKey(key)) {
                res.hasPedSignal = true;
                res.addUnique(res.models, res.yftBases.get(key));
            }
        }

        // 1b. <model>.yft + <model>.ydd pair (non-streamed AddonPed without .ymt; vehicles never pair .yft + .ydd!)
        if (!res.hasVehicleOrWeaponSignal) {
            for (Map.Entry<String, String> e : res.yddBases.entrySet()) {
                String key = e.getKey();
                if (res.yftBases.containsKey(key)) {
                    res.hasPedSignal = true;
                    res.addUnique(res.models, res.yftBases.get(key));
                }
            }
        }

        // 2. Authoritative models from peds.meta / *ped*.meta
        for (String m : res.metaModels.values()) {
            res.addUnique(res.models, m);
        }

        // 3. Streamed ped component folders (e.g. cj/head_000_r.ydd, player_one/uppr_000_u.ydd)
        for (String m : res.streamedDirModels.values()) {
            res.addUnique(res.models, m);
        }

        // 4. Models found directly inside explicitly ped-named RPFs (peds.rpf, streamedpeds.rpf, etc.)
        for (String m : res.pedRpfModels.values()) {
            res.addUnique(res.models, m);
        }

        // 5. Fallback for non-streamed peds inside stream.rpf when ped signal is confirmed (and not vehicle/weapon pack)
        if (res.hasPedSignal && res.models.isEmpty() && !res.hasVehicleOrWeaponSignal) {
            for (String m : res.ymtBases.values()) {
                res.addUnique(res.models, m);
            }
            if (res.models.isEmpty()) {
                for (Map.Entry<String, String> e : res.yddBases.entrySet()) {
                    if (res.yftBases.containsKey(e.getKey())) {
                        res.addUnique(res.models, e.getValue());
                    }
                }
            }
            if (res.models.isEmpty()) {
                for (String m : res.yftBases.values()) {
                    res.addUnique(res.models, m);
                }
            }
        }

        // Filter out built-in vanilla GTA V ped models so only custom / additional character models appear
        List<String> stockKeys = new ArrayList<>();
        for (String key : res.models.keySet()) {
            if (PedDlcSupport.isStockPedModelName(key)) {
                stockKeys.add(key);
            }
        }
        for (String sk : stockKeys) {
            res.models.remove(sk);
        }

        if (!res.models.isEmpty()) {
            if (res.hasPedSignal || !res.hasVehicleOrWeaponSignal) {
                res.isPedMod = true;
            }
        } else {
            res.isPedMod = false;
        }
        return res;
    }

    private static boolean isOpenEncryption(int enc) {
        // Note: 0x0FFFFFF9 is ENC_AES (AES-256-ECB encrypted TOC) — never treat as plaintext!
        return enc == 0 || enc == 0x0FFFFFFF || enc == 0x4E45504F;
    }

    private static boolean parseRpfToc(
            Context ctx,
            RandomAccessFile raf,
            long rpfBase,
            long rpfLen,
            String rpfName,
            String pathPrefix,
            boolean insidePedRpf,
            int depth,
            PedInspectResult out) {
        if (depth > 5 || rpfBase < 0 || rpfLen < 32) return false;
        try {
            byte[] hdr = new byte[16];
            raf.seek(rpfBase);
            if (readFully(raf, hdr, 0, 16) < 16) return false;
            int magic = readLeInt(hdr, 0);
            int entryCount = readLeInt(hdr, 4);
            int namesLen = readLeInt(hdr, 8);
            int enc = readLeInt(hdr, 12);

            if (magic != MAGIC_RPF7 || entryCount < 1 || entryCount > MAX_RPF_ENTRIES
                    || namesLen < 1 || namesLen > MAX_RPF_NAMES) {
                return false;
            }
            if (!WeaponAddOnScanner.isSupportedEncryption(enc)) return false;

            long tocBytes = (long) entryCount * 16L;
            if (16L + tocBytes + namesLen > rpfLen) return false;

            byte[] entries = new byte[(int) tocBytes];
            byte[] names = new byte[namesLen];
            if (readFully(raf, entries, 0, entries.length) < entries.length) return false;
            if (readFully(raf, names, 0, names.length) < names.length) return false;

            int encMode = WeaponAddOnScanner.decryptRpfTocTables(ctx, enc, entries, names, rpfName, (int) rpfLen);
            if (encMode < 0) return false;

            int nameShift = 0;
            while ((namesLen >>> nameShift) > 0x10000 && nameShift < 8) {
                nameShift++;
            }

            if (depth == 0) {
                Set<String> targets = WeaponAddOnScanner.extractContentXmlTargetsFromToc(
                        ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, encMode,
                        "PED_METADATA_FILE");
                if (targets != null && !targets.isEmpty()) {
                    out.contentPedMetaTargets = targets;
                    out.hasPedSignal = true;
                }
            }

            BitSet visited = new BitSet(entryCount);
            walkDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, 0,
                    pathPrefix, encMode, insidePedRpf, depth, visited, out);
            return true;
        } catch (Throwable t) {
            return false;
        }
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
            String dirPath,
            int parentEncMode,
            boolean insidePedRpf,
            int depth,
            BitSet visited,
            PedInspectResult out) {
        if (idx < 0 || idx >= entryCount || visited.get(idx)) return;
        visited.set(idx);

        int off = idx * 16;
        int w0 = readLeInt(entries, off);
        int w1 = readLeInt(entries, off + 4);
        int w2 = readLeInt(entries, off + 8);
        int w3 = readLeInt(entries, off + 12);
        if (w1 != DIR_MARKER) return;

        String dirName = idx == 0 ? "" : readCString(names, (w0 & 0xFFFF) << nameShift);
        String dirLower = dirName.toLowerCase(Locale.ROOT);
        String nextPath = dirPath.isEmpty() ? dirLower : (dirPath + "/" + dirLower);

        int first = w2;
        int count = w3;
        if (first < 0 || count <= 0 || first + count > entryCount) return;

        int pedComponentLeaves = 0;

        for (int c = first; c < first + count; c++) {
            int co = c * 16;
            int cw0 = readLeInt(entries, co);
            int cw1 = readLeInt(entries, co + 4);
            int cw2 = readLeInt(entries, co + 8);
            int cw3 = readLeInt(entries, co + 12);

            if (cw1 == DIR_MARKER) {
                walkDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, c,
                        nextPath, parentEncMode, insidePedRpf, depth, visited, out);
                continue;
            }

            int nameOff = (cw0 & 0xFFFF) << nameShift;
            String leaf = readCString(names, nameOff);
            if (leaf.isEmpty()) continue;
            String leafLower = leaf.toLowerCase(Locale.ROOT);

            // Detect vehicle / weapon negative signals (exclude weapon/vehicle packs from ped fallbacks)
            if (leafLower.equals("vehicles.meta") || leafLower.startsWith("vehicles_") || leafLower.endsWith("_vehicles.meta")
                    || leafLower.equals("handling.meta")
                    || leafLower.equals("carcols.meta") || leafLower.equals("carvariations.meta")
                    || leafLower.equals("weapons.meta") || leafLower.startsWith("weapons_") || leafLower.endsWith("_weapons.meta")
                    || leafLower.equals("weaponcomponents.meta")
                    || leafLower.equals("weaponarchetypes.meta")
                    || leafLower.equals("weaponanimations.meta")
                    || leafLower.equals("shop_weapon.meta")) {
                out.hasVehicleOrWeaponSignal = true;
            }

            // Detect nested RPFs, ped model metadata & content.xml (binary entries have bit 31 of cw1 == 0)
            boolean isResource = (cw1 < 0);
            if (!isResource) {
                int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
                long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
                int uncompSz = cw2;
                boolean encrypted = (cw3 != 0);

                if (leafLower.endsWith(".rpf")) {
                    boolean childPedRpf = insidePedRpf || isPedModelRpfName(leafLower);
                    if (!childPedRpf && shouldSkipNestedRpfForPedScan(leafLower, nextPath)) {
                        continue;
                    }
                    long uncompU = uncompSz & 0xFFFFFFFFL;
                    long compU = compSz & 0xFFFFFFFFL;
                    long childLen = (uncompU > 32L) ? uncompU : compU;
                    boolean isStored = (compSz == 0 || compSz == uncompSz);
                    if (!encrypted && isStored && childLen > 32L && dataOff + childLen <= rpfBase + rpfLen) {
                        parseRpfToc(ctx, raf, dataOff, childLen, leaf, nextPath + "/" + leafLower, childPedRpf, depth + 1, out);
                    }
                    continue;
                }

                boolean declaredPedMeta = (out.contentPedMetaTargets != null && out.contentPedMetaTargets.contains(leafLower));
                if (declaredPedMeta || isPedModelMetaFilename(leafLower)) {
                    byte[] plainBytes = WeaponAddOnScanner.readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                            rpfBase + rpfLen, parentEncMode, encrypted, leaf);
                    String xml = WeaponAddOnScanner.decodePlainXml(plainBytes);
                    if (xml != null) {
                        // Only treat as a ped signal if the XML actually defines CPedModelInfo__InitDataList
                        if (extractPedNamesFromXml(xml, out)) {
                            out.hasPedSignal = true;
                        }
                    } else if (declaredPedMeta || isStrictPedsMetaFilename(leafLower)) {
                        // Binary PSO/RBF or unreadable peds.meta still signals a ped pack for .yft/.ymt resolution
                        out.hasPedSignal = true;
                    }
                } else if (leafLower.equals("content.xml")) {
                    byte[] plainBytes = WeaponAddOnScanner.readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                            rpfBase + rpfLen, parentEncMode, encrypted, leaf);
                    String xml = WeaponAddOnScanner.decodePlainXml(plainBytes);
                    if (xml != null) {
                        String xmlUp = xml.toUpperCase(Locale.ROOT);
                        if (xmlUp.contains("WEAPONINFO_FILE")
                                || xmlUp.contains("WEAPON_METADATA_FILE")
                                || xmlUp.contains("WEAPONCOMPONENTSINFO_FILE")
                                || xmlUp.contains("WEAPON_ANIMATIONS_FILE")
                                || xmlUp.contains("WEAPON_SHOP_INFO_METADATA_FILE")
                                || xmlUp.contains("VEHICLE_METADATA_FILE")
                                || xmlUp.contains("HANDLING_FILE")
                                || xmlUp.contains("VEHICLE_VARIATION_FILE")
                                || xmlUp.contains("CARCOLS_FILE")) {
                            out.hasVehicleOrWeaponSignal = true;
                        }
                        // Only genuine ped model/stream declarations count as ped signals.
                        // Explicitly EXCLUDE PED_PERSONALITY_FILE (used by weapon mods for unholster/anim clips),
                        // PED_FIRST_PERSON_ASSET_DATA, PED_OVERLAY_FILE, and SHOP_PED_APPAREL_META_FILE.
                        if (xmlUp.contains("PED_METADATA_FILE")
                                || xmlUp.contains("PEDSTREAM_FILE")
                                || xmlUp.contains("/PEDS.META")
                                || xmlUp.contains("\\PEDS.META")
                                || xmlUp.contains("/PEDS.RPF")
                                || xmlUp.contains("\\PEDS.RPF")
                                || xmlUp.contains("STREAMEDPEDS.RPF")
                                || xmlUp.contains("COMPONENTPEDS.RPF")) {
                            out.hasPedSignal = true;
                        }
                    }
                }
            }

            // Detect streamed ped component leaves inside a folder (e.g. cj/head_000_r.ydd)
            if (isPedComponentLeaf(leafLower)) {
                pedComponentLeaves++;
                out.hasPedSignal = true;
            } else {
                // Fast extension gate first: avoids substring/lowercase/prefix allocations on .ytd/.ydr/.ycd/.gxt2/.meta
                boolean isYft = leafLower.endsWith(".yft");
                boolean isYmt = !isYft && leafLower.endsWith(".ymt");
                boolean isYdd = !isYft && !isYmt && leafLower.endsWith(".ydd");
                if (isYft || isYmt || isYdd) {
                    String base = stripExt(leaf);
                    String baseLower = stripExt(leafLower);
                    if (isCandidateModelBase(base, baseLower)) {
                        if (isYft) {
                            out.addUnique(out.yftBases, base);
                            if (insidePedRpf) {
                                out.hasPedSignal = true;
                                out.addUnique(out.pedRpfModels, base);
                            }
                        } else if (isYmt) {
                            if (!isSystemYmtName(baseLower)) {
                                out.addUnique(out.ymtBases, base);
                                if (insidePedRpf) {
                                    out.hasPedSignal = true;
                                    out.addUnique(out.pedRpfModels, base);
                                }
                            }
                        } else {
                            out.addUnique(out.yddBases, base);
                            if (insidePedRpf) {
                                out.hasPedSignal = true;
                                out.addUnique(out.pedRpfModels, base);
                            }
                        }
                    }
                }
            }
        }

        // If this directory holds streamed ped component leaves (head_*, uppr_*, etc.), its folder name IS a ped model!
        if (pedComponentLeaves >= 1 && !dirName.isEmpty()) {
            if (!IGNORED_DIR_NAMES.contains(dirLower) && !dirLower.endsWith("_p") && isValidModelName(dirName)) {
                out.addUnique(out.streamedDirModels, dirName);
            }
        }
    }

    private static boolean looksLikePedPackName(String packLower) {
        if (packLower == null || packLower.isEmpty()) return false;
        if (packLower.contains("weapon") || packLower.contains("gun") || packLower.contains("rifle")
                || packLower.contains("pistol") || packLower.contains("sniper")
                || packLower.contains("car") || packLower.contains("veh")
                || packLower.contains("moped") || packLower.contains("torpedo")
                || packLower.contains("expedition") || packLower.contains("charger")
                || packLower.contains("chariot") || packLower.contains("anim")
                || packLower.contains("sound") || packLower.contains("audio")) {
            return false;
        }
        return packLower.equals("addonpeds") || packLower.equals("peds")
                || packLower.equals("custompeds") || packLower.startsWith("ped_")
                || packLower.startsWith("peds_") || packLower.endsWith("_ped")
                || packLower.endsWith("_peds") || packLower.contains("addonped")
                || packLower.contains("pedpack") || packLower.contains("pedmod")
                || packLower.contains("pedskin") || packLower.contains("charskin");
    }

    private static boolean shouldSkipNestedRpfForPedScan(String leafLower, String nextPath) {
        if (leafLower == null) return false;
        // Skip language GXT2 packs (americandlc.rpf .. spanishdlc.rpf)
        if ((leafLower.endsWith("dlc.rpf") && !leafLower.equals("dlc.rpf"))
                || nextPath.endsWith("/lang") || nextPath.equals("lang")) {
            return true;
        }
        // Skip pure weapon/vehicle/tuning/audio/animation nested RPFs (never hold ped models)
        return leafLower.equals("weapons.rpf")
                || leafLower.startsWith("weapons_")
                || leafLower.startsWith("weapon_")
                || leafLower.equals("vehicles.rpf")
                || leafLower.startsWith("vehicles_")
                || leafLower.contains("vehiclemods")
                || leafLower.endsWith("_mods.rpf")
                || leafLower.contains("audio")
                || leafLower.contains("sfx")
                || leafLower.contains("radio")
                || leafLower.contains("anim")
                || nextPath.contains("/sfx")
                || nextPath.contains("/audio");
    }

    private static boolean isPedModelRpfName(String leafLower) {
        if (leafLower == null || !leafLower.endsWith(".rpf")) return false;
        if (leafLower.contains("anim") || leafLower.contains("clip")
                || leafLower.contains("weapon") || leafLower.contains("vehicle")
                || leafLower.contains("car") || leafLower.contains("prop")
                || leafLower.contains("audio") || leafLower.contains("sound")
                || leafLower.contains("voice") || leafLower.contains("moped")
                || leafLower.contains("torpedo") || leafLower.contains("expedition")
                || leafLower.contains("pedestal") || leafLower.contains("biped")) {
            return false;
        }
        return leafLower.equals("peds.rpf")
                || leafLower.equals("ped.rpf")
                || leafLower.equals("addonpeds.rpf")
                || leafLower.equals("streamedpeds.rpf")
                || leafLower.equals("componentpeds.rpf")
                || leafLower.equals("cutscenepeds.rpf")
                || leafLower.startsWith("peds_")
                || leafLower.startsWith("ped_")
                || leafLower.endsWith("_peds.rpf")
                || leafLower.endsWith("_ped.rpf")
                || leafLower.contains("streamedped")
                || leafLower.contains("componentped")
                || leafLower.contains("addonped");
    }

    private static boolean isStrictPedsMetaFilename(String leafLower) {
        return leafLower.equals("peds.meta")
                || leafLower.equals("peds.xml")
                || leafLower.equals("addonpeds.meta")
                || leafLower.equals("addonpeds.xml")
                || leafLower.equals("pedmodelinfo.meta")
                || leafLower.startsWith("peds_")
                || leafLower.endsWith("_peds.meta")
                || leafLower.endsWith("_peds.xml");
    }

    private static boolean isPedModelMetaFilename(String leafLower) {
        if (leafLower == null || (!leafLower.endsWith(".meta") && !leafLower.endsWith(".xml"))) return false;
        if (leafLower.equals("content.xml") || leafLower.equals("setup2.xml")
                || leafLower.equals("dlclist.xml")) {
            return false;
        }
        // Explicitly reject non-model ped/weapon/animation/clothing metadata files
        if (leafLower.contains("personality") || leafLower.contains("health")
                || leafLower.contains("bounds") || leafLower.contains("accuracy")
                || leafLower.contains("perception") || leafLower.contains("brawl")
                || leafLower.contains("damage") || leafLower.contains("overlay")
                || leafLower.contains("firstperson") || leafLower.contains("first_person")
                || leafLower.contains("apparel") || leafLower.contains("shop_")
                || leafLower.contains("cloth") || leafLower.contains("iksetting")
                || leafLower.contains("task") || leafLower.contains("motion")
                || leafLower.contains("nav") || leafLower.contains("weapon")
                || leafLower.contains("anim") || leafLower.contains("clip")
                || leafLower.contains("voice") || leafLower.contains("audio")
                || leafLower.contains("combat") || leafLower.contains("relation")
                || leafLower.contains("layout") || leafLower.contains("scenario")
                || leafLower.contains("dispatch") || leafLower.contains("ambient")
                || leafLower.contains("vehicle") || leafLower.contains("handling")
                || leafLower.contains("loadout") || leafLower.contains("pickup")
                || leafLower.contains("tattoo") || leafLower.contains("prop")
                || leafLower.contains("expression") || leafLower.contains("creature")) {
            return false;
        }
        return isStrictPedsMetaFilename(leafLower)
                || leafLower.equals("ped.meta")
                || leafLower.equals("ped.xml")
                || leafLower.endsWith("_ped.meta")
                || leafLower.endsWith("_ped.xml")
                || leafLower.contains("pedmodelinfo")
                || leafLower.contains("addonped");
    }

    private static boolean isCandidateModelBase(String base, String baseLower) {
        if (base.length() < 2 || base.length() > 64) return false;
        if (!isValidModelName(base)) return false;
        if (baseLower.endsWith("_p") || baseLower.endsWith("_hi") || baseLower.endsWith("+hi")
                || baseLower.endsWith("_lod") || baseLower.endsWith("_l1")
                || baseLower.endsWith("_l2") || baseLower.endsWith("_l3")) {
            return false;
        }
        if (baseLower.equals("peds") || baseLower.equals("pedpersonality")) return false;
        if (isNonPedIdentifierPrefix(baseLower)) return false;
        return !isPedComponentBase(baseLower);
    }

    private static boolean isNonPedIdentifierPrefix(String lower) {
        return lower.startsWith("w_ar_") || lower.startsWith("w_pi_") || lower.startsWith("w_sr_")
                || lower.startsWith("w_sg_") || lower.startsWith("w_sb_") || lower.startsWith("w_mg_")
                || lower.startsWith("w_me_") || lower.startsWith("w_lr_") || lower.startsWith("w_ex_")
                || lower.startsWith("w_am_") || lower.startsWith("w_at_")
                || lower.startsWith("weapon_") || lower.startsWith("component_") || lower.startsWith("gadget_")
                || lower.startsWith("unholster_") || lower.startsWith("loadout_") || lower.startsWith("pickup_")
                || lower.startsWith("slot_") || lower.startsWith("tint_")
                || lower.startsWith("prop_") || lower.startsWith("hei_prop_") || lower.startsWith("xm_prop_")
                || lower.startsWith("v_res_") || lower.startsWith("v_ind_") || lower.startsWith("v_ilev_")
                || lower.startsWith("v_ret_") || lower.startsWith("v_corp_") || lower.startsWith("v_med_")
                || lower.startsWith("v_serv_") || lower.startsWith("v_club_") || lower.startsWith("v_misc_")
                || lower.startsWith("clip_") || lower.startsWith("anim_") || lower.startsWith("move_");
    }

    private static boolean isSystemYmtName(String lower) {
        return lower.equals("peds") || lower.equals("pedpersonality")
                || lower.startsWith("pop") || lower.startsWith("scenario")
                || lower.startsWith("dispatch") || lower.startsWith("ambient")
                || lower.startsWith("car") || lower.startsWith("veh")
                || lower.startsWith("weapon") || lower.endsWith("_shop")
                || lower.contains("creaturemetadata") || lower.contains("relationships");
    }

    private static boolean isValidModelName(String name) {
        if (name == null || name.length() < 2 || name.length() > 64) return false;
        for (int i = 0; i < name.length(); i++) {
            char ch = name.charAt(i);
            boolean ok = (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')
                    || (ch >= '0' && ch <= '9') || ch == '_' || ch == '-';
            if (!ok) return false;
        }
        return true;
    }

    private static boolean isPedComponentLeaf(String lower) {
        if (!(lower.endsWith(".ydd") || lower.endsWith(".ytd") || lower.endsWith(".yld"))) return false;
        return isPedComponentBase(lower);
    }

    private static boolean isPedComponentBase(String lower) {
        for (String p : PED_LEAF_PREFIXES) {
            if (lower.startsWith(p)) return true;
        }
        return false;
    }

    private static String stripExt(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 ? name.substring(0, dot) : name;
    }

    private static boolean isPedModelInfoXml(String xmlLow) {
        if (xmlLow == null || xmlLow.isEmpty()) return false;
        // Reject personality / weapon / vehicle / clothing / animation XML documents outright
        if (xmlLow.contains("<cpedmodelinfo__personalitydatalist")
                || xmlLow.contains("<cweapon")
                || xmlLow.contains("<cvehicle")
                || xmlLow.contains("<chandling")
                || xmlLow.contains("<cpedinventoryloadout")
                || xmlLow.contains("<cpickup")
                || xmlLow.contains("<weaponshopitem")
                || xmlLow.contains("<shoppedapparel")
                || xmlLow.contains("<cpedfirstperson")
                || xmlLow.contains("<cclipset")) {
            return false;
        }
        if (xmlLow.contains("<cpedmodelinfo__initdatalist")) {
            return true;
        }
        // Fallback for stripped/custom peds.meta snippets: require <InitDatas> + at least one ped-specific tag
        return xmlLow.contains("<initdatas")
                && (xmlLow.contains("<pedtype")
                    || xmlLow.contains("<movementclipset")
                    || xmlLow.contains("<isstreamedgfx")
                    || xmlLow.contains("<propsname")
                    || xmlLow.contains("<pedcapsulename")
                    || xmlLow.contains("<clipdictionaryname")
                    || xmlLow.contains("<defaultunarmedweapon")
                    || xmlLow.contains("<decisionmakername")
                    || xmlLow.contains("<expressionsetname"));
    }

    /**
     * Parses ped model names strictly from verified CPedModelInfo__InitDataList <InitDatas> blocks.
     * Returns true iff the XML is a valid ped model definition document.
     */
    private static boolean extractPedNamesFromXml(String xml, PedInspectResult out) {
        if (xml == null || xml.isEmpty()) return false;
        String clean = xml.indexOf("<!--") >= 0 ? XML_COMMENT.matcher(xml).replaceAll("") : xml;
        String xmlLow = clean.toLowerCase(Locale.ROOT);
        if (!isPedModelInfoXml(xmlLow)) return false;

        Matcher im = INIT_DATAS_BLOCK.matcher(clean);
        boolean matchedBlock = false;
        while (im.find()) {
            matchedBlock = true;
            extractPedNamesFromScope(im.group(1), out);
        }
        if (!matchedBlock) {
            int initStart = xmlLow.indexOf("<initdatas");
            if (initStart < 0) return true; // Valid empty CPedModelInfo__InitDataList
            extractPedNamesFromScope(clean.substring(initStart), out);
        }
        return true;
    }

    private static void extractPedNamesFromScope(String scope, PedInspectResult out) {
        Matcher m = PED_NAME_TAG.matcher(scope);
        while (m.find()) {
            String name = m.group(1).trim();
            String nl = name.toLowerCase(Locale.ROOT);
            if (!name.isEmpty()
                    && !nl.equals("null") && !nl.equals("none") && !nl.equals("default")
                    && !isNonPedIdentifierPrefix(nl)) {
                out.addUnique(out.metaModels, name);
            }
        }
    }

    private static int readFully(RandomAccessFile raf, byte[] dst, int off, int len) throws Exception {
        int got = 0;
        while (got < len) {
            int r = raf.read(dst, off + got, len - got);
            if (r <= 0) break;
            got += r;
        }
        return got;
    }

    private static int readLeInt(byte[] b, int o) {
        return (b[o] & 0xFF)
                | ((b[o + 1] & 0xFF) << 8)
                | ((b[o + 2] & 0xFF) << 16)
                | ((b[o + 3] & 0xFF) << 24);
    }

    private static String readCString(byte[] names, int offset) {
        if (offset < 0 || offset >= names.length) return "";
        int end = offset;
        while (end < names.length && names[end] != 0) end++;
        return new String(names, offset, end - offset, StandardCharsets.UTF_8);
    }

    // -------------------------------------------------------------------------
    // Menu Item Builders (matching D4TMenuRegistrar)
    // -------------------------------------------------------------------------

    private static void addInfo(c.v host, String id, String parent, String title, String val, String desc) {
        if (host.e.f(parent) == null) return;
        e.b b = new e.b(id, parent, title, 10);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc != null ? desc : "";
        b.i = "mods " + title;
        b.w = val != null ? val : "";
        host.e.h(new e.d(b));
    }

    private static void addSubLink(c.v host, String id, String parent, String targetSub,
                                   String title, String desc, String tags) {
        if (host.e.f(parent) == null) return;
        e.b b = new e.b(id, parent, title, 1);
        b.f = targetSub;
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        host.e.h(new e.d(b));
    }

    private static void addAction(c.v host, String id, String parent,
                                  String title, String desc, String tags, e.a cb) {
        if (host.e.f(parent) == null) return;
        e.b b = new e.b(id, parent, title, 3);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        host.e.h(new e.d(b));
        host.f.c(id, cb);
    }
}
