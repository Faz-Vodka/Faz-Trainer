package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.thegwchr.fuzzy.PedDlcSupport;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.RandomAccessFile;
import java.lang.reflect.Method;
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
import java.util.zip.Inflater;
import javax.crypto.Cipher;
import javax.crypto.spec.SecretKeySpec;

/**
 * High-speed, zero-lag automatic scanner for installed GTA V Add-On weapon mods.
 *
 * Scans on a single low-priority background thread (0 UI-thread disk I/O) with folder-signature
 * caching (0 ms reopen):
 *   1. Custom dlc.rpf packs across mods/ and game dlcpacks/ roots (OPEN & NG TFIT2 RPF7, nested RPFs).
 *   2. Modded mods/update/update.rpf weapon metadata overrides (never touches stock update.rpf).
 *   3. Loose *weapon*.meta / shop_weapon*.meta files inside active mods/ directories.
 *   4. Extracts genuine Add-On weapon codes from CWeaponInfo / shop_weapon.meta (plain XML,
 *      deflate-compressed XML, and binary PSO/RBF fallback) while filtering out all built-in
 *      GTA V weapons, vehicle weapons, ammo types, and attachments.
 */
public final class WeaponAddOnScanner {
    static final int MAGIC_RPF7 = 0x52504637;
    static final int DIR_MARKER = 0x7FFFFF00;
    static final int ENC_NG      = 0x0FEFFFFF;
    static final int ENC_AES     = 0x0FFFFFF9;
    static final int ENC_AES_ALT = 0xFFFFFFF9;
    static final int ENC_MODE_OPEN  = 0;
    static final int ENC_MODE_NG    = 1;
    static final int ENC_MODE_AES1  = 2;
    static final int ENC_MODE_AES16 = 3;
    static final int MAX_XML_BYTES   = 16 * 1024 * 1024;
    static final int MAX_RPF_ENTRIES = 200000;
    static final int MAX_RPF_NAMES   = 32 * 1024 * 1024;
    static final long SIG_RECHECK_TTL_MS = 3000L;

    // XML extraction patterns
    static final Pattern XML_COMMENT_PAT = Pattern.compile("<!--.*?-->", Pattern.DOTALL);
    private static final Pattern CONTENT_ITEM_PAT = Pattern.compile(
            "<Item\\b[^>]*>(.*?)</Item>", Pattern.CASE_INSENSITIVE | Pattern.DOTALL);
    private static final Pattern CONTENT_FILENAME_PAT = Pattern.compile(
            "<filename>\\s*([^<]+?)\\s*</filename>", Pattern.CASE_INSENSITIVE);
    private static final Pattern CONTENT_FILETYPE_PAT = Pattern.compile(
            "<fileType>\\s*([^<\\s]+)\\s*</fileType>", Pattern.CASE_INSENSITIVE);
    private static final Pattern WEAPON_INFO_ITEM_START = Pattern.compile(
            "<Item\\b[^>]*type\\s*=\\s*[\"']CWeaponInfo[\"'][^>]*>", Pattern.CASE_INSENSITIVE);
    private static final Pattern NAME_TAG = Pattern.compile(
            "<Name>\\s*([^<\\s]{3,64})\\s*</Name>", Pattern.CASE_INSENSITIVE);
    private static final Pattern NAME_HASH_TAG = Pattern.compile(
            "<NameHash>\\s*([^<\\s]{3,64})\\s*</NameHash>", Pattern.CASE_INSENSITIVE);
    private static final Pattern WEAPON_CODE_STRICT = Pattern.compile(
            "\\b(WEAPON_[A-Z0-9_\\-]{2,48})\\b", Pattern.CASE_INSENSITIVE);
    private static final Pattern MANIFEST_PACK_PAT  = Pattern.compile("\"dlcPackNames\"\\s*:\\s*\\[([^\\]]*)\\]");
    private static final Pattern MANIFEST_FILES_PAT = Pattern.compile("\"installedFiles\"\\s*:\\s*\\[([^\\]]*)\\]");
    private static final Pattern MANIFEST_GAME_PAT  = Pattern.compile("\"gameFolder\"\\s*:\\s*\"([^\"]+)\"");
    private static final Pattern PREF_PATH_PAT      = Pattern.compile("<string\\s+name=\"path\"[^>]*>([^<]*)</string>");
    private static final Pattern QUOTED_STR_PAT     = Pattern.compile("\"([^\"]+)\"");

    private static final Set<String> UPPER_ACRONYMS = new HashSet<>(Arrays.asList(
            "AK", "AKM", "AK47", "AK74", "AR", "AR15", "M4", "M4A1", "M16", "M16A4",
            "M249", "M60", "M9", "M1911", "MP5", "MP7", "MP9", "MP40", "SMG", "LMG",
            "RPG", "RPG7", "MG", "MG42", "HK", "HK416", "FN", "MK", "MK2", "MK18",
            "XM3", "XM8", "SCAR", "AWP", "AWM", "SVD", "USP", "UMP", "UMP45", "G36",
            "G36C", "AUG", "FAMAS", "SPAS", "SPAS12", "P90", "PP19", "MAC10", "TEC9",
            "SIG", "SKS", "VSS", "PKM", "PKP", "PDW", "EMP", "BZ", "C4", "AP", "SNS",
            "WM", "AA12", "ACR", "AS", "VAL", "FAL", "FNFAL", "G17", "G18", "G19",
            "KAC", "L85", "M14", "M24", "M82", "M870", "M1014", "P226", "P250",
            "QBZ", "RPK", "SA58", "SR25", "SV98", "TAR21", "UZI", "VP9"
    ));

    public static final class AddOnWeapon {
        public final String displayName;
        public final String weaponCode;
        public final String sourcePack;

        AddOnWeapon(String displayName, String weaponCode, String sourcePack) {
            this.displayName = displayName;
            this.weaponCode = weaponCode;
            this.sourcePack = sourcePack;
        }
    }

    public interface ScanCallback {
        void onScanComplete(List<AddOnWeapon> weapons);
    }

    static final class ManifestInfo {
        final Set<String> dlcPackNames = new HashSet<>();
        final LinkedHashSet<String> gameFolders = new LinkedHashSet<>();
        final LinkedHashSet<File> directDlcFiles = new LinkedHashSet<>();
        long lastModified = 0L;
        long fileLength = 0L;
    }

    static final class ScanRoot {
        final File dir;
        final boolean isModsDir;

        ScanRoot(File dir, boolean isModsDir) {
            this.dir = dir;
            this.isModsDir = isModsDir;
        }
    }

    static final class DlcPackCandidate {
        final File dlcRpf;
        final String packName;
        final boolean fromModsDir;

        DlcPackCandidate(File dlcRpf, String packName, boolean fromModsDir) {
            this.dlcRpf = dlcRpf;
            this.packName = packName;
            this.fromModsDir = fromModsDir;
        }
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService SCAN_EXEC = createScannerExecutor();

    private static ExecutorService createScannerExecutor() {
        ThreadPoolExecutor exec = new ThreadPoolExecutor(
                1, 1, 30L, TimeUnit.SECONDS, new LinkedBlockingQueue<Runnable>(),
                new ThreadFactory() {
                    @Override
                    public Thread newThread(Runnable r) {
                        Thread t = new Thread(r, "d4-wpnmod-scan");
                        t.setDaemon(true);
                        t.setPriority(Thread.NORM_PRIORITY - 1);
                        return t;
                    }
                });
        exec.allowCoreThreadTimeOut(true);
        return exec;
    }

    private static final Object SCAN_LOCK = new Object();
    private static volatile String sLastSignature = null;
    private static volatile long sLastSigCheckMs = 0L;
    private static volatile List<AddOnWeapon> sCachedWeapons = null;
    private static volatile boolean sScanning = false;
    private static volatile boolean sPendingForceRescan = false;
    private static final List<ScanCallback> sPendingCallbacks = new ArrayList<>();

    // Lazy-cached reflection handle for optional NG RPF7 decryption & AES-256 key
    private static volatile boolean sNgInitDone = false;
    private static volatile Method sDecryptNgMethod = null;
    private static volatile byte[] sTfitBlob = null;
    private static volatile byte[] sAesKey = null;

    private WeaponAddOnScanner() {}

    public static void clearPendingCallbacks() {
        synchronized (SCAN_LOCK) {
            sPendingCallbacks.clear();
        }
    }

    public static List<AddOnWeapon> getCachedWeapons() {
        List<AddOnWeapon> cached = sCachedWeapons;
        return cached != null ? cached : Collections.<AddOnWeapon>emptyList();
    }

    public static boolean hasScannedOnce() {
        return sCachedWeapons != null;
    }

    public static boolean isScanning() {
        return sScanning;
    }

    private static void dispatchCallbacksOnMain(final List<ScanCallback> cbs, final List<AddOnWeapon> res) {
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
     * Triggers an async scan (or signature verification if cached) on the background thread
     * and invokes callback on the main thread when fresh results are ready.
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
            if (!forceRescan && sCachedWeapons != null) {
                long now = SystemClock.uptimeMillis();
                if ((now - sLastSigCheckMs) < SIG_RECHECK_TTL_MS) {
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
                    List<AddOnWeapon> updated = null;
                    try {
                        ManifestInfo mi = readManifestInfo(appCtx);
                        String sig = computeQuickSignature(appCtx, mi);
                        sLastSigCheckMs = SystemClock.uptimeMillis();
                        if (!sig.equals(sLastSignature)) {
                            updated = scanAllAddOnWeapons(appCtx, mi);
                            sCachedWeapons = updated;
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
                    List<AddOnWeapon> found = Collections.emptyList();
                    String sig = "";
                    try {
                        ManifestInfo mi = readManifestInfo(appCtx);
                        sig = computeQuickSignature(appCtx, mi);
                        found = scanAllAddOnWeapons(appCtx, mi);
                    } catch (Throwable ignored) {
                    }
                    sCachedWeapons = found;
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
     * Converts a raw GTA V weapon identifier (e.g. "WEAPON_M4A1_TACTICAL") into a clean,
     * user-friendly title (e.g. "M4A1 Tactical").
     */
    public static String formatDisplayName(String code) {
        if (code == null) return "";
        String s = code.trim();
        if (s.isEmpty()) return "";
        String up = s.toUpperCase(Locale.ROOT);
        if (up.startsWith("WEAPON_")) {
            s = s.substring(7);
        } else if (up.startsWith("GADGET_")) {
            s = s.substring(7);
        }
        String[] parts = s.replace('-', '_').split("_+");
        StringBuilder sb = new StringBuilder(s.length() + 4);
        for (String p : parts) {
            if (p.isEmpty()) continue;
            if (sb.length() > 0) sb.append(' ');
            String pu = p.toUpperCase(Locale.ROOT);
            if (UPPER_ACRONYMS.contains(pu) || (pu.length() <= 3 && hasDigit(pu))) {
                sb.append(pu);
            } else {
                sb.append(Character.toUpperCase(p.charAt(0)));
                if (p.length() > 1) {
                    sb.append(p.substring(1).toLowerCase(Locale.ROOT));
                }
            }
        }
        return sb.length() > 0 ? sb.toString() : code.trim();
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

    private static List<AddOnWeapon> scanAllAddOnWeapons(Context ctx, ManifestInfo mi) {
        if (ctx != null && OpenIVModSync.isOpenIvDisabled(ctx)) {
            return new ArrayList<>(0);
        }
        // key = UPPERCASE weaponCode -> AddOnWeapon (deduplicated across packs/roots)
        LinkedHashMap<String, AddOnWeapon> found = new LinkedHashMap<>();
        Set<String> scannedRpfPaths = new HashSet<>();

        List<File> gameRoots = collectGameRoots(ctx, mi);
        List<File> modsDirs = collectModsDirs(ctx, gameRoots);

        // 1 & 2. Scan all custom dlc.rpf packs (1-level & 2-level dlcpacks, mods/ overrides, manifest.json)
        for (DlcPackCandidate cand : collectAllDlcPacks(ctx, gameRoots, modsDirs, mi)) {
            String canon = canonicalPath(cand.dlcRpf);
            if (!scannedRpfPaths.add(canon)) continue;
            inspectWeaponRpf(ctx, cand.dlcRpf, cand.packName, false, found);
        }

        // 3. Scan modded mods/update/update2.rpf & update.rpf ONLY (never touches stock update*.rpf)
        for (File updRpf : collectModdedUpdateRpfs(modsDirs)) {
            String canon = canonicalPath(updRpf);
            if (scannedRpfPaths.add(canon)) {
                inspectWeaponRpf(ctx, updRpf, updRpf.getName(), true, found);
            }
        }

        // 4. Scan loose *weapon*.meta files inside mods/ directories (depth <= 5)
        for (File md : modsDirs) {
            scanLooseWeaponMetas(md, md.getName(), 0, found);
        }

        List<AddOnWeapon> out = new ArrayList<>(found.values());
        Collections.sort(out, new Comparator<AddOnWeapon>() {
            @Override
            public int compare(AddOnWeapon a, AddOnWeapon b) {
                return a.displayName.compareToIgnoreCase(b.displayName);
            }
        });
        return out;
    }

    private static void scanLooseWeaponMetas(File dir, String packHint, int depth, Map<String, AddOnWeapon> out) {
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
                scanLooseWeaponMetas(f, nextHint, depth + 1, out);
            } else if (f.isFile() && f.length() > 16 && f.length() <= MAX_XML_BYTES && isWeaponMetaFilename(lower)) {
                byte[] raw = readSmallBytes(f, MAX_XML_BYTES);
                if (raw != null) {
                    extractWeaponsFromMetaBytes(raw, lower, packHint, out);
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // RPF7 TOC & Weapon Metadata Inspection (OPEN + NG TFIT2 + Nested RPFs)
    // -------------------------------------------------------------------------

    static void inspectWeaponRpf(Context ctx, File rpfFile, String packName, boolean isUpdateRpf,
                                 Map<String, AddOnWeapon> out) {
        try (RandomAccessFile raf = new RandomAccessFile(rpfFile, "r")) {
            long fileLen = raf.length();
            parseRpfToc(ctx, raf, 0L, fileLen, rpfFile.getName(), packName, isUpdateRpf, 0, null, out);
        } catch (Throwable ignored) {}
    }

    private static boolean parseRpfToc(
            Context ctx,
            RandomAccessFile raf,
            long rpfBase,
            long rpfLen,
            String rpfName,
            String packName,
            boolean isUpdateRpf,
            int depth,
            Set<String> contentMetaTargets,
            Map<String, AddOnWeapon> out) {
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
            if (!isSupportedEncryption(enc)) return false;

            long tocBytes = (long) entryCount * 16L;
            if (16L + tocBytes + namesLen > rpfLen) return false;

            byte[] entries = new byte[(int) tocBytes];
            byte[] names = new byte[namesLen];
            if (readFully(raf, entries, 0, entries.length) < entries.length) return false;
            if (readFully(raf, names, 0, names.length) < names.length) return false;

            int encMode = decryptRpfTocTables(ctx, enc, entries, names, rpfName, (int) rpfLen);
            if (encMode < 0) return false;

            int nameShift = 0;
            while ((namesLen >>> nameShift) > 0x10000 && nameShift < 8) {
                nameShift++;
            }

            Set<String> targets = contentMetaTargets;
            if (!isUpdateRpf && depth == 0) {
                Set<String> fromContent = extractContentXmlTargetsFromToc(
                        ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, encMode,
                        "WEAPONINFO_FILE", "WEAPONINFO_FILE_PATCH", "WEAPON_SHOP_INFO_METADATA_FILE");
                if (fromContent != null && !fromContent.isEmpty()) {
                    targets = fromContent;
                }
            }

            boolean[] visited = new boolean[entryCount];
            walkDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, 0,
                    packName, isUpdateRpf, encMode, depth, targets, visited, out);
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
            String packName,
            boolean isUpdateRpf,
            int parentEncMode,
            int depth,
            Set<String> contentMetaTargets,
            boolean[] visited,
            Map<String, AddOnWeapon> out) {
        if (idx < 0 || idx >= entryCount || visited[idx]) return;
        visited[idx] = true;

        int off = idx * 16;
        int w1 = readLeInt(entries, off + 4);
        int w2 = readLeInt(entries, off + 8);
        int w3 = readLeInt(entries, off + 12);
        if (w1 != DIR_MARKER) return;

        int first = w2;
        int count = w3;
        if (first < 0 || count <= 0 || first + count > entryCount) return;

        for (int c = first; c < first + count; c++) {
            int co = c * 16;
            int cw0 = readLeInt(entries, co);
            int cw1 = readLeInt(entries, co + 4);
            int cw2 = readLeInt(entries, co + 8);
            int cw3 = readLeInt(entries, co + 12);

            if (cw1 == DIR_MARKER) {
                int dirNameOff = (cw0 & 0xFFFF) << nameShift;
                String subDirName = readCString(names, dirNameOff).toLowerCase(Locale.ROOT);
                // Inside update.rpf skip stock dlc_patch dirs that belong to official Rockstar packs
                if (isUpdateRpf && PedDlcSupport.isStockDlcPackName(subDirName)) {
                    continue;
                }
                walkDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, c,
                        packName, isUpdateRpf, parentEncMode, depth, contentMetaTargets, visited, out);
                continue;
            }

            // Binary entries only (bit 31 of cw1 == 0); skip resource entries (.ydr/.ytd/.yft)
            if (cw1 < 0) continue;

            int nameOff = (cw0 & 0xFFFF) << nameShift;
            String leaf = readCString(names, nameOff);
            if (leaf.isEmpty()) continue;
            String leafLower = leaf.toLowerCase(Locale.ROOT);

            int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
            long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
            int uncompSz = cw2;
            boolean encrypted = (cw3 != 0);

            if (leafLower.endsWith(".rpf")) {
                // Inside update.rpf skip huge stock patch RPFs; inside custom dlc.rpf skip asset/lang-only nested RPFs
                if (isUpdateRpf || shouldSkipNestedRpfForWeaponScan(leafLower)) continue;
                long uncompU = uncompSz & 0xFFFFFFFFL;
                long compU = compSz & 0xFFFFFFFFL;
                long childLen = (uncompU > 32L) ? uncompU : compU;
                boolean isStored = (compSz == 0 || compSz == uncompSz);
                if (!encrypted && isStored && childLen > 32L && dataOff + childLen <= rpfBase + rpfLen) {
                    parseRpfToc(ctx, raf, dataOff, childLen, leaf, packName, false, depth + 1, contentMetaTargets, out);
                }
                continue;
            }

            boolean declaredWeaponMeta = (contentMetaTargets != null && contentMetaTargets.contains(leafLower));
            if (declaredWeaponMeta || isWeaponMetaFilename(leafLower)) {
                byte[] plain = readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                        rpfBase + rpfLen, parentEncMode, encrypted, leaf);
                if (plain != null) {
                    extractWeaponsFromMetaBytes(plain, leafLower, packName, out);
                }
            }
        }
    }

    private static boolean shouldSkipNestedRpfForWeaponScan(String leafLower) {
        if (leafLower == null) return false;
        // Skip language packs (americandlc.rpf .. spanishdlc.rpf) and pure mesh/texture/audio/anim RPFs
        if (leafLower.endsWith("dlc.rpf") && !leafLower.equals("dlc.rpf")) return true;
        return leafLower.equals("weapons.rpf")
                || leafLower.equals("weapon_camos.rpf")
                || leafLower.equals("vehicles.rpf")
                || leafLower.contains("vehiclemods")
                || leafLower.endsWith("_mods.rpf")
                || leafLower.equals("peds.rpf")
                || leafLower.equals("streamedpeds.rpf")
                || leafLower.equals("componentpeds.rpf")
                || leafLower.equals("stream.rpf")
                || leafLower.contains("audio")
                || leafLower.contains("sfx")
                || leafLower.contains("radio")
                || leafLower.contains("anim");
    }

    private static boolean isWeaponMetaFilename(String lower) {
        if (!lower.endsWith(".meta") && !lower.endsWith(".xml")) return false;
        if (lower.equals("content.xml") || lower.equals("setup2.xml")
                || lower.equals("dlclist.xml") || lower.equals("extratitleupdatedata.meta")) {
            return false;
        }
        if (lower.contains("component") || lower.contains("animation")
                || lower.contains("archetype") || lower.contains("personality")
                || lower.contains("vehicle") || lower.contains("ped")) {
            return false;
        }
        return lower.equals("weapons.meta")
                || lower.startsWith("weapons_")
                || lower.startsWith("weapon_")
                || lower.endsWith("_weapons.meta")
                || lower.endsWith("_weapon.meta")
                || lower.equals("shop_weapon.meta")
                || lower.startsWith("shop_weapon")
                || lower.contains("weaponinfo")
                || (lower.contains("weapon") && lower.endsWith(".meta"));
    }

    /**
     * Parses weapon codes from plain XML weapons.meta / shop_weapon.meta, or binary PSO/RBF fallback.
     * Filters out all built-in GTA V weapons, ammo types, components, and vehicle weapons.
     */
    static void extractWeaponsFromMetaBytes(byte[] plain, String fileLower, String packName,
                                            Map<String, AddOnWeapon> out) {
        if (plain == null || plain.length < 12) return;

        boolean isBinaryPso = (plain[0] == 'P' && plain[1] == 'S' && plain[2] == 'I' && plain[3] == 'N')
                || (plain[0] == 'R' && plain[1] == 'B' && plain[2] == 'F' && plain[3] == '0');

        if (isBinaryPso) {
            // Binary PSO/RBF fallback: scan ASCII WEAPON_* tokens inside the weapon metadata blob
            String ascii = new String(plain, StandardCharsets.ISO_8859_1);
            Matcher m = WEAPON_CODE_STRICT.matcher(ascii);
            while (m.find()) {
                addCandidateWeapon(m.group(1), packName, out);
            }
            return;
        }

        String xml = decodePlainXml(plain);
        if (xml == null || xml.length() < 12) return;
        if (xml.indexOf("<!--") >= 0) {
            xml = XML_COMMENT_PAT.matcher(xml).replaceAll("");
        }

        boolean foundCWeaponInfo = false;

        // 1. Authoritative CWeaponInfo blocks inside weapons*.meta
        Matcher itemStart = WEAPON_INFO_ITEM_START.matcher(xml);
        while (itemStart.find()) {
            foundCWeaponInfo = true;
            int blockStart = itemStart.end();
            // Look ahead a bounded window (~600 chars) for the block's primary <Name> tag
            int searchEnd = Math.min(xml.length(), blockStart + 600);
            int nextItem = indexOfIgnoreCase(xml, "<Item", blockStart, searchEnd);
            if (nextItem > blockStart && nextItem < searchEnd) {
                searchEnd = nextItem;
            }
            String snippet = xml.substring(blockStart, searchEnd);
            Matcher nm = NAME_TAG.matcher(snippet);
            if (nm.find()) {
                addCandidateWeapon(nm.group(1), packName, out);
            }
        }

        // 2. shop_weapon*.meta <NameHash>WEAPON_...</NameHash> entries
        if (fileLower.contains("shop")) {
            Matcher nh = NAME_HASH_TAG.matcher(xml);
            while (nh.find()) {
                String code = nh.group(1).trim();
                if (code.toUpperCase(Locale.ROOT).startsWith("WEAPON_")) {
                    addCandidateWeapon(code, packName, out);
                }
            }
        }

        // 3. Fallback for simplified/custom weapons*.meta without explicit type="CWeaponInfo"
        if (!foundCWeaponInfo) {
            Matcher nm = NAME_TAG.matcher(xml);
            while (nm.find()) {
                String code = nm.group(1).trim();
                if (code.toUpperCase(Locale.ROOT).startsWith("WEAPON_")) {
                    addCandidateWeapon(code, packName, out);
                }
            }
        }
    }

    private static void addCandidateWeapon(String rawCode, String packName, Map<String, AddOnWeapon> out) {
        if (rawCode == null) return;
        String code = rawCode.trim();
        if (code.length() < 3 || code.length() > 64) return;
        if (!isValidIdentifier(code)) return;

        String up = code.toUpperCase(Locale.ROOT);
        if (WeaponCatalog.isStockWeaponCode(up)) return;
        // Guard against non-weapon identifiers inside custom XML
        if (up.equals("NULL") || up.equals("DEFAULT") || up.equals("NONE")
                || up.startsWith("WT_") || up.startsWith("WTD_") || up.startsWith("WCT_")
                || up.startsWith("W_") || up.startsWith("CLIP_") || up.startsWith("FX_")
                || up.startsWith("SLOT_") || up.startsWith("STAT_") || up.startsWith("AUDIO_")) {
            return;
        }
        if (!out.containsKey(up)) {
            out.put(up, new AddOnWeapon(formatDisplayName(up), up, packName != null ? packName : ""));
        }
    }

    static boolean isValidIdentifier(String s) {
        if (s == null || s.isEmpty()) return false;
        if (s.charAt(0) == '-' || s.charAt(s.length() - 1) == '-') return false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9') || c == '_' || c == '-';
            if (!ok) return false;
        }
        return true;
    }

    // -------------------------------------------------------------------------
    // Shared RPF7 Decryption (OPEN + NG TFIT2 + AES-256 0x0FFFFFF9) & content.xml
    // -------------------------------------------------------------------------

    static boolean isSupportedEncryption(int enc) {
        return isOpenEncryption(enc) || enc == ENC_NG || enc == ENC_AES || enc == ENC_AES_ALT;
    }

    static int decryptRpfTocTables(Context ctx, int enc, byte[] entries, byte[] names,
                                   String rpfName, int rpfLen) {
        if (isOpenEncryption(enc)) {
            return readLeInt(entries, 4) == DIR_MARKER ? ENC_MODE_OPEN : -1;
        }
        if (enc == ENC_NG) {
            if (!tryDecryptNg(ctx, entries, entries.length, rpfName, rpfLen)) return -1;
            if (!tryDecryptNg(ctx, names, names.length, rpfName, rpfLen)) return -1;
            return readLeInt(entries, 4) == DIR_MARKER ? ENC_MODE_NG : -1;
        }
        if (enc == ENC_AES || enc == ENC_AES_ALT) {
            if (enc == ENC_AES_ALT) {
                if (!tryDecryptAes(ctx, entries, entries.length, 16)) return -1;
                if (readLeInt(entries, 4) != DIR_MARKER) return -1;
                if (!tryDecryptAes(ctx, names, names.length, 16)) return -1;
                return ENC_MODE_AES16;
            }
            // Try 1-pass AES-256-ECB (Android/Console 0x0FFFFFF9), then 15 more passes (=16-pass PC AES)
            if (!tryDecryptAes(ctx, entries, entries.length, 1)) return -1;
            if (readLeInt(entries, 4) == DIR_MARKER) {
                if (!tryDecryptAes(ctx, names, names.length, 1)) return -1;
                return ENC_MODE_AES1;
            }
            if (!tryDecryptAes(ctx, entries, entries.length, 15)) return -1;
            if (readLeInt(entries, 4) == DIR_MARKER) {
                if (!tryDecryptAes(ctx, names, names.length, 16)) return -1;
                return ENC_MODE_AES16;
            }
        }
        return -1;
    }

    static boolean decryptPayloadInPlace(Context ctx, byte[] data, int len,
                                         int encMode, String leafName, int uncompSz) {
        if (encMode == ENC_MODE_OPEN) return true;
        if (encMode == ENC_MODE_NG) {
            return tryDecryptNg(ctx, data, len, leafName, uncompSz);
        }
        if (encMode == ENC_MODE_AES1) {
            return tryDecryptAes(ctx, data, len, 1);
        }
        if (encMode == ENC_MODE_AES16) {
            return tryDecryptAes(ctx, data, len, 16);
        }
        return false;
    }

    static boolean tryDecryptAes(Context ctx, byte[] data, int len, int passes) {
        if (data == null || len <= 0 || passes <= 0) return false;
        int aligned = len & ~15;
        if (aligned <= 0) return true;
        try {
            byte[] key = sAesKey;
            if (key == null && ctx != null) {
                key = Rpf7Tfit2Loader.readAesKeyFromContext(ctx);
                if (key != null) sAesKey = key;
            }
            if (key == null || key.length != 32) return false;
            Cipher cipher = Cipher.getInstance("AES/ECB/NoPadding");
            cipher.init(Cipher.DECRYPT_MODE, new SecretKeySpec(key, "AES"));
            int chunkLen = Math.min(aligned, 65536);
            byte[] chunk = new byte[chunkLen];
            for (int p = 0; p < passes; p++) {
                int off = 0;
                while (off < aligned) {
                    int take = Math.min(chunkLen, aligned - off);
                    cipher.doFinal(data, off, take, chunk, 0);
                    System.arraycopy(chunk, 0, data, off, take);
                    off += take;
                }
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    static boolean tryDecryptNg(Context ctx, byte[] data, int len, String name, int sizeParam) {
        try {
            if (!sNgInitDone) {
                sNgInitDone = true;
                Class<?> cls = Class.forName("com.thegwchr.fuzzy.ModsRpf7");
                Method m = cls.getDeclaredMethod("decryptNgInPlace",
                        byte[].class, int.class, String.class, int.class, byte[].class);
                m.setAccessible(true);
                sDecryptNgMethod = m;
            }
            Method m = sDecryptNgMethod;
            if (m == null) return false;

            byte[] blob = sTfitBlob;
            if (blob == null && ctx != null) {
                blob = Rpf7Tfit2Loader.readFromContext(ctx);
                if (blob != null) sTfitBlob = blob;
            }
            if (blob == null) return false;
            m.invoke(null, data, len, name, sizeParam, blob);
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    static byte[] readBinaryPayload(Context ctx, RandomAccessFile raf, long dataOff,
                                    int compSz, int uncompSz, long maxEnd,
                                    boolean decryptNg, String leafName) {
        return readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz, maxEnd,
                decryptNg ? ENC_MODE_NG : ENC_MODE_OPEN, decryptNg, leafName);
    }

    static byte[] readBinaryPayload(Context ctx, RandomAccessFile raf, long dataOff,
                                    int compSz, int uncompSz, long maxEnd,
                                    int parentEncMode, boolean entryEncrypted, String leafName) {
        try {
            int readLen = compSz > 0 ? compSz : uncompSz;
            if (readLen <= 0 || readLen > MAX_XML_BYTES || uncompSz > MAX_XML_BYTES) return null;
            if (dataOff < 0 || dataOff + readLen > maxEnd) return null;

            byte[] raw = new byte[readLen];
            raf.seek(dataOff);
            if (readFully(raf, raw, 0, readLen) < readLen) return null;

            if (entryEncrypted) {
                if (parentEncMode != ENC_MODE_OPEN) {
                    if (!decryptPayloadInPlace(ctx, raw, raw.length, parentEncMode, leafName, uncompSz)) {
                        return null;
                    }
                } else if (!looksLikePlainXml(raw) && !looksLikePso(raw)) {
                    // Stock RPF patched in-place to OPEN still has NG-encrypted untouched entries (encryptionFlag=1)
                    tryDecryptNg(ctx, raw, raw.length, leafName, uncompSz);
                }
            }

            if (compSz > 0) {
                // Only bypass Inflater for genuinely stored entries where compSz == uncompSz and header is valid XML/PSO.
                // Never bypass based on byte 0 == '<' alone, since 0x3C is a common valid raw-deflate start byte!
                if (compSz == uncompSz && (looksLikePlainXml(raw) || looksLikePso(raw))) {
                    return raw;
                }
                Inflater inf = new Inflater(true);
                try {
                    inf.setInput(raw);
                    ByteArrayOutputStream baos = new ByteArrayOutputStream(
                            Math.min(Math.max(uncompSz, 1024), MAX_XML_BYTES));
                    byte[] buf = new byte[8192];
                    int total = 0;
                    while (!inf.finished() && total < MAX_XML_BYTES) {
                        int n = inf.inflate(buf);
                        if (n <= 0) break;
                        baos.write(buf, 0, n);
                        total += n;
                    }
                    if (total > 0) return baos.toByteArray();
                } catch (Throwable ignored) {
                } finally {
                    inf.end();
                }
                return (looksLikePlainXml(raw) || looksLikePso(raw)) ? raw : null;
            }
            return raw;
        } catch (Throwable t) {
            return null;
        }
    }

    /**
     * Quick in-memory TOC scan for content.xml (root & 1-level subdirs) to discover any
     * custom metadata filenames declared for the requested GTA V <fileType> values.
     */
    static Set<String> extractContentXmlTargetsFromToc(
            Context ctx,
            RandomAccessFile raf,
            long rpfBase,
            long rpfLen,
            byte[] entries,
            byte[] names,
            int entryCount,
            int nameShift,
            int parentEncMode,
            String... fileTypes) {
        if (entries == null || names == null || entryCount <= 0 || fileTypes == null || fileTypes.length == 0) {
            return null;
        }
        Set<String> out = null;
        // Scan root (idx=0) and immediate subdirectories for content.xml
        int rootFirst = readLeInt(entries, 8);
        int rootCount = readLeInt(entries, 12);
        if (rootFirst < 0 || rootCount <= 0 || rootFirst + rootCount > entryCount) return null;
        for (int c = rootFirst; c < rootFirst + rootCount; c++) {
            int co = c * 16;
            int cw0 = readLeInt(entries, co);
            int cw1 = readLeInt(entries, co + 4);
            if (cw1 == DIR_MARKER) {
                int sf = readLeInt(entries, co + 8);
                int sc = readLeInt(entries, co + 12);
                if (sf >= 0 && sc > 0 && sf + sc <= entryCount) {
                    for (int k = sf; k < sf + sc; k++) {
                        out = maybeCollectContentXmlEntry(ctx, raf, rpfBase, rpfLen, entries, names,
                                nameShift, parentEncMode, k, fileTypes, out);
                    }
                }
                continue;
            }
            out = maybeCollectContentXmlEntry(ctx, raf, rpfBase, rpfLen, entries, names,
                    nameShift, parentEncMode, c, fileTypes, out);
        }
        return out;
    }

    private static Set<String> maybeCollectContentXmlEntry(
            Context ctx, RandomAccessFile raf, long rpfBase, long rpfLen,
            byte[] entries, byte[] names, int nameShift, int parentEncMode,
            int idx, String[] fileTypes, Set<String> out) {
        int co = idx * 16;
        int cw0 = readLeInt(entries, co);
        int cw1 = readLeInt(entries, co + 4);
        if (cw1 == DIR_MARKER || cw1 < 0) return out;
        int nameOff = (cw0 & 0xFFFF) << nameShift;
        String leaf = readCString(names, nameOff);
        if (!"content.xml".equalsIgnoreCase(leaf)) return out;
        int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
        long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
        int uncompSz = readLeInt(entries, co + 8);
        boolean encrypted = (readLeInt(entries, co + 12) != 0);
        byte[] plain = readBinaryPayload(ctx, raf, dataOff, compSz, uncompSz,
                rpfBase + rpfLen, parentEncMode, encrypted, leaf);
        String xml = decodePlainXml(plain);
        if (xml == null || xml.isEmpty()) return out;
        return parseContentXmlFileTargets(xml, out, fileTypes);
    }

    static Set<String> parseContentXmlFileTargets(String xml, Set<String> out, String... fileTypes) {
        if (xml == null || xml.isEmpty() || fileTypes == null || fileTypes.length == 0) return out;
        String clean = xml.indexOf("<!--") >= 0 ? XML_COMMENT_PAT.matcher(xml).replaceAll("") : xml;
        Matcher im = CONTENT_ITEM_PAT.matcher(clean);
        while (im.find()) {
            String block = im.group(1);
            Matcher tm = CONTENT_FILETYPE_PAT.matcher(block);
            if (!tm.find()) continue;
            String ft = tm.group(1).trim();
            boolean match = false;
            for (String want : fileTypes) {
                if (want != null && want.equalsIgnoreCase(ft)) {
                    match = true;
                    break;
                }
            }
            if (!match) continue;
            Matcher fm = CONTENT_FILENAME_PAT.matcher(block);
            if (!fm.find()) continue;
            String path = fm.group(1).trim().replace('\\', '/');
            int slash = path.lastIndexOf('/');
            String leaf = (slash >= 0 ? path.substring(slash + 1) : path).trim().toLowerCase(Locale.ROOT);
            if (!leaf.isEmpty() && !leaf.equals("content.xml") && !leaf.equals("setup2.xml")) {
                if (out == null) out = new HashSet<>();
                out.add(leaf);
            }
        }
        return out;
    }

    static boolean looksLikePso(byte[] b) {
        return b != null && b.length >= 4 && (
                (b[0] == 'P' && b[1] == 'S' && b[2] == 'I' && b[3] == 'N')
                || (b[0] == 'R' && b[1] == 'B' && b[2] == 'F' && b[3] == '0'));
    }

    static int indexOfIgnoreCase(String haystack, String needle, int fromIndex, int maxEnd) {
        if (haystack == null || needle == null) return -1;
        int nLen = needle.length();
        if (nLen == 0) return fromIndex;
        int limit = Math.min(haystack.length(), maxEnd) - nLen;
        for (int i = Math.max(0, fromIndex); i <= limit; i++) {
            if (haystack.regionMatches(true, i, needle, 0, nLen)) {
                return i;
            }
        }
        return -1;
    }

    private static boolean isValidXmlTagStartChar(int c) {
        return c == '?' || c == '!' || c == '_' || (c >= 'A' && c <= 'Z') || (c >= 'a' && c <= 'z');
    }

    static boolean looksLikePlainXml(byte[] b) {
        if (b == null || b.length < 4) return false;
        // UTF-16LE with BOM (FF FE) or raw '<' 0x00 <valid> 0x00
        if ((b[0] & 0xFF) == 0xFF && (b[1] & 0xFF) == 0xFE) {
            int i = 2;
            while (i + 1 < b.length && b[i + 1] == 0
                    && (b[i] == ' ' || b[i] == '\t' || b[i] == '\r' || b[i] == '\n')) i += 2;
            return i + 3 < b.length && b[i] == '<' && b[i + 1] == 0
                    && isValidXmlTagStartChar(b[i + 2] & 0xFF) && b[i + 3] == 0;
        }
        if (b[0] == '<' && b[1] == 0 && isValidXmlTagStartChar(b[2] & 0xFF) && b[3] == 0) return true;
        // UTF-16BE with BOM (FE FF) or raw 0x00 '<' 0x00 <valid>
        if ((b[0] & 0xFF) == 0xFE && (b[1] & 0xFF) == 0xFF) {
            int i = 2;
            while (i + 1 < b.length && b[i] == 0
                    && (b[i + 1] == ' ' || b[i + 1] == '\t' || b[i + 1] == '\r' || b[i + 1] == '\n')) i += 2;
            return i + 3 < b.length && b[i] == 0 && b[i + 1] == '<'
                    && b[i + 2] == 0 && isValidXmlTagStartChar(b[i + 3] & 0xFF);
        }
        if (b[0] == 0 && b[1] == '<' && b[2] == 0 && isValidXmlTagStartChar(b[3] & 0xFF)) return true;
        // UTF-8 with optional EF BB BF BOM
        int i = 0;
        if ((b[0] & 0xFF) == 0xEF && (b[1] & 0xFF) == 0xBB && (b[2] & 0xFF) == 0xBF) {
            i = 3;
        }
        while (i < b.length && (b[i] == ' ' || b[i] == '\t' || b[i] == '\r' || b[i] == '\n')) i++;
        if (i + 1 >= b.length || b[i] != '<' || !isValidXmlTagStartChar(b[i + 1] & 0xFF)) {
            return false;
        }
        // Reject binary/deflate streams containing NUL or non-whitespace ASCII control bytes in prefix
        int checkEnd = Math.min(b.length, i + 32);
        for (int k = i; k < checkEnd; k++) {
            int ch = b[k] & 0xFF;
            if (ch < 0x20 && ch != '\t' && ch != '\r' && ch != '\n') {
                return false;
            }
        }
        return true;
    }

    /**
     * Decodes UTF-8, UTF-16LE, or UTF-16BE plain XML bytes (returns null if binary PSO/RBF).
     */
    static String decodePlainXml(byte[] plain) {
        if (plain == null || plain.length < 8 || looksLikePso(plain)) return null;
        if ((plain[0] & 0xFF) == 0xFF && (plain[1] & 0xFF) == 0xFE) {
            String s = new String(plain, 2, plain.length - 2, StandardCharsets.UTF_16LE).trim();
            return s.startsWith("<") ? s : null;
        }
        if (plain[0] == '<' && plain[1] == 0) {
            return new String(plain, StandardCharsets.UTF_16LE);
        }
        if ((plain[0] & 0xFF) == 0xFE && (plain[1] & 0xFF) == 0xFF) {
            String s = new String(plain, 2, plain.length - 2, StandardCharsets.UTF_16BE).trim();
            return s.startsWith("<") ? s : null;
        }
        if (plain[0] == 0 && plain[1] == '<') {
            return new String(plain, StandardCharsets.UTF_16BE);
        }
        int off = (plain.length >= 3 && (plain[0] & 0xFF) == 0xEF
                && (plain[1] & 0xFF) == 0xBB && (plain[2] & 0xFF) == 0xBF) ? 3 : 0;
        int i = off;
        while (i < plain.length && (plain[i] == ' ' || plain[i] == '\t' || plain[i] == '\r' || plain[i] == '\n')) i++;
        if (i < plain.length && plain[i] == '<') {
            return new String(plain, off, plain.length - off, StandardCharsets.UTF_8);
        }
        return null;
    }

    static boolean isOpenEncryption(int enc) {
        // Note: 0x0FFFFFF9 is ENC_AES (AES-256-ECB encrypted TOC) — never treat as plaintext!
        return enc == 0 || enc == 0x0FFFFFFF || enc == 0x4E45504F;
    }

    // -------------------------------------------------------------------------
    // Game Directory, Mods Manifest & Signature Discovery
    // -------------------------------------------------------------------------

    private static boolean isStructuralDlcContainerName(String lower) {
        return lower.equals("update") || lower.equals("x64") || lower.equals("android")
                || lower.equals("common") || lower.equals("data") || lower.equals("dlcpacks")
                || lower.equals("levels") || lower.equals("models") || lower.equals("cdimages")
                || lower.equals("backups") || lower.equals("mods");
    }

    /**
     * Collects all candidate dlc.rpf packs across active mods/ and game dlcpacks/ roots
     * (supporting both 1-level & 2-level nested dlcpacks folders, modded overrides in mods/
     * even if named after stock DLC packs, and direct manifest.json dlc.rpf entries).
     */
    static List<DlcPackCandidate> collectAllDlcPacks(Context ctx, List<File> gameRoots,
                                                     List<File> modsDirs, ManifestInfo mi) {
        LinkedHashMap<String, DlcPackCandidate> out = new LinkedHashMap<>();
        for (ScanRoot sr : collectScanRoots(ctx, gameRoots, modsDirs)) {
            File[] kids = sr.dir.listFiles();
            if (kids == null) continue;
            for (File packDir : kids) {
                if (packDir == null || !packDir.isDirectory()) continue;
                String packName = packDir.getName();
                String lower = packName.toLowerCase(Locale.ROOT);
                // Only skip stock DLC packs in base game roots; inside mods/ scan EVERYTHING!
                if (!sr.isModsDir && PedDlcSupport.isStockDlcPackName(lower)) continue;

                File dlcRpf = findDlcRpfFile(packDir);
                if (dlcRpf != null) {
                    String canon = canonicalPath(dlcRpf);
                    if (!out.containsKey(canon)) {
                        out.put(canon, new DlcPackCandidate(dlcRpf, packName, sr.isModsDir));
                    }
                    continue;
                }
                // 2-level nested dlcpacks (e.g. dlcpacks/carpack/bmw/dlc.rpf)
                if (isStructuralDlcContainerName(lower)) continue;
                File[] subKids = packDir.listFiles();
                if (subKids == null) continue;
                for (File subDir : subKids) {
                    if (subDir == null || !subDir.isDirectory()) continue;
                    String subName = subDir.getName();
                    String subLower = subName.toLowerCase(Locale.ROOT);
                    if (!sr.isModsDir && PedDlcSupport.isStockDlcPackName(subLower)) continue;
                    File subDlc = findDlcRpfFile(subDir);
                    if (subDlc != null) {
                        String canon = canonicalPath(subDlc);
                        if (!out.containsKey(canon)) {
                            out.put(canon, new DlcPackCandidate(subDlc, subName, sr.isModsDir));
                        }
                    }
                }
            }
        }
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
                String canon = canonicalPath(dlcRpf);
                String canonNorm = canon.replace('\\', '/').toLowerCase(Locale.ROOT);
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
                if (!inMods && PedDlcSupport.isStockDlcPackName(packName.toLowerCase(Locale.ROOT))) continue;
                if (!out.containsKey(canon)) {
                    out.put(canon, new DlcPackCandidate(dlcRpf, packName, inMods));
                }
            }
        }
        return new ArrayList<>(out.values());
    }

    /**
     * Collects modded update2.rpf & update.rpf archives inside active mods/ directories ONLY
     * (never touches stock base-game update*.rpf).
     */
    static List<File> collectModdedUpdateRpfs(List<File> modsDirs) {
        LinkedHashMap<String, File> out = new LinkedHashMap<>();
        if (modsDirs == null) return Collections.emptyList();
        for (File md : modsDirs) {
            if (md == null || !md.isDirectory()) continue;
            File updDir = findChildIgnoreCase(md, "update");
            File[] candidates = new File[] {
                updDir != null ? findChildIgnoreCase(updDir, "update2.rpf") : null,
                updDir != null ? findChildIgnoreCase(updDir, "update.rpf") : null,
                findChildIgnoreCase(md, "update2.rpf"),
                findChildIgnoreCase(md, "update.rpf")
            };
            for (File f : candidates) {
                if (f != null && f.isFile() && f.length() >= 32) {
                    String canon = canonicalPath(f);
                    if (!out.containsKey(canon)) out.put(canon, f);
                }
            }
        }
        return new ArrayList<>(out.values());
    }

    static String computeQuickSignature(Context ctx, ManifestInfo mi) {
        StringBuilder sb = new StringBuilder(1024);
        boolean modsOff = ctx != null && OpenIVModSync.isOpenIvDisabled(ctx);
        sb.append("oiv:").append(modsOff ? '0' : '1').append('|');
        if (modsOff) return sb.toString();
        sb.append("v:").append(GameVersionDetector.is173Cached() ? '1' : '0').append('|');
        sb.append("pref:").append(getGameLocationPrefMtime(ctx)).append('|');
        if (mi != null) {
            sb.append("mf:").append(mi.lastModified).append(':').append(mi.fileLength).append('|');
        }
        List<File> gameRoots = collectGameRoots(ctx, mi);
        List<File> modsDirs = collectModsDirs(ctx, gameRoots);
        for (File md : modsDirs) {
            sb.append("md:").append(md.getAbsolutePath()).append(':').append(md.lastModified()).append('|');
            // Track immediate subdirs / loose meta changes inside mods/
            File[] mk = md.listFiles();
            if (mk != null) {
                sb.append("mc=").append(mk.length).append(';');
                for (File f : mk) {
                    if (f == null) continue;
                    if (f.isFile()) {
                        String fl = f.getName().toLowerCase(Locale.ROOT);
                        if (fl.endsWith(".meta") || fl.endsWith(".xml")) {
                            sb.append(fl).append('=').append(f.length()).append('@').append(f.lastModified()).append(',');
                        }
                    } else if (f.isDirectory()) {
                        sb.append(f.getName().toLowerCase(Locale.ROOT)).append('@').append(f.lastModified()).append(',');
                    }
                }
            }
        }
        for (File updRpf : collectModdedUpdateRpfs(modsDirs)) {
            sb.append("upd:").append(updRpf.getName().toLowerCase(Locale.ROOT))
              .append('=').append(updRpf.length()).append('@').append(updRpf.lastModified()).append('|');
        }
        for (DlcPackCandidate cand : collectAllDlcPacks(ctx, gameRoots, modsDirs, mi)) {
            sb.append(cand.packName.toLowerCase(Locale.ROOT))
              .append('=').append(cand.dlcRpf.length()).append('@').append(cand.dlcRpf.lastModified()).append(',');
        }
        return sb.toString();
    }

    static List<File> collectGameRoots(Context ctx, ManifestInfo mi) {
        LinkedHashMap<String, File> map = new LinkedHashMap<>();
        // Strictly scope to the ACTIVE game folder (matches what the running GTA V engine mounts),
        // preventing historical manifest folders or inactive dual-version directories from leaking
        // unmounted add-ons into the scanner.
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

    static List<File> collectModsDirs(Context ctx, List<File> gameRoots) {
        LinkedHashMap<String, File> modsDirs = new LinkedHashMap<>();
        String primaryGamePath = gameRoots.isEmpty() ? "" : gameRoots.get(0).getAbsolutePath();
        try {
            ArrayList<String> activeMods = OpenIVModSync.collectActiveModsDirs(ctx, primaryGamePath);
            if (activeMods != null) {
                for (String mp : activeMods) {
                    if (mp != null && !mp.isEmpty()) addUniqueDir(modsDirs, new File(mp));
                }
            }
        } catch (Throwable ignored) {}
        for (File gr : gameRoots) {
            addUniqueDir(modsDirs, findChildIgnoreCase(gr, "mods"));
        }
        return new ArrayList<>(modsDirs.values());
    }

    static List<ScanRoot> collectScanRoots(Context ctx, List<File> gameRoots, List<File> modsDirs) {
        LinkedHashMap<String, ScanRoot> roots = new LinkedHashMap<>();
        for (File md : modsDirs) {
            addDlcRootsUnder(roots, md, true);
            addScanRoot(roots, md, true);
        }
        for (File gr : gameRoots) {
            addDlcRootsUnder(roots, gr, false);
        }
        return new ArrayList<>(roots.values());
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
            cur = direct.isDirectory() ? direct : findChildIgnoreCase(cur, seg);
        }
        return (cur != null && cur.isDirectory()) ? cur : null;
    }

    static File findChildIgnoreCase(File parent, String target) {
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
        String key = canonicalPath(d);
        if (!map.containsKey(key)) map.put(key, d);
    }

    private static void addScanRoot(Map<String, ScanRoot> map, File d, boolean isModsDir) {
        if (d == null || !d.exists() || !d.isDirectory()) return;
        String key = canonicalPath(d);
        ScanRoot existing = map.get(key);
        if (existing == null || (!existing.isModsDir && isModsDir)) {
            map.put(key, new ScanRoot(d, isModsDir));
        }
    }

    static String canonicalPath(File f) {
        try { return f.getCanonicalPath(); } catch (Throwable t) { return f.getAbsolutePath(); }
    }

    static File findDlcRpfFile(File packDir) {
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

    private static String readGameLocationDirect(Context ctx) {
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

    static ManifestInfo readManifestInfo(Context ctx) {
        ManifestInfo info = new ManifestInfo();
        File extFiles = null;
        try { extFiles = ctx.getExternalFilesDir(null); } catch (Throwable ignored) {}
        File[] candidates = new File[] {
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

            List<String> gfs = new ArrayList<>();
            Matcher gm = MANIFEST_GAME_PAT.matcher(txt);
            while (gm.find()) {
                String gf = unescapeJsonString(gm.group(1)).trim();
                if (!gf.isEmpty()) {
                    info.gameFolders.add(gf);
                    gfs.add(gf);
                }
            }
            Matcher pm = MANIFEST_PACK_PAT.matcher(txt);
            while (pm.find()) {
                Matcher q = QUOTED_STR_PAT.matcher(pm.group(1));
                while (q.find()) {
                    String n = unescapeJsonString(q.group(1)).trim().toLowerCase(Locale.ROOT);
                    if (!n.isEmpty()) info.dlcPackNames.add(n);
                }
            }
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

    static byte[] readSmallBytes(File f, int maxBytes) {
        try (FileInputStream fis = new FileInputStream(f)) {
            int len = (int) Math.min(f.length(), maxBytes);
            byte[] data = new byte[len];
            int off = 0;
            while (off < len) {
                int r = fis.read(data, off, len - off);
                if (r <= 0) break;
                off += r;
            }
            return off == len ? data : Arrays.copyOf(data, off);
        } catch (Throwable t) {
            return null;
        }
    }

    private static String readSmallTextFile(File f, int maxBytes) {
        byte[] b = readSmallBytes(f, maxBytes);
        return b != null ? new String(b, StandardCharsets.UTF_8) : null;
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

    static int readFully(RandomAccessFile raf, byte[] dst, int off, int len) throws Exception {
        int got = 0;
        while (got < len) {
            int r = raf.read(dst, off + got, len - got);
            if (r <= 0) break;
            got += r;
        }
        return got;
    }

    static int readLeInt(byte[] b, int o) {
        return (b[o] & 0xFF)
                | ((b[o + 1] & 0xFF) << 8)
                | ((b[o + 2] & 0xFF) << 16)
                | ((b[o + 3] & 0xFF) << 24);
    }

    static String readCString(byte[] names, int offset) {
        if (offset < 0 || offset >= names.length) return "";
        int end = offset;
        while (end < names.length && names[end] != 0) end++;
        return new String(names, offset, end - offset, StandardCharsets.UTF_8);
    }
}
