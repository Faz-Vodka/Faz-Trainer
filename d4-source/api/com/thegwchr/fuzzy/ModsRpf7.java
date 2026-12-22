package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

final class ModsRpf7 {
    static final class ArchiveException extends IOException {
        ArchiveException(String target, String reason) {
            super(target + ": " + reason);
        }
    }

    static final class Rsc7Header {
        final int version;
        final int systemFlags;
        final int graphicsFlags;

        Rsc7Header(int version, int systemFlags, int graphicsFlags) {
            this.version = version;
            this.systemFlags = systemFlags;
            this.graphicsFlags = graphicsFlags;
        }
    }

    static final class RpfEntryPatch {
        final File file;
        final byte[] bytes;

        private RpfEntryPatch(File file, byte[] bytes) {
            this.file = file;
            this.bytes = bytes;
        }

        static RpfEntryPatch fromFile(File file) { return new RpfEntryPatch(file, null); }
        static RpfEntryPatch fromBytes(byte[] bytes) { return new RpfEntryPatch(null, bytes); }
        long length() { return file != null ? file.length() : (bytes != null ? bytes.length : 0L); }
    }

    static final class Node {
        static final int TYPE_DIR = 0;
        static final int TYPE_BIN = 1;
        static final int TYPE_RES = 2;

        final int type;
        String name;
        final List<Node> children = new ArrayList<>();
        int compressedSize;
        int uncompressedSize;
        int encryptionFlag;
        int resSize24;
        int systemFlags;
        int graphicsFlags;
        long srcOffset;
        long srcOnDiskLen;
        byte[] memoryBytes;
        File externalFile;
        int outIndex;
        int outNameOffset;
        int outFirstChild;
        int outOffsetSectors;

        Node(int type, String name) {
            this.type = type;
            this.name = name;
        }
    }

    static Rsc7Header tryReadRsc7Header(File f) { return null; }
    static Rsc7Header validateRsc7Resource(File f, String label) throws IOException { return null; }
    static String findPathInRpf(Context ctx, File libOverride, File rpfFile, String query, boolean allowResources) { return null; }
    static String adaptTextString(String s) { return s; }
    static void decryptNgInPlace(byte[] buf, int len, String name, int size, byte[] tfit2) {}
    static void checkCancelled(AtomicBoolean cancel) throws IOException {}
    static int patchUpdateRpfDlcList(Context ctx, File libOverride, File updateRpf, List<String> packs, boolean add, File rollbackDir, File tempDir) throws IOException { return 0; }
    static native boolean extractRpfEntryToFile(Context c,File lib,File rpf,String entry,File out,AtomicBoolean stop) throws IOException;
    static native int patchRpfEntries(Context c,File lib,File rpf,String name,java.util.Map<String,RpfEntryPatch> edits,
                                      File rollback,AtomicBoolean stop) throws IOException;
}
