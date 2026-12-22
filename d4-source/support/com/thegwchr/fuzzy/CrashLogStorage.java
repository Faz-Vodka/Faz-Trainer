package com.thegwchr.fuzzy;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Environment;
import android.provider.MediaStore;
import android.util.Log;

import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

/**
 * Saves crash logs into Downloads/GTAV LOGS using Android Scoped Storage
 * (MediaStore.Downloads), automatically creating the GTAV LOGS folder,
 * with safe fallback when MediaProvider rejects IS_PENDING or insert().
 */
public final class CrashLogStorage {
    public static final String LOGS_SUBFOLDER = "GTAV LOGS";
    private static final String MIME_TEXT = "text/plain";
    private static final String TAG = "GTAVCrash";
    private static volatile String sLastDirectSavedName;

    private CrashLogStorage() {
    }

    public static String getRelativePath() {
        String root = Environment.DIRECTORY_DOWNLOADS;
        if (root == null || root.isEmpty()) {
            root = "Download";
        }
        return root + "/" + LOGS_SUBFOLDER;
    }

    public static String formatDisplayPath(String fileName) {
        if (fileName == null || fileName.isEmpty()) {
            return LOGS_SUBFOLDER;
        }
        return LOGS_SUBFOLDER + "/" + fileName;
    }

    /**
     * Returns the filename written into Download/GTAV LOGS by direct-write Fallback 2 during
     * the most recent saveToDownloads() call, or null if MediaStore succeeded or saving failed.
     */
    public static String getLastDirectSavedName() {
        return sLastDirectSavedName;
    }

    /**
     * Consumes and returns the filename written by direct-write Fallback 2, resetting it to null.
     */
    public static String consumeLastDirectSavedName() {
        String name = sLastDirectSavedName;
        sLastDirectSavedName = null;
        return name;
    }

    public static Uri saveToDownloads(Context context, String fileName, String content) {
        sLastDirectSavedName = null;
        if (context == null || fileName == null || fileName.isEmpty() || content == null) {
            return null;
        }

        final byte[] data = content.getBytes(StandardCharsets.UTF_8);
        final ContentResolver resolver = context.getContentResolver();

        // Primary: Scoped Storage MediaStore.Downloads with IS_PENDING atomic publish.
        // Android MediaProvider automatically creates Download/GTAV LOGS/.
        Uri uri = saveViaMediaStore(resolver, fileName, data, true);
        if (uri != null) {
            return uri;
        }

        // Fallback 1: Retry MediaStore.Downloads without IS_PENDING for OEM quirks.
        uri = saveViaMediaStore(resolver, fileName, data, false);
        if (uri != null) {
            return uri;
        }

        // Fallback 2: Direct filesystem write into Download/GTAV LOGS when app has storage access.
        // Do NOT return Uri.fromFile(...) because CrashReport.share() uses ACTION_SEND EXTRA_STREAM
        // and file:// URIs throw FileUriExposedException on Android 7+.
        // Record the saved filename via sLastDirectSavedName so the crash dialog still reports
        // Download/GTAV LOGS/<file> while keeping Share safely disabled (null Uri).
        try {
            File downloadsDir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            File written = writeDirectToDirectory(downloadsDir, fileName, data);
            if (written != null) {
                sLastDirectSavedName = written.getName();
                Context appCtx = context.getApplicationContext();
                if (appCtx == null) {
                    appCtx = context;
                }
                try {
                    MediaScannerConnection.scanFile(
                            appCtx,
                            new String[]{written.getAbsolutePath()},
                            new String[]{MIME_TEXT},
                            null
                    );
                } catch (Throwable ignored) {
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Direct GTAV LOGS fallback: " + t);
        }

        return null;
    }

    private static Uri saveViaMediaStore(ContentResolver resolver, String fileName, byte[] data, boolean usePending) {
        if (resolver == null) {
            return null;
        }
        Uri uri = null;
        try {
            ContentValues values = new ContentValues();
            values.put(MediaStore.MediaColumns.DISPLAY_NAME, fileName);
            values.put(MediaStore.MediaColumns.MIME_TYPE, MIME_TEXT);
            values.put(MediaStore.MediaColumns.RELATIVE_PATH, getRelativePath());
            if (usePending) {
                values.put(MediaStore.MediaColumns.IS_PENDING, 1);
            }

            uri = resolver.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, values);
            if (uri == null) {
                return null;
            }

            try (OutputStream os = resolver.openOutputStream(uri)) {
                if (os == null) {
                    throw new IOException("openOutputStream returned null for " + uri);
                }
                os.write(data);
                os.flush();
            }

            if (usePending) {
                ContentValues publish = new ContentValues();
                publish.put(MediaStore.MediaColumns.IS_PENDING, 0);
                resolver.update(uri, publish, null, null);
            }

            return uri;
        } catch (Throwable t) {
            if (uri != null) {
                try {
                    resolver.delete(uri, null, null);
                } catch (Throwable ignored) {
                }
            }
            Log.w(TAG, "Downloads/GTAV LOGS copy (pending=" + usePending + "): " + t);
            return null;
        }
    }

    static File writeDirectToDirectory(File downloadsDir, String fileName, byte[] data) throws IOException {
        if (downloadsDir == null || fileName == null || fileName.isEmpty() || data == null) {
            return null;
        }
        String safeName = new File(fileName).getName();
        if (safeName.isEmpty() || ".".equals(safeName) || "..".equals(safeName)) {
            return null;
        }

        File logsDir = new File(downloadsDir, LOGS_SUBFOLDER);
        if (!logsDir.isDirectory() && !logsDir.mkdirs() && !logsDir.isDirectory()) {
            return null;
        }

        File target = resolveUniqueFile(logsDir, safeName);
        try (FileOutputStream fos = new FileOutputStream(target)) {
            fos.write(data);
            fos.flush();
        }
        return target;
    }

    static File resolveUniqueFile(File dir, String fileName) {
        File candidate = new File(dir, fileName);
        if (!candidate.exists()) {
            return candidate;
        }
        int dot = fileName.lastIndexOf('.');
        String base = (dot > 0) ? fileName.substring(0, dot) : fileName;
        String ext = (dot > 0) ? fileName.substring(dot) : "";
        for (int i = 1; i <= 999; i++) {
            File alt = new File(dir, base + " (" + i + ")" + ext);
            if (!alt.exists()) {
                return alt;
            }
        }
        return new File(dir, base + "-" + System.currentTimeMillis() + ext);
    }
}
