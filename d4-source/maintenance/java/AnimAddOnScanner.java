package com.d4trainer.plus;

import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import com.thegwchr.fuzzy.PedDlcSupport;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ExecutorService;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.Inflater;

/**
 * High-speed, strict automatic scanner for installed GTA V Add-On Animation mods (.ycd).
 *
 * Strictly detects ONLY genuine player Animation Add-On mods (never vehicles, weapons, peds/clothing,
 * maps/MLO, audio, or graphics mods):
 *   1. Custom animation DLC packs (dlc.rpf) across active mods/ & game dlcpacks/ roots
 *      (OPEN, NG TFIT2, AES-1, and AES-16 RPF7 + nested animation RPFs), rejecting any pack
 *      that belongs to Vehicle, Weapon, Ped/Clothing, or Map/MLO mods and rejecting all stock
 *      Rockstar DLC packs.
 *   2. Loose custom .ycd files & custom anim .rpf archives inside active mods/ animation folders.
 *   3. Extracts real clip names directly from RSC7 .ycd streams (pack:/<clip>.clip) with bounded
 *      memory (512 KB inflate cap, 64 clips/dict cap) on a single low-priority daemon thread with
 *      3-second folder-signature caching (0 ms reopen, 0 UI-thread disk I/O).
 */
public final class AnimAddOnScanner {
    private static final int MAGIC_RPF7 = WeaponAddOnScanner.MAGIC_RPF7;
    private static final int DIR_MARKER = WeaponAddOnScanner.DIR_MARKER;
    private static final int MAGIC_RSC7 = 0x37435352; // 'RSC7' little-endian
    private static final int MAX_RPF_ENTRIES = WeaponAddOnScanner.MAX_RPF_ENTRIES;
    private static final int MAX_RPF_NAMES   = WeaponAddOnScanner.MAX_RPF_NAMES;
    private static final int MAX_YCD_COMP_BYTES    = 6 * 1024 * 1024;
    private static final int MAX_YCD_INFLATE_BYTES = 512 * 1024;
    private static final int MAX_CLIPS_PER_DICT    = 64;
    private static final int MAX_TOTAL_DETECTED    = 600;
    private static final long SIG_RECHECK_TTL_MS   = 3000L;

    // Non-player / internal .ycd dictionary prefixes (never shown as player animations)
    private static final String[] EXCLUDED_DICT_PREFIXES = {
        "veh@", "anim@veh", "weapons@", "w_", "facials@", "cutscene@", "camera@",
        "first_person@", "ragdoll@", "cloth@", "creatures@", "animals@", "script_",
        "prop_", "v_", "p_", "cs_", "csb_", "ig_", "a_c_", "mp_m_freemode",
        "mp_f_freemode", "melee@holster", "cover@", "physics@", "move_m@injured",
        "move_f@injured", "switch@", "re@", "rcm", "miss", "fm_", "heist_"
    };

    // Common stock vanilla base-game dictionary prefixes (when encountered as loose replacements)
    private static final String[] STOCK_VANILLA_DICT_PREFIXES = {
        "amb@world_human_", "amb@code_human_", "amb@medic@", "amb@prop_human_",
        "anim@mp_player_int", "anim@heists@", "anim@amb@", "friends@", "timetable@",
        "mini@", "random@", "special_ped@", "move_clown@", "gestures@", "combat@",
        "get_up@", "swimming@", "climbing@", "parachuting@", "skydive@", "dead@",
        "move_m@", "move_f@", "move_p_m_", "move_ped_", "melee@"
    };

    private static final Set<String> STOCK_VANILLA_DICT_EXACT = new HashSet<>(Arrays.asList(
        "dead", "ped", "core", "mp_common", "mp_arresting", "mp_ped_interaction",
        "mp_player_int_upperwank", "mp_suicide", "missfbi1", "missfbi3_sniping"
    ));

    private static final Set<String> EXCLUDED_CLIP_NAMES = new HashSet<>(Arrays.asList(
        "null", "none", "default", "empty", "dummy", "test", "facial", "camera",
        "clip", "base_camera", "cam", "intro_cam", "outro_cam"
    ));

    private static final Pattern CLIP_SET_DICT_PAT = Pattern.compile(
            "<ClipDictionaryName>\\s*([^<\\s]{2,120})\\s*</ClipDictionaryName>", Pattern.CASE_INSENSITIVE);
    private static final Pattern CLIP_SET_NAME_PAT = Pattern.compile(
            "<ClipName>\\s*([^<\\s]{2,96})\\s*</ClipName>", Pattern.CASE_INSENSITIVE);

    public static final class AddOnAnim {
        public final String displayName;
        public final String animDict;
        public final String animName;
        public final String sourcePack;

        public AddOnAnim(String displayName, String animDict, String animName, String sourcePack) {
            this.displayName = displayName;
            this.animDict = animDict;
            this.animName = animName;
            this.sourcePack = sourcePack;
        }
    }

    public interface ScanCallback {
        void onScanComplete(List<AddOnAnim> anims);
    }

    // In-memory TOC classification flags for strict Animation-Only pack filtering
    static final class PackProfile {
        boolean hasVehicleMeta;
        boolean hasWeaponMeta;
        boolean hasPedClothingMeta;
        boolean hasMapMlo;
        boolean hasExplicitAnimContainer;
        int candidateYcdCount;
        int nestedAnimRpfCount;
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService SCAN_EXEC = ModScanQueue.WORKER;

    private static final Object SCAN_LOCK = new Object();
    private static volatile String sLastSignature = null;
    private static volatile long sLastSigCheckMs = 0L;
    private static volatile List<AddOnAnim> sCachedAnims = null;
    private static volatile boolean sScanning = false;
    private static volatile boolean sPendingForceRescan = false;
    private static final List<ScanCallback> sPendingCallbacks = new ArrayList<>();

    private AnimAddOnScanner() {}

    public static void clearPendingCallbacks() {
        synchronized (SCAN_LOCK) {
            sPendingCallbacks.clear();
        }
    }

    public static List<AddOnAnim> getCachedAnims() {
        List<AddOnAnim> cached = sCachedAnims;
        return cached != null ? cached : Collections.<AddOnAnim>emptyList();
    }

    public static boolean hasScannedOnce() {
        return sCachedAnims != null;
    }

    public static boolean isScanning() {
        return sScanning;
    }

    private static void dispatchCallbacksOnMain(final List<ScanCallback> cbs, final List<AddOnAnim> res) {
        if (cbs == null || cbs.isEmpty()) return;
        MAIN.post(new Runnable() {
            @Override public void run() {
                for (int i = 0; i < cbs.size(); i++) {
                    try { cbs.get(i).onScanComplete(res); } catch (Throwable ignored) {}
                }
            }
        });
    }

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
            if (!forceRescan && sCachedAnims != null) {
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
                    List<AddOnAnim> updated = null;
                    try {
                        WeaponAddOnScanner.ManifestInfo mi = WeaponAddOnScanner.readManifestInfo(appCtx);
                        String sig = computeAnimSignature(appCtx, mi);
                        sLastSigCheckMs = SystemClock.uptimeMillis();
                        if (!sig.equals(sLastSignature)) {
                            updated = scanAllAddOnAnims(appCtx, mi);
                            sCachedAnims = updated;
                            sLastSignature = sig;
                        }
                    } catch (Throwable ignored) {}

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
                    List<AddOnAnim> found = Collections.emptyList();
                    String sig = "";
                    try {
                        WeaponAddOnScanner.ManifestInfo mi = WeaponAddOnScanner.readManifestInfo(appCtx);
                        sig = computeAnimSignature(appCtx, mi);
                        found = scanAllAddOnAnims(appCtx, mi);
                    } catch (Throwable ignored) {}
                    sCachedAnims = found;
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

    private static String computeAnimSignature(Context ctx, WeaponAddOnScanner.ManifestInfo mi) {
        String base = WeaponAddOnScanner.computeQuickSignature(ctx, mi);
        StringBuilder sb = new StringBuilder(base.length() + 128);
        sb.append(base).append("|an:");
        List<File> gameRoots = WeaponAddOnScanner.collectGameRoots(ctx, mi);
        List<File> modsDirs = WeaponAddOnScanner.collectModsDirs(ctx, gameRoots);
        for (File md : modsDirs) {
            if (md == null || !md.isDirectory()) continue;
            appendDirQuickSig(sb, WeaponAddOnScanner.findChildIgnoreCase(md, "anim"));
            appendDirQuickSig(sb, WeaponAddOnScanner.findChildIgnoreCase(md, "anims"));
            appendDirQuickSig(sb, WeaponAddOnScanner.findChildIgnoreCase(md, "animations"));
            appendDirQuickSig(sb, WeaponAddOnScanner.findChildIgnoreCase(md, "stream"));
            File x64 = WeaponAddOnScanner.findChildIgnoreCase(md, "x64");
            if (x64 != null && x64.isDirectory()) {
                appendDirQuickSig(sb, WeaponAddOnScanner.findChildIgnoreCase(x64, "anim"));
            }
            File andr = WeaponAddOnScanner.findChildIgnoreCase(md, "android");
            if (andr != null && andr.isDirectory()) {
                appendDirQuickSig(sb, WeaponAddOnScanner.findChildIgnoreCase(andr, "anim"));
            }
        }
        return sb.toString();
    }

    private static void appendDirQuickSig(StringBuilder sb, File d) {
        if (d == null || !d.isDirectory()) return;
        sb.append(d.getName()).append('@').append(d.lastModified()).append(';');
    }

    // -------------------------------------------------------------------------
    // Strict Animation-Only Identification & Filtering
    // -------------------------------------------------------------------------

    static boolean isExcludedDictName(String dictLower, boolean allowStockPrefix) {
        if (dictLower == null || dictLower.length() < 2 || dictLower.length() > 120) return true;
        for (int i = 0; i < EXCLUDED_DICT_PREFIXES.length; i++) {
            if (dictLower.startsWith(EXCLUDED_DICT_PREFIXES[i])) return true;
        }
        if (!allowStockPrefix) {
            if (STOCK_VANILLA_DICT_EXACT.contains(dictLower)) return true;
            for (int i = 0; i < STOCK_VANILLA_DICT_PREFIXES.length; i++) {
                if (dictLower.startsWith(STOCK_VANILLA_DICT_PREFIXES[i])) return true;
            }
        }
        // Reject raw filename characters that GTA V does not use in clip dict identifiers
        for (int i = 0; i < dictLower.length(); i++) {
            char c = dictLower.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9')
                    || c == '_' || c == '-' || c == '@' || c == '.';
            if (!ok) return true;
        }
        return false;
    }

    static boolean isValidClipName(String clip) {
        if (clip == null || clip.length() < 2 || clip.length() > 80) return false;
        String lower = clip.toLowerCase(Locale.ROOT);
        if (EXCLUDED_CLIP_NAMES.contains(lower)) return false;
        if (lower.startsWith("facial_") || lower.startsWith("camera_") || lower.startsWith("cam_")
                || lower.startsWith("prop_") || lower.startsWith("veh_") || lower.startsWith("w_")
                || lower.startsWith("v_") || lower.startsWith("p_") || lower.startsWith("cs_")) {
            return false;
        }
        boolean hasLetter = false;
        for (int i = 0; i < clip.length(); i++) {
            char c = clip.charAt(i);
            if ((c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')) {
                hasLetter = true;
            } else if (!((c >= '0' && c <= '9') || c == '_' || c == '-' || c == '@')) {
                return false;
            }
        }
        return hasLetter;
    }

    /**
     * Decides whether a scanned DLC pack is genuinely an Animation Add-On pack.
     * Strictly rejects Vehicle, Weapon, Ped/Clothing, and Map/MLO mods!
     */
    static boolean isAcceptedAnimationPack(PackProfile prof) {
        if (prof == null) return false;
        if (prof.candidateYcdCount <= 0 && prof.nestedAnimRpfCount <= 0) return false;
        // Vehicle & Weapon add-on packs are strictly rejected (they often embed veh@/weapons@ or seat .ycd)
        if (prof.hasVehicleMeta || prof.hasWeaponMeta) return false;
        // Ped/Clothing & Map/MLO packs are rejected unless they contain an explicit anim container
        if ((prof.hasPedClothingMeta || prof.hasMapMlo) && !prof.hasExplicitAnimContainer) return false;
        return true;
    }

    private static boolean isAnimRelatedRpfName(String leafLower, String pathLower) {
        if (leafLower.contains("vehicle") || leafLower.contains("weapon")
                || leafLower.contains("pedprop") || leafLower.equals("peds.rpf")
                || leafLower.equals("streamedpeds.rpf") || leafLower.equals("componentpeds.rpf")
                || leafLower.contains("audio") || leafLower.contains("sfx")
                || leafLower.contains("radio") || leafLower.contains("texture")
                || leafLower.contains("map") || leafLower.contains("mlo")
                || leafLower.contains("interior") || leafLower.contains("props")) {
            return false;
        }
        return leafLower.contains("anim") || leafLower.contains("clip")
                || leafLower.contains("emote") || leafLower.contains("dance")
                || leafLower.contains("pose") || leafLower.equals("stream.rpf")
                || leafLower.equals("ingame.rpf") || leafLower.equals("dlc.rpf")
                || pathLower.contains("/anim") || pathLower.startsWith("anim");
    }

    public static String formatDisplayName(String animDict, String clipName) {
        String raw = (clipName != null && !clipName.trim().isEmpty()) ? clipName.trim() : "";
        String lowerRaw = raw.toLowerCase(Locale.ROOT);
        // If clip name is generic ("clip", "base", "idle", "loop", "anim"), enrich with dict leaf
        if (lowerRaw.equals("base") || lowerRaw.equals("idle") || lowerRaw.equals("loop")
                || lowerRaw.equals("anim") || lowerRaw.equals("clip") || lowerRaw.equals("play")
                || lowerRaw.equals("action") || lowerRaw.equals("pose") || lowerRaw.equals("dance")
                || lowerRaw.length() <= 3) {
            String dictLeaf = animDict != null ? animDict : "";
            int at = dictLeaf.lastIndexOf('@');
            if (at >= 0 && at + 1 < dictLeaf.length()) {
                dictLeaf = dictLeaf.substring(at + 1);
            }
            if (!dictLeaf.isEmpty() && !dictLeaf.equalsIgnoreCase(raw)) {
                raw = dictLeaf + "_" + raw;
            }
        }
        String[] parts = raw.replace('@', '_').replace('-', '_').replace('.', '_').split("_+");
        StringBuilder sb = new StringBuilder(raw.length() + 6);
        for (int i = 0; i < parts.length; i++) {
            String p = parts[i];
            if (p.isEmpty()) continue;
            if (sb.length() > 0) sb.append(' ');
            sb.append(Character.toUpperCase(p.charAt(0)));
            if (p.length() > 1) {
                sb.append(p.substring(1).toLowerCase(Locale.ROOT));
            }
        }
        return sb.length() > 0 ? sb.toString() : (clipName != null ? clipName : "");
    }

    // -------------------------------------------------------------------------
    // Core Scan Pipeline
    // -------------------------------------------------------------------------

    private static List<AddOnAnim> scanAllAddOnAnims(Context ctx, WeaponAddOnScanner.ManifestInfo mi) {
        if (ctx != null && OpenIVModSync.isOpenIvDisabled(ctx)) {
            return new ArrayList<>(0);
        }
        // key = dictLower + "|" + clipLower
        LinkedHashMap<String, AddOnAnim> found = new LinkedHashMap<>();
        Set<String> scannedRpfPaths = new HashSet<>();

        List<File> gameRoots = WeaponAddOnScanner.collectGameRoots(ctx, mi);
        List<File> modsDirs = WeaponAddOnScanner.collectModsDirs(ctx, gameRoots);

        // 1. Scan custom dlc.rpf packs (strictly skipping stock Rockstar DLC packs even in mods/ unless custom pack!)
        for (WeaponAddOnScanner.DlcPackCandidate cand : WeaponAddOnScanner.collectAllDlcPacks(ctx, gameRoots, modsDirs, mi)) {
            if (found.size() >= MAX_TOTAL_DETECTED) break;
            String packLower = cand.packName.toLowerCase(Locale.ROOT);
            // Stock DLC packs (mpheist4, patchday*, etc.) are base game, NEVER Animation Add-On mods!
            if (PedDlcSupport.isStockDlcPackName(packLower)) continue;
            String canon = WeaponAddOnScanner.canonicalPath(cand.dlcRpf);
            if (!scannedRpfPaths.add(canon)) continue;
            inspectAnimDlcRpf(ctx, cand.dlcRpf, cand.packName, found);
        }

        // 2. Scan loose .ycd files & dedicated anim .rpf inside active mods/ directories ONLY
        for (File md : modsDirs) {
            if (found.size() >= MAX_TOTAL_DETECTED) break;
            scanLooseModsAnimDir(ctx, md, 0, scannedRpfPaths, found);
        }

        List<AddOnAnim> result = new ArrayList<>(found.values());
        Collections.sort(result, new Comparator<AddOnAnim>() {
            @Override
            public int compare(AddOnAnim a, AddOnAnim b) {
                int c = a.displayName.compareToIgnoreCase(b.displayName);
                if (c != 0) return c;
                c = a.animDict.compareToIgnoreCase(b.animDict);
                return c != 0 ? c : a.animName.compareToIgnoreCase(b.animName);
            }
        });
        return result;
    }

    private static void inspectAnimDlcRpf(Context ctx, File dlcRpf, String packName,
                                          Map<String, AddOnAnim> out) {
        if (dlcRpf == null || !dlcRpf.isFile() || dlcRpf.length() < 32) return;
        try (RandomAccessFile raf = new RandomAccessFile(dlcRpf, "r")) {
            inspectRpfAtOffset(ctx, raf, 0L, dlcRpf.length(), dlcRpf.getName(), packName, 0, true, out);
        } catch (Throwable ignored) {}
    }

    private static void inspectRpfAtOffset(
            Context ctx, RandomAccessFile raf, long rpfBase, long rpfLen,
            String rpfName, String packName, int depth, boolean enforceTopPackFilter,
            Map<String, AddOnAnim> out) {
        if (depth > 3 || rpfLen < 32 || out.size() >= MAX_TOTAL_DETECTED) return;
        try {
            byte[] hdr = new byte[16];
            raf.seek(rpfBase);
            if (WeaponAddOnScanner.readFully(raf, hdr, 0, 16) < 16) return;
            int magic = WeaponAddOnScanner.readLeInt(hdr, 0);
            int entryCount = WeaponAddOnScanner.readLeInt(hdr, 4);
            int namesLen = WeaponAddOnScanner.readLeInt(hdr, 8);
            int enc = WeaponAddOnScanner.readLeInt(hdr, 12);
            if (magic != MAGIC_RPF7 || entryCount < 1 || entryCount > MAX_RPF_ENTRIES
                    || namesLen < 1 || namesLen > MAX_RPF_NAMES) {
                return;
            }
            if (!WeaponAddOnScanner.isSupportedEncryption(enc)) return;

            int nameShift = (namesLen >> 28) & 0xF;
            namesLen &= 0x0FFFFFFF;
            if (namesLen < 1 || namesLen > MAX_RPF_NAMES) return;

            long entriesBytes = (long) entryCount * 16L;
            if (16L + entriesBytes + namesLen > rpfLen) return;

            byte[] entries = new byte[(int) entriesBytes];
            byte[] names = new byte[namesLen];
            if (WeaponAddOnScanner.readFully(raf, entries, 0, entries.length) < entries.length) return;
            if (WeaponAddOnScanner.readFully(raf, names, 0, names.length) < names.length) return;

            int encMode = WeaponAddOnScanner.decryptRpfTocTables(ctx, enc, entries, names, rpfName, (int) Math.min(rpfLen, Integer.MAX_VALUE));
            if (encMode < 0) return;

            // Step 1 (ultra-fast in-memory TOC classification): reject Vehicle/Weapon/Ped/Map packs before reading ANY payload!
            if (enforceTopPackFilter) {
                PackProfile prof = new PackProfile();
                classifyTocTree(entries, names, entryCount, nameShift, 0, "", prof);
                if (!isAcceptedAnimationPack(prof)) {
                    return;
                }
            }

            // Step 2: Walk accepted animation pack TOC to extract clips from .ycd entries & nested anim RPFs
            walkAnimTocDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift, 0, "",
                    encMode, packName, depth, out);
        } catch (Throwable ignored) {}
    }

    private static void classifyTocTree(
            byte[] entries, byte[] names, int entryCount, int nameShift,
            int dirIdx, String dirPath, PackProfile prof) {
        if (dirIdx < 0 || dirIdx >= entryCount) return;
        int off = dirIdx * 16;
        int w0 = WeaponAddOnScanner.readLeInt(entries, off);
        int w1 = WeaponAddOnScanner.readLeInt(entries, off + 4);
        int w2 = WeaponAddOnScanner.readLeInt(entries, off + 8);
        int w3 = WeaponAddOnScanner.readLeInt(entries, off + 12);
        if (w1 != DIR_MARKER) return;

        String dirName = dirIdx == 0 ? "" : WeaponAddOnScanner.readCString(names, (w0 & 0xFFFF) << nameShift).toLowerCase(Locale.ROOT);
        String nextPath = dirPath.isEmpty() ? dirName : (dirPath + "/" + dirName);
        if (dirName.equals("anim") || dirName.equals("anims") || dirName.equals("animations")
                || dirName.equals("emotes") || dirName.equals("dances")) {
            prof.hasExplicitAnimContainer = true;
        }

        int first = w2;
        int count = w3;
        if (first < 0 || count <= 0 || first + count > entryCount) return;

        for (int c = first; c < first + count; c++) {
            int co = c * 16;
            int cw0 = WeaponAddOnScanner.readLeInt(entries, co);
            int cw1 = WeaponAddOnScanner.readLeInt(entries, co + 4);
            if (cw1 == DIR_MARKER) {
                classifyTocTree(entries, names, entryCount, nameShift, c, nextPath, prof);
                continue;
            }
            String leaf = WeaponAddOnScanner.readCString(names, (cw0 & 0xFFFF) << nameShift).toLowerCase(Locale.ROOT);
            if (leaf.isEmpty()) continue;

            if (leaf.equals("vehicles.meta") || leaf.equals("handling.meta")
                    || leaf.equals("carvariations.meta") || leaf.equals("carcols.meta")
                    || leaf.endsWith("_vehicles.meta") || leaf.equals("vehicles.rpf")) {
                prof.hasVehicleMeta = true;
            } else if (leaf.equals("weapons.meta") || leaf.equals("weaponarchetypes.meta")
                    || leaf.equals("weaponcomponents.meta") || leaf.equals("shop_weapon.meta")
                    || leaf.contains("weaponinfo") || leaf.equals("weapons.rpf")) {
                prof.hasWeaponMeta = true;
            } else if (leaf.equals("peds.meta") || leaf.contains("shop_ped_apparel")
                    || leaf.startsWith("mp_m_freemode_01") || leaf.startsWith("mp_f_freemode_01")
                    || leaf.equals("peds.rpf") || leaf.equals("streamedpeds.rpf")) {
                prof.hasPedClothingMeta = true;
            } else if (leaf.endsWith(".ymap") || leaf.endsWith(".ybn")) {
                prof.hasMapMlo = true;
            } else if (leaf.endsWith(".ycd")) {
                String dict = leaf.substring(0, leaf.length() - 4);
                if (!isExcludedDictName(dict, false)) {
                    prof.candidateYcdCount++;
                }
            } else if (leaf.endsWith(".rpf") && cw1 >= 0) {
                if (isAnimRelatedRpfName(leaf, nextPath)) {
                    prof.nestedAnimRpfCount++;
                    if (leaf.contains("anim") || leaf.contains("clip")
                            || leaf.contains("emote") || leaf.contains("dance")) {
                        prof.hasExplicitAnimContainer = true;
                    }
                }
            }
        }
    }

    private static void walkAnimTocDir(
            Context ctx, RandomAccessFile raf, long rpfBase, long rpfLen,
            byte[] entries, byte[] names, int entryCount, int nameShift,
            int dirIdx, String dirPath, int encMode, String packName, int depth,
            Map<String, AddOnAnim> out) {
        if (dirIdx < 0 || dirIdx >= entryCount || out.size() >= MAX_TOTAL_DETECTED) return;
        int off = dirIdx * 16;
        int w0 = WeaponAddOnScanner.readLeInt(entries, off);
        int w1 = WeaponAddOnScanner.readLeInt(entries, off + 4);
        int w2 = WeaponAddOnScanner.readLeInt(entries, off + 8);
        int w3 = WeaponAddOnScanner.readLeInt(entries, off + 12);
        if (w1 != DIR_MARKER) return;

        String dirName = dirIdx == 0 ? "" : WeaponAddOnScanner.readCString(names, (w0 & 0xFFFF) << nameShift).toLowerCase(Locale.ROOT);
        String nextPath = dirPath.isEmpty() ? dirName : (dirPath + "/" + dirName);
        int first = w2;
        int count = w3;
        if (first < 0 || count <= 0 || first + count > entryCount) return;

        for (int c = first; c < first + count && out.size() < MAX_TOTAL_DETECTED; c++) {
            int co = c * 16;
            int cw0 = WeaponAddOnScanner.readLeInt(entries, co);
            int cw1 = WeaponAddOnScanner.readLeInt(entries, co + 4);
            int cw2 = WeaponAddOnScanner.readLeInt(entries, co + 8);
            int cw3 = WeaponAddOnScanner.readLeInt(entries, co + 12);

            if (cw1 == DIR_MARKER) {
                walkAnimTocDir(ctx, raf, rpfBase, rpfLen, entries, names, entryCount, nameShift,
                        c, nextPath, encMode, packName, depth, out);
                continue;
            }

            String leaf = WeaponAddOnScanner.readCString(names, (cw0 & 0xFFFF) << nameShift);
            if (leaf.isEmpty()) continue;
            String leafLower = leaf.toLowerCase(Locale.ROOT);
            boolean isResource = (cw1 < 0);

            if (!isResource && leafLower.endsWith(".rpf")) {
                if (!isAnimRelatedRpfName(leafLower, nextPath)) continue;
                int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
                long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
                long childLen = cw2 > 0 ? (long) cw2 : (long) compSz;
                if ((compSz == 0 || compSz == cw2) && cw3 == 0 && childLen >= 32
                        && dataOff + childLen <= rpfBase + rpfLen) {
                    inspectRpfAtOffset(ctx, raf, dataOff, childLen, leaf, packName, depth + 1, false, out);
                }
                continue;
            }

            if (leafLower.endsWith(".ycd")) {
                String dict = leafLower.substring(0, leafLower.length() - 4);
                if (isExcludedDictName(dict, false)) continue;

                int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
                long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
                byte[] inflated = readAndInflateYcdEntry(
                        ctx, raf, dataOff, rpfBase + rpfLen, compSz, cw2, cw3, isResource, encMode, leaf);
                if (inflated != null && inflated.length > 0) {
                    extractClipsFromYcdBytes(inflated, dict, packName, out);
                }
                continue;
            }

            if (!isResource && (leafLower.equals("clip_sets.xml") || leafLower.endsWith("_clip_sets.xml"))) {
                int compSz = ((cw0 >>> 16) & 0xFFFF) | ((cw1 & 0xFF) << 16);
                long dataOff = rpfBase + ((long) ((cw1 >>> 8) & 0x7FFFFF) * 512L);
                byte[] plain = WeaponAddOnScanner.readBinaryPayload(
                        ctx, raf, dataOff, compSz, cw2, rpfBase + rpfLen, encMode, cw3 != 0, leaf);
                if (plain != null) {
                    extractClipsFromClipSetsXml(plain, packName, out);
                }
            }
        }
    }

    private static void scanLooseModsAnimDir(
            Context ctx, File dir, int depth, Set<String> scannedRpfPaths, Map<String, AddOnAnim> out) {
        if (dir == null || !dir.isDirectory() || depth > 4 || out.size() >= MAX_TOTAL_DETECTED) return;
        File[] kids = dir.listFiles();
        if (kids == null) return;
        for (int i = 0; i < kids.length && out.size() < MAX_TOTAL_DETECTED; i++) {
            File f = kids[i];
            if (f == null) continue;
            String name = f.getName();
            String lower = name.toLowerCase(Locale.ROOT);
            if (f.isDirectory()) {
                if (lower.equals("backups") || lower.equals(".d4t_mods_disabled")
                        || lower.equals("dlcpacks") || lower.equals("audio") || lower.equals("sfx")
                        || lower.equals("vehicles") || lower.equals("weapons") || lower.equals("peds")
                        || lower.equals("maps") || lower.equals("textures")) {
                    continue;
                }
                scanLooseModsAnimDir(ctx, f, depth + 1, scannedRpfPaths, out);
                continue;
            }
            if (!f.isFile() || f.length() < 32) continue;
            if (lower.endsWith(".ycd") && f.length() <= MAX_YCD_COMP_BYTES) {
                String dict = lower.substring(0, lower.length() - 4);
                if (isExcludedDictName(dict, false)) continue;
                byte[] raw = WeaponAddOnScanner.readSmallBytes(f, MAX_YCD_COMP_BYTES);
                if (raw != null && raw.length > 16) {
                    int off = (WeaponAddOnScanner.readLeInt(raw, 0) == MAGIC_RSC7) ? 16 : 0;
                    byte[] inflated = inflateRawDeflateBounded(raw, off, raw.length - off, MAX_YCD_INFLATE_BYTES);
                    if (inflated != null && inflated.length > 0) {
                        String packLabel = dir.getName().isEmpty() ? "mods" : dir.getName();
                        extractClipsFromYcdBytes(inflated, dict, packLabel, out);
                    }
                }
            } else if (lower.endsWith(".rpf") && !lower.equals("dlc.rpf")
                    && !lower.equals("update.rpf") && !lower.equals("update2.rpf")
                    && isAnimRelatedRpfName(lower, dir.getAbsolutePath().toLowerCase(Locale.ROOT))) {
                String canon = WeaponAddOnScanner.canonicalPath(f);
                if (scannedRpfPaths.add(canon)) {
                    inspectAnimDlcRpf(ctx, f, stripExtension(name), out);
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // RSC7 .ycd Reader, Bounded Deflate Inflater & .clip Name Extractor
    // -------------------------------------------------------------------------

    private static byte[] readAndInflateYcdEntry(
            Context ctx, RandomAccessFile raf, long dataOff, long maxEnd,
            int compSz, int cw2, int cw3, boolean isResource, int encMode, String leafName) {
        try {
            if (dataOff < 0 || dataOff >= maxEnd) return null;
            int totalLen = compSz;
            if (isResource && compSz == 0xFFFFFF) {
                if (dataOff + 16 > maxEnd) return null;
                byte[] extHdr = new byte[16];
                raf.seek(dataOff);
                if (WeaponAddOnScanner.readFully(raf, extHdr, 0, 16) < 16) return null;
                totalLen = (extHdr[7] & 0xFF)
                        | ((extHdr[14] & 0xFF) << 8)
                        | ((extHdr[5] & 0xFF) << 16)
                        | ((extHdr[2] & 0xFF) << 24);
            } else if (!isResource && totalLen <= 0) {
                totalLen = cw2;
            }
            if (totalLen <= 16 || totalLen > MAX_YCD_COMP_BYTES || dataOff + totalLen > maxEnd) {
                return null;
            }

            byte[] raw = new byte[totalLen];
            raf.seek(dataOff);
            if (WeaponAddOnScanner.readFully(raf, raw, 0, totalLen) < totalLen) return null;

            int payloadOff = isResource ? 16 : (WeaponAddOnScanner.readLeInt(raw, 0) == MAGIC_RSC7 ? 16 : 0);
            int payloadLen = totalLen - payloadOff;
            if (payloadLen <= 4) return null;

            if (encMode == WeaponAddOnScanner.ENC_MODE_OPEN) {
                return inflateRawDeflateBounded(raw, payloadOff, payloadLen, MAX_YCD_INFLATE_BYTES);
            }

            // Encrypted RPF7 resource (.ycd): decrypt payload after 16-byte header
            byte[] work = Arrays.copyOfRange(raw, payloadOff, totalLen);
            int rscSize = isResource ? estimateRsc7UncompSize(cw2, cw3) : cw2;
            if (WeaponAddOnScanner.decryptPayloadInPlace(ctx, work, work.length, encMode, leafName, rscSize)) {
                byte[] inf = inflateRawDeflateBounded(work, 0, work.length, MAX_YCD_INFLATE_BYTES);
                if (inf != null && inf.length > 0) return inf;
            }
            // NG fallback using totalLen as sizeParam when resource size differs
            if (encMode == WeaponAddOnScanner.ENC_MODE_NG && rscSize != totalLen) {
                // Restore the original payload before retrying without allocating a second buffer.
                System.arraycopy(raw, payloadOff, work, 0, payloadLen);
                if (WeaponAddOnScanner.decryptPayloadInPlace(ctx, work, work.length, encMode, leafName, totalLen)) {
                    byte[] inf2 = inflateRawDeflateBounded(work, 0, work.length, MAX_YCD_INFLATE_BYTES);
                    if (inf2 != null && inf2.length > 0) return inf2;
                }
            }
            // Fallback: uncompressed/unencrypted entry inside an otherwise encrypted container
            return inflateRawDeflateBounded(raw, payloadOff, payloadLen, MAX_YCD_INFLATE_BYTES);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int estimateRsc7UncompSize(int sysFlags, int gfxFlags) {
        long sys = calcRsc7SegmentSize(sysFlags);
        long gfx = calcRsc7SegmentSize(gfxFlags);
        long sum = sys + gfx;
        return (sum > 0 && sum <= Integer.MAX_VALUE) ? (int) sum : 0;
    }

    private static long calcRsc7SegmentSize(int flags) {
        int baseShift = flags & 0xF;
        long baseSize = 0x2000L << baseShift;
        long total = 0L;
        total += ((long) ((flags >>> 4) & 0x1)) * (baseSize << 4);
        total += ((long) ((flags >>> 5) & 0x3)) * (baseSize << 3);
        total += ((long) ((flags >>> 7) & 0xF)) * (baseSize << 2);
        total += ((long) ((flags >>> 11) & 0x3F)) * (baseSize << 1);
        total += ((long) ((flags >>> 17) & 0x7F)) * baseSize;
        total += ((long) ((flags >>> 24) & 0xF)) * (baseSize >>> 1);
        total += ((long) ((flags >>> 28) & 0x7)) * (baseSize >>> 2);
        return total;
    }

    static byte[] inflateRawDeflateBounded(byte[] src, int off, int len, int maxOut) {
        if (src == null || off < 0 || len <= 0 || off + len > src.length) return null;
        Inflater inf = new Inflater(true);
        try {
            inf.setInput(src, off, len);
            ByteArrayOutputStream baos = new ByteArrayOutputStream(Math.min(Math.max(len * 2, 4096), maxOut));
            byte[] buf = new byte[8192];
            int total = 0;
            while (!inf.finished() && total < maxOut) {
                int n = inf.inflate(buf, 0, Math.min(buf.length, maxOut - total));
                if (n <= 0) {
                    if (inf.needsInput() || inf.needsDictionary()) break;
                    break;
                }
                baos.write(buf, 0, n);
                total += n;
            }
            return total > 0 ? baos.toByteArray() : null;
        } catch (Throwable ignored) {
            return null;
        } finally {
            inf.end();
        }
    }

    // Resolve an RSC7 system-segment pointer only if the whole record is present
    // in the bounded inflated prefix. A null or truncated pointer is not a clip.
    private static int systemOffset(byte[] data, int field, int bytes) {
        if (field < 0 || field > data.length - 8 || bytes <= 0) return -1;
        int address = WeaponAddOnScanner.readLeInt(data, field);
        if ((address >>> 28) != 5 || WeaponAddOnScanner.readLeInt(data, field + 4) != 0) return -1;
        int offset = address & 0x0fffffff;
        return offset <= data.length - bytes ? offset : -1;
    }

    private static String readClipName(byte[] data, int clip) {
        int length = WeaponAddOnScanner.readLeInt(data, clip + 0x20) & 0xffff;
        if (length < 2 || length > 160) return null;
        int start = systemOffset(data, clip + 0x18, length + 1);
        if (start < 0 || data[start + length] != 0) return null;
        int end = start + length;
        int leaf = start;
        for (int pos = start; pos < end; pos++) {
            int c = data[pos] & 0xff;
            if (c < 32 || c > 126) return null;
            if (c == '/' || c == '\\' || c == ':') leaf = pos + 1;
        }
        String name = new String(data, leaf, end - leaf, StandardCharsets.US_ASCII);
        // Some exporters store the actual playback token (e.g. wave_clip).
        // Strip only the file extension, never the underscore suffix.
        if (name.length() >= 5 && name.regionMatches(true, name.length() - 5, ".clip", 0, 5)) {
            name = name.substring(0, name.length() - 5);
        }
        return isValidClipName(name) ? name : null;
    }

    private static boolean addClip(Map<String, AddOnAnim> out, String dict, String name, String pack) {
        String key = dict.toLowerCase(Locale.ROOT) + "|" + name.toLowerCase(Locale.ROOT);
        if (out.containsKey(key)) return false;
        out.put(key, new AddOnAnim(formatDisplayName(dict, name), dict, name, pack == null ? "" : pack));
        return true;
    }

    static int extractClipsFromYcdBytes(byte[] data, String animDict, String packName,
                                        Map<String, AddOnAnim> out) {
        if (data == null || data.length < 16 || animDict == null || animDict.isEmpty()) return 0;
        int addedForDict = 0;
        final int n = data.length;
        // crClipDictionary stores a bucket table at 0x28 and two unsigned
        // shorts (capacity, count) at 0x30. Each node links a clip and a next node.
        // Read actual names instead of guessing a clip from the filename.
        if (n >= 0x34) {
            int sizes = WeaponAddOnScanner.readLeInt(data, 0x30);
            int buckets = sizes & 0xffff;
            int count = sizes >>> 16;
            int table = systemOffset(data, 0x28, buckets * 8);
            if (table >= 0 && count > 0) {
                int visited = 0;
                int budget = Math.min(count, MAX_CLIPS_PER_DICT * 4);
                for (int b = 0; b < buckets && visited < budget; b++) {
                    int node = systemOffset(data, table + b * 8, 24);
                    while (node >= 0 && visited < budget) {
                        if (addedForDict >= MAX_CLIPS_PER_DICT || out.size() >= MAX_TOTAL_DETECTED)
                            return addedForDict;
                        visited++;
                        int clip = systemOffset(data, node + 8, 0x24);
                        String name = clip >= 0 ? readClipName(data, clip) : null;
                        if (name != null && addClip(out, animDict, name, packName)) addedForDict++;
                        int next = systemOffset(data, node + 16, 24);
                        if (next == node) break;
                        node = next;
                    }
                }
                if (visited == count && addedForDict == count) return addedForDict;
            }
        }
        // Preserve detection of older pack:/name.clip exports and partial dictionaries.
        for (int i = 5; i < n && addedForDict < MAX_CLIPS_PER_DICT && out.size() < MAX_TOTAL_DETECTED; i++) {
            // Fast scan for ".clip" followed by NUL (0x00)
            if (data[i] == 0
                    && data[i - 1] == 'p'
                    && data[i - 2] == 'i'
                    && data[i - 3] == 'l'
                    && data[i - 4] == 'c'
                    && data[i - 5] == '.') {
                int end = i - 5; // exclusive index before ".clip"
                int start = end;
                int limit = Math.max(0, end - 160);
                while (start > limit) {
                    int b = data[start - 1] & 0xFF;
                    if (b < 0x20 || b > 0x7E) break;
                    start--;
                }
                if (end > start) {
                    String raw = new String(data, start, end - start, StandardCharsets.US_ASCII);
                    int slash = raw.lastIndexOf('/');
                    if (slash >= 0) raw = raw.substring(slash + 1);
                    int bslash = raw.lastIndexOf('\\');
                    if (bslash >= 0) raw = raw.substring(bslash + 1);
                    int colon = raw.lastIndexOf(':');
                    if (colon >= 0) raw = raw.substring(colon + 1);
                    raw = raw.trim();
                    if (isValidClipName(raw) && addClip(out, animDict, raw, packName)) addedForDict++;
                }
            }
        }
        return addedForDict;
    }

    static void extractClipsFromClipSetsXml(byte[] plain, String packName, Map<String, AddOnAnim> out) {
        if (plain == null || plain.length < 24 || out.size() >= MAX_TOTAL_DETECTED) return;
        String xml = new String(plain, StandardCharsets.UTF_8);
        if (xml.indexOf('<') < 0) return;
        Matcher dm = CLIP_SET_DICT_PAT.matcher(xml);
        if (!dm.find()) return;
        String dict = dm.group(1).trim().toLowerCase(Locale.ROOT);
        if (isExcludedDictName(dict, false)) return;
        Matcher cm = CLIP_SET_NAME_PAT.matcher(xml);
        int count = 0;
        while (cm.find() && count < MAX_CLIPS_PER_DICT && out.size() < MAX_TOTAL_DETECTED) {
            String clip = cm.group(1).trim();
            if (!isValidClipName(clip)) continue;
            String key = dict + "|" + clip.toLowerCase(Locale.ROOT);
            if (!out.containsKey(key)) {
                out.put(key, new AddOnAnim(
                        formatDisplayName(dict, clip),
                        dict,
                        clip,
                        packName != null ? packName : ""));
                count++;
            }
        }
    }

    private static String stripExtension(String name) {
        int dot = name.lastIndexOf('.');
        return dot > 0 ? name.substring(0, dot) : name;
    }
}
