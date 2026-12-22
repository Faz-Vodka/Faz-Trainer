package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

final class ModsOiv {
    static final class ResolvedTargetRpf {
        final String relPath;
        final File file;

        ResolvedTargetRpf(String relPath, File file) {
            this.relPath = relPath;
            this.file = file;
        }
    }

    static final class OivPlan {
        String modName;
        int packedAssetCount;
        int patchedEntryCount;
        int patchedRpfCount;
        int patchedUpdateCount;
        final Map<String, File> stagedFiles = new LinkedHashMap<>();
        final List<String> dlcPackNames = new ArrayList<>();
        final Map<String, byte[]> updateRpfPatches = new LinkedHashMap<>();
        final Map<String, Map<String, ModsRpf7.RpfEntryPatch>> rpfPatches = new LinkedHashMap<>();
        final List<String> skippedWarnings = new ArrayList<>();
    }

    static OivPlan parseAndPlan(Context ctx, File libOverride, File oivFile, String displayName,
                                File workDir, File gameDir, AtomicBoolean cancel) throws IOException {
        return null;
    }
}
