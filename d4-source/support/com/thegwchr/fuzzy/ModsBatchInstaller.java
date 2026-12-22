package com.thegwchr.fuzzy;

import android.content.ClipData;
import android.content.ContentResolver;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.net.Uri;
import android.provider.OpenableColumns;

import java.io.File;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.zip.ZipEntry;
import java.util.zip.ZipOutputStream;

/**
 * Multi-mod batch installation coordinator for the Launcher Mods Manager.
 * Supports selecting 1 or many mod files/archives in a single file picker session
 * and installing them sequentially through ModsEngine with live progress logging.
 */
public final class ModsBatchInstaller {
    private static final Object LOCK = new Object();
    private static volatile boolean sBatchRunning = false;
    private static volatile boolean sCancelRequested = false;
    private static volatile Thread sBatchWorkerThread = null;

    private ModsBatchInstaller() {}

    public static boolean isRunning() {
        return sBatchRunning;
    }

    public static boolean isCurrentThreadBatchWorker() {
        return sBatchRunning && Thread.currentThread() == sBatchWorkerThread;
    }

    public static void cancel() {
        sCancelRequested = true;
    }

    public static boolean handlePickerResult(LauncherActivity activity, Intent data) {
        if (activity == null || data == null) return true;

        LinkedHashSet<Uri> uniqueUris = new LinkedHashSet<>();
        ClipData clip = data.getClipData();
        if (clip != null && clip.getItemCount() > 0) {
            int count = clip.getItemCount();
            for (int i = 0; i < count; i++) {
                ClipData.Item item = clip.getItemAt(i);
                if (item != null && item.getUri() != null) {
                    uniqueUris.add(item.getUri());
                }
            }
        } else {
            Uri single = data.getData();
            if (single != null) {
                uniqueUris.add(single);
            }
        }

        if (uniqueUris.isEmpty()) return true;

        if (!ModsToggleManager.canModifyInstalledMods(activity)) {
            ModsToggleManager.showModsOffGuardMessage(activity);
            return true;
        }

        final ModsEngine engine = ModsEngine.get();
        if (engine == null) return true;

        final List<Uri> uris = new ArrayList<>(uniqueUris);

        // Single mod selected -> exact original fast path
        if (uris.size() == 1) {
            if (sBatchRunning) {
                engine.appendLog("Batch install is already running. Please wait for it to finish.");
                return true;
            }
            engine.startImport(activity, uris.get(0));
            return true;
        }

        // Multiple mods selected -> worker-thread display-name query + bundle/sequential queue
        final Context appCtx = activity.getApplicationContext();
        final int total = uris.size();

        Thread worker = new Thread(new Runnable() {
            @Override
            public void run() {
                int okCount = 0;
                int failCount = 0;
                File bundledZip = null;
                try {
                    // Query SAF display names off the UI thread (M8)
                    List<String> names = new ArrayList<>(total);
                    for (int i = 0; i < total; i++) {
                        names.add(queryDisplayName(appCtx, uris.get(i), i + 1));
                    }

                    boolean bundleLoose = shouldBundleLooseFiles(names);
                    if (bundleLoose) {
                        engine.appendLog("[Batch] Bundling " + total + " loose mod files into one cohesive pack...");
                        bundledZip = createLooseBundleZip(appCtx, uris, names);
                        if (bundledZip == null) {
                            if (sCancelRequested) {
                                engine.appendLog("[Batch] Cancelled by user.");
                            } else {
                                failCount = total;
                                engine.appendLog("[Batch] Failed to create loose mod bundle (could not read selected files).");
                            }
                            return;
                        }
                        boolean started = engine.startImport(appCtx, Uri.fromFile(bundledZip));
                        if (started) {
                            while (engine.isBusy()) {
                                if (sCancelRequested) engine.requestCancel();
                                sleepQuiet(120);
                            }
                            String err = engine.getLastImportError();
                            if (err == null || err.isEmpty()) {
                                okCount = total;
                                engine.appendLog("[Batch] Installed bundled pack (" + total + " files): " + bundledZip.getName());
                            } else {
                                failCount = total;
                                engine.appendLog("[Batch] Bundled install failed: " + err);
                            }
                        } else {
                            failCount = total;
                            engine.appendLog("[Batch] Skipped bundled pack (engine busy).");
                        }
                        return;
                    }

                    engine.appendLog("[Batch] Queued " + total + " mods for sequential installation.");
                    for (int i = 0; i < total; i++) {
                        if (sCancelRequested) {
                            engine.appendLog("[Batch] Cancelled by user (" + okCount + "/" + total + " installed).");
                            break;
                        }
                        Uri uri = uris.get(i);
                        String name = names.get(i);
                        String prefix = "[Batch " + (i + 1) + "/" + total + "] ";
                        engine.appendLog(prefix + "Installing: " + name);

                        // Wait briefly if engine is still settling from previous step
                        int waitStart = 0;
                        while (engine.isBusy() && waitStart < 30 && !sCancelRequested) {
                            sleepQuiet(100);
                            waitStart++;
                        }
                        if (sCancelRequested) {
                            engine.appendLog("[Batch] Cancelled by user (" + okCount + "/" + total + " installed).");
                            break;
                        }

                        boolean started = engine.startImport(appCtx, uri);
                        if (!started) {
                            failCount++;
                            engine.appendLog(prefix + "Skipped (engine busy): " + name);
                            continue;
                        }

                        // Wait until ModsEngine finishes this mod's import thread
                        while (engine.isBusy()) {
                            if (sCancelRequested) {
                                engine.requestCancel();
                            }
                            sleepQuiet(120);
                        }

                        String err = engine.getLastImportError();
                        if (err == null || err.isEmpty()) {
                            okCount++;
                            engine.appendLog(prefix + "Installed: " + name);
                        } else {
                            failCount++;
                            engine.appendLog(prefix + "Failed: " + name + " (" + err + ")");
                        }
                    }
                } catch (Throwable t) {
                    engine.appendLog("[Batch] Unexpected error: " + t.getMessage());
                } finally {
                    if (bundledZip != null) {
                        try { bundledZip.delete(); } catch (Throwable ignored) {}
                    }
                    synchronized (LOCK) {
                        sBatchWorkerThread = null;
                        sBatchRunning = false;
                    }
                    if (!sCancelRequested) {
                        String summary = "[Batch] Finished: " + okCount + "/" + total + " installed";
                        if (failCount > 0) summary += " (" + failCount + " failed)";
                        engine.appendLog(summary);
                    }
                    sleepQuiet(80);
                    try {
                        engine.refresh(appCtx);
                    } catch (Throwable ignored) {}
                }
            }
        }, "mods-batch-import");

        synchronized (LOCK) {
            if (sBatchRunning || engine.isBusy()) {
                engine.appendLog("Another mod operation is already running. Please wait.");
                return true;
            }
            sBatchRunning = true;
            sCancelRequested = false;
            sBatchWorkerThread = worker;
        }
        worker.start();
        return true;
    }

    private static String queryDisplayName(Context ctx, Uri uri, int index) {
        if (ctx != null && uri != null) {
            Cursor c = null;
            try {
                ContentResolver cr = ctx.getContentResolver();
                c = cr.query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null);
                if (c != null && c.moveToFirst()) {
                    String n = c.getString(0);
                    if (n != null && !n.trim().isEmpty()) return n.trim();
                }
            } catch (Throwable ignored) {
            } finally {
                if (c != null) {
                    try { c.close(); } catch (Throwable ignored) {}
                }
            }
            String seg = uri.getLastPathSegment();
            if (seg != null && !seg.isEmpty()) {
                int slash = Math.max(seg.lastIndexOf('/'), seg.lastIndexOf(':'));
                if (slash >= 0 && slash + 1 < seg.length()) seg = seg.substring(slash + 1);
                if (!seg.isEmpty()) return seg;
            }
        }
        return "mod #" + index;
    }

    public static boolean shouldBundleLooseFiles(List<String> names) {
        if (names == null || names.size() < 2) return false;
        boolean hasBundleableAsset = false;
        for (int i = 0; i < names.size(); i++) {
            String raw = names.get(i);
            if (raw == null) continue;
            String lo = raw.toLowerCase(Locale.ROOT);
            if (lo.endsWith(".zip") || lo.endsWith(".rar") || lo.endsWith(".7z")
                    || lo.endsWith(".oiv") || lo.endsWith(".rpf")) {
                return false; // Mixed with or consisting of archive containers -> sequential install
            }
            if (isLooseGtaAsset(lo) || is3dModelExtension(lo) || is3dCompanionExtension(lo)) {
                hasBundleableAsset = true;
            }
        }
        return hasBundleableAsset;
    }

    private static boolean isLooseGtaAsset(String lo) {
        return ModsFormatHelper.isRsc7Extension(lo)
                || lo.endsWith(".meta") || lo.endsWith(".xml") || lo.endsWith(".dat")
                || lo.endsWith(".awc") || lo.endsWith(".oac") || lo.endsWith(".rel")
                || lo.endsWith(".gxt2") || lo.endsWith(".nametable")
                || lo.endsWith(".cfg") || lo.endsWith(".ini") || lo.endsWith(".cut");
    }

    private static boolean is3dModelExtension(String lo) {
        return lo.endsWith(".obj") || lo.endsWith(".fbx") || lo.endsWith(".glb")
                || lo.endsWith(".gltf") || lo.endsWith(".dae") || lo.endsWith(".stl")
                || lo.endsWith(".ply") || lo.endsWith(".blend");
    }

    private static boolean is3dCompanionExtension(String lo) {
        return lo.endsWith(".mtl") || lo.endsWith(".bin")
                || lo.endsWith(".png") || lo.endsWith(".jpg") || lo.endsWith(".jpeg")
                || lo.endsWith(".webp") || lo.endsWith(".dds") || lo.endsWith(".tga")
                || lo.endsWith(".bmp");
    }

    static File createLooseBundleZip(Context ctx, List<Uri> uris, List<String> names) {
        String baseName = "loose_mod_pack";
        for (int i = 0; i < names.size(); i++) {
            String raw = names.get(i);
            if (raw == null) continue;
            String lo = raw.toLowerCase(Locale.ROOT);
            if (lo.endsWith(".yft") && !lo.endsWith("_hi.yft")) {
                baseName = raw.substring(0, raw.length() - 4);
                break;
            }
            if (is3dModelExtension(lo)) {
                int dot = raw.lastIndexOf('.');
                if (dot > 0) {
                    baseName = raw.substring(0, dot);
                    break;
                }
            }
        }
        String safeBase = baseName.replaceAll("[^A-Za-z0-9_\\-]+", "_");
        if (safeBase.length() < 2) safeBase = "loose_mod_pack";
        File out = new File(ctx.getCacheDir(), safeBase + "_bundle.zip");
        byte[] buf = new byte[32768];
        LinkedHashSet<String> usedNames = new LinkedHashSet<>();
        int writtenEntries = 0;
        try (ZipOutputStream zos = new ZipOutputStream(new FileOutputStream(out))) {
            zos.setLevel(0); // STORE for maximum speed & zero CPU/RAM waste
            ContentResolver cr = ctx.getContentResolver();
            for (int i = 0; i < uris.size(); i++) {
                if (sCancelRequested) break;
                String rawName = names.get(i);
                if (rawName == null) continue;
                String entryName = rawName.replace('\\', '/');
                int sl = entryName.lastIndexOf('/');
                if (sl >= 0) entryName = entryName.substring(sl + 1);
                if (entryName.isEmpty() || !usedNames.add(entryName.toLowerCase(Locale.ROOT))) continue;
                try (InputStream is = cr.openInputStream(uris.get(i))) {
                    if (is == null) continue;
                    zos.putNextEntry(new ZipEntry(entryName));
                    int r;
                    while ((r = is.read(buf)) > 0) {
                        if (sCancelRequested) break;
                        zos.write(buf, 0, r);
                    }
                    zos.closeEntry();
                    writtenEntries++;
                }
            }
        } catch (Throwable t) {
            try { out.delete(); } catch (Throwable ignored) {}
            return null;
        }
        // Verify length AFTER zos.close() has flushed EOCD and closed the stream; clean up empty zips
        if (sCancelRequested || writtenEntries == 0 || !out.isFile() || out.length() <= 22L) {
            try { out.delete(); } catch (Throwable ignored) {}
            return null;
        }
        return out;
    }

    private static void sleepQuiet(long ms) {
        try {
            Thread.sleep(ms);
        } catch (InterruptedException ignored) {}
    }
}
