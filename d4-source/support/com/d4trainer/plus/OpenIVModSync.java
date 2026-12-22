package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import com.thegwchr.fuzzy.ModsToggleManager;
import java.io.File;
import java.io.FileWriter;
import java.util.ArrayList;
import java.util.LinkedHashSet;

/**
 * Lightweight, zero-copy OpenIV mods/ helper for both default and custom GTA V game directories.
 *
 * All mod redirection runs in-memory inside native libd4ext.so (rage::fiDeviceLocal vtable +
 * libc GOT) with 0 extra disk copies and 0ms startup blocking.
 */
public final class OpenIVModSync {
    private static final String TAG = "OpenIVModSync";
    public static final long MODS_LOG_LIMIT_BYTES = 65536L; // 64 KB — reset on next game launch

    private static final String[] DIRECT_PROBE_NAMES = new String[] {
        "update/update.rpf",
        "update/update2.rpf",
        "update.rpf",
        "update2.rpf",
        "common.rpf",
        "update/x64/dlcpacks",
        "update/android/dlcpacks",
        "x64/dlcpacks",
        "android/dlcpacks",
        "dlcpacks",
        "x64a.rpf", "x64b.rpf", "x64c.rpf", "x64d.rpf", "x64e.rpf", "x64f.rpf",
        "x64g.rpf", "x64h.rpf", "x64i.rpf", "x64j.rpf", "x64k.rpf", "x64l.rpf",
        "x64m.rpf", "x64n.rpf", "x64o.rpf", "x64p.rpf", "x64q.rpf", "x64r.rpf",
        "x64s.rpf", "x64t.rpf", "x64u.rpf", "x64v.rpf", "x64w.rpf",
        "androida.rpf", "androidb.rpf", "androidc.rpf", "androidd.rpf", "androide.rpf", "androidf.rpf",
        "androidg.rpf", "androidh.rpf", "androidi.rpf", "androidj.rpf", "androidk.rpf", "androidl.rpf",
        "androidm.rpf", "androidn.rpf", "androido.rpf", "androidp.rpf", "androidq.rpf", "androidr.rpf",
        "androids.rpf", "androidt.rpf", "androidu.rpf", "androidv.rpf", "androidw.rpf"
    };

    private OpenIVModSync() {}

    /**
     * Ensures Android/data/<pkg>/files/game and files/game/mods are pre-created owned by this
     * app's own UID so external tools never lock the folder with uid=2000 mode=02750.
     */
    public static void ensureDefaultGameModsDirsOwnedByApp(Context ctx) {
        if (ctx == null) return;
        try {
            File ef = ctx.getExternalFilesDir(null);
            if (ef == null) return;
            File gameDir = new File(ef, "game");
            if (!gameDir.exists()) {
                File created = ctx.getExternalFilesDir("game");
                if (created != null && created.isDirectory()) {
                    gameDir = created;
                } else {
                    gameDir.mkdirs();
                }
            }
            if (gameDir.isDirectory() && gameDir.canWrite()) {
                File modsDir = findChildIgnoreCase(gameDir, "mods");
                if (modsDir == null) {
                    modsDir = new File(gameDir, "mods");
                }
                if (!modsDir.exists()) {
                    modsDir.mkdirs();
                }
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Fast (<1ms) launch preparation called on GTAVNativeActivity.onCreate() before native startup:
     * 1. Pre-creates app-owned files/game/mods.
     * 2. Resets mods.log if it reached the 64 KB size limit on a previous launch.
     * 3. Restores any legacy .orig backup left behind by older staging builds (if present).
     * 4. Checks openiv.disabled (reconciling stale internal markers when external marker is absent).
     *
     * @return true if OpenIV mods are disabled (Clean Launch), false if enabled.
     */
    public static boolean prepareForGameLaunch(Context ctx, String actualGameDir) {
        ensureDefaultGameModsDirsOwnedByApp(ctx);
        resetModsLogIfOverLimit(ctx);
        boolean restoredUpdateRpf = restoreLegacySyncedOriginalsIfAny(ctx, actualGameDir);
        if (restoredUpdateRpf) {
            try { ModsToggleManager.invalidateDlcSyncCache(ctx); } catch (Throwable ignored) {}
        }
        // Lightweight launch sync for direct GTAVNativeActivity launches (O(1) <1ms when clean),
        // while strictly preserving any manually-placed openiv.disabled Clean Launch marker.
        try {
            if (ModsToggleManager.isLaunchSyncDirty(ctx)) {
                ModsToggleManager.ensureSyncedForLaunch(ctx);
            }
        } catch (Throwable ignored) {}
        boolean disabled = isOpenIvDisabled(ctx);
        if (!disabled) {
            try {
                ModsToggleManager.reconcileActiveDlcListIfNeeded(
                        ctx, resolveActualGameDir(ctx, actualGameDir), restoredUpdateRpf);
            } catch (Throwable ignored) {}
        }
        return disabled;
    }

    /**
     * Checks both internal and external mods.log at game launch. If a log file has reached
     * MODS_LOG_LIMIT_BYTES (64 KB), truncates it cleanly for the new launch.
     */
    public static void resetModsLogIfOverLimit(Context ctx) {
        if (ctx == null) return;
        try {
            File inf = ctx.getFilesDir();
            if (inf != null) {
                resetSingleLogIfOverLimit(new File(inf, "mods.log"), true);
            }
        } catch (Throwable ignored) {}
        try {
            File ef = ctx.getExternalFilesDir(null);
            if (ef != null) {
                resetSingleLogIfOverLimit(new File(ef, "mods.log"), false);
            }
        } catch (Throwable ignored) {}
    }

    private static void resetSingleLogIfOverLimit(File f, boolean worldReadable) {
        if (f == null || !f.isFile() || f.length() < MODS_LOG_LIMIT_BYTES) return;
        FileWriter fw = null;
        try {
            fw = new FileWriter(f, false);
            fw.write("[D4Ext-OpenIV] mods.log limit (64 KB) reached — reset on new launch\n");
            fw.flush();
            if (worldReadable) {
                try { f.setReadable(true, false); } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {
        } finally {
            try { if (fw != null) fw.close(); } catch (Throwable ignored) {}
        }
    }

    /**
     * Reconciles stale internal openiv.disabled when external openiv.disabled is absent.
     */
    public static void reconcileOpenIvDisabled(Context ctx) {
        if (ctx == null) return;
        try {
            File ef = ctx.getExternalFilesDir(null);
            if (ef == null || !ef.isDirectory()) {
                return;
            }
            if (new File(ef, "openiv.disabled").exists()) {
                return;
            }
            File inf = ctx.getFilesDir();
            if (inf != null) {
                File marker = new File(inf, "openiv.disabled");
                if (marker.exists() && marker.delete()) {
                    Log.i(TAG, "Cleared stale internal openiv.disabled marker");
                }
            }
        } catch (Throwable ignored) {}
    }

    public static boolean isOpenIvDisabled(Context ctx) {
        if (ctx == null) return false;
        reconcileOpenIvDisabled(ctx);
        try {
            File ef = ctx.getExternalFilesDir(null);
            if (ef != null && new File(ef, "openiv.disabled").exists()) return true;
        } catch (Throwable ignored) {}
        try {
            File inf = ctx.getFilesDir();
            if (inf != null && new File(inf, "openiv.disabled").exists()) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    public static File resolveActualGameDir(Context ctx, String explicitGameDir) {
        if (explicitGameDir != null && !explicitGameDir.isEmpty()) {
            return new File(explicitGameDir);
        }
        if (ctx == null) return null;
        try {
            SharedPreferences sp = ctx.getSharedPreferences("game-location", 0);
            String custom = sp != null ? sp.getString("path", "") : "";
            if (custom != null && !custom.isEmpty()) {
                return new File(custom);
            }
        } catch (Throwable ignored) {}
        try {
            File g = ctx.getExternalFilesDir("game");
            if (g != null) return g;
        } catch (Throwable ignored) {}
        return null;
    }

    public static ArrayList<String> collectActiveModsDirs(Context ctx, String actualGameDir) {
        ArrayList<String> out = new ArrayList<String>(4);
        LinkedHashSet<String> seenCanon = new LinkedHashSet<String>();

        File resolvedGame = (actualGameDir != null && !actualGameDir.isEmpty())
                ? new File(actualGameDir)
                : resolveActualGameDir(ctx, null);
        String resolvedCanon = canonicalPathOf(resolvedGame);

        // 1. Highest priority (dirIdx = 0): mods/ directly inside the active gameDir
        if (resolvedGame != null) {
            File mDir = findChildIgnoreCase(resolvedGame, "mods");
            if (mDir != null) {
                addModsCandidate(out, seenCanon, mDir, false);
            } else {
                addModsCandidate(out, seenCanon, new File(resolvedGame, "mods"), false);
            }
        }

        // 2. App-owned files/game/mods & legacy files/mods ONLY when actualGameDir IS the default
        //    app game dir (or null). Strictly prevents cross-version (1.61.1 <-> 1.73.0) leakage!
        boolean isDefaultDir = (resolvedGame == null) || isDefaultAppGameDir(ctx, resolvedCanon);
        if (ctx != null && isDefaultDir) {
            boolean scannedExtVols = false;
            try {
                File[] extVols = ctx.getExternalFilesDirs(null);
                if (extVols != null && extVols.length > 0) {
                    for (int i = 0; i < extVols.length; i++) {
                        File vol = extVols[i];
                        if (vol == null) continue;
                        scannedExtVols = true;
                        File gDir = findChildIgnoreCase(vol, "game");
                        File mDir = gDir != null ? findChildIgnoreCase(gDir, "mods") : null;
                        if (mDir != null) {
                            addModsCandidate(out, seenCanon, mDir, false);
                        } else {
                            addModsCandidate(out, seenCanon, new File(vol, "game/mods"), false);
                        }
                    }
                }
            } catch (Throwable ignored) {}
            if (!scannedExtVols) {
                try {
                    File ef = ctx.getExternalFilesDir(null);
                    if (ef != null) {
                        File gDir = findChildIgnoreCase(ef, "game");
                        File mDir = gDir != null ? findChildIgnoreCase(gDir, "mods") : null;
                        if (mDir != null) {
                            addModsCandidate(out, seenCanon, mDir, false);
                        } else {
                            addModsCandidate(out, seenCanon, new File(ef, "game/mods"), false);
                        }
                    }
                } catch (Throwable ignored) {}
            }
            // Legacy fallback: Android/data/<pkg>/files/mods (only if it has real GTA mod files)
            try {
                File ef = ctx.getExternalFilesDir(null);
                if (ef != null) {
                    addModsCandidate(out, seenCanon, new File(ef, "mods"), true);
                }
            } catch (Throwable ignored) {}
        }
        return out;
    }

    private static String canonicalPathOf(File f) {
        if (f == null) return "";
        try {
            return f.getCanonicalPath();
        } catch (Throwable ignored) {
            return f.getAbsolutePath();
        }
    }

    private static boolean isDefaultAppGameDir(Context ctx, String gameCanon) {
        if (ctx == null || gameCanon == null || gameCanon.isEmpty()) return false;
        try {
            File[] extVols = ctx.getExternalFilesDirs(null);
            if (extVols != null) {
                for (int i = 0; i < extVols.length; i++) {
                    File vol = extVols[i];
                    if (vol == null) continue;
                    File gDir = findChildIgnoreCase(vol, "game");
                    if (gDir == null) gDir = new File(vol, "game");
                    if (gameCanon.equals(canonicalPathOf(gDir))) return true;
                }
            }
        } catch (Throwable ignored) {}
        try {
            File ef = ctx.getExternalFilesDir("game");
            if (ef != null && gameCanon.equals(canonicalPathOf(ef))) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean hasAnyDirectModProbe(File dir) {
        if (dir == null) return false;
        for (int i = 0; i < DIRECT_PROBE_NAMES.length; i++) {
            try {
                if (new File(dir, DIRECT_PROBE_NAMES[i]).exists()) return true;
            } catch (Throwable ignored) {}
        }
        return false;
    }

    private static void addModsCandidate(ArrayList<String> out, LinkedHashSet<String> seen, File dir, boolean requireKnownMod) {
        if (dir == null || out.size() >= 4) return;
        try {
            String abs = dir.getAbsolutePath();
            String canon = abs;
            try {
                canon = dir.getCanonicalPath();
            } catch (Throwable ignored) {}
            if (seen.contains(canon)) return;

            boolean isDir = dir.isDirectory();
            boolean directHit = (!isDir || requireKnownMod) && hasAnyDirectModProbe(dir);
            if (!isDir && !directHit) return;

            if (requireKnownMod) {
                if (!directHit) return;
            } else {
                String[] entries = isDir ? dir.list() : null;
                boolean hasRealEntry = directHit;
                if (!hasRealEntry && entries != null) {
                    for (int i = 0; i < entries.length; i++) {
                        String n = entries[i];
                        if (n != null && !n.isEmpty() && !n.startsWith(".")) {
                            hasRealEntry = true;
                            break;
                        }
                    }
                }
                if (!hasRealEntry && isDir && entries != null) {
                    hasRealEntry = hasAnyDirectModProbe(dir);
                }
                if (!hasRealEntry && !(isDir && entries == null)) {
                    return;
                }
            }

            if (seen.add(canon)) {
                out.add(abs);
            }
        } catch (Throwable ignored) {}
    }

    /**
     * One-shot self-cleanup: if an older build created .d4_openiv_*_sync.meta + *.rpf.orig
     * inside gameDir, restores the original .rpf cleanly via instant rename and deletes the meta.
     * Takes <0.1ms when no legacy meta files exist (common case).
     *
     * @return true if update/update.rpf was restored from a legacy .orig backup.
     */
    private static boolean restoreLegacySyncedOriginalsIfAny(Context ctx, String explicitGameDir) {
        boolean restoredUpdate = false;
        try {
            File gameDir = resolveActualGameDir(ctx, explicitGameDir);
            if (gameDir == null || !gameDir.isDirectory()) return false;
            File updateDir = findChildIgnoreCase(gameDir, "update");
            if (updateDir != null && updateDir.isDirectory()) {
                if (restoreLegacySingle(updateDir, "update.rpf", ".d4_openiv_update_sync.meta")) {
                    restoredUpdate = true;
                }
                restoreLegacySingle(updateDir, "update2.rpf", ".d4_openiv_update2_sync.meta");
                new File(updateDir, ".d4_openiv_sync.lock").delete();
            }
            restoreLegacySingle(gameDir, "common.rpf", ".d4_openiv_common_sync.meta");
            new File(gameDir, ".d4_openiv_sync.lock").delete();
        } catch (Throwable ignored) {}
        return restoredUpdate;
    }

    private static boolean restoreLegacySingle(File dir, String rpfName, String metaName) {
        File meta = new File(dir, metaName);
        if (!meta.exists()) return false;
        File target = findChildIgnoreCase(dir, rpfName);
        if (target == null) target = new File(dir, rpfName);
        File orig = new File(dir, target.getName() + ".orig");
        if (orig.isFile()) {
            File tmp = new File(dir, "." + target.getName() + ".restore.d4tmp");
            if (tmp.exists()) tmp.delete();
            boolean moved = false;
            if (target.exists()) {
                moved = target.renameTo(tmp);
                if (!moved && !target.delete()) return false;
            }
            if (orig.renameTo(target)) {
                if (moved) tmp.delete();
                meta.delete();
                return true;
            } else if (moved && tmp.exists()) {
                tmp.renameTo(target);
            }
        } else {
            meta.delete();
        }
        return false;
    }

    private static File findChildIgnoreCase(File parent, String name) {
        if (parent == null) return null;
        File direct = new File(parent, name);
        if (direct.exists()) return direct;
        if (!parent.isDirectory()) return null;
        String[] list = parent.list();
        if (list == null) return null;
        for (int i = 0; i < list.length; i++) {
            if (list[i] != null && list[i].equalsIgnoreCase(name)) {
                return new File(parent, list[i]);
            }
        }
        return null;
    }

    public static void appendLog(Context ctx, String line) {
        if (ctx == null || line == null || line.isEmpty()) return;
        String msg = line + "\n";
        try {
            File inf = ctx.getFilesDir();
            if (inf != null) {
                File log1 = new File(inf, "mods.log");
                appendLine(log1, msg);
                try { log1.setReadable(true, false); } catch (Throwable ignored) {}
            }
        } catch (Throwable ignored) {}
        try {
            File ef = ctx.getExternalFilesDir(null);
            if (ef != null) {
                appendLine(new File(ef, "mods.log"), msg);
            }
        } catch (Throwable ignored) {}
    }

    private static void appendLine(File f, String msg) {
        FileWriter fw = null;
        try {
            fw = new FileWriter(f, true);
            fw.write(msg);
            fw.flush();
        } catch (Throwable ignored) {
        } finally {
            try { if (fw != null) fw.close(); } catch (Throwable ignored) {}
        }
    }
}
