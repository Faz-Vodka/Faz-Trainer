package com.thegwchr.fuzzy;

import android.content.Context;
import android.net.Uri;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

final class ModsEngine {
    static final class ArchiveEntryRef {
        final int index;
        final String normPath;
        final long size;

        ArchiveEntryRef(int index, String normPath, long size) {
            this.index = index;
            this.normPath = normPath;
            this.size = size;
        }
    }

    interface ArchiveReader {
        File materialize(int index, File target) throws IOException;
    }

    static final class ArchivePlan {
        final String modName;
        final String installType;
        final Map<String, File> stagedFiles = new LinkedHashMap<>();
        final List<String> dlcPackNames = new ArrayList<>();
        final Map<String, Map<String, ModsRpf7.RpfEntryPatch>> rpfPatches = new LinkedHashMap<>();
        final List<String> skippedWarnings = new ArrayList<>();

        ArchivePlan(String modName, String installType) {
            this.modName = modName;
            this.installType = installType;
        }
    }

    static ModsEngine get() { return null; }
    void appendLog(String msg) {}
    String getLastImportError() { return null; }
    boolean isBusy() { return false; }
    void refresh(Context ctx) {}
    void reportImmediateError(Context ctx, String msg) {}
    void requestCancel() {}
    boolean startImport(Context ctx, Uri uri) { return false; }
}
