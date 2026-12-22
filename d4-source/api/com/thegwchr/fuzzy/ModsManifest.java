package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.File;
import java.util.List;

final class ModsManifest {
    static final class BackupItem {
        final String relPath;
        final String backupPath;
        BackupItem(String relPath, String backupPath) {
            this.relPath = relPath;
            this.backupPath = backupPath;
        }
    }

    static final class ModEntry {
        final String id = null;
        final String name = null;
        final String sourceFile = null;
        final String installType = null;
        final String gameFolder = null;
        final List<String> installedFiles = null;
        final List<String> createdDirs = null;
        final List<String> dlcPackNames = null;
        final List<BackupItem> backups = null;
        final String updateRpfPatchRollback = null;
        final List<String> rpfPatchRollbacks = null;
        final long installedAt = 0L;
        boolean missing;
        String statusLabel() { return ""; }
        boolean verifyOnDisk(File gameDir) { return false; }
    }

    static File modsRoot(Context ctx) { return null; }
    static File backupsRoot(Context ctx) { return null; }
    static File manifestFile(Context ctx) { return null; }
    static String normalizeFolder(File dir) { return ""; }
    static List<ModEntry> loadAll(Context ctx) { return null; }
    static List<ModEntry> loadForGameFolder(Context ctx, File gameDir, boolean verify) { return null; }
}
