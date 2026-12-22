package com.thegwchr.fuzzy;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Environment;
import android.system.Os;
import android.view.View;
import android.widget.LinearLayout;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.io.RandomAccessFile;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Real-time GTA V Save Manager (Requirement #3):
 * - Manages save data locations (default <externalFilesDir>/userdata or custom folder path)
 *   while preserving shader-cache and settings.xml seamlessly in GTAVNativeActivity.
 * - Parses authentic 264-byte GTA V SGTA500XX binary headers (big-endian version 1,
 *   UTF-16LE display name with real mission title & completion %, JOAAT checksum verification).
 * - Selects specific save slot to load natively via mtime ordering (matches CompareModifiedTimes).
 * - Starts New Game safely by archiving active saves to SaveManager_Backups/ first.
 */
public final class SaveManager {
    private static final String PREF_SAVE_DIR = "d4t_save_dir";
    private static final String FILE_SAVE_DIR = "d4t_save_dir.txt";
    private static final String BACKUPS_SUBDIR = "SaveManager_Backups";
    private static final Pattern PCT_PATTERN = Pattern.compile("(\\d+(?:\\.\\d+)?)%");

    public static final int DIR_OK = 0;
    public static final int DIR_ERR_INVALID = 1;
    public static final int DIR_ERR_SANDBOX_RESERVED = 2;
    public static final int DIR_ERR_NEEDS_ALL_FILES_ACCESS = 3;
    public static final int DIR_ERR_NOT_WRITABLE = 4;

    public static final class SaveSlotInfo {
        public final File file;
        public final String fileName;
        public final int slotIndex;
        public final boolean isAutosave;
        public final String displayName;
        public final String missionName;
        public final float progressPercent; // -1 if not present
        public final boolean checksumValid;
        public final long lastModified;
        public final long fileSize;
        public boolean isNextToLoad;

        public SaveSlotInfo(File file, int slotIndex, boolean isAutosave, String displayName,
                            String missionName, float progressPercent, boolean checksumValid,
                            long lastModified, long fileSize) {
            this.file = file;
            this.fileName = file.getName();
            this.slotIndex = slotIndex;
            this.isAutosave = isAutosave;
            this.displayName = displayName;
            this.missionName = missionName;
            this.progressPercent = progressPercent;
            this.checksumValid = checksumValid;
            this.lastModified = lastModified;
            this.fileSize = fileSize;
        }
    }

    private SaveManager() {}

    public static File getDefaultSaveDir(Context ctx) {
        return GameFolders.user(ctx);
    }

    public static File getActiveSaveDir(Context ctx) {
        if (ctx == null) return null;
        String custom = null;
        try {
            File f = new File(ctx.getFilesDir(), FILE_SAVE_DIR);
            if (f.exists()) {
                try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                    String l = br.readLine();
                    if (l != null && !l.trim().isEmpty()) custom = l.trim();
                }
            }
        } catch (Throwable ignored) {}
        if (custom == null) {
            try {
                SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
                custom = sp.getString(PREF_SAVE_DIR, "");
            } catch (Throwable ignored) {}
        }
        if (custom != null && !custom.isEmpty()) {
            File dir = new File(custom);
            if (validateCustomSaveDir(ctx, dir) == DIR_OK) {
                return dir;
            }
        }
        File def = getDefaultSaveDir(ctx);
        if (def != null && !def.exists()) def.mkdirs();
        return def;
    }

    public static boolean isUsingCustomDir(Context ctx) {
        File active = getActiveSaveDir(ctx);
        File def = getDefaultSaveDir(ctx);
        if (active == null || def == null) return false;
        return !sameDir(active, def);
    }

    /**
     * Returns true when Android All Files Access (MANAGE_EXTERNAL_STORAGE) is granted
     * (always true on pre-Android 11 APIs; fail-closed false on error).
     */
    public static boolean hasAllFilesAccess() {
        if (Build.VERSION.SDK_INT > 0 && Build.VERSION.SDK_INT < 30) {
            return true;
        }
        try {
            return Environment.isExternalStorageManager();
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Returns true when dir resides inside this app's own private storage roots
     * (getFilesDir / getExternalFilesDir(s) / default userdata) and therefore does
     * not require MANAGE_EXTERNAL_STORAGE.
     */
    public static boolean isAppPrivateDir(Context ctx, File dir) {
        if (ctx == null || dir == null) return false;
        try {
            if (isSameOrInsideDir(dir, ctx.getFilesDir())) return true;
        } catch (Throwable ignored) {}
        try {
            if (isSameOrInsideDir(dir, ctx.getExternalFilesDir(null))) return true;
        } catch (Throwable ignored) {}
        try {
            File[] extDirs = ctx.getExternalFilesDirs(null);
            if (extDirs != null) {
                for (File d : extDirs) {
                    if (isSameOrInsideDir(dir, d)) return true;
                }
            }
        } catch (Throwable ignored) {}
        try {
            File def = getDefaultSaveDir(ctx);
            if (isSameOrInsideDir(dir, def)) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    /**
     * Returns true when a save directory is outside app-private storage (e.g. Download/GTAV_Saves)
     * and therefore requires All Files Access on Android 11+ so other-app SGTA5* saves are visible
     * and writable without Scoped Storage FUSE EACCES failures.
     */
    public static boolean requiresAllFilesAccess(Context ctx, File dir) {
        if (dir == null) return false;
        return ctx == null || !isAppPrivateDir(ctx, dir);
    }

    /**
     * Returns true if candidate is <extFilesDir>/sandbox_userdata (or <filesDir>/sandbox_userdata)
     * or any canonical path inside it, so Story saves can never collide with Sandbox mode.
     */
    public static boolean isSandboxReservedDir(Context ctx, File candidate) {
        if (ctx == null || candidate == null) return false;
        try {
            File sandbox = SandboxModeManager.getSandboxUserDir(ctx);
            if (isSameOrInsideDir(candidate, sandbox)) return true;
        } catch (Throwable ignored) {}
        try {
            File extRoot = ctx.getExternalFilesDir(null);
            if (extRoot != null
                    && isSameOrInsideDir(candidate, new File(extRoot, SandboxModeManager.SANDBOX_USERDATA_DIR))) {
                return true;
            }
        } catch (Throwable ignored) {}
        try {
            File[] extRoots = ctx.getExternalFilesDirs(null);
            if (extRoots != null) {
                for (File root : extRoots) {
                    if (root != null
                            && isSameOrInsideDir(candidate, new File(root, SandboxModeManager.SANDBOX_USERDATA_DIR))) {
                        return true;
                    }
                }
            }
        } catch (Throwable ignored) {}
        try {
            File internalRoot = ctx.getFilesDir();
            if (internalRoot != null
                    && isSameOrInsideDir(candidate, new File(internalRoot, SandboxModeManager.SANDBOX_USERDATA_DIR))) {
                return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    /**
     * Performs a real temp-file create -> write -> size check -> delete probe to confirm the
     * directory is genuinely listable, readable, and writable (not just File.canRead()).
     */
    public static boolean probeDirectoryWritable(File dir) {
        if (dir == null || !dir.exists() || !dir.isDirectory() || !dir.canRead()) {
            return false;
        }
        try {
            if (dir.list() == null) {
                return false;
            }
        } catch (Throwable t) {
            return false;
        }
        String probeName = ".d4t_write_probe_" + System.nanoTime() + "_" + Thread.currentThread().getId() + ".tmp";
        File probe = new File(dir, probeName);
        try {
            if (!probe.createNewFile()) {
                return false;
            }
            try (FileOutputStream fos = new FileOutputStream(probe)) {
                fos.write(0x44); // 'D'
                fos.write(0x34); // '4'
                fos.flush();
            }
            if (!probe.isFile() || probe.length() < 2L) {
                return false;
            }
            return probe.delete();
        } catch (Throwable t) {
            return false;
        } finally {
            if (probe.exists()) {
                try { probe.delete(); } catch (Throwable ignored) {}
            }
        }
    }

    public static int validateCustomSaveDir(Context ctx, String path) {
        String cleaned = (path != null) ? path.trim() : "";
        if (cleaned.isEmpty()) {
            return DIR_OK;
        }
        return validateCustomSaveDir(ctx, new File(cleaned));
    }

    public static int validateCustomSaveDir(Context ctx, File dir) {
        if (dir == null) return DIR_ERR_INVALID;
        if (isSandboxReservedDir(ctx, dir)) {
            return DIR_ERR_SANDBOX_RESERVED;
        }
        boolean isAppPrivate = (ctx != null) && isAppPrivateDir(ctx, dir);
        return validateCustomSaveDirInternal(dir, isAppPrivate, false, hasAllFilesAccess());
    }

    /**
     * Core directory validator (also directly unit-testable outside Android runtime).
     */
    static int validateCustomSaveDirInternal(
            File dir, boolean isAppPrivate, boolean isSandboxReserved, boolean hasAllFilesAccess) {
        if (dir == null) return DIR_ERR_INVALID;
        if (isSandboxReserved) {
            return DIR_ERR_SANDBOX_RESERVED;
        }
        if (!isAppPrivate && !hasAllFilesAccess) {
            return DIR_ERR_NEEDS_ALL_FILES_ACCESS;
        }
        if (!dir.exists() && !dir.mkdirs()) {
            return DIR_ERR_NOT_WRITABLE;
        }
        if (!dir.isDirectory() || !dir.canRead() || !probeDirectoryWritable(dir)) {
            return DIR_ERR_NOT_WRITABLE;
        }
        return DIR_OK;
    }

    public static int setCustomSaveDirWithStatus(Context ctx, String path) {
        if (ctx == null) return DIR_ERR_INVALID;
        String cleaned = path != null ? path.trim() : "";
        if (cleaned.isEmpty()) {
            resetToDefaultDir(ctx);
            return DIR_OK;
        }
        File dir = new File(cleaned);
        int status = validateCustomSaveDir(ctx, dir);
        if (status != DIR_OK) {
            return status;
        }
        // Copy settings.xml if default exists and target doesn't
        copySettingsXmlIfMissing(getDefaultSaveDir(ctx), dir);
        SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
        sp.edit().putString(PREF_SAVE_DIR, dir.getAbsolutePath()).apply();
        writeDirFile(ctx, dir.getAbsolutePath());
        return DIR_OK;
    }

    public static boolean setCustomSaveDir(Context ctx, String path) {
        return setCustomSaveDirWithStatus(ctx, path) == DIR_OK;
    }

    public static void resetToDefaultDir(Context ctx) {
        if (ctx == null) return;
        SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
        sp.edit().remove(PREF_SAVE_DIR).apply();
        writeDirFile(ctx, "");
    }

    private static void writeDirFile(Context ctx, String path) {
        try {
            File f = new File(ctx.getFilesDir(), FILE_SAVE_DIR);
            if (path == null || path.isEmpty()) {
                if (f.exists()) f.delete();
            } else {
                try (FileOutputStream fos = new FileOutputStream(f)) {
                    fos.write(path.getBytes(StandardCharsets.UTF_8));
                }
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Called by GTAVNativeActivity instead of GameFolders.user(this).
     * Sets GTAV_VULKAN_CACHE_PATH to default userdata/shader-cache so switching save folders
     * NEVER invalidates or rebuilds shaders, and returns the active Save Manager directory
     * so gtavAndroidEngineMain automatically sets GTAV_SAVE_DIR to it!
     */
    public static File resolveActiveUserDirForGame(Context ctx) {
        File defUser = getDefaultSaveDir(ctx);
        if (defUser != null) {
            File shaderCache = new File(defUser, "shader-cache");
            if (!shaderCache.exists()) shaderCache.mkdirs();
            try {
                Os.setenv("GTAV_VULKAN_CACHE_PATH", shaderCache.getAbsolutePath(), true);
            } catch (Throwable ignored) {}
        }
        File active = getActiveSaveDir(ctx);
        if (active == null) return defUser;
        if (defUser != null && !sameDir(defUser, active)) {
            copySettingsXmlIfMissing(defUser, active);
            syncCommandLineFile(defUser, active);
        }
        return active;
    }

    private static boolean sameDir(File a, File b) {
        if (a == null || b == null) return false;
        String pa = canonicalPathNormalized(a);
        String pb = canonicalPathNormalized(b);
        return !pa.isEmpty() && pa.equalsIgnoreCase(pb);
    }

    static boolean isSameOrInsideDir(File candidate, File forbidden) {
        if (candidate == null || forbidden == null) return false;
        String cand = canonicalPathNormalized(candidate);
        String forb = canonicalPathNormalized(forbidden);
        if (cand.isEmpty() || forb.isEmpty()) return false;
        if (cand.equalsIgnoreCase(forb)) return true;
        String sep = File.separator;
        String prefix = forb.endsWith(sep) ? forb : (forb + sep);
        return cand.length() > prefix.length()
                && cand.regionMatches(true, 0, prefix, 0, prefix.length());
    }

    private static String canonicalPathNormalized(File f) {
        if (f == null) return "";
        String p;
        try {
            p = f.getCanonicalPath();
        } catch (Throwable t) {
            p = f.getAbsolutePath();
        }
        if (p == null) return "";
        if (p.equals("/sdcard") || p.startsWith("/sdcard/")) {
            p = "/storage/emulated/0" + p.substring(7);
        }
        while (p.length() > 1 && (p.endsWith("/") || p.endsWith("\\"))) {
            if (p.length() == 3 && p.charAt(1) == ':') break;
            p = p.substring(0, p.length() - 1);
        }
        return p;
    }

    private static void copySettingsXmlIfMissing(File srcDir, File dstDir) {
        if (srcDir == null || dstDir == null) return;
        File src = new File(srcDir, "settings.xml");
        File dst = new File(dstDir, "settings.xml");
        if (src.exists() && !dst.exists()) {
            copyFile(src, dst);
        }
    }

    /**
     * Keeps <customSaveDir>/commandline.txt synchronized with default userdata/commandline.txt
     * on every launch: updates on content change, deletes stale copy if removed from default userdata,
     * and skips rewriting when byte-identical.
     */
    private static void syncCommandLineFile(File srcDir, File dstDir) {
        if (srcDir == null || dstDir == null || sameDir(srcDir, dstDir)) return;
        File src = new File(srcDir, "commandline.txt");
        File dst = new File(dstDir, "commandline.txt");
        if (!src.isFile()) {
            if (dst.isFile()) {
                dst.delete();
            }
            return;
        }
        if (dst.isFile() && dst.length() == src.length() && filesByteEqual(src, dst)) {
            return;
        }
        File tmp = new File(dstDir, "commandline.txt.d4t.tmp");
        if (copyFile(src, tmp)) {
            if (dst.exists()) dst.delete();
            if (!tmp.renameTo(dst)) {
                tmp.delete();
                copyFile(src, dst);
            }
            try {
                dst.setLastModified(src.lastModified());
            } catch (Throwable ignored) {}
        } else {
            tmp.delete();
        }
    }

    private static boolean filesByteEqual(File a, File b) {
        if (a == null || b == null || !a.isFile() || !b.isFile()) return false;
        long len = a.length();
        if (len != b.length()) return false;
        if (len == 0L) return true;
        try (FileInputStream inA = new FileInputStream(a);
             FileInputStream inB = new FileInputStream(b)) {
            byte[] bufA = new byte[4096];
            byte[] bufB = new byte[4096];
            while (true) {
                int rA = inA.read(bufA);
                int rB = inB.read(bufB);
                if (rA <= 0 && rB <= 0) return true;
                if (rA <= 0 || rB <= 0) return false;
                int offA = rA;
                while (offA < rB) {
                    int more = inA.read(bufA, offA, rB - offA);
                    if (more <= 0) return false;
                    offA += more;
                }
                int offB = rB;
                while (offB < offA) {
                    int more = inB.read(bufB, offB, offA - offB);
                    if (more <= 0) return false;
                    offB += more;
                }
                for (int i = 0; i < offA; i++) {
                    if (bufA[i] != bufB[i]) return false;
                }
            }
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Scans active save directory in real time and parses every SGTA500XX file header
     * using the exact binary format verified in libgtav.so s_BeginEnumeration (0x27c4560).
     */
    public static List<SaveSlotInfo> scanSaves(Context ctx) {
        return scanSavesInDir(getActiveSaveDir(ctx), true);
    }

    /**
     * Scans a specific backup directory and parses every SGTA500XX file header inside it.
     */
    public static List<SaveSlotInfo> scanBackupSaves(File backupDir) {
        return scanSavesInDir(backupDir, false);
    }

    private static List<SaveSlotInfo> scanSavesInDir(File dir, boolean markNewestActive) {
        List<SaveSlotInfo> list = new ArrayList<>();
        if (dir == null || !dir.exists() || !dir.isDirectory()) return list;
        File[] files = dir.listFiles();
        if (files == null) return list;

        for (File f : files) {
            if (!f.isFile()) continue;
            String name = f.getName();
            // Match SGTA50000..SGTA50015 (no extension, exactly as s_BeginEnumeration checks)
            if (name.startsWith("SGTA5") && name.indexOf('.') < 0 && f.length() >= 0x108) {
                SaveSlotInfo info = parseSaveHeader(f);
                if (info != null) list.add(info);
            }
        }
        // Sort newest mtime first — exact order GTA V CSavegameAutoload uses!
        Collections.sort(list, new Comparator<SaveSlotInfo>() {
            @Override
            public int compare(SaveSlotInfo a, SaveSlotInfo b) {
                return Long.compare(b.lastModified, a.lastModified);
            }
        });
        if (markNewestActive && !list.isEmpty()) {
            list.get(0).isNextToLoad = true;
        }
        return list;
    }

    private static SaveSlotInfo parseSaveHeader(File f) {
        byte[] hdr = new byte[0x108];
        try (FileInputStream fis = new FileInputStream(f)) {
            int got = 0;
            while (got < hdr.length) {
                int r = fis.read(hdr, got, hdr.length - got);
                if (r <= 0) break;
                got += r;
            }
            if (got < 0x108) return null;
        } catch (Throwable t) {
            return null;
        }

        // Bytes 0..3: Big-Endian uint32 version (must be 1)
        int ver = ((hdr[0] & 0xff) << 24) | ((hdr[1] & 0xff) << 16) | ((hdr[2] & 0xff) << 8) | (hdr[3] & 0xff);
        if (ver != 1) return null;

        // Bytes 0x104..0x107: Big-Endian JOAAT checksum (seed 0x009DBEE6 over signed bytes 4..0x103)
        int storedHash = ((hdr[0x104] & 0xff) << 24) | ((hdr[0x105] & 0xff) << 16)
                | ((hdr[0x106] & 0xff) << 8) | (hdr[0x107] & 0xff);
        int hash = 0x009DBEE6;
        for (int i = 4; i < 0x104; i++) {
            hash += hdr[i]; // signed byte matches ldrsb in libgtav.so @ 0x27c47c0!
            hash += (hash << 10);
            hash ^= (hash >>> 6);
        }
        hash += (hash << 3);
        hash ^= (hash >>> 11);
        hash += (hash << 15);
        boolean checksumOk = (hash == storedHash);

        // Bytes 4..0x103: UTF-16LE null-terminated display name
        int utfLen = 0;
        for (int i = 4; i + 1 < 0x104; i += 2) {
            if (hdr[i] == 0 && hdr[i + 1] == 0) break;
            utfLen += 2;
        }
        String display = new String(hdr, 4, utfLen, StandardCharsets.UTF_16LE).trim();
        if (display.isEmpty()) display = f.getName();

        // Parse real completion percentage ("Mission Name - 45.2%")
        float pct = -1f;
        String mission = display;
        Matcher m = PCT_PATTERN.matcher(display);
        if (m.find()) {
            try {
                pct = Float.parseFloat(m.group(1));
                int dash = display.lastIndexOf('-');
                if (dash > 0) {
                    mission = display.substring(0, dash).trim();
                }
            } catch (Throwable ignored) {}
        }

        int slotIdx = -1;
        try {
            slotIdx = Integer.parseInt(f.getName().substring(5));
        } catch (Throwable ignored) {}
        boolean autosave = (slotIdx == 15) || display.toUpperCase(Locale.US).contains("AUTOSAVE");

        return new SaveSlotInfo(f, slotIdx, autosave, display, mission, pct, checksumOk, f.lastModified(), f.length());
    }

    /**
     * Makes the chosen SGTA5 save file the most recently modified slot so GTA V's native
     * CSavegameAutoload boots directly into it without altering a single save byte.
     * Handles Android 11-16 FUSE restrictions where File.setLastModified() may silently fail
     * by falling back to a byte-identical in-place write or atomic temp-file replacement.
     */
    public static boolean selectSaveToLoad(Context ctx, File target) {
        if (ctx == null || target == null || !target.exists() || !target.isFile()) return false;
        File dir = target.getParentFile();
        if (dir == null) return false;

        List<File> others = new ArrayList<>();
        long maxOtherMtime = 0L;
        File[] files = dir.listFiles();
        if (files != null) {
            for (File f : files) {
                if (!f.isFile()) continue;
                String name = f.getName();
                if (name.startsWith("SGTA5") && name.indexOf('.') < 0 && !f.equals(target)) {
                    others.add(f);
                    long lm = f.lastModified();
                    if (lm > maxOtherMtime) maxOtherMtime = lm;
                }
            }
        }

        // Already strictly newest on disk -> nothing to change!
        if (others.isEmpty() || target.lastModified() > maxOtherMtime) {
            touchCompanionBak(dir, target);
            return true;
        }

        long now = System.currentTimeMillis();
        long desired = Math.max(now, maxOtherMtime + 2000L);

        // Tier 1: Direct utimensat via File.setLastModified (fast path on ext4/f2fs/permissive mounts)
        target.setLastModified(desired);
        if (target.lastModified() > maxOtherMtime) {
            touchCompanionBak(dir, target);
            return true;
        }

        // If another file has a future/skewed timestamp (> now), bring it back to <= now first
        if (maxOtherMtime >= now) {
            long older = now - 60_000L;
            long recalcMax = 0L;
            for (File f : others) {
                if (f.lastModified() >= now) {
                    f.setLastModified(older);
                    if (f.lastModified() >= now) {
                        // FUSE rejected setLastModified on future-stamped other file: rewrite it now
                        rewritePreserveBytes(f);
                    }
                }
                long lm = f.lastModified();
                if (lm > recalcMax) recalcMax = lm;
            }
            maxOtherMtime = recalcMax;
        }

        // Ensure current wall-clock second is strictly ahead of maxOtherMtime (1s FUSE/FAT granularity)
        long curSec = System.currentTimeMillis() / 1000L;
        long otherSec = maxOtherMtime / 1000L;
        if (curSec <= otherSec) {
            long waitMs = (otherSec - curSec) * 1000L + 1050L;
            if (waitMs > 0 && waitMs <= 2500L) {
                try { Thread.sleep(waitMs); } catch (InterruptedException ignored) {}
            }
        }

        // Tier 2: Byte-identical in-place write of byte 0 (kernel updates mtime=NOW on Android FUSE!)
        if (touchViaInPlaceWrite(target) && target.lastModified() > maxOtherMtime) {
            touchCompanionBak(dir, target);
            return true;
        }

        // Tier 3: Atomic temp-file copy + replace (creates fresh app-owned inode with mtime=NOW!)
        if (rewritePreserveBytes(target)) {
            if (target.lastModified() <= maxOtherMtime) {
                target.setLastModified(maxOtherMtime + 2000L);
            }
            if (target.lastModified() > maxOtherMtime) {
                touchCompanionBak(dir, target);
                return true;
            }
        }

        return target.lastModified() > maxOtherMtime;
    }

    private static void touchCompanionBak(File dir, File target) {
        File bak = new File(dir, target.getName() + ".bak");
        if (!bak.exists() || !bak.isFile()) return;
        long m = target.lastModified();
        if (!bak.setLastModified(m)) {
            touchViaInPlaceWrite(bak);
        }
    }

    private static boolean touchViaInPlaceWrite(File f) {
        try (RandomAccessFile raf = new RandomAccessFile(f, "rw")) {
            if (raf.length() <= 0) return false;
            int b0 = raf.read();
            if (b0 < 0) return false;
            raf.seek(0L);
            raf.write(b0);
            raf.getFD().sync();
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    private static boolean rewritePreserveBytes(File target) {
        File dir = target.getParentFile();
        if (dir == null) return false;
        long origLen = target.length();
        File tmp = new File(dir, target.getName() + ".d4tmp");
        if (tmp.exists()) tmp.delete();
        if (!copyFile(target, tmp) || !tmp.exists() || tmp.length() != origLen) {
            if (tmp.exists()) tmp.delete();
            return false;
        }
        if (tmp.renameTo(target)) {
            return true;
        }
        // Fallback if filesystem requires target removal before rename
        if (target.delete() && tmp.renameTo(target)) {
            return true;
        }
        // Rollback attempt if rename still failed
        copyFile(tmp, target);
        tmp.delete();
        return target.exists() && target.length() == origLen;
    }

    public static final class BackupInfo {
        public final File dir;
        public final String name;
        public final long lastModified;
        public final int slotCount;
        public final String latestMission;
        public final float latestPercent;
        public final long totalBytes;

        public BackupInfo(File dir, String name, long lastModified, int slotCount,
                          String latestMission, float latestPercent, long totalBytes) {
            this.dir = dir;
            this.name = name;
            this.lastModified = lastModified;
            this.slotCount = slotCount;
            this.latestMission = latestMission;
            this.latestPercent = latestPercent;
            this.totalBytes = totalBytes;
        }
    }

    /**
     * Copies all active SGTA5* files into SaveManager_Backups/backup_YYYYMMDD_HHmmss/
     * without removing the active saves. Returns the backup directory, or null if no saves exist.
     */
    public static File createManualBackup(Context ctx) {
        return createBackupInternal(ctx, "backup");
    }

    /**
     * Copies only the user-selected SGTA5 save files (plus companion .bak if present)
     * into SaveManager_Backups/backup_YYYYMMDD_HHmmss/ without removing active saves.
     */
    public static File createSelectedBackup(Context ctx, List<File> selectedSaves) {
        if (ctx == null || selectedSaves == null || selectedSaves.isEmpty()) return null;
        File dir = getActiveSaveDir(ctx);
        if (dir == null || !dir.exists()) return null;

        List<File> toCopy = new ArrayList<>();
        for (File f : selectedSaves) {
            if (f != null && f.isFile() && f.exists() && f.getName().startsWith("SGTA5")) {
                toCopy.add(f);
                File bak = new File(f.getParentFile(), f.getName() + ".bak");
                if (bak.exists() && bak.isFile()) {
                    toCopy.add(bak);
                }
            }
        }
        if (toCopy.isEmpty()) return null;
        return copyFilesIntoNewBackup(dir, "backup", toCopy);
    }

    private static File createBackupInternal(Context ctx, String prefix) {
        File dir = getActiveSaveDir(ctx);
        if (dir == null || !dir.exists()) return null;
        File[] files = dir.listFiles();
        List<File> saves = new ArrayList<>();
        if (files != null) {
            for (File f : files) {
                if (f.isFile() && f.getName().startsWith("SGTA5")) {
                    saves.add(f);
                }
            }
        }
        if (saves.isEmpty()) return null;
        return copyFilesIntoNewBackup(dir, prefix, saves);
    }

    private static File copyFilesIntoNewBackup(File activeDir, String prefix, List<File> filesToCopy) {
        File backupsRoot = new File(activeDir, BACKUPS_SUBDIR);
        String stamp = new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date());
        String baseName = prefix + "_" + stamp;
        File backupDir = new File(backupsRoot, baseName);
        int suffix = 2;
        while (backupDir.exists()) {
            backupDir = new File(backupsRoot, baseName + "_" + suffix);
            suffix++;
        }
        if (!backupDir.mkdirs() && !backupDir.exists()) return null;

        int copied = 0;
        for (File f : filesToCopy) {
            File dst = new File(backupDir, f.getName());
            if (copyFile(f, dst)) {
                dst.setLastModified(f.lastModified());
                copied++;
            }
        }
        if (copied == 0) {
            deleteDirRecursive(backupDir);
            return null;
        }
        return backupDir;
    }

    /**
     * Safely archives all active SGTA5* files into SaveManager_Backups/newgame_YYYYMMDD_HHmmss/
     * and clears active slots so GTA V boots cleanly into a New Game (Prologue).
     */
    public static File startNewGameWithBackup(Context ctx) {
        File dir = getActiveSaveDir(ctx);
        if (dir == null || !dir.exists()) return null;
        File[] files = dir.listFiles();
        List<File> saves = new ArrayList<>();
        if (files != null) {
            for (File f : files) {
                if (f.isFile() && f.getName().startsWith("SGTA5")) {
                    saves.add(f);
                }
            }
        }
        if (saves.isEmpty()) return dir;

        File backupDir = createBackupInternal(ctx, "backup");
        if (backupDir == null) return null;

        // Only delete active files that were safely copied into backupDir
        for (File f : saves) {
            File copied = new File(backupDir, f.getName());
            if (copied.exists() && copied.length() == f.length()) {
                f.delete();
            }
        }
        return backupDir;
    }

    public static List<File> listBackups(Context ctx) {
        List<File> out = new ArrayList<>();
        File dir = getActiveSaveDir(ctx);
        if (dir == null) return out;
        File root = new File(dir, BACKUPS_SUBDIR);
        File[] kids = root.listFiles();
        if (kids != null) {
            for (File k : kids) {
                if (k.isDirectory()) out.add(k);
            }
        }
        Collections.sort(out, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return Long.compare(b.lastModified(), a.lastModified());
            }
        });
        return out;
    }

    public static List<BackupInfo> listBackupInfos(Context ctx) {
        List<BackupInfo> out = new ArrayList<>();
        List<File> dirs = listBackups(ctx);
        for (File d : dirs) {
            File[] files = d.listFiles();
            int slots = 0;
            long totalBytes = 0L;
            SaveSlotInfo newest = null;
            if (files != null) {
                for (File f : files) {
                    if (!f.isFile()) continue;
                    String fn = f.getName();
                    if (!fn.startsWith("SGTA5")) continue;
                    totalBytes += f.length();
                    if (fn.indexOf('.') < 0 && f.length() >= 0x108) {
                        slots++;
                        SaveSlotInfo info = parseSaveHeader(f);
                        if (info != null && (newest == null || info.lastModified > newest.lastModified)) {
                            newest = info;
                        }
                    }
                }
            }
            String mission = newest != null ? newest.missionName : "";
            float pct = newest != null ? newest.progressPercent : -1f;
            out.add(new BackupInfo(d, d.getName(), d.lastModified(), slots, mission, pct, totalBytes));
        }
        return out;
    }

    /**
     * Safe clean restore:
     * 1. Verifies the chosen backup contains valid SGTA5* files.
     * 2. If active saves currently exist in the save folder, snapshots them into
     *    SaveManager_Backups/before_restore_YYYYMMDD_HHmmss/ so nothing is ever lost.
     * 3. Clears active SGTA5* files so stale slots (e.g. a newer New Game autosave)
     *    cannot shadow the restored backup.
     * 4. Copies all backup SGTA5* files into the active folder and promotes the newest
     *    restored slot as ACTIVE / NEXT TO LOAD for GTA V's native autoloader.
     */
    public static boolean restoreBackup(Context ctx, File backupDir) {
        File activeDir = getActiveSaveDir(ctx);
        if (activeDir == null || backupDir == null || !backupDir.isDirectory()) return false;
        File[] srcFiles = backupDir.listFiles();
        if (srcFiles == null || srcFiles.length == 0) return false;

        List<File> toRestore = new ArrayList<>();
        for (File f : srcFiles) {
            if (f.isFile() && f.getName().startsWith("SGTA5")) {
                toRestore.add(f);
            }
        }
        if (toRestore.isEmpty()) return false;

        // 1. Safety snapshot of current active saves (if any exist and differ from the backup)
        File[] curFiles = activeDir.listFiles();
        List<File> activeSaves = new ArrayList<>();
        if (curFiles != null) {
            for (File f : curFiles) {
                if (f.isFile() && f.getName().startsWith("SGTA5")) {
                    activeSaves.add(f);
                }
            }
        }
        if (!activeSaves.isEmpty() && !sameSaveSet(activeSaves, toRestore)) {
            if (createBackupInternal(ctx, "before_restore") == null) {
                return false;
            }
        }

        // 2. Clear existing active SGTA5* files so stale newer saves cannot override restored slots
        for (File f : activeSaves) {
            f.delete();
        }

        // 3. Copy backup files cleanly while tracking the newest primary slot
        int restored = 0;
        File newestPrimary = null;
        long newestOrigMtime = Long.MIN_VALUE;
        for (File f : toRestore) {
            File dst = new File(activeDir, f.getName());
            if (copyFile(f, dst)) {
                long origMtime = f.lastModified();
                dst.setLastModified(origMtime);
                restored++;
                if (f.getName().indexOf('.') < 0 && origMtime >= newestOrigMtime) {
                    newestOrigMtime = origMtime;
                    newestPrimary = dst;
                }
            }
        }
        if (restored == 0) return false;

        // 4. Promote the newest restored slot so GTA V boots directly into it on next launch
        if (newestPrimary != null) {
            selectSaveToLoad(ctx, newestPrimary);
        }
        return true;
    }

    /**
     * Restores one or more user-selected backup directories cleanly in oldest-to-newest order
     * (so newer selected backups take precedence on duplicate slot names).
     * Snapshots current active saves first and promotes the newest restored slot to ACTIVE / NEXT TO LOAD.
     */
    public static boolean restoreMultipleBackups(Context ctx, List<File> backupDirs) {
        if (ctx == null || backupDirs == null || backupDirs.isEmpty()) return false;
        if (backupDirs.size() == 1) {
            return restoreBackup(ctx, backupDirs.get(0));
        }
        File activeDir = getActiveSaveDir(ctx);
        if (activeDir == null) return false;

        List<File> ordered = new ArrayList<>();
        for (File d : backupDirs) {
            if (d != null && d.isDirectory()) ordered.add(d);
        }
        if (ordered.isEmpty()) return false;

        // Apply oldest -> newest so newer backups win if slot filenames overlap
        Collections.sort(ordered, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return Long.compare(a.lastModified(), b.lastModified());
            }
        });

        List<File> allSrc = new ArrayList<>();
        for (File d : ordered) {
            File[] fs = d.listFiles();
            if (fs == null) continue;
            for (File f : fs) {
                if (f.isFile() && f.getName().startsWith("SGTA5")) {
                    allSrc.add(f);
                }
            }
        }
        if (allSrc.isEmpty()) return false;

        // Safety snapshot of current active saves before replacing
        File[] curFiles = activeDir.listFiles();
        List<File> activeSaves = new ArrayList<>();
        if (curFiles != null) {
            for (File f : curFiles) {
                if (f.isFile() && f.getName().startsWith("SGTA5")) {
                    activeSaves.add(f);
                }
            }
        }
        if (!activeSaves.isEmpty()) {
            if (createBackupInternal(ctx, "before_restore") == null) {
                return false;
            }
        }

        for (File f : activeSaves) {
            f.delete();
        }

        int restored = 0;
        File newestPrimary = null;
        long newestOrigMtime = Long.MIN_VALUE;
        for (File f : allSrc) {
            File dst = new File(activeDir, f.getName());
            if (copyFile(f, dst)) {
                long origMtime = f.lastModified();
                dst.setLastModified(origMtime);
                restored++;
                if (f.getName().indexOf('.') < 0 && origMtime >= newestOrigMtime) {
                    newestOrigMtime = origMtime;
                    newestPrimary = dst;
                }
            }
        }
        if (restored == 0) return false;

        if (newestPrimary != null) {
            selectSaveToLoad(ctx, newestPrimary);
        }
        return true;
    }

    /**
     * Selectively restores only the user-chosen save files (plus companion .bak if present)
     * from backupDir into the active save folder.
     * - Snapshots active saves first if any existing slot would be overwritten.
     * - Preserves unrelated existing active saves untouched.
     * - Promotes the newest restored save slot via selectSaveToLoad so it becomes ACTIVE / NEXT TO LOAD.
     */
    public static boolean restoreSelectedFromBackup(Context ctx, File backupDir, List<File> selectedSaves) {
        File activeDir = getActiveSaveDir(ctx);
        if (activeDir == null || backupDir == null || !backupDir.isDirectory()
                || selectedSaves == null || selectedSaves.isEmpty()) {
            return false;
        }

        List<File> toRestore = new ArrayList<>();
        boolean willOverwriteExisting = false;
        for (File f : selectedSaves) {
            if (f == null || !f.isFile() || !f.exists()) continue;
            String fn = f.getName();
            if (!fn.startsWith("SGTA5")) continue;
            toRestore.add(f);
            File existing = new File(activeDir, fn);
            if (existing.exists()) {
                willOverwriteExisting = true;
            }
            File bak = new File(backupDir, fn + ".bak");
            if (bak.exists() && bak.isFile()) {
                toRestore.add(bak);
            }
        }
        if (toRestore.isEmpty()) return false;

        // Safety snapshot before overwriting any existing active slot
        if (willOverwriteExisting) {
            if (createBackupInternal(ctx, "before_restore") == null) {
                return false;
            }
        }

        int restored = 0;
        File newestPrimary = null;
        long newestOrigMtime = Long.MIN_VALUE;
        for (File f : toRestore) {
            File dst = new File(activeDir, f.getName());
            if (copyFile(f, dst)) {
                long origMtime = f.lastModified();
                dst.setLastModified(origMtime);
                restored++;
                if (f.getName().indexOf('.') < 0 && origMtime >= newestOrigMtime) {
                    newestOrigMtime = origMtime;
                    newestPrimary = dst;
                }
            }
        }
        if (restored == 0) return false;

        if (newestPrimary != null) {
            selectSaveToLoad(ctx, newestPrimary);
        }
        return true;
    }

    private static boolean sameSaveSet(List<File> a, List<File> b) {
        if (a.size() != b.size()) return false;
        for (File fa : a) {
            boolean found = false;
            for (File fb : b) {
                if (fa.getName().equals(fb.getName())
                        && fa.length() == fb.length()
                        && Math.abs(fa.lastModified() - fb.lastModified()) <= 2000L) {
                    found = true;
                    break;
                }
            }
            if (!found) return false;
        }
        return true;
    }

    public static boolean deleteBackup(Context ctx, File backupDir) {
        if (ctx == null || backupDir == null || !backupDir.isDirectory()) return false;
        File activeDir = getActiveSaveDir(ctx);
        if (activeDir == null) return false;
        File backupsRoot = new File(activeDir, BACKUPS_SUBDIR);
        try {
            String rootCanon = backupsRoot.getCanonicalPath();
            String targetCanon = backupDir.getCanonicalPath();
            if (!targetCanon.startsWith(rootCanon + File.separator)) return false;
        } catch (Throwable t) {
            return false;
        }
        return deleteDirRecursive(backupDir);
    }

    private static boolean deleteDirRecursive(File dir) {
        if (dir == null || !dir.exists()) return false;
        File[] kids = dir.listFiles();
        if (kids != null) {
            for (File k : kids) {
                if (k.isDirectory()) deleteDirRecursive(k);
                else k.delete();
            }
        }
        return dir.delete();
    }

    public static boolean deleteSave(File f) {
        if (f == null || !f.exists()) return false;
        File bak = new File(f.getParentFile(), f.getName() + ".bak");
        if (bak.exists()) bak.delete();
        return f.delete();
    }

    private static boolean copyFile(File src, File dst) {
        try (FileInputStream in = new FileInputStream(src);
             FileOutputStream out = new FileOutputStream(dst)) {
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            return true;
        } catch (Throwable t) {
            return false;
        }
    }

    /**
     * Attaches Save Manager as its own dedicated menu item directly below "Mods" in Launcher Settings.
     */
    public static void attachMenuEntry(
            final LauncherActivity activity,
            LinearLayout leftCol,
            final GtaFrontend.Row settingsRow,
            final GtaFrontend.Row benchmarkRow,
            final GtaFrontend.Row modsRow,
            final android.widget.TextView descriptionView) {
        if (activity == null || leftCol == null) return;
        final GtaFrontend.Row saveRow = new GtaFrontend.Row(activity, "Save Manager");
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = GtaFrontend.dp(activity, 5f);
        leftCol.addView(saveRow, lp);

        // Chain existing rows' onSelect so Save Manager deselects cleanly
        if (settingsRow != null) {
            final Runnable orig = settingsRow.onSelect;
            settingsRow.onSelect = new Runnable() {
                @Override public void run() {
                    saveRow.setSelectedRow(false);
                    if (orig != null) orig.run();
                }
            };
        }
        if (benchmarkRow != null) {
            final Runnable orig = benchmarkRow.onSelect;
            benchmarkRow.onSelect = new Runnable() {
                @Override public void run() {
                    saveRow.setSelectedRow(false);
                    if (orig != null) orig.run();
                }
            };
        }
        if (modsRow != null) {
            final Runnable orig = modsRow.onSelect;
            modsRow.onSelect = new Runnable() {
                @Override public void run() {
                    saveRow.setSelectedRow(false);
                    if (orig != null) orig.run();
                }
            };
        }

        saveRow.onSelect = new Runnable() {
            @Override public void run() {
                if (settingsRow != null) settingsRow.setSelectedRow(false);
                if (benchmarkRow != null) benchmarkRow.setSelectedRow(false);
                if (modsRow != null) modsRow.setSelectedRow(false);
                saveRow.setSelectedRow(true);
                if (descriptionView != null) {
                    descriptionView.setText("Manage save data locations, view live progress, choose which save loads, or start a new game.");
                }
            }
        };

        saveRow.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                SaveManagerDialog.show(activity);
            }
        });
    }
}
