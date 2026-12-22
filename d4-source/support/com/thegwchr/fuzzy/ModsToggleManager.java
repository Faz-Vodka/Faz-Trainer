package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;
import android.view.View;
import android.widget.Toast;
import com.d4trainer.plus.OpenIVModSync;
import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.lang.ref.WeakReference;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.CRC32;
import org.json.JSONArray;
import org.json.JSONObject;

/**
 * Non-destructive global Mods ON/OFF toggle manager.
 *
 * Covers BOTH mod pipelines with zero file deletion and near-instant toggling:
 * 1. OpenIV virtual mods/ redirector (libd4ext.so) via authoritative <extFilesDir>/openiv.disabled.
 * 2. Built-in Mods Manager (ModsEngine) in-place gameDir patches via instant same-partition rename
 *    to <gameDir>/.d4t_mods_disabled/ + lossless non-truncating URP1/URP2 16-byte TOC slot swaps
 *    (keeping patched NG RPFs OPEN without ever writing an un-truncated 0x0FEFFFFF header) and
 *    zero-bloat 16-byte dlclist.xml TOC slot swaps in update/update.rpf.
 *
 * Crash-safe write-ahead journaled per-gameFolder state in mods_toggle_state.json supports
 * Dual-Version setups (1.61.1 & 1.73.0) and clean recovery after any interruption.
 */
public final class ModsToggleManager {
    private static final String TAG = "ModsToggleManager";

    public static final String PREF_NAME            = "launcher";
    public static final String PREF_MODS_ENABLED    = "d4t_mods_enabled";
    private static final String PREF_DLCLIST_SIG    = "d4t_dlclist_sync_sig_v2";
    private static final Set<String> MODS_STRUCTURAL_DIRS = new HashSet<String>(Arrays.asList(
            "update", "x64", "android", "common", "data", "dlcpacks", "mods", "game", "levels", "models"));
    public static final String STASH_DIR_NAME       = ".d4t_mods_disabled";
    public static final String STATE_FILE_NAME      = "mods_toggle_state.json";
    public static final String SNAP_DIR_NAME        = "mods_toggle_rpf_snaps";
    private static final String MANAGED_OPENIV_MARKER = "mods_disabled_by_mods_manager";
    public static final String MENU_TITLE           = "Mods Manager";
    public static final String PAGE_HEADER          = "MODS MANAGER";
    public static final String MENU_DESC            =
            "Enable or disable mods, import new mods, and manage installed mods.";

    private static final int MAGIC_RPF7 = 0x52504637; // "RPF7"
    private static final int MAGIC_URP1 = 0x31505255; // "URP1"
    private static final int MAGIC_URP2 = 0x32505255; // "URP2"
    private static final int ENC_OPEN   = 0x4E45504F; // "OPEN"
    private static final int ENC_NONE2  = 0x0FFFFFFF;
    private static final int ENC_AES    = 0x0FFFFFF9;
    private static final int ENC_NG     = 0x0FEFFFFF;

    private static final Object LOCK = new Object();
    private static final AtomicBoolean sToggling = new AtomicBoolean(false);
    private static final AtomicBoolean sLaunchSyncing = new AtomicBoolean(false);
    private static volatile WeakReference<Runnable> sActiveUiCallback = null;

    public interface LogCallback {
        void onLog(String message);
    }

    private ModsToggleManager() {}

    // -------------------------------------------------------------------------
    // State queries & UI synchronization
    // -------------------------------------------------------------------------

    public static boolean isModsEnabled(Context ctx) {
        if (ctx == null) return true;
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_NAME, 0);
            if (sp != null && sp.contains(PREF_MODS_ENABLED)) {
                return sp.getBoolean(PREF_MODS_ENABLED, true);
            }
        } catch (Throwable ignored) {}
        return !OpenIVModSync.isOpenIvDisabled(ctx);
    }

    public static boolean isToggling() {
        return sToggling.get();
    }

    public static String getToggleValueLabel(Context ctx) {
        return isModsEnabled(ctx) ? "ON" : "OFF";
    }

    public static boolean canModifyInstalledMods(Context ctx) {
        if (sToggling.get()) return false;
        if (ModsBatchInstaller.isRunning() && !ModsBatchInstaller.isCurrentThreadBatchWorker()) {
            return false;
        }
        return isModsEnabled(ctx);
    }

    public static String getModsOffGuardMessage(Context ctx) {
        if (sToggling.get()) {
            return "Updating mods state, please wait...";
        }
        if (ModsBatchInstaller.isRunning()) {
            return "Batch install is in progress, please wait until it finishes.";
        }
        return "Mods are OFF — switch Mods ON first to import or remove mods.";
    }

    public static void showModsOffGuardMessage(Context ctx) {
        if (ctx == null) return;
        try {
            Toast.makeText(ctx, getModsOffGuardMessage(ctx), Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {}
    }

    public static void showToggleBusyMessage(Context ctx) {
        if (ctx == null) return;
        try {
            Toast.makeText(ctx,
                    "Updating mods state, please wait...",
                    Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {}
    }

    public static void paintToggleRow(GtaFrontend.Row row, boolean enabled) {
        if (row == null || row.value == null) return;
        row.value.setVisibility(View.VISIBLE);
        row.value.setText(enabled ? "ON" : "OFF");
        row.value.setTextColor(enabled ? 0xFF5CE19E : 0xFFFF8A8A);
    }

    public static void syncToggleRow(Context ctx, GtaFrontend.Row row) {
        if (row == null || row.value == null) return;
        row.value.setVisibility(View.VISIBLE);
        if (sToggling.get()) {
            row.value.setText("...");
            row.value.setTextColor(0xFFB4C0D4);
        } else {
            paintToggleRow(row, isModsEnabled(ctx));
        }
    }

    public static void clearActiveUiCallback(Runnable cb) {
        if (cb == null) return;
        WeakReference<Runnable> ref = sActiveUiCallback;
        if (ref != null && ref.get() == cb) {
            sActiveUiCallback = null;
        }
    }

    private static void notifyActiveUiCallback() {
        WeakReference<Runnable> ref = sActiveUiCallback;
        Runnable cb = ref != null ? ref.get() : null;
        if (cb != null) {
            try { cb.run(); } catch (Throwable ignored) {}
        }
    }

    public static GtaFrontend.Row createModsToggleRow(final Activity activity) {
        return createModsToggleRow(activity, null);
    }

    /**
     * Builds the native Mods ON/OFF toggle row displayed above Import mod(s) in Mods Manager.
     * Supports both touch and gamepad (A button), synchronously locks all ModsPage controls via
     * onUiStateChanged before starting the toggle worker, and resyncs whichever ModsPage is live.
     */
    public static GtaFrontend.Row createModsToggleRow(
            final Activity activity, final Runnable onUiStateChanged) {
        if (onUiStateChanged != null) {
            sActiveUiCallback = new WeakReference<Runnable>(onUiStateChanged);
        }
        final GtaFrontend.Row row = new GtaFrontend.Row(activity, "Mods");
        syncToggleRow(activity, row);
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                ModsEngine eng = ModsEngine.get();
                if ((eng != null && eng.isBusy()) || ModsBatchInstaller.isRunning()) {
                    showToggleBusyMessage(activity);
                    return;
                }
                if (!sToggling.compareAndSet(false, true)) return;
                try { UiSounds.accept(); } catch (Throwable ignored) {}
                final boolean target = !isModsEnabled(activity);
                row.setEnabled(false);
                syncToggleRow(activity, row);
                notifyActiveUiCallback();
                Thread t = new Thread(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            setModsEnabled(activity, target, new LogCallback() {
                                @Override
                                public void onLog(String message) {
                                    ModsEngine e = ModsEngine.get();
                                    if (e != null) e.appendLog(message);
                                }
                            });
                        } finally {
                            sToggling.set(false);
                            activity.runOnUiThread(new Runnable() {
                                @Override
                                public void run() {
                                    syncToggleRow(activity, row);
                                    ModsEngine e = ModsEngine.get();
                                    row.setEnabled((e == null || !e.isBusy()) && !ModsBatchInstaller.isRunning());
                                    notifyActiveUiCallback();
                                    if (e != null) e.refresh(activity);
                                }
                            });
                        }
                    }
                }, "d4t-mods-toggle");
                t.start();
            }
        });
        return row;
    }

    /**
     * Used by ModsManifest.ModEntry.verifyOnDisk(File gameDir) so mods stashed while OFF
     * are NOT falsely flagged as "Missing".
     */
    public static boolean isInstalledFilePresentOrStashed(File gameDir, String modId, String relPath) {
        if (gameDir == null || relPath == null || relPath.isEmpty()) return false;
        String norm = normalizeRelPath(relPath);
        if (norm.isEmpty()) return false;
        File direct = ModsFormatHelper.findFileCaseInsensitive(gameDir, norm);
        if (direct != null && direct.isFile()) return true;
        if (modId != null && !modId.isEmpty()) {
            File stashBase = new File(new File(gameDir, STASH_DIR_NAME), modId);
            File stashed = ModsFormatHelper.findFileCaseInsensitive(stashBase, norm);
            if (stashed != null && stashed.isFile()) return true;
        }
        return false;
    }

    /**
     * Returns true if a manually-placed (non-managed) openiv.disabled Clean Launch marker exists.
     * Managed markers written by ModsToggleManager contain MANAGED_OPENIV_MARKER.
     */
    public static boolean isUserPlacedOpenIvDisabled(Context ctx) {
        if (ctx == null) return false;
        try {
            File ext = ctx.getExternalFilesDir(null);
            if (ext != null) {
                File f = new File(ext, "openiv.disabled");
                if (f.exists() && !isManagedOpenIvMarker(f)) return true;
            }
        } catch (Throwable ignored) {}
        try {
            File inf = ctx.getFilesDir();
            if (inf != null) {
                File f = new File(inf, "openiv.disabled");
                if (f.exists() && !isManagedOpenIvMarker(f)) return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean hasManagedOpenIvDisabledMarker(Context ctx) {
        if (ctx == null) return false;
        try {
            File ext = ctx.getExternalFilesDir(null);
            if (ext != null && isManagedOpenIvMarker(new File(ext, "openiv.disabled"))) return true;
        } catch (Throwable ignored) {}
        try {
            File inf = ctx.getFilesDir();
            if (inf != null && isManagedOpenIvMarker(new File(inf, "openiv.disabled"))) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean isManagedOpenIvMarker(File f) {
        if (f == null || !f.isFile()) return false;
        long len = f.length();
        if (len <= 0L || len > 128L) return false;
        try {
            String content = readTextFile(f);
            return content != null && MANAGED_OPENIV_MARKER.equals(content.trim());
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Fast O(1) check (<1ms when clean) returning true only if launch sync actually has work
     * to perform (RPF7 dlclist patch, stash/restore, or managed marker reconciliation).
     */
    public static boolean isLaunchSyncDirty(Context ctx) {
        if (ctx == null) return false;
        try {
            boolean enabled = isModsEnabled(ctx);
            File stateFile = getStateFile(ctx);
            boolean hasState = stateFile != null && stateFile.isFile();
            if (enabled) {
                if (isUserPlacedOpenIvDisabled(ctx)) {
                    return false; // Honor user Clean Launch marker with zero work
                }
                if (hasManagedOpenIvDisabledMarker(ctx)) {
                    return true;
                }
                if (hasState && hasActionableStateFolder(stateFile, resolveAccessibleGameDir(ctx))) {
                    return true;
                }
                File gameDir = resolveAccessibleGameDir(ctx);
                if (gameDir != null) {
                    String preSig = computeDlcSyncSignature(ctx, gameDir);
                    if (preSig != null && !preSig.equals(readSavedDlcSyncSig(ctx))) {
                        return true;
                    }
                }
                return false;
            } else {
                if (!OpenIVModSync.isOpenIvDisabled(ctx)) {
                    return true;
                }
                File gameDir = resolveAccessibleGameDir(ctx);
                if (gameDir == null) return false;
                if (hasState && isFolderCompletelyStashed(stateFile, gameDir)) {
                    return false;
                }
                File mf = ModsManifest.manifestFile(ctx);
                return mf != null && mf.isFile() && mf.length() > 16L;
            }
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static boolean hasActionableStateFolder(File stateFile, File activeGameDir) {
        try {
            String raw = readTextFile(stateFile);
            if (raw == null || raw.trim().isEmpty()) return true;
            JSONObject root = parseStateRoot(raw);
            JSONArray folders = root.optJSONArray("folders");
            if (folders == null || folders.length() == 0) return true;
            for (int i = 0; i < folders.length(); i++) {
                JSONObject fObj = folders.optJSONObject(i);
                if (fObj == null) continue;
                String gp = fObj.optString("gameFolder", "");
                File dir = !gp.isEmpty() ? new File(gp) : activeGameDir;
                if (dir != null && dir.isDirectory() && dir.canWrite()) return true;
                if (!isLikelyTemporarilyUnmountedPath(dir)) return true; // Needs prune
            }
            return false;
        } catch (Throwable ignored) {
            return true;
        }
    }

    /**
     * Launch helper (H13): if already synchronized (<1ms O(1) check), runs onReady immediately
     * synchronously on the caller thread. Only if dirty (needs RPF7 patch/stash/restore) runs
     * ensureSyncedForLaunch off the UI thread with a brief progress toast, then invokes onReady
     * on the UI thread.
     */
    public static void ensureSyncedForLaunchAsyncIfDirty(final Activity act, final Runnable onReady) {
        if (act == null) {
            if (onReady != null) onReady.run();
            return;
        }
        if (!isLaunchSyncDirty(act)) {
            if (onReady != null) onReady.run();
            return;
        }
        if (!sLaunchSyncing.compareAndSet(false, true)) {
            return;
        }
        try {
            Toast.makeText(act, "Syncing mods...", Toast.LENGTH_SHORT).show();
        } catch (Throwable ignored) {}
        final Context appCtx = act.getApplicationContext();
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    ensureSyncedForLaunch(appCtx);
                } catch (Throwable ignored) {
                } finally {
                    sLaunchSyncing.set(false);
                    try {
                        act.runOnUiThread(new Runnable() {
                            @Override
                            public void run() {
                                if (!act.isFinishing() && onReady != null) {
                                    onReady.run();
                                }
                            }
                        });
                    } catch (Throwable ignored) {}
                }
            }
        }, "d4t-launch-sync");
        t.start();
    }

    /**
     * Fast launch-time check ensuring openiv.disabled, built-in mod stash state, AND active
     * dlclist.xml entries (both base update/update.rpf and any shadowing mods/update/update.rpf
     * or flat mods/update.rpf) are synchronized before starting the game.
     * Strictly O(1) when already synchronized and preserves user-placed openiv.disabled markers.
     */
    public static void ensureSyncedForLaunch(Context ctx) {
        if (ctx == null) return;
        synchronized (LOCK) {
            boolean enabled = isModsEnabled(ctx);
            if (enabled && isUserPlacedOpenIvDisabled(ctx)) {
                Log.i(TAG, "Preserving user-placed openiv.disabled Clean Launch marker");
                return;
            }
            syncOpenIvMarkerIfNeeded(ctx, !enabled);
            File stateFile = getStateFile(ctx);
            boolean hasState = stateFile != null && stateFile.isFile();
            if (enabled) {
                boolean restoredAny = false;
                if (hasState) {
                    restoredAny = restoreBuiltInModsLocked(ctx, stateFile, getSnapDir(ctx), null);
                }
                reconcileActiveDlcListLocked(ctx, resolveAccessibleGameDir(ctx), restoredAny);
            } else {
                File gameDir = resolveAccessibleGameDir(ctx);
                if (gameDir == null) return;
                if (hasState && isFolderCompletelyStashed(stateFile, gameDir)) {
                    return; // Fast O(1) active folder already stashed
                }
                List<ModsManifest.ModEntry> entries =
                        ModsManifest.loadForGameFolder(ctx, gameDir, false);
                if (entries != null && !entries.isEmpty()) {
                    stashBuiltInModsLocked(ctx, gameDir, entries, stateFile, getSnapDir(ctx), null);
                }
            }
        }
    }

    public static void invalidateDlcSyncCache(Context ctx) {
        if (ctx == null) return;
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_NAME, 0);
            if (sp != null && sp.contains(PREF_DLCLIST_SIG)) {
                sp.edit().remove(PREF_DLCLIST_SIG).apply();
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Signature-cached O(1) launch reconciler: ensures every active Mods Manager DLC pack whose
     * dlc.rpf exists on disk is registered in dlclist.xml of BOTH gameDir/update/update.rpf and
     * any OpenIV mods/update/update.rpf or flat mods/update.rpf overlay copy.
     *
     * Fast-path: returns in <0.2ms without reading manifest.json or any RPF when files are unchanged.
     */
    public static void reconcileActiveDlcListIfNeeded(Context ctx, File gameDir, boolean force) {
        if (ctx == null || sToggling.get() || !isModsEnabled(ctx)) return;
        synchronized (LOCK) {
            reconcileActiveDlcListLocked(ctx, gameDir, force);
        }
    }

    private static void reconcileActiveDlcListLocked(Context ctx, File gameDir, boolean force) {
        if (ctx == null || !isModsEnabled(ctx)) return;
        try {
            if (gameDir == null) {
                gameDir = resolveAccessibleGameDir(ctx);
            }
            if (gameDir == null || !gameDir.isDirectory()) return;

            String preSig = computeDlcSyncSignature(ctx, gameDir);
            if (!force && preSig != null && preSig.equals(readSavedDlcSyncSig(ctx))) {
                return; // O(1) fast-path: manifest + update.rpf + mods/update.rpf + dlcpacks unchanged
            }

            List<ModsManifest.ModEntry> entries = ModsManifest.loadForGameFolder(ctx, gameDir, false);
            ArrayList<String> activePacks = new ArrayList<String>();
            LinkedHashSet<String> seenLower = new LinkedHashSet<String>();
            if (entries != null && !entries.isEmpty()) {
                for (int i = 0; i < entries.size(); i++) {
                    ModsManifest.ModEntry e = entries.get(i);
                    if (e == null || e.dlcPackNames == null) continue;
                    for (int j = 0; j < e.dlcPackNames.size(); j++) {
                        String pack = e.dlcPackNames.get(j);
                        if (pack == null) continue;
                        pack = pack.trim();
                        if (pack.isEmpty()) continue;
                        String lo = pack.toLowerCase(Locale.ROOT);
                        if (seenLower.add(lo) && isDlcPackPresentOnDisk(ctx, gameDir, pack)) {
                            activePacks.add(pack);
                        }
                    }
                }
            }
            // Also auto-discover valid non-stock custom DLC packs on disk (survives APK reinstalls
            // that wipe internal manifest.json, manual PC/Android dlcpacks drops, and shadowing mods/update.rpf).
            discoverCustomDlcPacksOnDisk(ctx, gameDir, seenLower, activePacks);

            if (!activePacks.isEmpty()) {
                File baseUpdateRpf = ModsFormatHelper.findFileCaseInsensitive(gameDir, "update/update.rpf");
                if (baseUpdateRpf != null && baseUpdateRpf.isFile() && baseUpdateRpf.canWrite()) {
                    try {
                        File origDlclist = null;
                        File bRoot = ModsManifest.backupsRoot(ctx);
                        if (bRoot != null) {
                            origDlclist = ModsFormatHelper.getDlcListOrigBackupFile(bRoot, gameDir);
                        }
                        ModsRpf7.patchUpdateRpfDlcList(
                                ctx, null, baseUpdateRpf, activePacks, true, null, origDlclist);
                    } catch (Throwable t) {
                        Log.w(TAG, "reconcile base update.rpf dlclist failed: " + t.getMessage());
                    }
                }
                ModsFormatHelper.syncModsUpdateDlcList(ctx, gameDir, activePacks, true);
            }

            String postSig = computeDlcSyncSignature(ctx, gameDir);
            if (postSig != null) {
                saveDlcSyncSig(ctx, postSig);
            }
        } catch (Throwable t) {
            Log.w(TAG, "reconcileActiveDlcListLocked failed: " + t.getMessage());
        }
    }

    /**
     * Discovers valid non-stock custom DLC packs (<pack>/dlc.rpf with RPF7 magic) across both
     * gameDir and active OpenIV mods/ directories scoped strictly to gameDir.
     */
    static void discoverCustomDlcPacksOnDisk(
            Context ctx, File gameDir, LinkedHashSet<String> seenLower, List<String> outPacks) {
        if (gameDir == null || outPacks == null) return;
        if (seenLower == null) seenLower = new LinkedHashSet<String>();
        ArrayList<File> dlcContainers = collectScopedDlcPackContainers(ctx, gameDir, false);
        for (int i = 0; i < dlcContainers.size(); i++) {
            File container = dlcContainers.get(i);
            scanCustomDlcContainer(container, false, seenLower, outPacks);
        }
        // Also support 1-level <modsDir>/<pack>/dlc.rpf (matching WeaponAddOnScanner & CarAddOnScanner)
        ArrayList<File> modsRoots = collectScopedModsDirsForGame(ctx, gameDir);
        for (int i = 0; i < modsRoots.size(); i++) {
            scanCustomDlcContainer(modsRoots.get(i), true, seenLower, outPacks);
        }
    }

    private static void scanCustomDlcContainer(
            File container, boolean isModsRootDirect, LinkedHashSet<String> seenLower, List<String> outPacks) {
        if (container == null || !container.isDirectory()) return;
        File[] children = container.listFiles();
        if (children == null || children.length == 0) return;
        for (int i = 0; i < children.length; i++) {
            File child = children[i];
            if (child == null || !child.isDirectory()) continue;
            String name = child.getName();
            if (!isValidCustomDlcPackName(name)) continue;
            String lo = name.toLowerCase(Locale.ROOT);
            if (isModsRootDirect && MODS_STRUCTURAL_DIRS.contains(lo)) continue;
            if (PedDlcSupport.isStockDlcPackName(lo)) continue;
            if (seenLower.contains(lo)) continue;
            File dlcRpf = findValidDlcRpfInDir(child);
            if (dlcRpf != null && seenLower.add(lo)) {
                outPacks.add(name);
            }
        }
    }

    private static boolean isValidCustomDlcPackName(String name) {
        if (name == null) return false;
        int len = name.length();
        if (len < 1 || len > 64 || name.charAt(0) == '.') return false;
        for (int i = 0; i < len; i++) {
            char c = name.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= 'A' && c <= 'Z')
                    || (c >= '0' && c <= '9') || c == '_' || c == '-';
            if (!ok) return false;
        }
        return true;
    }

    private static File findValidDlcRpfInDir(File packDir) {
        if (packDir == null || !packDir.isDirectory()) return null;
        File cand = new File(packDir, "dlc.rpf");
        if (!cand.isFile()) {
            cand = ModsFormatHelper.findFileCaseInsensitive(packDir, "dlc.rpf");
        }
        if (cand == null || !cand.isFile() || cand.length() < 512L) return null;
        return hasRpf7Magic(cand) ? cand : null;
    }

    private static boolean hasRpf7Magic(File f) {
        byte[] hdr = new byte[4];
        try (FileInputStream fis = new FileInputStream(f)) {
            int n = fis.read(hdr, 0, 4);
            return n == 4 && hdr[0] == '7' && hdr[1] == 'F' && hdr[2] == 'P' && hdr[3] == 'R';
        } catch (Throwable ignored) {
            return false;
        }
    }

    private static ArrayList<File> collectScopedModsDirsForGame(Context ctx, File gameDir) {
        ArrayList<File> out = new ArrayList<File>();
        if (gameDir == null) return out;
        LinkedHashSet<String> seen = new LinkedHashSet<String>();
        File directMods = ModsFormatHelper.findFileCaseInsensitive(gameDir, "mods");
        if (directMods == null) directMods = new File(gameDir, "mods");
        if (directMods != null && isDirOrHasDlcSubdir(directMods)) {
            String key = canonicalPathOf(directMods);
            if (seen.add(key)) out.add(directMods);
        }
        if (ctx != null) {
            ArrayList<String> modsDirs = OpenIVModSync.collectActiveModsDirs(ctx, gameDir.getAbsolutePath());
            if (modsDirs != null) {
                String gameCanon = canonicalPathOf(gameDir);
                boolean isDefault = isDefaultAppGameDirLocal(ctx, gameCanon);
                for (int i = 0; i < modsDirs.size(); i++) {
                    String md = modsDirs.get(i);
                    if (md == null || md.isEmpty()) continue;
                    File d = new File(md);
                    if (!isDirOrHasDlcSubdir(d)) continue;
                    String dCanon = canonicalPathOf(d);
                    boolean underActive = !gameCanon.isEmpty()
                            && (dCanon.equals(gameCanon) || dCanon.startsWith(gameCanon + File.separator));
                    if (!underActive && !isDefault) continue;
                    if (seen.add(dCanon)) out.add(d);
                }
            }
        }
        return out;
    }

    private static boolean isDirOrHasDlcSubdir(File d) {
        if (d == null) return false;
        if (d.isDirectory()) return true;
        return new File(d, "update/x64/dlcpacks").isDirectory()
                || new File(d, "update/android/dlcpacks").isDirectory()
                || new File(d, "x64/dlcpacks").isDirectory()
                || new File(d, "android/dlcpacks").isDirectory()
                || new File(d, "dlcpacks").isDirectory();
    }

    private static boolean isDefaultAppGameDirLocal(Context ctx, String gameCanon) {
        if (ctx == null || gameCanon == null || gameCanon.isEmpty()) return false;
        try {
            File[] extVols = ctx.getExternalFilesDirs(null);
            if (extVols != null) {
                for (int i = 0; i < extVols.length; i++) {
                    File vol = extVols[i];
                    if (vol == null) continue;
                    File gDir = ModsFormatHelper.findFileCaseInsensitive(vol, "game");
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

    private static ArrayList<File> collectScopedDlcPackContainers(Context ctx, File gameDir, boolean includeModsRoots) {
        ArrayList<File> out = new ArrayList<File>();
        if (gameDir == null) return out;
        LinkedHashSet<String> seen = new LinkedHashSet<String>();
        String[] baseRels = { "update/android/dlcpacks", "update/x64/dlcpacks" };
        for (int i = 0; i < baseRels.length; i++) {
            File d = ModsFormatHelper.findFileCaseInsensitive(gameDir, baseRels[i]);
            if (d != null && d.isDirectory() && seen.add(canonicalPathOf(d))) {
                out.add(d);
            }
        }
        ArrayList<File> modsRoots = collectScopedModsDirsForGame(ctx, gameDir);
        String[] modRels = {
            "update/android/dlcpacks", "update/x64/dlcpacks",
            "android/dlcpacks", "x64/dlcpacks", "dlcpacks"
        };
        for (int i = 0; i < modsRoots.size(); i++) {
            File mr = modsRoots.get(i);
            for (int r = 0; r < modRels.length; r++) {
                File d = ModsFormatHelper.findFileCaseInsensitive(mr, modRels[r]);
                if (d == null) {
                    File direct = new File(mr, modRels[r]);
                    if (direct.isDirectory()) d = direct;
                }
                if (d != null && d.isDirectory() && seen.add(canonicalPathOf(d))) {
                    out.add(d);
                }
            }
            if (includeModsRoots && mr.isDirectory() && seen.add(canonicalPathOf(mr))) {
                out.add(mr);
            }
        }
        return out;
    }

    private static boolean isDlcPackPresentOnDisk(Context ctx, File gameDir, String packName) {
        if (gameDir == null || packName == null || packName.isEmpty()) return false;
        String[] baseRels = {
            "update/android/dlcpacks/" + packName + "/dlc.rpf",
            "update/x64/dlcpacks/" + packName + "/dlc.rpf"
        };
        for (String rel : baseRels) {
            File f = ModsFormatHelper.findFileCaseInsensitive(gameDir, rel);
            if (f != null && f.isFile() && f.length() >= 32L) return true;
        }
        ArrayList<String> modsDirs = OpenIVModSync.collectActiveModsDirs(ctx, gameDir.getAbsolutePath());
        if (modsDirs != null) {
            String[] modRels = {
                "update/android/dlcpacks/" + packName + "/dlc.rpf",
                "update/x64/dlcpacks/" + packName + "/dlc.rpf",
                "android/dlcpacks/" + packName + "/dlc.rpf",
                "x64/dlcpacks/" + packName + "/dlc.rpf",
                "dlcpacks/" + packName + "/dlc.rpf",
                packName + "/dlc.rpf"
            };
            for (String md : modsDirs) {
                if (md == null || md.isEmpty()) continue;
                File mDir = new File(md);
                for (String rel : modRels) {
                    File f = ModsFormatHelper.findFileCaseInsensitive(mDir, rel);
                    if (f == null) f = new File(mDir, rel);
                    if (f != null && f.isFile() && f.length() >= 32L) return true;
                }
            }
        }
        return false;
    }

    private static String computeDlcSyncSignature(Context ctx, File gameDir) {
        try {
            StringBuilder sb = new StringBuilder(256);
            sb.append(canonicalPathOf(gameDir)).append('|');
            File mf = ModsManifest.manifestFile(ctx);
            if (mf != null && mf.isFile()) {
                sb.append(mf.length()).append(':').append(mf.lastModified());
            } else {
                sb.append('0');
            }
            sb.append('|');
            File baseUpd = ModsFormatHelper.findFileCaseInsensitive(gameDir, "update/update.rpf");
            if (baseUpd != null && baseUpd.isFile()) {
                sb.append(baseUpd.length()).append(':').append(baseUpd.lastModified());
            } else {
                sb.append('0');
            }
            List<File> modUpds = ModsFormatHelper.collectModsUpdateRpfFiles(ctx, gameDir);
            for (int i = 0; i < modUpds.size(); i++) {
                File f = modUpds.get(i);
                sb.append('|').append(canonicalPathOf(f))
                  .append(':').append(f.length())
                  .append(':').append(f.lastModified());
            }
            // Include dlcpacks container mtime + child count (fast O(dirs) metadata check, 0 file opens)
            ArrayList<File> containers = collectScopedDlcPackContainers(ctx, gameDir, true);
            for (int i = 0; i < containers.size(); i++) {
                File d = containers.get(i);
                String[] names = d.list();
                int cnt = (names != null) ? names.length : -1;
                sb.append("|D:").append(canonicalPathOf(d))
                  .append(':').append(d.lastModified())
                  .append(':').append(cnt);
            }
            return sb.toString();
        } catch (Throwable t) {
            return null;
        }
    }

    private static String readSavedDlcSyncSig(Context ctx) {
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_NAME, 0);
            return sp != null ? sp.getString(PREF_DLCLIST_SIG, "") : "";
        } catch (Throwable t) {
            return "";
        }
    }

    private static void saveDlcSyncSig(Context ctx, String sig) {
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_NAME, 0);
            if (sp != null) {
                sp.edit().putString(PREF_DLCLIST_SIG, sig).apply();
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Toggles ALL mods ON or OFF without deleting any mod files.
     * Persists d4t_mods_enabled ONLY after state transitions succeed.
     */
    public static boolean setModsEnabled(Context ctx, boolean enable, LogCallback log) {
        if (ctx == null) return false;
        synchronized (LOCK) {
            try {
                File stateFile = getStateFile(ctx);
                File snapDir = getSnapDir(ctx);
                if (!enable) {
                    logMsg(log, "Disabling mods (preserving all mod files)...");
                    File gameDir = resolveAccessibleGameDir(ctx);
                    if (gameDir != null) {
                        boolean alreadyDone = stateFile != null && stateFile.isFile()
                                && isFolderCompletelyStashed(stateFile, gameDir);
                        if (!alreadyDone) {
                            List<ModsManifest.ModEntry> entries =
                                    ModsManifest.loadForGameFolder(ctx, gameDir, false);
                            if (entries != null && !entries.isEmpty()) {
                                boolean ok = stashBuiltInModsLocked(
                                        ctx, gameDir, entries, stateFile, snapDir, log);
                                if (!ok) {
                                    logMsg(log, "Failed to stash built-in mods cleanly; rolling back.");
                                    if (stateFile != null && stateFile.isFile()) {
                                        restoreBuiltInModsLocked(ctx, stateFile, snapDir, log);
                                    }
                                    return false;
                                }
                            }
                        }
                    }
                    writeOpenIvDisabledMarker(ctx, true);
                    persistPref(ctx, false);
                    logMsg(log, "Mods OFF — game will run without mods. Mod files are kept intact.");
                    return true;
                } else {
                    logMsg(log, "Enabling mods...");
                    if (stateFile != null && stateFile.isFile()) {
                        boolean restored = restoreBuiltInModsLocked(ctx, stateFile, snapDir, log);
                        if (!restored) {
                            logMsg(log, "Could not restore all stashed mods — Mods remain OFF.");
                            return false;
                        }
                    }
                    writeOpenIvDisabledMarker(ctx, false);
                    persistPref(ctx, true);
                    invalidateDlcSyncCache(ctx);
                    reconcileActiveDlcListLocked(ctx, resolveAccessibleGameDir(ctx), true);
                    logMsg(log, "Mods ON — all installed mods active for Story & SANDBOX.");
                    return true;
                }
            } catch (Throwable t) {
                Log.e(TAG, "setModsEnabled(" + enable + ") failed", t);
                logMsg(log, "Mods toggle error: " + t.getMessage());
                return false;
            }
        }
    }

    // -------------------------------------------------------------------------
    // Built-in ModsEngine crash-safe per-folder stash (ON -> OFF) & restore (OFF -> ON)
    // -------------------------------------------------------------------------

    static boolean stashBuiltInModsLocked(
            Context ctx,
            File gameDir,
            List<ModsManifest.ModEntry> entries,
            File stateFile,
            File snapDir,
            LogCallback log) {
        if (gameDir == null || !gameDir.isDirectory() || entries == null || entries.isEmpty()) {
            return true;
        }
        try {
            if (snapDir != null && !snapDir.exists()) {
                snapDir.mkdirs();
            }
            File stashRoot = new File(gameDir, STASH_DIR_NAME);
            if (!stashRoot.exists()) stashRoot.mkdirs();

            String canonPath = canonicalPathOf(gameDir);
            String folderKey = hashPathHex(canonPath);

            JSONObject root = loadOrInitStateRoot(stateFile);
            JSONArray folders = root.optJSONArray("folders");
            if (folders == null) {
                folders = new JSONArray();
                root.put("folders", folders);
            }

            JSONObject folderObj = findFolderEntry(folders, canonPath);
            if (folderObj != null && "1".equals(folderObj.optString("complete", "0"))) {
                return true; // Already stashed cleanly
            }
            if (folderObj == null) {
                folderObj = new JSONObject();
                folderObj.put("gameFolder", canonPath);
                folderObj.put("folderKey", folderKey);
                folderObj.put("complete", 0);
                folderObj.put("rpfRestores", new JSONArray());
                folderObj.put("dlclistSnap", new JSONArray());
                folderObj.put("dlcPacks", new JSONArray());
                folderObj.put("stashedFiles", new JSONArray());
                folders.put(folderObj);
                // Persist journal header BEFORE any mutation on disk
                persistStateRoot(stateFile, root);
            } else {
                String existingKey = folderObj.optString("folderKey", "");
                if (!existingKey.isEmpty()) folderKey = existingKey;
                else folderObj.put("folderKey", folderKey);
            }

            JSONArray rpfRestores = ensureArray(folderObj, "rpfRestores");
            JSONArray dlclistSnap = ensureArray(folderObj, "dlclistSnap");
            JSONArray stashedFiles = ensureArray(folderObj, "stashedFiles");

            // Track already-completed journal items for idempotent crash-recovery resume
            Set<String> alreadyUnwoundRb = new HashSet<String>();
            for (int i = 0; i < rpfRestores.length(); i++) {
                JSONObject r = rpfRestores.optJSONObject(i);
                if (r != null) {
                    String p = r.optString("rbPath", "");
                    if (!p.isEmpty()) alreadyUnwoundRb.add(p);
                }
            }
            Set<String> alreadyStashedKeys = new HashSet<String>();
            for (int i = 0; i < stashedFiles.length(); i++) {
                JSONObject f = stashedFiles.optJSONObject(i);
                if (f != null) {
                    String k = f.optString("modId", "") + "\0"
                            + normalizeRelPath(f.optString("relPath", ""));
                    alreadyStashedKeys.add(k);
                }
            }

            LinkedHashSet<String> allDlcPacks = new LinkedHashSet<String>();
            int snapCounter = rpfRestores.length();
            int newlyUnwoundRpfs = 0;

            // Phase A: True LIFO unwind of RPF patches WITHOUT truncating RPF files.
            // ModsManifest.loadForGameFolder sorts newest-first (index 0 = newest, size-1 = oldest),
            // so iterate 0 -> size-1 to unwind newest mod first and oldest mod last.
            for (int eIdx = 0; eIdx < entries.size(); eIdx++) {
                ModsManifest.ModEntry entry = entries.get(eIdx);
                if (entry == null) continue;
                if (entry.dlcPackNames != null) {
                    for (String p : entry.dlcPackNames) {
                        if (p != null && !p.trim().isEmpty()) allDlcPacks.add(p.trim());
                    }
                }
                List<String> rollbacks = entry.rpfPatchRollbacks;
                if (rollbacks != null && !rollbacks.isEmpty()) {
                    for (int rIdx = rollbacks.size() - 1; rIdx >= 0; rIdx--) {
                        String rbPath = rollbacks.get(rIdx);
                        if (rbPath == null || rbPath.isEmpty()) continue;
                        if (alreadyUnwoundRb.contains(rbPath)) continue;
                        File rbFile = new File(rbPath);
                        if (!rbFile.isFile()) continue;
                        JSONObject rec = unwindSingleRpfPatchNonTruncating(
                                gameDir, rbFile, snapDir, folderKey, snapCounter,
                                stateFile, root, rpfRestores);
                        if (rec != null) {
                            snapCounter++;
                            newlyUnwoundRpfs++;
                            alreadyUnwoundRb.add(rbPath);
                        }
                    }
                }
            }

            // Phase B: Zero-bloat dlclist.xml disable in update/update.rpf
            JSONArray dlcArr = new JSONArray();
            if (!allDlcPacks.isEmpty()) {
                ArrayList<String> packList = new ArrayList<String>(allDlcPacks);
                for (String p : packList) dlcArr.put(p);
                folderObj.put("dlcPacks", dlcArr);
                if (dlclistSnap.length() == 0 && ctx != null) {
                    File updateRpf = ModsFormatHelper.findFileCaseInsensitive(gameDir, "update/update.rpf");
                    if (updateRpf != null && updateRpf.isFile()) {
                        stashUpdateRpfDlcListZeroBloat(
                                ctx, gameDir, updateRpf, packList, snapDir, folderKey,
                                stateFile, root, dlclistSnap, log);
                    }
                }
            }

            // Phase C: True LIFO O(1) stash of installedFiles & restore stock backups.
            // Iterates 0 -> size-1 (newest mod first, oldest mod last).
            int movedCount = 0;
            for (int eIdx = 0; eIdx < entries.size(); eIdx++) {
                ModsManifest.ModEntry entry = entries.get(eIdx);
                if (entry == null || entry.installedFiles == null || entry.installedFiles.isEmpty()) {
                    continue;
                }
                String modId = (entry.id != null && !entry.id.isEmpty())
                        ? entry.id : ("mod_" + eIdx);

                Map<String, File> backupMap = new LinkedHashMap<String, File>();
                if (entry.backups != null) {
                    for (ModsManifest.BackupItem bi : entry.backups) {
                        if (bi != null && bi.relPath != null && bi.backupPath != null) {
                            backupMap.put(normalizeRelPath(bi.relPath), new File(bi.backupPath));
                        }
                    }
                }

                // Collect unique normalized relPaths for this mod (reverse within mod for strict LIFO)
                ArrayList<String> relsToProcess = new ArrayList<String>(entry.installedFiles.size());
                Set<String> seenInEntry = new HashSet<String>();
                boolean addedJournal = false;
                for (int fIdx = entry.installedFiles.size() - 1; fIdx >= 0; fIdx--) {
                    String normRel = normalizeRelPath(entry.installedFiles.get(fIdx));
                    if (normRel.isEmpty() || !seenInEntry.add(normRel)) continue;
                    String key = modId + "\0" + normRel;
                    File srcFound = ModsFormatHelper.findFileCaseInsensitive(gameDir, normRel);
                    File src = (srcFound != null) ? srcFound : new File(gameDir, normRel);
                    File dst = new File(new File(stashRoot, modId), normRel);
                    if (dst.isFile()) {
                        // Already moved in an interrupted prior attempt; ensure journal & backup restore
                        if (!alreadyStashedKeys.contains(key)) {
                            JSONObject fRec = new JSONObject();
                            fRec.put("modId", modId);
                            fRec.put("relPath", normRel);
                            stashedFiles.put(fRec);
                            alreadyStashedKeys.add(key);
                            addedJournal = true;
                        }
                        relsToProcess.add(normRel);
                    } else if (src.isFile()) {
                        if (!alreadyStashedKeys.contains(key)) {
                            JSONObject fRec = new JSONObject();
                            fRec.put("modId", modId);
                            fRec.put("relPath", normRel);
                            stashedFiles.put(fRec);
                            alreadyStashedKeys.add(key);
                            addedJournal = true;
                        }
                        relsToProcess.add(normRel);
                    }
                }

                // Write-ahead journal commit ONCE per ModEntry before moving its files
                if (addedJournal) {
                    persistStateRoot(stateFile, root);
                }

                for (int i = 0; i < relsToProcess.size(); i++) {
                    String normRel = relsToProcess.get(i);
                    File srcFound = ModsFormatHelper.findFileCaseInsensitive(gameDir, normRel);
                    File src = (srcFound != null) ? srcFound : new File(gameDir, normRel);
                    File dst = new File(new File(stashRoot, modId), normRel);
                    if (!dst.isFile() && src.isFile()) {
                        if (moveFileFast(src, dst)) {
                            movedCount++;
                        }
                    }
                    File bak = backupMap.get(normRel);
                    if (bak != null && bak.isFile()) {
                        // Only write backup once modded file is safely in stash (never overwrite active mod)
                        if (dst.isFile() && !src.isFile()) {
                            copyFileAtomic(bak, src);
                        }
                    }
                }
            }

            folderObj.put("complete", 1);
            persistStateRoot(stateFile, root);

            if (movedCount > 0 || newlyUnwoundRpfs > 0 || rpfRestores.length() > 0) {
                logMsg(log, "Stashed " + movedCount + " mod file(s) & "
                        + rpfRestores.length() + " RPF patch(es).");
            }
            return true;
        } catch (Throwable t) {
            Log.e(TAG, "stashBuiltInModsLocked failed", t);
            return false;
        }
    }

    static boolean restoreBuiltInModsLocked(
            Context ctx,
            File stateFile,
            File snapDir,
            LogCallback log) {
        if (stateFile == null || !stateFile.isFile()) return true;
        try {
            String raw = readTextFile(stateFile);
            if (raw == null || raw.trim().isEmpty()) {
                stateFile.delete();
                return true;
            }
            JSONObject root = parseStateRoot(raw);
            JSONArray folders = root.optJSONArray("folders");
            if (folders == null || folders.length() == 0) {
                stateFile.delete();
                if (snapDir != null) deleteTree(snapDir);
                return true;
            }

            JSONArray remaining = new JSONArray();
            int totalRestoredFiles = 0;
            int totalRestoredRpfs = 0;
            int restoredFolders = 0;
            File activeGameDir = resolveAccessibleGameDir(ctx);
            String activeCanon = activeGameDir != null ? canonicalPathOf(activeGameDir) : "";
            boolean activeFolderOk = true;

            for (int fIdx = 0; fIdx < folders.length(); fIdx++) {
                JSONObject folderObj = folders.optJSONObject(fIdx);
                if (folderObj == null) continue;
                String gamePath = folderObj.optString("gameFolder", "");
                File gameDir = !gamePath.isEmpty() ? new File(gamePath) : activeGameDir;
                String folderCanon = gameDir != null ? canonicalPathOf(gameDir) : "";
                boolean isActiveFolder = activeGameDir != null && !activeCanon.isEmpty()
                        && (gamePath.isEmpty() || activeCanon.equals(folderCanon));

                if (gameDir == null || !gameDir.isDirectory() || !gameDir.canWrite()) {
                    if (!isActiveFolder && !isLikelyTemporarilyUnmountedPath(gameDir)) {
                        // Prune dead/deleted non-active game folder so it can NEVER lock toggle OFF
                        logMsg(log, "Pruned removed game folder from toggle state: " + gamePath);
                        cleanupFolderSnaps(folderObj, snapDir);
                        continue;
                    }
                    logMsg(log, "Game folder not accessible to restore stashed mods (deferred): " + gamePath);
                    remaining.put(folderObj);
                    if (isActiveFolder) {
                        activeFolderOk = false;
                    }
                    continue;
                }

                File stashRoot = new File(gameDir, STASH_DIR_NAME);
                ArrayList<File> snapsToCleanup = new ArrayList<File>();
                boolean folderOk = true;

                // Phase A: FIFO restore of stashed files (reverse of stash order -> oldest first, newest last)
                JSONArray stashedFiles = folderObj.optJSONArray("stashedFiles");
                if (stashedFiles != null) {
                    for (int i = stashedFiles.length() - 1; i >= 0; i--) {
                        JSONObject fRec = stashedFiles.optJSONObject(i);
                        if (fRec == null) continue;
                        String modId = fRec.optString("modId", "");
                        String rel = normalizeRelPath(fRec.optString("relPath", ""));
                        if (modId.isEmpty() || rel.isEmpty()) continue;
                        File src = new File(new File(stashRoot, modId), rel);
                        File dst = new File(gameDir, rel);
                        if (src.isFile()) {
                            if (moveFileFast(src, dst)) {
                                totalRestoredFiles++;
                            } else {
                                folderOk = false;
                            }
                        }
                    }
                }

                // Phase B: FIFO replay of captured modded RPF slot/header bytes (reverse of unwind order)
                JSONArray rpfRestores = folderObj.optJSONArray("rpfRestores");
                if (rpfRestores != null) {
                    for (int i = rpfRestores.length() - 1; i >= 0; i--) {
                        JSONObject rec = rpfRestores.optJSONObject(i);
                        if (rec == null) continue;
                        if (replaySingleRpfPatch(gameDir, rec)) {
                            totalRestoredRpfs++;
                            String sp = rec.optString("snapPath", "");
                            if (!sp.isEmpty()) snapsToCleanup.add(new File(sp));
                        } else {
                            // If snap file is missing or target RPF missing, treat non-recoverable
                            String sp = rec.optString("snapPath", "");
                            if (!sp.isEmpty() && new File(sp).isFile()) {
                                folderOk = false;
                            }
                        }
                    }
                }

                // Phase C: Restore dlclist.xml in update/update.rpf via zero-bloat slot replay (or v1 fallback)
                JSONArray dlclistSnap = folderObj.optJSONArray("dlclistSnap");
                JSONArray dlcArr = folderObj.optJSONArray("dlcPacks");
                ArrayList<String> packList = new ArrayList<String>();
                if (dlcArr != null) {
                    for (int i = 0; i < dlcArr.length(); i++) {
                        String p = dlcArr.optString(i, "");
                        if (!p.isEmpty()) packList.add(p);
                    }
                }

                boolean dlclistReplayed = false;
                if (dlclistSnap != null && dlclistSnap.length() > 0) {
                    for (int i = dlclistSnap.length() - 1; i >= 0; i--) {
                        JSONObject rec = dlclistSnap.optJSONObject(i);
                        if (rec == null) continue;
                        if (replaySingleRpfPatch(gameDir, rec)) {
                            dlclistReplayed = true;
                            String sp = rec.optString("snapPath", "");
                            if (!sp.isEmpty()) snapsToCleanup.add(new File(sp));
                        }
                    }
                }

                if (!packList.isEmpty() && ctx != null) {
                    if (!dlclistReplayed) {
                        // Legacy v1 state fallback (no dlclistSnap)
                        File updateRpf = ModsFormatHelper.findFileCaseInsensitive(gameDir, "update/update.rpf");
                        if (updateRpf != null && updateRpf.isFile()) {
                            try {
                                File origDlclist = null;
                                File bRoot = ModsManifest.backupsRoot(ctx);
                                if (bRoot != null) {
                                    origDlclist = ModsFormatHelper.getDlcListOrigBackupFile(bRoot, gameDir);
                                }
                                ModsRpf7.patchUpdateRpfDlcList(
                                        ctx, null, updateRpf, packList, true, null, origDlclist);
                            } catch (Throwable t) {
                                Log.w(TAG, "dlclist fallback restore failed: " + t.getMessage());
                            }
                        }
                    }
                    try {
                        ModsFormatHelper.syncModsUpdateDlcList(ctx, gameDir, packList, true);
                    } catch (Throwable t) {
                        Log.w(TAG, "syncModsUpdateDlcList failed: " + t.getMessage());
                    }
                }

                if (folderOk) {
                    for (File sf : snapsToCleanup) {
                        if (sf.exists()) sf.delete();
                    }
                    deleteEmptyDirs(stashRoot);
                    restoredFolders++;
                } else {
                    remaining.put(folderObj);
                    if (isActiveFolder || activeGameDir == null) {
                        activeFolderOk = false;
                    }
                }
            }

            if (remaining.length() == 0) {
                stateFile.delete();
                if (snapDir != null) deleteTree(snapDir);
            } else {
                JSONObject updated = new JSONObject();
                updated.put("version", 2);
                updated.put("folders", remaining);
                persistStateRoot(stateFile, updated);
            }

            if (totalRestoredFiles > 0 || totalRestoredRpfs > 0) {
                logMsg(log, "Restored " + totalRestoredFiles + " mod file(s) & "
                        + totalRestoredRpfs + " RPF patch(es).");
            }
            if (activeGameDir == null && restoredFolders == 0 && remaining.length() > 0) {
                return false;
            }
            return activeFolderOk;
        } catch (Throwable t) {
            Log.e(TAG, "restoreBuiltInModsLocked failed", t);
            return false;
        }
    }

    private static boolean isLikelyTemporarilyUnmountedPath(File dir) {
        if (dir == null) return false;
        if (dir.exists()) return true; // Present on disk, temporarily read-only / inaccessible
        String abs = dir.getAbsolutePath().replace('\\', '/');
        if (abs.startsWith("/storage/") && !abs.startsWith("/storage/emulated/")) {
            int next = abs.indexOf('/', 9);
            String mountRoot = (next > 0) ? abs.substring(0, next) : abs;
            if (!new File(mountRoot).exists()) return true;
        } else if (abs.startsWith("/mnt/media_rw/")) {
            int next = abs.indexOf('/', 14);
            String mountRoot = (next > 0) ? abs.substring(0, next) : abs;
            if (!new File(mountRoot).exists()) return true;
        }
        return false;
    }

    private static void cleanupFolderSnaps(JSONObject folderObj, File snapDir) {
        if (folderObj == null) return;
        String snapCanon = snapDir != null ? canonicalPathOf(snapDir) : "";
        String[] keys = { "rpfRestores", "dlclistSnap" };
        for (String key : keys) {
            JSONArray arr = folderObj.optJSONArray(key);
            if (arr == null) continue;
            for (int i = 0; i < arr.length(); i++) {
                JSONObject rec = arr.optJSONObject(i);
                if (rec == null) continue;
                String sp = rec.optString("snapPath", "");
                if (sp.isEmpty()) continue;
                File sf = new File(sp);
                if (sf.isFile()) {
                    if (snapCanon.isEmpty() || canonicalPathOf(sf).startsWith(snapCanon)) {
                        try { sf.delete(); } catch (Throwable ignored) {}
                    }
                }
            }
        }
    }

    // -------------------------------------------------------------------------
    // URP1 / URP2 lossless non-truncating RPF slot swap (never restores NG header without truncating)
    // -------------------------------------------------------------------------

    static JSONObject unwindSingleRpfPatchNonTruncating(
            File gameDir, File rbFile, File snapDir, int snapIndex) {
        return unwindSingleRpfPatchNonTruncating(
                gameDir, rbFile, snapDir, "single", snapIndex, null, null, null);
    }

    private static JSONObject unwindSingleRpfPatchNonTruncating(
            File gameDir,
            File rbFile,
            File snapDir,
            String folderKey,
            int snapIndex,
            File stateFile,
            JSONObject root,
            JSONArray rpfRestores) {
        try {
            byte[] rb = readAllBytes(rbFile);
            if (rb == null || rb.length < 0x18) return null;
            int magic = readLeInt(rb, 0);
            int slotCount = readLeInt(rb, 4);
            long oldLen = readLeLong(rb, 8);

            String targetRel = "update/update.rpf";
            int headerPrefixOff = -1;
            int headerPrefixLen = 0;
            int slotsBaseOff = 0x18;

            if (magic == MAGIC_URP1) {
                if (slotCount < 1 || rb.length < 0x18 + slotCount * 0x18) return null;
            } else if (magic == MAGIC_URP2) {
                if (rb.length < 0x20) return null;
                int pathLen = readLeInt(rb, 0x18);
                if (pathLen < 0 || 0x1C + pathLen + 4 > rb.length) return null;
                if (pathLen > 0) {
                    targetRel = new String(rb, 0x1C, pathLen, StandardCharsets.UTF_8);
                }
                int hdrLenPos = 0x1C + pathLen;
                headerPrefixLen = readLeInt(rb, hdrLenPos);
                if (headerPrefixLen < 0) return null;
                headerPrefixOff = hdrLenPos + 4;
                slotsBaseOff = headerPrefixOff + headerPrefixLen;
                if (slotsBaseOff + slotCount * 0x18 > rb.length) return null;
            } else {
                return null;
            }

            File targetFile = ModsFormatHelper.findFileCaseInsensitive(gameDir, normalizeRelPath(targetRel));
            if (targetFile == null || !targetFile.isFile()) return null;

            if (snapDir != null && !snapDir.exists()) snapDir.mkdirs();
            File snapFile = new File(snapDir, "snap_" + folderKey + "_" + snapIndex + ".bin");

            RandomAccessFile raf = null;
            try {
                raf = new RandomAccessFile(targetFile, "rw");
                long curLen = raf.length();

                // CRITICAL (C2): NEVER write an NG-encrypted (0x0FEFFFFF) or AES-encrypted (0x0FFFFFF9)
                // headerPrefix back without truncating the RPF to oldLen — its TFIT2 key depends on
                // fileSize == oldLen! Instead, keep the patched RPF header OPEN and swap ONLY the
                // saved decrypted 16-byte TOC slots in URP2.
                if (slotCount > 0) {
                    ByteArrayOutputStream snapBuf = new ByteArrayOutputStream(4 + slotCount * 24);
                    writeLeInt(snapBuf, 0);
                    int savedSlots = 0;
                    byte[] cur16 = new byte[16];
                    long[] validOffs = new long[slotCount];
                    int[] validSrcPos = new int[slotCount];

                    for (int i = 0; i < slotCount; i++) {
                        int pos = slotsBaseOff + i * 24;
                        long slotOff = readLeLong(rb, pos);
                        if (slotOff >= 16L && slotOff + 16L <= curLen
                                && (oldLen < 16L || slotOff + 16L <= oldLen)) {
                            raf.seek(slotOff);
                            raf.readFully(cur16);
                            writeLeLong(snapBuf, slotOff);
                            snapBuf.write(cur16, 0, 16);
                            validOffs[savedSlots] = slotOff;
                            validSrcPos[savedSlots] = pos + 8;
                            savedSlots++;
                        }
                    }
                    if (savedSlots == 0) return null;

                    byte[] rawSnap = snapBuf.toByteArray();
                    putLeInt(rawSnap, 0, savedSlots);
                    writeBytesAtomic(snapFile, rawSnap);

                    JSONObject rec = new JSONObject();
                    rec.put("relPath", normalizeRelPath(targetRel));
                    rec.put("kind", "slots");
                    rec.put("snapPath", snapFile.getAbsolutePath());
                    rec.put("rbPath", rbFile.getAbsolutePath());

                    // Write-ahead commit BEFORE mutating RPF TOC slots
                    if (rpfRestores != null) {
                        rpfRestores.put(rec);
                        persistStateRoot(stateFile, root);
                    }

                    for (int i = 0; i < savedSlots; i++) {
                        raf.seek(validOffs[i]);
                        raf.write(rb, validSrcPos[i], 16);
                    }
                    raf.getFD().sync();
                    return rec;
                } else if (magic == MAGIC_URP2 && headerPrefixLen > 0 && curLen >= headerPrefixLen) {
                    // Only allow non-truncating header prefix swap if prefix is NOT NG/AES encrypted!
                    if (headerPrefixLen >= 16) {
                        int prefixEnc = readLeInt(rb, headerPrefixOff + 12);
                        if (prefixEnc == ENC_NG || prefixEnc == ENC_AES) {
                            Log.w(TAG, "Refusing non-truncating encrypted header restore (0 slots) for "
                                    + targetRel);
                            return null;
                        }
                    }
                    byte[] moddedHeader = new byte[headerPrefixLen];
                    raf.seek(0L);
                    raf.readFully(moddedHeader);
                    writeBytesAtomic(snapFile, moddedHeader);

                    JSONObject rec = new JSONObject();
                    rec.put("relPath", normalizeRelPath(targetRel));
                    rec.put("kind", "header");
                    rec.put("snapPath", snapFile.getAbsolutePath());
                    rec.put("rbPath", rbFile.getAbsolutePath());

                    if (rpfRestores != null) {
                        rpfRestores.put(rec);
                        persistStateRoot(stateFile, root);
                    }

                    raf.seek(0L);
                    raf.write(rb, headerPrefixOff, headerPrefixLen);
                    raf.getFD().sync();
                    return rec;
                }
            } finally {
                if (raf != null) {
                    try { raf.close(); } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "unwindSingleRpfPatchNonTruncating failed for " + rbFile + ": " + t.getMessage());
        }
        return null;
    }

    static boolean replaySingleRpfPatch(File gameDir, JSONObject rec) {
        try {
            String relPath = normalizeRelPath(rec.optString("relPath", ""));
            String kind = rec.optString("kind", "");
            String snapPath = rec.optString("snapPath", "");
            if (relPath.isEmpty() || snapPath.isEmpty()) return false;
            File targetFile = ModsFormatHelper.findFileCaseInsensitive(gameDir, relPath);
            File snapFile = new File(snapPath);
            if (targetFile == null || !targetFile.isFile() || !snapFile.isFile()) return false;

            byte[] snap = readAllBytes(snapFile);
            if (snap == null || snap.length == 0) return false;

            RandomAccessFile raf = null;
            try {
                raf = new RandomAccessFile(targetFile, "rw");
                long curLen = raf.length();
                if ("header".equals(kind)) {
                    if (curLen < snap.length) return false;
                    raf.seek(0L);
                    raf.write(snap);
                    raf.getFD().sync();
                    return true;
                } else if ("slots".equals(kind)) {
                    if (snap.length < 4) return false;
                    int count = readLeInt(snap, 0);
                    if (count <= 0 || 4 + count * 24 > snap.length) return false;
                    for (int i = 0; i < count; i++) {
                        int pos = 4 + i * 24;
                        long slotOff = readLeLong(snap, pos);
                        if (slotOff >= 16L && slotOff + 16L <= curLen) {
                            raf.seek(slotOff);
                            raf.write(snap, pos + 8, 16);
                        }
                    }
                    raf.getFD().sync();
                    return true;
                }
            } finally {
                if (raf != null) {
                    try { raf.close(); } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "replaySingleRpfPatch failed: " + t.getMessage());
        }
        return false;
    }

    // -------------------------------------------------------------------------
    // Zero-bloat update/update.rpf dlclist.xml 16-byte TOC slot swap (H6)
    // -------------------------------------------------------------------------

    private static void stashUpdateRpfDlcListZeroBloat(
            Context ctx,
            File gameDir,
            File updateRpf,
            List<String> packList,
            File snapDir,
            String folderKey,
            File stateFile,
            JSONObject root,
            JSONArray dlclistSnap,
            LogCallback log) {
        try {
            File bRoot = ModsManifest.backupsRoot(ctx);
            File origDlclist = ModsFormatHelper.getDlcListOrigBackupFile(bRoot, gameDir);
            File legacyOrigDlclist = ModsFormatHelper.getLegacyDlcListOrigBackupFile(bRoot);
            File modsRoot = ModsManifest.modsRoot(ctx);
            if (modsRoot == null) modsRoot = new File(ctx.getFilesDir(), "mods");
            File cachedStockSlot = new File(modsRoot, "dlclist_stock_" + folderKey + ".bin");

            // Try Path 1: O(1) zero-append swap using verified stock slot (cached per-folder, keyed orig, or validated legacy)
            if (trySwapDlcListSlotInPlace(
                    updateRpf, cachedStockSlot, snapDir, folderKey, stateFile, root, dlclistSnap)
                    || trySwapDlcListSlotInPlace(
                    updateRpf, origDlclist, snapDir, folderKey, stateFile, root, dlclistSnap)
                    || trySwapDlcListSlotInPlace(
                    updateRpf, legacyOrigDlclist, snapDir, folderKey, stateFile, root, dlclistSnap)) {
                logMsg(log, "Temporarily disabled " + packList.size()
                        + " DLC pack(s) in dlclist.xml (0-byte slot swap)");
                return;
            }

            // Fallback Path 2 (first time for a folder without matching orig bin):
            // Patch once with a temp rollback file to obtain exact (slotOff, moddedSlot16) and
            // cache the resulting stockSlot16 so all future toggles append 0 bytes forever.
            if (snapDir != null && !snapDir.exists()) snapDir.mkdirs();
            File tmpRb = new File(snapDir, "tmp_dlclist_rb_" + folderKey + ".bin");
            if (tmpRb.exists()) tmpRb.delete();
            try {
                int res = ModsRpf7.patchUpdateRpfDlcList(
                        ctx, null, updateRpf, packList, false, tmpRb, origDlclist);
                if (res == 0 && tmpRb.isFile() && tmpRb.length() >= 32L) {
                    byte[] rb = readAllBytes(tmpRb);
                    if (rb != null && rb.length >= 32) {
                        long slotOff = readLeLong(rb, 8);
                        byte[] moddedSlot16 = Arrays.copyOfRange(rb, 16, 32);
                        // Cache new stock slot for future zero-bloat ON->OFF toggles
                        byte[] stockSlot16 = readSlot16(updateRpf, slotOff);
                        if (stockSlot16 != null) {
                            byte[] cacheRec = new byte[32];
                            putLeLong(cacheRec, 0, updateRpf.length());
                            putLeLong(cacheRec, 8, slotOff);
                            System.arraycopy(stockSlot16, 0, cacheRec, 16, 16);
                            try { writeBytesAtomic(cachedStockSlot, cacheRec); } catch (Throwable ignored) {}
                        }
                        // Persist modded slot snap for zero-bloat OFF->ON replay
                        File snapFile = new File(snapDir, "snap_" + folderKey + "_dlc.bin");
                        writeSingleSlotSnap(snapFile, slotOff, moddedSlot16);
                        JSONObject rec = new JSONObject();
                        rec.put("relPath", "update/update.rpf");
                        rec.put("kind", "slots");
                        rec.put("snapPath", snapFile.getAbsolutePath());
                        dlclistSnap.put(rec);
                        persistStateRoot(stateFile, root);
                    }
                    logMsg(log, "Temporarily removed " + packList.size()
                            + " DLC pack(s) from dlclist.xml");
                }
            } finally {
                if (tmpRb.exists()) tmpRb.delete();
            }
        } catch (Throwable t) {
            Log.w(TAG, "dlclist disable failed: " + t.getMessage());
        }
    }

    private static boolean trySwapDlcListSlotInPlace(
            File updateRpf,
            File slotMetaFile,
            File snapDir,
            String folderKey,
            File stateFile,
            JSONObject root,
            JSONArray dlclistSnap) {
        if (slotMetaFile == null || !slotMetaFile.isFile() || slotMetaFile.length() < 32L) {
            return false;
        }
        RandomAccessFile raf = null;
        try {
            byte[] meta = readAllBytes(slotMetaFile);
            if (meta == null || meta.length < 32) return false;
            long slotOff = readLeLong(meta, 8);
            byte[] stockSlot16 = Arrays.copyOfRange(meta, 16, 32);

            raf = new RandomAccessFile(updateRpf, "rw");
            long curLen = raf.length();
            if (curLen < 32L) return false;

            byte[] hdr = new byte[16];
            raf.seek(0L);
            raf.readFully(hdr);
            int magic = readLeInt(hdr, 0);
            int entryCount = readLeInt(hdr, 4);
            int namesLen = readLeInt(hdr, 8);
            int enc = readLeInt(hdr, 12);
            if (magic != MAGIC_RPF7 || entryCount < 1 || namesLen < 12) return false;
            if (enc != ENC_OPEN && enc != 0 && enc != ENC_NONE2) return false;

            long tocEnd = 16L + (long) entryCount * 16L;
            if (tocEnd + namesLen > curLen) return false;
            if (slotOff < 16L || slotOff + 16L > tocEnd || ((slotOff - 16L) & 15L) != 0L) {
                return false;
            }

            byte[] curSlot16 = new byte[16];
            raf.seek(slotOff);
            raf.readFully(curSlot16);

            // Verify nameOffset matches between current slot and stock slot, and points to "dlclist.xml"
            int curNameIdx = readLeInt(curSlot16, 0) & 0xFFFF;
            int stockNameIdx = readLeInt(stockSlot16, 0) & 0xFFFF;
            if (curNameIdx != stockNameIdx) return false;

            int nameShift = 0;
            while ((namesLen >>> nameShift) > 0x10000 && nameShift < 8) nameShift++;
            long namePos = tocEnd + ((long) curNameIdx << nameShift);
            if (namePos < tocEnd || namePos + 12L > tocEnd + namesLen) return false;
            byte[] nameProbe = new byte[12];
            raf.seek(namePos);
            raf.readFully(nameProbe);
            if (!"dlclist.xml".equalsIgnoreCase(readCStringAscii(nameProbe))) {
                return false;
            }

            // Verify stock slot payload bounds fit within update/update.rpf
            int sw0 = readLeInt(stockSlot16, 0);
            int sw1 = readLeInt(stockSlot16, 4);
            int sw2 = readLeInt(stockSlot16, 8);
            if (sw1 < 0) return false; // Must be binary file, not resource
            int compSz = ((sw0 >>> 16) & 0xFFFF) | ((sw1 & 0xFF) << 16);
            long dataOff = (long) ((sw1 >>> 8) & 0x7FFFFF) * 512L;
            long payloadLen = compSz > 0 ? (compSz & 0xFFFFFFFFL) : (sw2 & 0xFFFFFFFFL);
            if (dataOff < tocEnd + namesLen || payloadLen <= 0L || dataOff + payloadLen > curLen) {
                return false;
            }

            // Already pointing to stock slot
            if (Arrays.equals(curSlot16, stockSlot16)) return true;

            if (snapDir != null && !snapDir.exists()) snapDir.mkdirs();
            File snapFile = new File(snapDir, "snap_" + folderKey + "_dlc.bin");
            writeSingleSlotSnap(snapFile, slotOff, curSlot16);

            JSONObject rec = new JSONObject();
            rec.put("relPath", "update/update.rpf");
            rec.put("kind", "slots");
            rec.put("snapPath", snapFile.getAbsolutePath());
            dlclistSnap.put(rec);
            persistStateRoot(stateFile, root);

            raf.seek(slotOff);
            raf.write(stockSlot16);
            raf.getFD().sync();
            return true;
        } catch (Throwable t) {
            return false;
        } finally {
            if (raf != null) {
                try { raf.close(); } catch (Throwable ignored) {}
            }
        }
    }

    private static byte[] readSlot16(File rpf, long slotOff) {
        RandomAccessFile raf = null;
        try {
            raf = new RandomAccessFile(rpf, "r");
            if (slotOff < 16L || slotOff + 16L > raf.length()) return null;
            byte[] buf = new byte[16];
            raf.seek(slotOff);
            raf.readFully(buf);
            return buf;
        } catch (Throwable t) {
            return null;
        } finally {
            if (raf != null) {
                try { raf.close(); } catch (Throwable ignored) {}
            }
        }
    }

    private static void writeSingleSlotSnap(File snapFile, long slotOff, byte[] slot16) throws IOException {
        ByteArrayOutputStream out = new ByteArrayOutputStream(28);
        writeLeInt(out, 1);
        writeLeLong(out, slotOff);
        out.write(slot16, 0, 16);
        writeBytesAtomic(snapFile, out.toByteArray());
    }

    private static String readCStringAscii(byte[] b) {
        int end = 0;
        while (end < b.length && b[end] != 0) end++;
        return new String(b, 0, end, StandardCharsets.US_ASCII);
    }

    // -------------------------------------------------------------------------
    // Per-folder state journal helpers (compatible with Android & minimal test JSONObject)
    // -------------------------------------------------------------------------

    private static JSONObject loadOrInitStateRoot(File stateFile) {
        if (stateFile != null && stateFile.isFile()) {
            try {
                String raw = readTextFile(stateFile);
                if (raw != null && !raw.trim().isEmpty()) {
                    return parseStateRoot(raw);
                }
            } catch (Throwable ignored) {}
        }
        JSONObject root = new JSONObject();
        try {
            root.put("version", 2);
            root.put("folders", new JSONArray());
        } catch (Throwable ignored) {}
        return root;
    }

    private static JSONObject parseStateRoot(String raw) throws Exception {
        JSONObject obj = new JSONObject(raw);
        JSONArray folders = obj.optJSONArray("folders");
        if (folders != null) return obj;
        // Migrate legacy v1 single-folder format seamlessly
        JSONObject v2 = new JSONObject();
        v2.put("version", 2);
        JSONArray arr = new JSONArray();
        String gf = obj.optString("gameFolder", "");
        if (!gf.isEmpty() || obj.optJSONArray("stashedFiles") != null
                || obj.optJSONArray("rpfRestores") != null) {
            if (obj.optString("complete", "").isEmpty()) {
                obj.put("complete", 1);
            }
            arr.put(obj);
        }
        v2.put("folders", arr);
        return v2;
    }

    private static JSONObject findFolderEntry(JSONArray folders, String canonPath) {
        if (folders == null || canonPath == null) return null;
        for (int i = 0; i < folders.length(); i++) {
            JSONObject f = folders.optJSONObject(i);
            if (f != null && canonPath.equals(f.optString("gameFolder", ""))) {
                return f;
            }
        }
        return null;
    }

    private static JSONArray ensureArray(JSONObject obj, String key) {
        JSONArray arr = obj.optJSONArray(key);
        if (arr == null) {
            arr = new JSONArray();
            try { obj.put(key, arr); } catch (Throwable ignored) {}
        }
        return arr;
    }

    private static void persistStateRoot(File stateFile, JSONObject root) throws IOException {
        if (stateFile != null && root != null) {
            writeTextAtomic(stateFile, root.toString());
        }
    }

    static boolean isFolderCompletelyStashed(File stateFile, File gameDir) {
        if (stateFile == null || !stateFile.isFile() || gameDir == null) return false;
        try {
            String raw = readTextFile(stateFile);
            if (raw == null || raw.trim().isEmpty()) return false;
            JSONObject root = parseStateRoot(raw);
            JSONObject f = findFolderEntry(root.optJSONArray("folders"), canonicalPathOf(gameDir));
            return f != null && "1".equals(f.optString("complete", "0"));
        } catch (Throwable t) {
            return false;
        }
    }

    private static String canonicalPathOf(File f) {
        if (f == null) return "";
        try {
            return f.getCanonicalPath();
        } catch (Throwable t) {
            return f.getAbsolutePath();
        }
    }

    private static String hashPathHex(String s) {
        CRC32 crc = new CRC32();
        crc.update(s.getBytes(StandardCharsets.UTF_8));
        return String.format(Locale.ROOT, "%08x", crc.getValue() & 0xFFFFFFFFL);
    }

    // -------------------------------------------------------------------------
    // Helpers
    // -------------------------------------------------------------------------

    private static void persistPref(Context ctx, boolean enabled) {
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_NAME, 0);
            if (sp != null) {
                sp.edit().putBoolean(PREF_MODS_ENABLED, enabled).commit();
            }
        } catch (Throwable ignored) {}
    }

    private static void syncOpenIvMarkerIfNeeded(Context ctx, boolean shouldBeDisabled) {
        boolean currentlyDisabled = OpenIVModSync.isOpenIvDisabled(ctx);
        if (currentlyDisabled != shouldBeDisabled) {
            writeOpenIvDisabledMarker(ctx, shouldBeDisabled, true);
        }
    }

    private static void writeOpenIvDisabledMarker(Context ctx, boolean disabled) {
        writeOpenIvDisabledMarker(ctx, disabled, false);
    }

    private static void writeOpenIvDisabledMarker(Context ctx, boolean disabled, boolean onlyClearIfManaged) {
        try {
            File ext = ctx.getExternalFilesDir(null);
            if (ext != null) {
                if (!ext.exists()) ext.mkdirs();
                File extMarker = new File(ext, "openiv.disabled");
                if (disabled) {
                    if (!extMarker.exists()) {
                        writeTextAtomic(extMarker, MANAGED_OPENIV_MARKER + "\n");
                    }
                } else if (extMarker.exists()) {
                    if (!onlyClearIfManaged || isManagedOpenIvMarker(extMarker)) {
                        extMarker.delete();
                    }
                }
            }
        } catch (Throwable ignored) {}
        try {
            File inf = ctx.getFilesDir();
            if (inf != null) {
                File intMarker = new File(inf, "openiv.disabled");
                if (disabled) {
                    if (!intMarker.exists()) {
                        writeTextAtomic(intMarker, MANAGED_OPENIV_MARKER + "\n");
                    }
                } else if (intMarker.exists()) {
                    if (!onlyClearIfManaged || isManagedOpenIvMarker(intMarker)) {
                        intMarker.delete();
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private static File resolveAccessibleGameDir(Context ctx) {
        try {
            if (!GameFolders.accessible(ctx)) return null;
            File g = GameFolders.game(ctx);
            return (g != null && g.isDirectory() && g.canWrite()) ? g : null;
        } catch (Throwable t) {
            return null;
        }
    }

    private static File getStateFile(Context ctx) {
        try {
            File root = ModsManifest.modsRoot(ctx);
            if (root == null) root = new File(ctx.getFilesDir(), "mods");
            if (!root.exists()) root.mkdirs();
            return new File(root, STATE_FILE_NAME);
        } catch (Throwable t) {
            return null;
        }
    }

    private static File getSnapDir(Context ctx) {
        try {
            File root = ModsManifest.modsRoot(ctx);
            if (root == null) root = new File(ctx.getFilesDir(), "mods");
            return new File(root, SNAP_DIR_NAME);
        } catch (Throwable t) {
            return null;
        }
    }

    static String normalizeRelPath(String raw) {
        if (raw == null) return "";
        String s = raw.replace('\\', '/').trim();
        while (s.startsWith("/")) s = s.substring(1);
        return s;
    }

    private static boolean moveFileFast(File src, File dst) {
        if (src == null || !src.isFile() || dst == null) return false;
        File parent = dst.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        if (dst.exists()) dst.delete();
        if (src.renameTo(dst)) return true;
        if (copyFileAtomic(src, dst)) {
            src.delete();
            return true;
        }
        return false;
    }

    private static boolean copyFileAtomic(File src, File dst) {
        if (src == null || !src.isFile() || dst == null) return false;
        File parent = dst.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        File tmp = new File(parent, dst.getName() + ".d4t_mt.tmp");
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(tmp);
            byte[] buf = new byte[65536];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
            out.getFD().sync();
            out.close();
            out = null;
            in.close();
            in = null;
            if (dst.exists()) dst.delete();
            return tmp.renameTo(dst);
        } catch (Throwable t) {
            tmp.delete();
            return false;
        } finally {
            try { if (in != null) in.close(); } catch (Throwable ignored) {}
            try { if (out != null) out.close(); } catch (Throwable ignored) {}
        }
    }

    private static void writeBytesAtomic(File dst, byte[] data) throws IOException {
        File parent = dst.getParentFile();
        if (parent != null && !parent.exists()) parent.mkdirs();
        File tmp = new File(parent, dst.getName() + ".tmp");
        FileOutputStream out = null;
        try {
            out = new FileOutputStream(tmp);
            out.write(data);
            out.getFD().sync();
            out.close();
            out = null;
            if (dst.exists()) dst.delete();
            if (!tmp.renameTo(dst)) {
                throw new IOException("renameTo failed for " + dst);
            }
        } catch (IOException e) {
            tmp.delete();
            throw e;
        } finally {
            try { if (out != null) out.close(); } catch (Throwable ignored) {}
        }
    }

    private static void writeTextAtomic(File dst, String text) throws IOException {
        writeBytesAtomic(dst, text.getBytes(StandardCharsets.UTF_8));
    }

    private static byte[] readAllBytes(File f) throws IOException {
        long len = f.length();
        if (len <= 0L || len > 64L * 1024L * 1024L) return null;
        byte[] buf = new byte[(int) len];
        FileInputStream fis = null;
        try {
            fis = new FileInputStream(f);
            int off = 0;
            while (off < buf.length) {
                int r = fis.read(buf, off, buf.length - off);
                if (r <= 0) break;
                off += r;
            }
            return off == buf.length ? buf : null;
        } finally {
            try { if (fis != null) fis.close(); } catch (Throwable ignored) {}
        }
    }

    private static String readTextFile(File f) throws IOException {
        byte[] b = readAllBytes(f);
        return b != null ? new String(b, StandardCharsets.UTF_8) : null;
    }

    private static void deleteTree(File f) {
        if (f == null || !f.exists()) return;
        if (f.isDirectory()) {
            File[] children = f.listFiles();
            if (children != null) {
                for (File c : children) deleteTree(c);
            }
        }
        f.delete();
    }

    private static void deleteEmptyDirs(File dir) {
        if (dir == null || !dir.isDirectory()) return;
        File[] children = dir.listFiles();
        if (children != null) {
            for (File c : children) {
                if (c.isDirectory()) deleteEmptyDirs(c);
            }
        }
        String[] after = dir.list();
        if (after == null || after.length == 0) {
            dir.delete();
        }
    }

    private static void logMsg(LogCallback cb, String msg) {
        if (cb != null && msg != null) {
            try { cb.onLog(msg); } catch (Throwable ignored) {}
        }
    }

    private static int readLeInt(byte[] b, int o) {
        return (b[o] & 0xFF)
                | ((b[o + 1] & 0xFF) << 8)
                | ((b[o + 2] & 0xFF) << 16)
                | ((b[o + 3] & 0xFF) << 24);
    }

    private static long readLeLong(byte[] b, int o) {
        return (readLeInt(b, o) & 0xFFFFFFFFL)
                | ((readLeInt(b, o + 4) & 0xFFFFFFFFL) << 32);
    }

    private static void putLeInt(byte[] b, int o, int v) {
        b[o] = (byte) (v & 0xFF);
        b[o + 1] = (byte) ((v >>> 8) & 0xFF);
        b[o + 2] = (byte) ((v >>> 16) & 0xFF);
        b[o + 3] = (byte) ((v >>> 24) & 0xFF);
    }

    private static void putLeLong(byte[] b, int o, long v) {
        putLeInt(b, o, (int) (v & 0xFFFFFFFFL));
        putLeInt(b, o + 4, (int) ((v >>> 32) & 0xFFFFFFFFL));
    }

    private static void writeLeInt(ByteArrayOutputStream out, int v) {
        out.write(v & 0xFF);
        out.write((v >>> 8) & 0xFF);
        out.write((v >>> 16) & 0xFF);
        out.write((v >>> 24) & 0xFF);
    }

    private static void writeLeLong(ByteArrayOutputStream out, long v) {
        writeLeInt(out, (int) (v & 0xFFFFFFFFL));
        writeLeInt(out, (int) ((v >>> 32) & 0xFFFFFFFFL));
    }
}
