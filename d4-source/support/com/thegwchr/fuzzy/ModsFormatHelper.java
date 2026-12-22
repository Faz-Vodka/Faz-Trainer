package com.thegwchr.fuzzy;

import android.content.ContentResolver;
import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import com.d4trainer.plus.OpenIVModSync;
import com.d4trainer.plus.Rpf7Tfit2Loader;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NamedNodeMap;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;
import org.xml.sax.InputSource;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.io.RandomAccessFile;
import java.io.StringReader;
import java.net.URLDecoder;
import java.nio.ByteBuffer;
import java.nio.CharBuffer;
import java.nio.charset.CharacterCodingException;
import java.nio.charset.CharsetDecoder;
import java.nio.charset.CodingErrorAction;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.Comparator;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import java.util.zip.CRC32;
import java.util.zip.Deflater;
import java.util.zip.Inflater;
import java.util.zip.InflaterInputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;
import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import javax.xml.xpath.XPath;
import javax.xml.xpath.XPathConstants;
import javax.xml.xpath.XPathFactory;

/**
 * Unified, unit-tested mod format helper for ModsRpf7, ModsOiv, ModsEngine, ModsSevenZ, and ModsModel3d.
 * Fixes:
 *   - Dual-format GTA V metadata (.ymt/.ymf/.ymap/.ytyp as RSC7 OR PSO/RBF0/plain XML)
 *   - Multi-part .oiv packages (e.g. RVO pt1..pt4) & old/backup .oiv filtering (e.g. ERO 1.9.4)
 *   - Android x64[a-w].rpf -> android[a-w].rpf mapping, leading mods/ stripping, update2.rpf shadowing
 *   - Full Skin / Ped / Clothing support (non-RSC7 .ymt, FiveM ^, custom _p prop folders, multi-ped packs)
 *   - RPF7 nameShift (0..8) for >64 KB name tables, magic-byte archive sniffing, UTF-16/PSO .meta/.xml
 *   - 7z Ultra dictionary clamping, BCJ startOffset, TGA RLE, DDS DXT3/DX10/RGB24, glTF %20 URI decode
 */
public final class ModsFormatHelper {
    private static final int MAGIC_RSC7 = 0x37435352;
    private static final int MAGIC_PSIN = 0x4E495350;
    private static final int MAGIC_RBF0 = 0x30464252;
    private static final int MAGIC_RPF7 = 0x52504637;
    private static final int ENC_OPEN   = 0x4E45504F;
    private static final int ENC_NONE2  = 0x0FFFFFFF;
    private static final int ENC_AES    = 0x0FFFFFF9;
    private static final int ENC_NG     = 0x0FEFFFFF;
    private static final int DIR_IDENT  = 0x7FFFFF00;
    private static final int MAX_TEX_DIM = 512;
    private static final int RPF_TOC_CACHE_MAX = 32;

    private static final Pattern P_X64_FWD = Pattern.compile("(?<![A-Za-z0-9_])x64/", Pattern.CASE_INSENSITIVE);
    private static final Pattern P_X64_BACK = Pattern.compile("(?<![A-Za-z0-9_])x64\\\\", Pattern.CASE_INSENSITIVE);

    private static volatile Context sCachedAppContext = null;
    private static volatile byte[] sCachedTfit2Blob = null;

    private static final class Tfit2TableCacheEntry {
        final byte[] blobRef;
        final int sigHash;
        final int[][] tables;

        Tfit2TableCacheEntry(byte[] blobRef, int sigHash, int[][] tables) {
            this.blobRef = blobRef;
            this.sigHash = sigHash;
            this.tables = tables;
        }
    }

    private static volatile Tfit2TableCacheEntry sCachedTfit2Tables = null;

    private static final class CachedRpfToc {
        final int entryCount;
        final int namesLen;
        final int nameShift;
        final byte[] table;
        final byte[] names;

        CachedRpfToc(int entryCount, int namesLen, int nameShift, byte[] table, byte[] names) {
            this.entryCount = entryCount;
            this.namesLen = namesLen;
            this.nameShift = nameShift;
            this.table = table;
            this.names = names;
        }
    }

    private static final Map<String, CachedRpfToc> sRpfTocCache =
            new LinkedHashMap<String, CachedRpfToc>(32, 0.75f, true) {
                @Override
                protected boolean removeEldestEntry(Map.Entry<String, CachedRpfToc> eldest) {
                    return size() > RPF_TOC_CACHE_MAX;
                }
            };

    /**
     * Clears the import-scoped in-memory RPF7 TOC LRU cache (call in runImport finally block).
     */
    public static void clearRpfHeaderCache() {
        synchronized (sRpfTocCache) {
            sRpfTocCache.clear();
        }
    }

    /**
     * Caches parsed 84x256 TFIT2 lookup tables once per TFIT2 blob to eliminate per-call
     * 86 KB allocation + 21,504 LE-int parsing inside ModsRpf7.decryptNgInPlace.
     */
    public static int[][] getCachedTfit2Tables(byte[] blob) {
        if (blob == null || blob.length < 0x15000) return null;
        Tfit2TableCacheEntry cur = sCachedTfit2Tables;
        if (cur != null && cur.blobRef == blob) {
            return cur.tables;
        }
        int h = computeTfit2Fingerprint(blob);
        if (cur != null && cur.sigHash == h && cur.blobRef != null
                && cur.blobRef.length == blob.length && Arrays.equals(cur.blobRef, blob)) {
            return cur.tables;
        }
        int[][] tables = new int[84][256];
        for (int t = 0; t < 84; t++) {
            int base = t * 0x400;
            int[] row = tables[t];
            for (int j = 0; j < 256; j++) {
                row[j] = readLeInt(blob, base + (j << 2));
            }
        }
        sCachedTfit2Tables = new Tfit2TableCacheEntry(blob, h, tables);
        return tables;
    }

    private static int computeTfit2Fingerprint(byte[] blob) {
        int h = blob.length;
        int[] offsets = { 0, 16, 4096, 0xA800, 0x14FF0 };
        for (int off : offsets) {
            if (off + 4 <= blob.length) {
                h = h * 31 + readLeInt(blob, off);
            }
        }
        return h;
    }

    /**
     * Validates that a buffer starts with the 4-byte GTA V RSC7 resource magic ("RSC7").
     */
    public static boolean isValidRsc7Magic(byte[] hdr) {
        return hdr != null && hdr.length >= 4 && readLeInt(hdr, 0) == MAGIC_RSC7;
    }

    /**
     * Wraps a raw-DEFLATE (nowrap=true) stream in an InflaterInputStream that always frees
     * its native zlib Inflater via inf.end() when closed (fixes 7z 04-01-08 Inflater leak).
     */
    public static InputStream wrapDeflateClosingInflater(InputStream in) {
        final Inflater inf = new Inflater(true);
        return new InflaterInputStream(in, inf) {
            private boolean mClosed;

            @Override
            public void close() throws IOException {
                if (mClosed) return;
                mClosed = true;
                try {
                    super.close();
                } finally {
                    inf.end();
                }
            }
        };
    }

    /**
     * Binary-safe & UTF-16-aware GTA V text adapter (x64/ -> android/, x64\ -> android\):
     *   - Returns bytes untouched immediately for binary PSIN/RBF0/RPF7/RSC7/ZIP or NUL-bearing binary data.
     *   - Detects UTF-16LE/UTF-16BE (with or without BOM), adapts cleanly, and preserves encoding.
     *   - For UTF-8 / ASCII / ISO-8859-1 text, zero-alloc fast-path when no x64 reference exists,
     *     and strict decoding to guarantee zero U+FFFD corruption.
     */
    public static byte[] adaptGtaTextBytesSafe(byte[] bytes) {
        if (bytes == null || bytes.length == 0) return bytes;
        if (bytes.length >= 4) {
            int magic = readLeInt(bytes, 0);
            if (magic == MAGIC_PSIN || magic == MAGIC_RBF0 || magic == MAGIC_RPF7
                    || magic == MAGIC_RSC7 || magic == 0x04034B50) {
                return bytes;
            }
        }

        // UTF-16LE with BOM (FF FE)
        if (bytes.length >= 2 && (bytes[0] & 0xFF) == 0xFF && (bytes[1] & 0xFF) == 0xFE) {
            int bodyLen = (bytes.length - 2) & ~1;
            if (bodyLen <= 0) return bytes;
            String orig = new String(bytes, 2, bodyLen, StandardCharsets.UTF_16LE);
            String adapted = adaptGtaTextString(orig);
            if (adapted.equals(orig)) return bytes;
            byte[] encoded = adapted.getBytes(StandardCharsets.UTF_16LE);
            byte[] out = new byte[2 + encoded.length];
            out[0] = (byte) 0xFF;
            out[1] = (byte) 0xFE;
            System.arraycopy(encoded, 0, out, 2, encoded.length);
            return out;
        }

        // UTF-16BE with BOM (FE FF)
        if (bytes.length >= 2 && (bytes[0] & 0xFF) == 0xFE && (bytes[1] & 0xFF) == 0xFF) {
            int bodyLen = (bytes.length - 2) & ~1;
            if (bodyLen <= 0) return bytes;
            String orig = new String(bytes, 2, bodyLen, StandardCharsets.UTF_16BE);
            String adapted = adaptGtaTextString(orig);
            if (adapted.equals(orig)) return bytes;
            byte[] encoded = adapted.getBytes(StandardCharsets.UTF_16BE);
            byte[] out = new byte[2 + encoded.length];
            out[0] = (byte) 0xFE;
            out[1] = (byte) 0xFF;
            System.arraycopy(encoded, 0, out, 2, encoded.length);
            return out;
        }

        // BOM-less UTF-16LE XML ("<\0...")
        if (bytes.length >= 4 && (bytes.length & 1) == 0 && bytes[0] == '<' && bytes[1] == 0) {
            String orig = new String(bytes, StandardCharsets.UTF_16LE);
            String adapted = adaptGtaTextString(orig);
            return adapted.equals(orig) ? bytes : adapted.getBytes(StandardCharsets.UTF_16LE);
        }

        // BOM-less UTF-16BE XML ("\0<...")
        if (bytes.length >= 4 && (bytes.length & 1) == 0 && bytes[0] == 0 && bytes[1] == '<') {
            String orig = new String(bytes, StandardCharsets.UTF_16BE);
            String adapted = adaptGtaTextString(orig);
            return adapted.equals(orig) ? bytes : adapted.getBytes(StandardCharsets.UTF_16BE);
        }

        // Single-pass scan for NUL bytes (binary guard), control bytes, and ASCII "x64/" or "x64\" hit
        boolean hasControlBytes = false;
        boolean mayHaveX64 = false;
        int len = bytes.length;
        for (int i = 0; i < len; i++) {
            int b = bytes[i] & 0xFF;
            if (b == 0) {
                return bytes; // NUL without UTF-16 BOM -> binary payload, NEVER touch
            }
            if ((b < 0x09) || (b == 0x0B) || (b >= 0x0E && b < 0x20 && b != 0x1B)) {
                hasControlBytes = true;
            }
            if (!mayHaveX64 && (b == 'x' || b == 'X') && i + 3 < len) {
                if (bytes[i + 1] == '6' && bytes[i + 2] == '4') {
                    byte sep = bytes[i + 3];
                    if (sep == '/' || sep == '\\') {
                        mayHaveX64 = true;
                    }
                }
            }
        }
        if (hasControlBytes || !mayHaveX64) {
            return bytes;
        }

        // Strict UTF-8 decode first (rejects invalid UTF-8 instead of inserting U+FFFD)
        try {
            CharsetDecoder dec = StandardCharsets.UTF_8.newDecoder()
                    .onMalformedInput(CodingErrorAction.REPORT)
                    .onUnmappableCharacter(CodingErrorAction.REPORT);
            CharBuffer cb = dec.decode(ByteBuffer.wrap(bytes));
            String orig = cb.toString();
            String adapted = adaptGtaTextString(orig);
            return adapted.equals(orig) ? bytes : adapted.getBytes(StandardCharsets.UTF_8);
        } catch (CharacterCodingException e) {
            // Valid non-UTF-8 8-bit text (e.g. Latin-1 comment) with zero NUL/control bytes:
            // lossless ISO-8859-1 round-trip prevents U+FFFD corruption!
            String orig = new String(bytes, StandardCharsets.ISO_8859_1);
            String adapted = adaptGtaTextString(orig);
            return adapted.equals(orig) ? bytes : adapted.getBytes(StandardCharsets.ISO_8859_1);
        }
    }

    private static String adaptGtaTextString(String s) {
        if (s == null || s.isEmpty()) return s;
        String out = P_X64_FWD.matcher(s).replaceAll("android/");
        out = P_X64_BACK.matcher(out).replaceAll("android\\\\");
        return out;
    }

    /**
     * Returns the per-gameDir keyed backup file for stock update/update.rpf dlclist.xml slot
     * (prevents Dual-Version 1.61.1 & 1.73.0 collision on a single unkeyed backup file).
     */
    public static File getDlcListOrigBackupFile(File backupsDir, File gameDir) {
        if (backupsDir == null) return null;
        if (gameDir == null) {
            return new File(backupsDir, "update_rpf_dlclist_orig.bin");
        }
        String hash = hashPathHex(canonicalPathOf(gameDir));
        return new File(backupsDir, "update_rpf_dlclist_orig_" + hash + ".bin");
    }

    /**
     * Read-only fallback helper for legacy unkeyed update_rpf_dlclist_orig.bin (callers must validate slot/name).
     */
    public static File getLegacyDlcListOrigBackupFile(File backupsDir) {
        if (backupsDir == null) return null;
        File legacy = new File(backupsDir, "update_rpf_dlclist_orig.bin");
        return legacy.isFile() ? legacy : null;
    }

    public static void setAppContext(Context ctx) {
        if (ctx != null) {
            Context app = ctx.getApplicationContext();
            sCachedAppContext = (app != null) ? app : ctx;
        }
    }

    public static Context getAppContext() {
        return sCachedAppContext;
    }

    private static byte[] getCachedAesKey() {
        return getCachedAesKey(null);
    }

    private static byte[] getCachedAesKey(Context ctx) {
        if (ctx != null) setAppContext(ctx);
        Context use = (ctx != null) ? ctx : sCachedAppContext;
        return Rpf7Tfit2Loader.readAesKeyFromContext(use);
    }

    private static byte[] getCachedTfit2Blob() {
        byte[] blob = sCachedTfit2Blob;
        if (blob != null) return blob;
        Context ctx = sCachedAppContext;
        if (ctx == null) return null;
        blob = loadTfit2BlobDual(ctx);
        if (blob != null) sCachedTfit2Blob = blob;
        return blob;
    }

    /**
     * Decrypts NG-encrypted (0x0FEFFFFF) RPF7 entry & name tables inside ModsRpf7.parseTree()
     * so NG-encrypted mod dlc.rpf / peds.rpf packs adapt and install seamlessly.
     */
    public static void decryptNgTablesIfNeeded(int enc, byte[] entries, byte[] names,
                                               String rpfName, int rpfLen) throws IOException {
        if (enc != ENC_NG) return;
        byte[] tfit2 = getCachedTfit2Blob();
        if (tfit2 == null) {
            throw new ModsRpf7.ArchiveException(rpfName, "NG-encrypted RPF7 requires GTA V TFIT2 key");
        }
        String leaf = leafName(rpfName);
        ModsRpf7.decryptNgInPlace(entries, entries.length, leaf, rpfLen, tfit2);
        ModsRpf7.decryptNgInPlace(names, names.length, leaf, rpfLen, tfit2);
    }

    /**
     * Decrypts an NG-encrypted binary entry payload inside ModsRpf7.readAndDecompressBinary()
     * so setup2.xml / content.xml / .meta inside NG mod dlc.rpf can be inspected and adapted.
     */
    public static void decryptNgBinaryPayloadIfNeeded(byte[] buf, ModsRpf7.Node node, String label) throws IOException {
        if (node == null || node.encryptionFlag == 0) return;
        byte[] tfit2 = getCachedTfit2Blob();
        if (tfit2 == null) {
            throw new ModsRpf7.ArchiveException(label, "encrypted file inside archive");
        }
        ModsRpf7.decryptNgInPlace(buf, buf.length, node.name, node.uncompressedSize, tfit2);
    }

    /**
     * Returns the encryptionFlag to emit in an OPEN (0x4E45504F) RPF7 TOC entry.
     * Clears stale encryptionFlag whenever the node will be written decrypted/plaintext.
     */
    public static int getOutputEncryptionFlagForOpenRpf(ModsRpf7.Node node) {
        return getOutputEncryptionFlagForOpenRpfInternal(node, null);
    }

    static int getOutputEncryptionFlagForOpenRpfInternal(ModsRpf7.Node node, byte[] aesKeyOverride) {
        if (node == null || node.encryptionFlag == 0) return 0;
        if (node.memoryBytes != null || node.externalFile != null) return 0;
        if (node.type == ModsRpf7.Node.TYPE_BIN) {
            if (node.encryptionFlag == ENC_AES) {
                byte[] aesKey = (aesKeyOverride != null) ? aesKeyOverride : getCachedAesKey();
                return aesKey != null ? 0 : node.encryptionFlag;
            }
            if (getCachedTfit2Blob() != null) {
                return 0;
            }
        }
        return node.encryptionFlag;
    }

    /**
     * Streams a node's payload from srcRaf into fos while writing an OPEN RPF7 archive.
     * - If the node is an AES-256-encrypted binary entry (type == TYPE_BIN && encryptionFlag == 0x0FFFFFF9),
     *   decrypts it in 16-byte-aligned streaming chunks via AES-256-ECB so the emitted OPEN archive
     *   contains clean unencrypted bytes matching encryptionFlag=0.
     * - If the node is an NG-encrypted binary entry (type == TYPE_BIN && encryptionFlag != 0),
     *   decrypts it via TFIT2 NG in 16-byte-aligned streaming chunks.
     * - Note: TYPE_RES (RSC7) entries are never encrypted in RPF7 and are copied verbatim.
     */
    public static long copySrcRafNodeForOpenRpf(RandomAccessFile srcRaf,
                                                ModsRpf7.Node node,
                                                OutputStream fos,
                                                byte[] copyBuf,
                                                AtomicBoolean cancelFlag) throws IOException {
        return copySrcRafNodeForOpenRpfInternal(srcRaf, node, fos, copyBuf, cancelFlag, null);
    }

    static long copySrcRafNodeForOpenRpfInternal(RandomAccessFile srcRaf,
                                                 ModsRpf7.Node node,
                                                 OutputStream fos,
                                                 byte[] copyBuf,
                                                 AtomicBoolean cancelFlag,
                                                 byte[] aesKeyOverride) throws IOException {
        if (srcRaf == null || node == null) return 0L;
        long total = node.srcOnDiskLen;
        if (total <= 0L) return 0L;

        srcRaf.seek(node.srcOffset);
        if (node.type == ModsRpf7.Node.TYPE_BIN && node.encryptionFlag == ENC_AES) {
            byte[] aesKey = (aesKeyOverride != null) ? aesKeyOverride : getCachedAesKey();
            if (aesKey != null) {
                int chunkCap = (int) Math.min(total, 262144L);
                byte[] aesBuf = (copyBuf != null && chunkCap <= copyBuf.length && (copyBuf.length & 15) == 0 && copyBuf.length >= 16)
                        ? copyBuf
                        : new byte[Math.max(16, (chunkCap + 15) & ~15)];
                int maxAligned = aesBuf.length & ~15;
                long remaining = total;
                long written = 0L;
                while (remaining > 0L) {
                    ModsRpf7.checkCancelled(cancelFlag);
                    int want = (remaining >= maxAligned) ? maxAligned : (int) remaining;
                    int got = 0;
                    while (got < want) {
                        int n = srcRaf.read(aesBuf, got, want - got);
                        if (n <= 0) {
                            throw new IOException("unexpected EOF copying " + node.name);
                        }
                        got += n;
                    }
                    int aligned = got & ~15;
                    if (aligned > 0) {
                        if (!Rpf7Tfit2Loader.decryptAes256EcbInPlace(aesBuf, 0, aligned, aesKey)) {
                            throw new IOException("AES-256 decryption failed copying " + node.name);
                        }
                    }
                    fos.write(aesBuf, 0, got);
                    remaining -= got;
                    written += got;
                }
                return written;
            }
        } else if (node.type == ModsRpf7.Node.TYPE_BIN && node.encryptionFlag != 0) {
            byte[] tfit2 = getCachedTfit2Blob();
            if (tfit2 != null) {
                // 256 KB aligned chunk buffer (16384 * 16B ECB blocks) minimizes TFIT2 table setup overhead
                int chunkCap = (int) Math.min(total, 262144L);
                byte[] ngBuf = (copyBuf != null && chunkCap <= copyBuf.length && (copyBuf.length & 15) == 0 && copyBuf.length >= 16)
                        ? copyBuf
                        : new byte[Math.max(16, (chunkCap + 15) & ~15)];
                int maxAligned = ngBuf.length & ~15;
                long remaining = total;
                long written = 0L;
                while (remaining > 0L) {
                    ModsRpf7.checkCancelled(cancelFlag);
                    int want = (remaining >= maxAligned) ? maxAligned : (int) remaining;
                    int got = 0;
                    while (got < want) {
                        int n = srcRaf.read(ngBuf, got, want - got);
                        if (n <= 0) {
                            throw new IOException("unexpected EOF copying " + node.name);
                        }
                        got += n;
                    }
                    int aligned = got & ~15;
                    if (aligned > 0) {
                        ModsRpf7.decryptNgInPlace(ngBuf, aligned, node.name, node.uncompressedSize, tfit2);
                    }
                    fos.write(ngBuf, 0, got);
                    remaining -= got;
                    written += got;
                }
                return written;
            }
        }

        byte[] buf = (copyBuf != null && copyBuf.length > 0) ? copyBuf : new byte[65536];
        long remaining = total;
        long written = 0L;
        while (remaining > 0L) {
            ModsRpf7.checkCancelled(cancelFlag);
            int want = (int) Math.min(buf.length, remaining);
            int n = srcRaf.read(buf, 0, want);
            if (n <= 0) {
                throw new IOException("unexpected EOF copying " + node.name);
            }
            fos.write(buf, 0, n);
            remaining -= n;
            written += n;
        }
        return written;
    }

    private static final ThreadLocal<Set<String>> ARCHIVE_CUSTOM_PED_STEMS = new ThreadLocal<>();

    private static final Pattern X64_BASE_RPF = Pattern.compile("(?i)^x64([a-w])\\.rpf$");
    private static final Pattern X64_DIR_SEG = Pattern.compile("(?i)(^|/)x64(?=/|$)");
    private static final Pattern STOCK_PED_ID_REGEX = Pattern.compile(
            "\\b((?:a_c|a_f|a_m|cs|csb|g_f|g_m|hc|ig|mp_f|mp_g|mp_m|mp_s|s_f|s_m|u_f|u_m)_[a-z0-9_]{2,40}|player_(?:zero|one|two)(?:_p)?|p_(?:michael|franklin|trevor)_02)\\b",
            Pattern.CASE_INSENSITIVE);
    private static final Pattern OIV_PART_PATTERN = Pattern.compile(
            "(?i)(?:^|[^a-z])(?:pt|part|disc|vol|cd)[_\\s\\-]*(\\d+)(?:$|[^\\d])|(\\d+)\\s*of\\s*(\\d+)");
    private static final Pattern TRAILING_NUM_PATTERN = Pattern.compile("^(.*?)(\\d+)$");

    private static final Set<String> NON_PED_FOLDER_NAMES = new HashSet<>(Arrays.asList(
            "peds", "streamedpeds", "componentpeds", "pedprops", "stream", "files", "data",
            "models", "cdimages", "levels", "gta5", "x64", "android", "common", "update",
            "dlcpacks", "mods", "replace", "addon", "add-on", "add_on", "skin", "skins",
            "ped", "main", "default", "textures", "texture", "optional", "extra", "extras",
            "backup", "old", "readme", "screenshots", "images", "preview", "oiv"
    ));

    private static final String[] OIV_SKIP_KEYWORDS = {
        "uninstall", "uninstaller", "remove", "remover", "optional", "optionals",
        "old ver", "old_ver", "old version", "old_version", "/old/", "\\old\\",
        "legacy", "backup", "previous", "prev ", "/prev/", "outdated", "deprecated"
    };

    private ModsFormatHelper() {}

    // =========================================================================
    // 1. RSC7 & Dual-Format GTA V Metadata Classification
    // =========================================================================

    public static boolean isRsc7Extension(String lower) {
        if (lower == null || lower.isEmpty()) return false;
        String s = lower.toLowerCase(Locale.ROOT);
        return s.endsWith(".yft") || s.endsWith(".ytd") || s.endsWith(".ydr") || s.endsWith(".ydd")
                || s.endsWith(".ybn") || s.endsWith(".ymap") || s.endsWith(".ytyp") || s.endsWith(".ymt")
                || s.endsWith(".ycd") || s.endsWith(".ypt") || s.endsWith(".ynv") || s.endsWith(".yvr")
                || s.endsWith(".ywr") || s.endsWith(".yld") || s.endsWith(".yed") || s.endsWith(".ymf")
                || s.endsWith(".ysc") || s.endsWith(".ynd") || s.endsWith(".yfd") || s.endsWith(".ypdb");
    }

    public static boolean isDualFormatMetaExtension(String lower) {
        if (lower == null || lower.isEmpty()) return false;
        String s = lower.toLowerCase(Locale.ROOT);
        return s.endsWith(".ymt") || s.endsWith(".ymf") || s.endsWith(".ymap") || s.endsWith(".ytyp");
    }

    public static boolean isPsoOrRbfMetadata(File file) {
        if (file == null || !file.isFile() || file.length() < 4L) return false;
        int want = (int) Math.min(256L, file.length());
        byte[] head = new byte[want];
        try (FileInputStream fis = new FileInputStream(file)) {
            int got = readFully(fis, head, 0, want);
            if (got < 4) return false;
            return isPsoOrRbfMetadataBytes(head, got);
        } catch (IOException e) {
            return false;
        }
    }

    public static boolean isPsoOrRbfMetadataBytes(byte[] buf, int len) {
        if (buf == null || len < 4) return false;
        int magic = readLeInt(buf, 0);
        if (magic == MAGIC_PSIN || magic == MAGIC_RBF0) return true;
        return isPlainXmlBytes(buf, len);
    }

    public static boolean isPlainXmlFile(File file) {
        if (file == null || !file.isFile() || file.length() < 4L) return false;
        int want = (int) Math.min(256L, file.length());
        byte[] head = new byte[want];
        try (FileInputStream fis = new FileInputStream(file)) {
            int got = readFully(fis, head, 0, want);
            if (got < 4) return false;
            return isPlainXmlBytes(head, got);
        } catch (IOException e) {
            return false;
        }
    }

    public static boolean isPlainXmlBytes(byte[] buf, int len) {
        if (buf == null || len < 3) return false;
        // UTF-16LE BOM (FF FE)
        if ((buf[0] & 0xFF) == 0xFF && (buf[1] & 0xFF) == 0xFE) {
            int i = 2;
            while (i + 1 < len && buf[i + 1] == 0 && isAsciiWs(buf[i])) i += 2;
            return i + 1 < len && buf[i] == '<' && buf[i + 1] == 0;
        }
        // UTF-16BE BOM (FE FF)
        if ((buf[0] & 0xFF) == 0xFE && (buf[1] & 0xFF) == 0xFF) {
            int i = 2;
            while (i + 1 < len && buf[i] == 0 && isAsciiWs(buf[i + 1])) i += 2;
            return i + 1 < len && buf[i] == 0 && buf[i + 1] == '<';
        }
        // Raw UTF-16LE / UTF-16BE without BOM
        if (buf[0] == '<' && buf[1] == 0) return true;
        if (buf[0] == 0 && buf[1] == '<') return true;
        // UTF-8 (with optional EF BB BF BOM)
        int i = 0;
        if (len >= 3 && (buf[0] & 0xFF) == 0xEF && (buf[1] & 0xFF) == 0xBB && (buf[2] & 0xFF) == 0xBF) {
            i = 3;
        }
        while (i < len && isAsciiWs(buf[i])) i++;
        return i < len && buf[i] == '<';
    }

    private static boolean isAsciiWs(byte b) {
        return b == ' ' || b == '\t' || b == '\r' || b == '\n';
    }

    /**
     * Replacement for ModsEngine.isPlausibleGtaDataFile: accepts UTF-8 XML/META, UTF-16 XML/META,
     * binary PSO/RBF0 .meta/.xml, plus valid .dat/.cfg/.ini/.nametable/.gxt2/.rel files.
     */
    public static boolean isPlausibleGtaDataFile(File file, String lowerName) {
        if (file == null || !file.isFile()) return false;
        long len = file.length();
        if (len <= 0L) return false;
        String lo = lowerName != null ? lowerName.toLowerCase(Locale.ROOT) : "";
        if (lo.endsWith(".gxt2") || lo.endsWith(".rel") || lo.endsWith(".nametable")
                || lo.endsWith(".cut") || lo.endsWith(".oac")) {
            return len >= 4L;
        }
        if (lo.endsWith(".meta") || lo.endsWith(".xml")) {
            if (isPsoOrRbfMetadata(file)) return true;
            // Fallback scan up to 4 KB for XML angle brackets (handles long leading comments / UTF-16)
            int want = (int) Math.min(4096L, len);
            byte[] buf = new byte[want];
            try (FileInputStream fis = new FileInputStream(file)) {
                int got = readFully(fis, buf, 0, want);
                if (got < 4) return false;
                if (isPsoOrRbfMetadataBytes(buf, got)) return true;
                String s;
                if ((buf[0] & 0xFF) == 0xFF && (buf[1] & 0xFF) == 0xFE) {
                    s = new String(buf, 2, (got - 2) & ~1, StandardCharsets.UTF_16LE);
                } else if ((buf[0] & 0xFF) == 0xFE && (buf[1] & 0xFF) == 0xFF) {
                    s = new String(buf, 2, (got - 2) & ~1, StandardCharsets.UTF_16BE);
                } else {
                    s = new String(buf, 0, got, StandardCharsets.UTF_8);
                }
                return s.indexOf('<') >= 0 && s.indexOf('>') >= 0;
            } catch (IOException e) {
                return false;
            }
        }
        // .dat / .cfg / .ini / other text data files: reject pure binary executables/archives
        int want = (int) Math.min(1024L, len);
        byte[] buf = new byte[want];
        try (FileInputStream fis = new FileInputStream(file)) {
            int got = readFully(fis, buf, 0, want);
            if (got <= 0) return false;
            if (got >= 4) {
                int m = readLeInt(buf, 0);
                if (m == MAGIC_RPF7 || m == MAGIC_RSC7 || m == 0x04034B50) return false;
            }
            return true;
        } catch (IOException e) {
            return false;
        }
    }

    /**
     * Reads Rsc7Header from a ModsRpf7.RpfEntryPatch regardless of whether the target RPF slot
     * was previously TYPE_RES or TYPE_BIN (fixes TYPE_RES <-> TYPE_BIN replacement in patchRpfEntries).
     */
    public static ModsRpf7.Rsc7Header tryReadRsc7HeaderFromPatch(ModsRpf7.RpfEntryPatch patch) {
        if (patch == null) return null;
        if (patch.file != null) {
            return ModsRpf7.tryReadRsc7Header(patch.file);
        }
        byte[] b = patch.bytes;
        if (b == null || b.length < 16) return null;
        if (readLeInt(b, 0) != MAGIC_RSC7) return null;
        int ver = readLeInt(b, 4);
        int sys = readLeInt(b, 8);
        int gfx = readLeInt(b, 12);
        if (sys == 0 && gfx == 0) return null;
        return new ModsRpf7.Rsc7Header(ver, sys, gfx);
    }

    /**
     * Returns true if a non-RSC7 patch payload is valid for the given target entry filename.
     * Rejects corrupt non-RSC7 .yft/.ytd/.ydd/.ydr, while accepting plain XML/PSO/RBF0 .ymt/.ymf/.ymap/.ytyp
     * and all normal binary/text files (.meta, .xml, .dat, .awc, .gxt2, .rel, etc.).
     */
    public static boolean canAcceptNonRsc7Patch(String lowerLeaf, ModsRpf7.RpfEntryPatch patch) {
        if (patch == null) return false;
        if (!isRsc7Extension(lowerLeaf)) return true;
        if (!isDualFormatMetaExtension(lowerLeaf)) return false;
        if (patch.file != null) return isPsoOrRbfMetadata(patch.file);
        return patch.bytes != null && isPsoOrRbfMetadataBytes(patch.bytes, Math.min(256, patch.bytes.length));
    }

    /**
     * Creates either a TYPE_RES (RSC7) or TYPE_BIN (plain XML / PSO / RBF0 dual-format metadata)
     * RPF7 Node for buildUniversalGtaDlcPack / buildProp3dDlcPack / buildYftDlcPack.
     */
    public static ModsRpf7.Node createStreamNodeForFile(File file, String relPath, String leafName) throws IOException {
        if (file == null || !file.isFile() || file.length() <= 0L) {
            throw new ModsRpf7.ArchiveException(relPath, "truncated or empty resource file");
        }
        long len = file.length();
        if (len > 0x7FFFFFFFL) {
            throw new ModsRpf7.ArchiveException(relPath, "resource exceeds 2 GB RPF7 entry limit");
        }
        ModsRpf7.Rsc7Header hdr = ModsRpf7.tryReadRsc7Header(file);
        if (hdr != null) {
            ModsRpf7.Node node = new ModsRpf7.Node(ModsRpf7.Node.TYPE_RES, leafName);
            node.externalFile = file;
            node.srcOnDiskLen = len;
            node.resSize24 = (len >= 0xFFFFFFL) ? 0xFFFFFF : (int) len;
            node.systemFlags = hdr.systemFlags;
            node.graphicsFlags = hdr.graphicsFlags;
            return node;
        }
        String leafLower = leafName != null ? leafName.toLowerCase(Locale.ROOT) : "";
        if (isDualFormatMetaExtension(leafLower) && isPsoOrRbfMetadata(file)) {
            ModsRpf7.Node node = new ModsRpf7.Node(ModsRpf7.Node.TYPE_BIN, leafName);
            node.uncompressedSize = (int) len;
            node.encryptionFlag = 0;
            if (len <= 8L * 1024L * 1024L) {
                byte[] plain = readFileBytes(file);
                byte[] def = rawDeflate(plain);
                if (def.length < plain.length && def.length <= 0xFFFFFF) {
                    node.memoryBytes = def;
                    node.compressedSize = def.length;
                    node.srcOnDiskLen = def.length;
                } else {
                    node.memoryBytes = plain;
                    node.compressedSize = 0;
                    node.srcOnDiskLen = plain.length;
                }
            } else {
                node.externalFile = file;
                node.compressedSize = 0;
                node.srcOnDiskLen = len;
            }
            return node;
        }
        throw new ModsRpf7.ArchiveException(relPath, "invalid RSC7 resource header (expected RSC7)");
    }

    /**
     * Validates a file destined for loose/OIV resource packing: accepts valid RSC7 OR valid
     * dual-format PSO/RBF0/plain-XML metadata (.ymt/.ymf/.ymap/.ytyp). Throws ArchiveException otherwise.
     */
    public static ModsRpf7.Rsc7Header validateResourceOrDualMeta(File file, String label) throws IOException {
        if (file == null || !file.isFile() || file.length() <= 0L) {
            throw new ModsRpf7.ArchiveException(label, "truncated or empty RSC7 resource");
        }
        ModsRpf7.Rsc7Header hdr = ModsRpf7.tryReadRsc7Header(file);
        if (hdr != null) {
            if (file.length() > 0x7FFFFFFFL) {
                throw new ModsRpf7.ArchiveException(label, "RSC7 resource exceeds 2 GB RPF7 entry limit");
            }
            return hdr;
        }
        String lo = label != null ? label.toLowerCase(Locale.ROOT) : "";
        if (isDualFormatMetaExtension(lo) && isPsoOrRbfMetadata(file)) {
            return null; // Valid non-RSC7 metadata (will be stored as TYPE_BIN)
        }
        throw new ModsRpf7.ArchiveException(label, "invalid RSC7 resource header (expected RSC7)");
    }

    // =========================================================================
    // 2. OIV Path Normalization, Target Resolution, update2.rpf Mirroring & Multi-OIV
    // =========================================================================

    public static String adaptOivGamePath(String rawPath) {
        if (rawPath == null) return "";
        String p = rawPath.replace('\\', '/').trim();
        while (p.startsWith("/")) p = p.substring(1);
        while (p.startsWith("./")) p = p.substring(2);
        while (p.contains("//")) p = p.replace("//", "/");
        if (p.endsWith("/") && p.length() > 1) p = p.substring(0, p.length() - 1);
        // Strip leading "mods/" prefix (OpenIV PC mods folder convention)
        if (p.toLowerCase(Locale.ROOT).startsWith("mods/")) {
            p = p.substring(5);
            while (p.startsWith("/")) p = p.substring(1);
        }
        // Rewrite PC base archives x64a.rpf..x64w.rpf -> androida.rpf..androidw.rpf
        Matcher bm = X64_BASE_RPF.matcher(p);
        if (bm.matches()) {
            return "android" + bm.group(1).toLowerCase(Locale.ROOT) + ".rpf";
        }
        // Rewrite any /x64/ or leading x64/ segment to android (case-insensitive)
        p = X64_DIR_SEG.matcher(p).replaceAll("$1android");
        return p;
    }

    private static String normalizeOivRelPath(String raw) {
        if (raw == null) return "";
        String p = raw.replace('\\', '/').trim();
        while (p.contains("//")) p = p.replace("//", "/");
        while (p.contains("/./")) p = p.replace("/./", "/");
        while (p.startsWith("/") || p.startsWith("./")) {
            if (p.startsWith("/")) p = p.substring(1);
            else p = p.substring(2);
        }
        while (p.endsWith("/")) {
            p = p.substring(0, p.length() - 1);
        }
        return ".".equals(p) ? "" : p;
    }

    /**
     * Joins an enclosing OpenIV &lt;folder path="..."&gt; prefix with a child &lt;archive&gt;/&lt;add&gt;/
     * &lt;xml&gt;/&lt;text&gt;/&lt;folder&gt;/&lt;delete&gt; path without duplicating an already-prefixed path.
     */
    public static String joinOivFolderPath(String folderPrefix, String childPath) {
        String pre = normalizeOivRelPath(folderPrefix);
        String ch = normalizeOivRelPath(childPath);
        if (pre.isEmpty()) return ch;
        if (ch.isEmpty()) return pre;
        String preLo = pre.toLowerCase(Locale.ROOT);
        String chLo = ch.toLowerCase(Locale.ROOT);
        if (chLo.equals(preLo) || chLo.startsWith(preLo + "/")) {
            return ch;
        }
        String adaptPreLo = adaptOivGamePath(pre).toLowerCase(Locale.ROOT);
        String adaptChLo = adaptOivGamePath(ch).toLowerCase(Locale.ROOT);
        if (!adaptPreLo.isEmpty()
                && (adaptChLo.equals(adaptPreLo) || adaptChLo.startsWith(adaptPreLo + "/"))) {
            return ch;
        }
        return pre + "/" + ch;
    }

    private static boolean hasUnsafePathTraversal(String normPath) {
        if (normPath == null || normPath.isEmpty()) return true;
        String[] segs = normPath.split("/");
        for (String seg : segs) {
            if ("..".equals(seg)) return true;
        }
        return false;
    }

    private static boolean isProtectedStockGamePath(String adaptedPath) {
        if (adaptedPath == null || adaptedPath.isEmpty()) return true;
        String lo = adaptedPath.toLowerCase(Locale.ROOT);
        if ("update".equals(lo)
                || "update/update.rpf".equals(lo)
                || "update/update2.rpf".equals(lo)
                || "update/android".equals(lo)
                || "update/android/dlcpacks".equals(lo)
                || "update/x64".equals(lo)
                || "update/x64/dlcpacks".equals(lo)
                || "common.rpf".equals(lo)
                || "android".equals(lo)
                || "x64".equals(lo)
                || "mods".equals(lo)) {
            return true;
        }
        if (lo.matches("^(?:android|x64)[a-w]\\.rpf$")) return true;
        if (lo.startsWith("android/audio") || lo.startsWith("x64/audio")) return true;
        return false;
    }

    private static boolean deleteRecursivelySafe(File root, File target) {
        if (root == null || target == null || !target.exists()) return false;
        String rootCanon = canonicalPathOf(root);
        String targetCanon = canonicalPathOf(target);
        if (rootCanon.isEmpty() || targetCanon.isEmpty()) return false;
        String rootPrefix = rootCanon.endsWith(File.separator) ? rootCanon : (rootCanon + File.separator);
        if (!targetCanon.startsWith(rootPrefix) || targetCanon.equals(rootCanon)) {
            return false;
        }
        if (target.isDirectory()) {
            File[] kids = target.listFiles();
            if (kids != null) {
                for (File k : kids) {
                    if (k != null) {
                        deleteRecursivelySafe(root, k);
                    }
                }
            }
        }
        return target.delete();
    }

    /**
     * Handles an OpenIV assembly.xml &lt;delete&gt; directive cleanly:
     *   - Supports both attribute form (&lt;delete path="..."/&gt;) and text-content form (&lt;delete&gt;...&lt;/delete&gt;),
     *     prepending any enclosing &lt;folder path="..."&gt; prefix.
     *   - Inside an &lt;archive&gt;: cancels any matching pending patch in this OIV and logs explicitly
     *     whether the target was cancelled, missing, or unsupported for in-place RPF7 deletion.
     *   - Outside an &lt;archive&gt;: removes any staged file/DLC entry, deletes existing non-stock mod files
     *     inside gameDir (refusing protected stock game files & path traversal), and always logs explicitly.
     */
    public static void handleOivDeleteDirective(
            Element elem,
            List<String> archiveStack,
            String folderPrefix,
            File gameDir,
            Map<String, File> stagedFiles,
            List<String> dlcPackNames,
            Map<String, Map<String, ModsRpf7.RpfEntryPatch>> rpfPatches,
            Map<String, byte[]> updateRpfPatches,
            List<String> skippedWarnings,
            ModsOiv.ResolvedTargetRpf resolvedArchive,
            Context ctx,
            File libOverride) {
        if (elem == null) return;
        String rawTarget = elem.getAttribute("path");
        if (rawTarget == null || rawTarget.trim().isEmpty()) {
            rawTarget = elem.getAttribute("source");
        }
        if (rawTarget == null || rawTarget.trim().isEmpty()) {
            rawTarget = elem.getTextContent();
        }
        if (rawTarget == null || rawTarget.trim().isEmpty()) {
            if (skippedWarnings != null) {
                skippedWarnings.add("OIV <delete> directive has empty path (skipped)");
            }
            return;
        }

        String rel = joinOivFolderPath(folderPrefix, rawTarget);
        if (hasUnsafePathTraversal(rel)) {
            if (skippedWarnings != null) {
                skippedWarnings.add("OIV <delete> rejected unsafe path: " + rel);
            }
            return;
        }
        String adapted = adaptOivGamePath(rel);

        if (archiveStack != null && !archiveStack.isEmpty()) {
            String archLabel = (resolvedArchive != null && resolvedArchive.relPath != null && !resolvedArchive.relPath.isEmpty())
                    ? resolvedArchive.relPath
                    : archiveStack.get(archiveStack.size() - 1);
            boolean removedPending = false;
            if (rpfPatches != null) {
                for (Map.Entry<String, Map<String, ModsRpf7.RpfEntryPatch>> archEntry : rpfPatches.entrySet()) {
                    if (archEntry.getKey() != null && archEntry.getKey().equalsIgnoreCase(archLabel)) {
                        Map<String, ModsRpf7.RpfEntryPatch> inner = archEntry.getValue();
                        if (inner != null) {
                            List<String> toRemove = new ArrayList<>();
                            for (String k : inner.keySet()) {
                                if (k != null && (k.equalsIgnoreCase(adapted) || k.equalsIgnoreCase(rel))) {
                                    toRemove.add(k);
                                }
                            }
                            for (String k : toRemove) {
                                inner.remove(k);
                                removedPending = true;
                            }
                        }
                    }
                }
            }
            if (updateRpfPatches != null && "update/update.rpf".equalsIgnoreCase(archLabel)) {
                List<String> toRemove = new ArrayList<>();
                for (String k : updateRpfPatches.keySet()) {
                    if (k != null && (k.equalsIgnoreCase(adapted) || k.equalsIgnoreCase(rel))) {
                        toRemove.add(k);
                    }
                }
                for (String k : toRemove) {
                    updateRpfPatches.remove(k);
                    removedPending = true;
                }
            }
            if (removedPending) {
                if (skippedWarnings != null) {
                    skippedWarnings.add("OIV <delete> removed pending patch '" + adapted + "' in " + archLabel);
                }
                return;
            }
            String existingEntry = null;
            if (resolvedArchive != null && resolvedArchive.file != null && resolvedArchive.file.isFile()) {
                try {
                    existingEntry = findPathInRpfFlex(ctx, libOverride, resolvedArchive.file, adapted);
                } catch (Throwable ignored) {}
            }
            if (skippedWarnings != null) {
                if (existingEntry != null) {
                    skippedWarnings.add("OIV <delete> inside archive '" + archLabel
                            + "' is not supported for in-place RPF7 patching (skipped): " + existingEntry);
                } else {
                    skippedWarnings.add("OIV <delete> target not found in '" + archLabel
                            + "' (skipped): " + adapted);
                }
            }
            return;
        }

        // Top-level / <folder> filesystem <delete>
        boolean removedStaged = false;
        if (stagedFiles != null) {
            List<String> toRemove = new ArrayList<>();
            for (String k : stagedFiles.keySet()) {
                if (k != null && (k.equalsIgnoreCase(adapted) || k.equalsIgnoreCase(rel))) {
                    toRemove.add(k);
                }
            }
            for (String k : toRemove) {
                stagedFiles.remove(k);
                removedStaged = true;
            }
        }
        String adaptedLo = adapted.toLowerCase(Locale.ROOT);
        if (dlcPackNames != null && adaptedLo.startsWith("update/android/dlcpacks/")) {
            String rest = adaptedLo.substring("update/android/dlcpacks/".length());
            int slash = rest.indexOf('/');
            String packName = (slash > 0) ? rest.substring(0, slash) : rest;
            if (!packName.isEmpty()) {
                for (int i = dlcPackNames.size() - 1; i >= 0; i--) {
                    String p = dlcPackNames.get(i);
                    if (p != null && p.equalsIgnoreCase(packName)) {
                        dlcPackNames.remove(i);
                    }
                }
            }
        }

        if (isProtectedStockGamePath(adapted)) {
            if (skippedWarnings != null) {
                skippedWarnings.add("OIV <delete> skipped protected stock path: " + adapted);
            }
            return;
        }

        File target = (gameDir != null) ? findFileCaseInsensitive(gameDir, adapted) : null;
        if (target == null && gameDir != null && !rel.equalsIgnoreCase(adapted)) {
            target = findFileCaseInsensitive(gameDir, rel);
        }
        if (target == null || !target.exists()) {
            if (skippedWarnings != null) {
                if (removedStaged) {
                    skippedWarnings.add("OIV <delete> removed staged file: " + adapted);
                } else {
                    skippedWarnings.add("OIV <delete> target not found (skipped): " + adapted);
                }
            }
            return;
        }

        boolean ok;
        if (target.isDirectory()) {
            // Only remove leaf/mod subdirectories (never top-level single-segment folders)
            int segCount = adapted.split("/").length;
            if (segCount < 2) {
                if (skippedWarnings != null) {
                    skippedWarnings.add("OIV <delete> skipped top-level directory: " + adapted);
                }
                return;
            }
            ok = deleteRecursivelySafe(gameDir, target);
        } else {
            ok = deleteRecursivelySafe(gameDir, target);
        }
        if (skippedWarnings != null) {
            if (ok) {
                skippedWarnings.add("OIV <delete> removed: " + adapted);
            } else {
                skippedWarnings.add("OIV <delete> failed to remove: " + adapted);
            }
        }
    }

    public static ModsOiv.ResolvedTargetRpf resolveDirectPatchTarget(File gameDir, String rawArchPath) {
        if (gameDir == null || rawArchPath == null || rawArchPath.trim().isEmpty()) return null;
        String adapted = adaptOivGamePath(rawArchPath);
        if (adapted.isEmpty()) return null;
        String lower = adapted.toLowerCase(Locale.ROOT);

        boolean allowed = "update/update.rpf".equals(lower)
                || "update/update2.rpf".equals(lower)
                || "common.rpf".equals(lower)
                || lower.startsWith("android/audio/")
                || lower.startsWith("x64/audio/")
                || lower.startsWith("update/android/dlcpacks/")
                || lower.startsWith("update/x64/dlcpacks/")
                || lower.matches("^(?:android|x64)[a-w]\\.rpf$");
        if (!allowed) return null;

        File exact = findFileCaseInsensitive(gameDir, adapted);
        if (exact != null && exact.isFile()) {
            return new ModsOiv.ResolvedTargetRpf(relPathUnder(gameDir, exact, adapted), exact);
        }
        // Fallback between android[a-w].rpf and x64[a-w].rpf (some data sets keep x64 names)
        if (lower.matches("^android[a-w]\\.rpf$")) {
            String alt = "x64" + lower.substring(7);
            File altFile = findFileCaseInsensitive(gameDir, alt);
            if (altFile != null && altFile.isFile()) {
                return new ModsOiv.ResolvedTargetRpf(relPathUnder(gameDir, altFile, alt), altFile);
            }
        }
        // Fallback between android/audio/ and x64/audio/
        if (lower.startsWith("android/audio/")) {
            String alt = "x64/audio/" + adapted.substring("android/audio/".length());
            File altFile = findFileCaseInsensitive(gameDir, alt);
            if (altFile != null && altFile.isFile()) {
                return new ModsOiv.ResolvedTargetRpf(relPathUnder(gameDir, altFile, alt), altFile);
            }
        } else if (lower.startsWith("x64/audio/")) {
            String alt = "android/audio/" + adapted.substring("x64/audio/".length());
            File altFile = findFileCaseInsensitive(gameDir, alt);
            if (altFile != null && altFile.isFile()) {
                return new ModsOiv.ResolvedTargetRpf(relPathUnder(gameDir, altFile, alt), altFile);
            }
        }
        // Fallback between update/android/dlcpacks and update/x64/dlcpacks
        if (lower.startsWith("update/android/dlcpacks/")) {
            String alt = "update/x64/dlcpacks/" + adapted.substring("update/android/dlcpacks/".length());
            File altFile = findFileCaseInsensitive(gameDir, alt);
            if (altFile != null && altFile.isFile()) {
                return new ModsOiv.ResolvedTargetRpf(relPathUnder(gameDir, altFile, alt), altFile);
            }
        }
        return null;
    }

    /**
     * Searches update/update2.rpf, update/update.rpf, common.rpf, androida.rpf, x64a.rpf, AND
     * dynamically discovered android/audio/sfx/*.rpf + x64/audio/sfx/*.rpf archives (using the
     * import-scoped LRU TOC cache with android/x64 flex!) for a matching patchable entry.
     * Returns String[]{ rpfRelPath, entryPath } or null.
     */
    public static String[] findPatchableRpfAndEntry(Context ctx, File gameDir, String rawRelPath) {
        if (ctx == null) ctx = sCachedAppContext;
        if (gameDir == null || rawRelPath == null || rawRelPath.trim().isEmpty()) return null;
        String clean = adaptOivGamePath(rawRelPath);
        if (clean.isEmpty()) return null;

        List<String> queries = new ArrayList<>(6);
        queries.add(clean);
        String lo = clean.toLowerCase(Locale.ROOT);
        if (lo.startsWith("common/")) queries.add(clean.substring(7));
        if (lo.startsWith("android/")) queries.add(clean.substring(8));
        if (!lo.startsWith("common/") && !lo.startsWith("android/")) {
            queries.add("common/" + clean);
            queries.add("android/" + clean);
        }

        boolean audioHint = lo.endsWith(".awc") || lo.endsWith(".oac") || lo.endsWith(".rel")
                || lo.endsWith(".nametable") || lo.contains("audio/") || lo.contains("sfx/");

        List<File> rpfFiles = new ArrayList<>(12);
        Set<String> seenCanon = new LinkedHashSet<>();

        // If audio-hinted, check explicit audio/sfx/<rpf> first, then dynamic sfx/*.rpf
        if (audioHint) {
            collectAudioSfxRpfs(gameDir, clean, rpfFiles, seenCanon);
        }

        String[] baseCandidates = { "update/update2.rpf", "update/update.rpf", "common.rpf", "androida.rpf", "x64a.rpf" };
        for (String rpfRel : baseCandidates) {
            File f = findFileCaseInsensitive(gameDir, rpfRel);
            if (f != null && f.isFile() && seenCanon.add(canonicalPathOf(f))) {
                rpfFiles.add(f);
            }
        }

        // For non-audio .dat/.xml/.meta that might live in audio sfx RPFs, check sfx RPFs as fallback
        if (!audioHint && (lo.endsWith(".dat") || lo.endsWith(".dat54") || lo.endsWith(".dat151"))) {
            collectAudioSfxRpfs(gameDir, clean, rpfFiles, seenCanon);
        }

        for (File rpfFile : rpfFiles) {
            for (String q : queries) {
                String hit = findPathInRpfFlex(ctx, null, rpfFile, q);
                if (hit != null && !hit.isEmpty() && !"common/data/dlclist.xml".equalsIgnoreCase(hit)) {
                    return new String[]{ relPathUnder(gameDir, rpfFile, rpfFile.getName()), hit };
                }
            }
        }
        return null;
    }

    private static void collectAudioSfxRpfs(File gameDir, String hintPath, List<File> out, Set<String> seenCanon) {
        String hintLower = hintPath != null ? hintPath.toLowerCase(Locale.ROOT) : "";
        String[] sfxDirs = { "android/audio/sfx", "x64/audio/sfx" };
        List<File> prioritized = new ArrayList<>();
        List<File> others = new ArrayList<>();
        for (String relDir : sfxDirs) {
            File dir = findFileCaseInsensitive(gameDir, relDir);
            if (dir == null || !dir.isDirectory()) continue;
            File[] kids = dir.listFiles();
            if (kids == null) continue;
            Arrays.sort(kids, new Comparator<File>() {
                @Override
                public int compare(File a, File b) {
                    return a.getName().compareToIgnoreCase(b.getName());
                }
            });
            for (File f : kids) {
                if (f == null || !f.isFile()) continue;
                String fn = f.getName().toLowerCase(Locale.ROOT);
                if (!fn.endsWith(".rpf")) continue;
                if (!seenCanon.add(canonicalPathOf(f))) continue;
                String stem = fn.substring(0, fn.length() - 4);
                if ((!stem.isEmpty() && hintLower.contains(stem))
                        || "resident.rpf".equals(fn) || "weapons_player.rpf".equals(fn)) {
                    prioritized.add(f);
                } else {
                    others.add(f);
                }
            }
        }
        out.addAll(prioritized);
        out.addAll(others);
    }

    /**
     * Flexible entry lookup inside a single RPF7 archive using the import-scoped in-memory TOC LRU
     * cache: searches exact query + android/x64 variants against the SAME parsed TOC with zero
     * redundant file opens or TFIT2 decryptions.
     */
    public static String findPathInRpfFlex(Context ctx, File libOverride, File rpfFile, String query) {
        return findPathInRpfFlex(ctx, libOverride, rpfFile, query, true);
    }

    public static String findPathInRpfFlex(Context ctx, File libOverride, File rpfFile, String query,
                                           boolean allowResources) {
        if (ctx == null) ctx = sCachedAppContext;
        if (rpfFile == null || query == null || query.trim().isEmpty()) return null;

        CachedRpfToc toc = getOrReadRpfToc(ctx, libOverride, rpfFile);
        if (toc != null) {
            return findPathInCachedTocFlex(toc, query, allowResources);
        }

        // Fallback if RPF could not be cached (e.g. external stub/mock in unit tests)
        String hit = ModsRpf7.findPathInRpf(ctx, libOverride, rpfFile, query, allowResources);
        if (hit != null) return hit;
        String lo = query.toLowerCase(Locale.ROOT);
        if (lo.startsWith("android/")) {
            hit = ModsRpf7.findPathInRpf(ctx, libOverride, rpfFile, "x64/" + query.substring(8), allowResources);
            if (hit != null) return hit;
        } else if (lo.startsWith("x64/")) {
            hit = ModsRpf7.findPathInRpf(ctx, libOverride, rpfFile, "android/" + query.substring(4), allowResources);
            if (hit != null) return hit;
        }
        if (lo.contains("/android/")) {
            hit = ModsRpf7.findPathInRpf(ctx, libOverride, rpfFile, query.replace("/android/", "/x64/"), allowResources);
            if (hit != null) return hit;
        } else if (lo.contains("/x64/")) {
            hit = ModsRpf7.findPathInRpf(ctx, libOverride, rpfFile, query.replace("/x64/", "/android/"), allowResources);
            if (hit != null) return hit;
        }
        return null;
    }

    private static CachedRpfToc getOrReadRpfToc(Context ctx, File libOverride, File rpfFile) {
        if (rpfFile == null || !rpfFile.isFile()) return null;
        long fileLen = rpfFile.length();
        if (fileLen < 32L) return null;
        String key = canonicalPathOf(rpfFile) + "|" + fileLen + "|" + rpfFile.lastModified();
        synchronized (sRpfTocCache) {
            CachedRpfToc hit = sRpfTocCache.get(key);
            if (hit != null) return hit;
        }

        try (RandomAccessFile raf = new RandomAccessFile(rpfFile, "r")) {
            byte[] hdr = new byte[16];
            if (readFullyRaf(raf, hdr, 0, 16) < 16) return null;
            int magic = readLeInt(hdr, 0);
            int entryCount = readLeInt(hdr, 4);
            int namesLen = readLeInt(hdr, 8);
            int enc = readLeInt(hdr, 12);
            if (magic != MAGIC_RPF7 || entryCount < 1 || entryCount > 200000
                    || namesLen < 1 || namesLen > 0x2000000) {
                return null;
            }
            long tableBytesLong = entryCount * 16L;
            if (16L + tableBytesLong + namesLen > fileLen) return null;
            int tableLen = (int) tableBytesLong;

            boolean isOpen = (enc == ENC_OPEN || enc == 0 || enc == ENC_NONE2);
            if (!isOpen && enc != ENC_NG && enc != ENC_AES) {
                return null;
            }

            byte[] table = new byte[tableLen];
            byte[] names = new byte[namesLen];
            if (readFullyRaf(raf, table, 0, tableLen) < tableLen) return null;
            if (readFullyRaf(raf, names, 0, namesLen) < namesLen) return null;

            if (enc == ENC_NG) {
                byte[] tfit2 = null;
                if (libOverride != null && libOverride.isFile()) {
                    tfit2 = Rpf7Tfit2Loader.readFromFile(libOverride);
                }
                if (tfit2 == null && ctx != null) {
                    tfit2 = loadTfit2BlobDual(ctx);
                }
                if (tfit2 == null) {
                    tfit2 = getCachedTfit2Blob();
                }
                if (tfit2 == null) return null;
                String rpfName = rpfFile.getName();
                int rpfLenInt = (int) fileLen;
                ModsRpf7.decryptNgInPlace(table, tableLen, rpfName, rpfLenInt, tfit2);
                ModsRpf7.decryptNgInPlace(names, namesLen, rpfName, rpfLenInt, tfit2);
                if (readLeInt(table, 4) != DIR_IDENT) return null;
            } else if (enc == ENC_AES) {
                byte[] aesKey = getCachedAesKey(ctx);
                if (aesKey == null) return null;
                if (!Rpf7Tfit2Loader.decryptAes256EcbInPlace(table, 0, tableLen, aesKey)
                        || !Rpf7Tfit2Loader.decryptAes256EcbInPlace(names, 0, namesLen, aesKey)) {
                    return null;
                }
                if (readLeInt(table, 4) != DIR_IDENT) return null;
            }

            int shift = 0;
            while ((namesLen >>> shift) > 0x10000 && shift < 8) {
                shift++;
            }
            CachedRpfToc toc = new CachedRpfToc(entryCount, namesLen, shift, table, names);
            synchronized (sRpfTocCache) {
                sRpfTocCache.put(key, toc);
            }
            return toc;
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static String findPathInCachedTocFlex(CachedRpfToc toc, String rawQuery, boolean allowResources) {
        String q = rawQuery.trim().replace('\\', '/');
        while (q.startsWith("/")) q = q.substring(1);
        while (q.startsWith("./")) q = q.substring(2);
        if (q.isEmpty()) return null;

        // Build exact-path candidates preserving caller's x64/android AND testing alternate prefix
        LinkedHashSet<String> candidates = new LinkedHashSet<>(4);
        candidates.add(q);
        String lo = q.toLowerCase(Locale.ROOT);
        if (lo.startsWith("android/")) {
            candidates.add("x64/" + q.substring(8));
        } else if (lo.startsWith("x64/")) {
            candidates.add("android/" + q.substring(4));
        }
        if (lo.contains("/android/")) {
            candidates.add(Pattern.compile("(?i)/android/").matcher(q).replaceAll("/x64/"));
        }
        if (lo.contains("/x64/")) {
            candidates.add(Pattern.compile("(?i)/x64/").matcher(q).replaceAll("/android/"));
        }

        // Pass 1: exact path lookup in cached TOC (handles BOTH android/ and x64/ directly)
        for (String cand : candidates) {
            if (cand.indexOf('/') >= 0) {
                String[] segs = cand.split("/");
                StringBuilder exactPath = new StringBuilder(cand.length());
                int idx = findEntryPathIndexInToc(toc, 0, segs, 0, exactPath);
                if (idx >= 0) {
                    int w1 = readLeInt(toc.table, idx * 16 + 4);
                    boolean isDir = (w1 == DIR_IDENT);
                    boolean isRes = (w1 & 0x80000000) != 0;
                    if (!isDir && (allowResources || !isRes)) {
                        return exactPath.toString();
                    }
                }
            }
        }

        // Pass 2: leaf-name match across cached TOC (matches ModsRpf7.findPathInRpf preference order)
        int lastSlash = lo.lastIndexOf('/');
        String targetLeaf = (lastSlash >= 0) ? lo.substring(lastSlash + 1) : lo;
        if (targetLeaf.isEmpty()) return null;

        List<String> matches = new ArrayList<>(4);
        collectMatchingPathsInToc(toc, 0, "", targetLeaf, allowResources, matches, 0);
        if (matches.isEmpty()) return null;

        String best = matches.get(0);
        for (int i = 1; i < matches.size(); i++) {
            String cur = matches.get(i);
            boolean bestCommon = best.toLowerCase(Locale.ROOT).startsWith("common/data/");
            boolean curCommon = cur.toLowerCase(Locale.ROOT).startsWith("common/data/");
            if (curCommon && !bestCommon) {
                best = cur;
            } else if (curCommon == bestCommon && cur.length() < best.length()) {
                best = cur;
            }
        }
        return best;
    }

    private static int findEntryPathIndexInToc(CachedRpfToc toc, int dirIdx, String[] segs, int segPos,
                                               StringBuilder outPath) {
        if (dirIdx < 0 || dirIdx >= toc.entryCount || segPos >= segs.length || segPos > 32) return -1;
        int off = dirIdx * 16;
        int w1 = readLeInt(toc.table, off + 4);
        if (((w1 >>> 8) & 0x7FFFFF) != 0x7FFFFF) return -1;
        int firstChild = readLeInt(toc.table, off + 8);
        int childCount = readLeInt(toc.table, off + 12);
        String want = segs[segPos];
        for (int i = 0; i < childCount; i++) {
            int childIdx = firstChild + i;
            if (childIdx < 0 || childIdx >= toc.entryCount) break;
            int cw0 = readLeInt(toc.table, childIdx * 16);
            int nameOff = (cw0 & 0xFFFF) << toc.nameShift;
            String name = readAsciiCString(toc.names, nameOff);
            if (name.equalsIgnoreCase(want)) {
                int prevLen = outPath.length();
                if (prevLen > 0) outPath.append('/');
                outPath.append(name);
                if (segPos == segs.length - 1) {
                    return childIdx;
                }
                int sub = findEntryPathIndexInToc(toc, childIdx, segs, segPos + 1, outPath);
                if (sub >= 0) return sub;
                outPath.setLength(prevLen);
                return -1;
            }
        }
        return -1;
    }

    private static void collectMatchingPathsInToc(CachedRpfToc toc, int dirIdx, String prefix,
                                                  String targetLeafLower, boolean allowResources,
                                                  List<String> out, int depth) {
        if (dirIdx < 0 || dirIdx >= toc.entryCount || depth > 32) return;
        int off = dirIdx * 16;
        int w1 = readLeInt(toc.table, off + 4);
        if (w1 != DIR_IDENT) return;
        int firstChild = readLeInt(toc.table, off + 8);
        int childCount = readLeInt(toc.table, off + 12);
        for (int i = 0; i < childCount; i++) {
            int childIdx = firstChild + i;
            if (childIdx <= 0 || childIdx >= toc.entryCount) break;
            int cOff = childIdx * 16;
            int cw0 = readLeInt(toc.table, cOff);
            int cw1 = readLeInt(toc.table, cOff + 4);
            String name = readAsciiCString(toc.names, (cw0 & 0xFFFF) << toc.nameShift);
            String full = prefix.isEmpty() ? name : (prefix + "/" + name);
            if (cw1 == DIR_IDENT) {
                collectMatchingPathsInToc(toc, childIdx, full, targetLeafLower, allowResources, out, depth + 1);
            } else {
                boolean isRes = (cw1 & 0x80000000) != 0;
                if ((allowResources || !isRes) && name.equalsIgnoreCase(targetLeafLower)) {
                    out.add(full);
                }
            }
        }
    }

    private static String readAsciiCString(byte[] buf, int off) {
        if (buf == null || off < 0 || off >= buf.length) return "";
        int end = off;
        while (end < buf.length && buf[end] != 0) end++;
        return new String(buf, off, end - off, StandardCharsets.US_ASCII);
    }

    /**
     * Compatibility wrapper returning just the entry path inside update/update.rpf (with allowResources=true).
     */
    public static String findPatchableUpdateRpfEntry(Context ctx, File gameDir, String rawRelPath) {
        if (ctx == null) ctx = sCachedAppContext;
        if (gameDir == null || rawRelPath == null) return null;
        File upd = findFileCaseInsensitive(gameDir, "update/update.rpf");
        if (upd == null || !upd.isFile()) return null;
        String clean = adaptOivGamePath(rawRelPath);
        if (clean.isEmpty()) return null;
        String hit = findPathInRpfFlex(ctx, null, upd, clean);
        if (hit == null) {
            String lo = clean.toLowerCase(Locale.ROOT);
            if (lo.startsWith("common/")) {
                hit = findPathInRpfFlex(ctx, null, upd, clean.substring(7));
            } else if (lo.startsWith("android/")) {
                hit = findPathInRpfFlex(ctx, null, upd, clean.substring(8));
            }
        }
        if (hit != null && "common/data/dlclist.xml".equalsIgnoreCase(hit)) return null;
        return hit;
    }

    /**
     * When a mod patches entries in update/update.rpf and update/update2.rpf ALSO contains the
     * exact same path (common on GTA V 1.73.0), mirrors the patch into update/update2.rpf so
     * stock update2.rpf never silently shadows the mod.
     */
    public static void mirrorUpdate2Patches(Context ctx, File gameDir,
                                            Map<String, Map<String, ModsRpf7.RpfEntryPatch>> rpfPatches) {
        if (ctx == null) ctx = sCachedAppContext;
        if (gameDir == null || rpfPatches == null || rpfPatches.isEmpty()) return;

        // Case-insensitive lookup for update/update.rpf and update/update2.rpf
        Map<String, ModsRpf7.RpfEntryPatch> upd1 = null;
        Map<String, ModsRpf7.RpfEntryPatch> upd2 = null;
        String upd2ExistingKey = null;
        for (Map.Entry<String, Map<String, ModsRpf7.RpfEntryPatch>> me : rpfPatches.entrySet()) {
            String k = me.getKey();
            if (k == null) continue;
            String normK = k.replace('\\', '/').toLowerCase(Locale.ROOT);
            while (normK.startsWith("/")) normK = normK.substring(1);
            if ("update/update.rpf".equals(normK)) {
                upd1 = me.getValue();
            } else if ("update/update2.rpf".equals(normK)) {
                upd2 = me.getValue();
                upd2ExistingKey = k;
            }
        }
        if (upd1 == null || upd1.isEmpty()) return;
        File upd2File = findFileCaseInsensitive(gameDir, "update/update2.rpf");
        if (upd2File == null || !upd2File.isFile()) return;

        String upd2Key = (upd2ExistingKey != null)
                ? upd2ExistingKey
                : relPathUnder(gameDir, upd2File, "update/update2.rpf");
        Set<String> upd2KeysLower = new HashSet<>();
        if (upd2 != null) {
            for (String ek : upd2.keySet()) {
                if (ek != null) upd2KeysLower.add(ek.replace('\\', '/').toLowerCase(Locale.ROOT));
            }
        }
        for (Map.Entry<String, ModsRpf7.RpfEntryPatch> e : new ArrayList<>(upd1.entrySet())) {
            String entryPath = e.getKey();
            if (entryPath == null) continue;
            String entryLower = entryPath.replace('\\', '/').toLowerCase(Locale.ROOT);
            if (entryLower.endsWith("dlclist.xml")) continue;
            if (upd2KeysLower.contains(entryLower)) continue;
            String hit = findPathInRpfFlex(ctx, null, upd2File, entryPath);
            if (hit != null && !hit.isEmpty()) {
                String hitLower = hit.replace('\\', '/').toLowerCase(Locale.ROOT);
                if (upd2KeysLower.contains(hitLower)) continue;
                if (upd2 == null) {
                    upd2 = new LinkedHashMap<>();
                    rpfPatches.put(upd2Key, upd2);
                }
                upd2.put(hit, e.getValue());
                upd2KeysLower.add(hitLower);
            }
        }
    }

    /**
     * Unlocks an NG-encrypted (0x0FEFFFFF) RPF7 header + entry table + name table in-place to
     * OPEN (0x4E45504F) while preserving every entry's original w3 encryption flag, so
     * ModsRpf7.patchUpdateRpfDlcList() can patch common/data/dlclist.xml on stock or OpenIV
     * NG-encrypted update.rpf files.
     *
     * Verifies the decrypted root directory marker (0x7FFFFF00) BEFORE writing a single byte.
     * On success, leaves raf positioned at byte offset 16 (start of entry table).
     */
    public static boolean unlockNgRpfHeaderInPlace(
            Context ctx, File libOverride, File rpfFile, RandomAccessFile raf) throws IOException {
        if (ctx != null) setAppContext(ctx);
        if (raf == null) return false;

        byte[] tfit2 = null;
        if (libOverride != null && libOverride.isFile()) {
            tfit2 = Rpf7Tfit2Loader.readFromFile(libOverride);
        }
        if (tfit2 == null && ctx != null) {
            tfit2 = loadTfit2BlobDual(ctx);
        }
        if (tfit2 == null) {
            tfit2 = getCachedTfit2Blob();
        }
        if (tfit2 == null) return false;

        long fileLen = raf.length();
        if (fileLen < 32L || fileLen > 0xFFFFFFFFL) return false;

        byte[] hdr = new byte[16];
        raf.seek(0L);
        if (readFullyRaf(raf, hdr, 0, 16) < 16) return false;

        int magic = readLeInt(hdr, 0);
        int entryCount = readLeInt(hdr, 4);
        int namesLen = readLeInt(hdr, 8);
        int enc = readLeInt(hdr, 12);
        if (magic != MAGIC_RPF7 || enc != ENC_NG) return false;
        if (entryCount < 1 || entryCount > 200000 || namesLen < 0 || namesLen > 0x2000000) {
            return false;
        }
        long tableBytesLong = entryCount * 16L;
        if (16L + tableBytesLong + namesLen > fileLen) return false;

        int tableLen = (int) tableBytesLong;
        byte[] table = new byte[tableLen];
        byte[] names = new byte[namesLen];
        if (readFullyRaf(raf, table, 0, tableLen) < tableLen) return false;
        if (namesLen > 0 && readFullyRaf(raf, names, 0, namesLen) < namesLen) return false;

        String rpfName = (rpfFile != null && rpfFile.getName() != null && !rpfFile.getName().isEmpty())
                ? rpfFile.getName() : "update.rpf";
        int rpfLenInt = (int) fileLen;

        ModsRpf7.decryptNgInPlace(table, tableLen, rpfName, rpfLenInt, tfit2);
        if (namesLen > 0) {
            ModsRpf7.decryptNgInPlace(names, namesLen, rpfName, rpfLenInt, tfit2);
        }

        // Strict integrity check: root entry word1 MUST be DIR_IDENT (0x7FFFFF00)
        // and root name (index 0) MUST be NUL-terminated empty string.
        if (tableLen < 16 || readLeInt(table, 4) != DIR_IDENT) {
            return false;
        }
        if (namesLen > 0 && names[0] != 0) {
            return false;
        }

        // Write OPEN header + decrypted entry table + decrypted name table in-place
        putLeInt(hdr, 12, ENC_OPEN);
        raf.seek(0L);
        raf.write(hdr);
        raf.write(table);
        if (namesLen > 0) {
            raf.write(names);
        }
        raf.getFD().sync();
        // Position raf right after the 16-byte header, where patchUpdateRpfDlcList resumes at :cond_4
        raf.seek(16L);
        return true;
    }

    /**
     * Unlocks an AES-256 (0x0FFFFFF9) RPF7 archive in-place to OPEN (0x4E45504F).
     * Because both 1.61.1 and 1.73.0 engines interpret OPEN header + entry w3==1 as TFIT2 NG
     * (0x0FEFFFFF), every encrypted TYPE_BIN payload (w3 == 1 || w3 == 0x0FFFFFF9) MUST be
     * decrypted in-place with AES-256-ECB and have its TOC w3 cleared to 0 before writing "OPEN".
     * Leaves raf positioned at byte offset 16 on success.
     */
    public static boolean unlockAesRpfHeaderInPlace(
            Context ctx, RandomAccessFile raf, int entryCount, int namesLen) throws IOException {
        byte[] aesKey = getCachedAesKey(ctx);
        if (aesKey == null) return false;
        return unlockAesRpfHeaderInPlaceWithKey(raf, entryCount, namesLen, aesKey);
    }

    static boolean unlockAesRpfHeaderInPlaceWithKey(
            RandomAccessFile raf, int entryCount, int namesLen, byte[] aesKey) throws IOException {
        if (raf == null || aesKey == null || aesKey.length != 32) return false;
        if (entryCount < 1 || entryCount > 200000 || namesLen < 0 || namesLen > 0x2000000) {
            return false;
        }
        long fileLen = raf.length();
        long tableBytesLong = entryCount * 16L;
        long headerEnd = 16L + tableBytesLong + namesLen;
        if (fileLen < 32L || headerEnd > fileLen) return false;

        byte[] hdr = new byte[16];
        raf.seek(0L);
        if (readFullyRaf(raf, hdr, 0, 16) < 16) return false;
        int magic = readLeInt(hdr, 0);
        int hdrEntries = readLeInt(hdr, 4);
        int hdrNamesLen = readLeInt(hdr, 8);
        int enc = readLeInt(hdr, 12);
        if (magic != MAGIC_RPF7 || enc != ENC_AES || hdrEntries != entryCount || hdrNamesLen != namesLen) {
            return false;
        }

        int tableLen = (int) tableBytesLong;
        byte[] table = new byte[tableLen];
        byte[] names = new byte[namesLen];
        if (readFullyRaf(raf, table, 0, tableLen) < tableLen) return false;
        if (namesLen > 0 && readFullyRaf(raf, names, 0, namesLen) < namesLen) return false;

        if (!Rpf7Tfit2Loader.decryptAes256EcbInPlace(table, 0, tableLen, aesKey)) return false;
        if (namesLen > 0 && !Rpf7Tfit2Loader.decryptAes256EcbInPlace(names, 0, namesLen, aesKey)) {
            return false;
        }
        return unlockAesRpfTableInPlaceWithKey(raf, table, names, null, aesKey);
    }

    /**
     * Converts an already-decrypted AES-256 RPF7 header/table/names to OPEN (0x4E45504F) in-place
     * by decrypting all encrypted TYPE_BIN payloads (w3 == 1 || w3 == 0x0FFFFFF9) with AES-256-ECB,
     * clearing their TOC w3 flags to 0 (and updating any saved rollback origSlots), then writing
     * the OPEN header + table + names and syncing to disk.
     */
    public static boolean unlockAesRpfTableInPlace(
            RandomAccessFile raf, byte[] table, byte[] names, List<byte[]> origSlots) throws IOException {
        byte[] aesKey = getCachedAesKey(null);
        if (aesKey == null) return false;
        return unlockAesRpfTableInPlaceWithKey(raf, table, names, origSlots, aesKey);
    }

    static boolean unlockAesRpfTableInPlaceWithKey(
            RandomAccessFile raf, byte[] table, byte[] names, List<byte[]> origSlots, byte[] aesKey)
            throws IOException {
        if (raf == null || table == null || aesKey == null || aesKey.length != 32) return false;
        if (table.length < 16 || (table.length & 15) != 0) return false;
        int entryCount = table.length >>> 4;
        int namesLen = (names != null) ? names.length : 0;
        long fileLen = raf.length();
        long headerEnd = 16L + (long) table.length + (long) namesLen;
        if (headerEnd > fileLen) return false;

        // Strict integrity verification BEFORE modifying a single byte on disk
        if (readLeInt(table, 4) != DIR_IDENT) return false;
        if (namesLen > 0 && names[0] != 0) return false;

        // Collect & validate all AES-encrypted TYPE_BIN payload regions before mutating disk
        ArrayList<long[]> spans = new ArrayList<>();
        for (int i = 0; i < entryCount; i++) {
            int off = i << 4;
            int w1 = readLeInt(table, off + 4);
            if (w1 == DIR_IDENT || (w1 & 0x80000000) != 0) {
                continue; // TYPE_DIR or TYPE_RES: never AES-encrypted
            }
            int w3 = readLeInt(table, off + 12);
            if (w3 != 1 && w3 != ENC_AES) {
                continue;
            }
            int compSize = (table[off + 2] & 0xFF)
                    | ((table[off + 3] & 0xFF) << 8)
                    | ((table[off + 4] & 0xFF) << 16);
            int offsetSectors = (table[off + 5] & 0xFF)
                    | ((table[off + 6] & 0xFF) << 8)
                    | ((table[off + 7] & 0x7F) << 16);
            long dataOff = (long) offsetSectors * 512L;
            long uncompSize = readLeInt(table, off + 8) & 0xFFFFFFFFL;
            long onDiskLen = (compSize > 0) ? (long) compSize : uncompSize;
            if (onDiskLen > 0L) {
                if (dataOff < headerEnd || dataOff + onDiskLen > fileLen) {
                    return false;
                }
                long alignedLen = onDiskLen & ~15L;
                if (alignedLen > 0L) {
                    spans.add(new long[] { dataOff, alignedLen });
                }
            }
        }

        // Sort & deduplicate spans; reject partial overlaps before writing to disk
        if (spans.size() > 1) {
            Collections.sort(spans, new Comparator<long[]>() {
                @Override
                public int compare(long[] a, long[] b) {
                    int c = Long.compare(a[0], b[0]);
                    return c != 0 ? c : Long.compare(a[1], b[1]);
                }
            });
            ArrayList<long[]> unique = new ArrayList<>(spans.size());
            long prevStart = -1L;
            long prevEnd = -1L;
            for (int i = 0; i < spans.size(); i++) {
                long[] s = spans.get(i);
                long curStart = s[0];
                long curLen = s[1];
                long curEnd = curStart + curLen;
                if (curStart == prevStart && curEnd == prevEnd) {
                    continue; // exact duplicate offset/length: decrypt once only
                }
                if (curStart < prevEnd) {
                    return false; // partial overlap would corrupt payload on double-decrypt
                }
                unique.add(s);
                prevStart = curStart;
                prevEnd = curEnd;
            }
            spans = unique;
        }

        // Stream-decrypt every unique AES-256 TYPE_BIN payload in-place on disk
        if (!spans.isEmpty()) {
            byte[] buf = new byte[65536]; // exact multiple of 16 bytes
            for (int i = 0; i < spans.size(); i++) {
                long offset = spans.get(i)[0];
                long alignedLen = spans.get(i)[1];
                long pos = 0L;
                while (pos < alignedLen) {
                    int step = (int) Math.min(buf.length, alignedLen - pos);
                    raf.seek(offset + pos);
                    if (readFullyRaf(raf, buf, 0, step) < step) {
                        throw new IOException("unexpected EOF decrypting AES-256 RPF7 entry");
                    }
                    if (!Rpf7Tfit2Loader.decryptAes256EcbInPlace(buf, 0, step, aesKey)) {
                        throw new IOException("AES-256 RPF7 entry decryption failed");
                    }
                    raf.seek(offset + pos);
                    raf.write(buf, 0, step);
                    pos += step;
                }
            }
        }

        // Clear w3 = 0 for all decrypted TYPE_BIN entries in TOC
        for (int i = 0; i < entryCount; i++) {
            int off = i << 4;
            int w1 = readLeInt(table, off + 4);
            if (w1 == DIR_IDENT || (w1 & 0x80000000) != 0) continue;
            int w3 = readLeInt(table, off + 12);
            if (w3 == 1 || w3 == ENC_AES) {
                putLeInt(table, off + 12, 0);
            }
        }

        // Also clear w3 = 0 in any saved URP2 rollback origSlots for TYPE_BIN entries
        if (origSlots != null) {
            for (int i = 0; i < origSlots.size(); i++) {
                byte[] slot = origSlots.get(i);
                if (slot == null || slot.length < 16) continue;
                int w1 = readLeInt(slot, 4);
                if (w1 == DIR_IDENT || (w1 & 0x80000000) != 0) continue;
                int w3 = readLeInt(slot, 12);
                if (w3 == 1 || w3 == ENC_AES) {
                    putLeInt(slot, 12, 0);
                }
            }
        }

        // Write OPEN header + updated TOC + decrypted names and sync
        byte[] hdr = new byte[16];
        putLeInt(hdr, 0, MAGIC_RPF7);
        putLeInt(hdr, 4, entryCount);
        putLeInt(hdr, 8, namesLen);
        putLeInt(hdr, 12, ENC_OPEN);
        raf.seek(0L);
        raf.write(hdr);
        raf.write(table);
        if (namesLen > 0) {
            raf.write(names);
        }
        raf.getFD().sync();
        raf.seek(16L);
        return true;
    }

    /**
     * Collects all active OpenIV overlay update.rpf files (both nested mods/update/update.rpf
     * and flat mods/update.rpf, matching native libd4ext.so's OpenIV redirector rules).
     */
    public static List<File> collectModsUpdateRpfFiles(Context ctx, File gameDir) {
        if (ctx == null) ctx = sCachedAppContext;
        ArrayList<File> out = new ArrayList<>();
        if (gameDir == null) return out;
        try {
            LinkedHashSet<String> seen = new LinkedHashSet<>();
            // Never accidentally include gameDir/update/update.rpf itself
            File baseUpd = findFileCaseInsensitive(gameDir, "update/update.rpf");
            if (baseUpd != null) {
                try { seen.add(baseUpd.getCanonicalPath()); } catch (Throwable t) { seen.add(baseUpd.getAbsolutePath()); }
            }

            ArrayList<File> modsRoots = new ArrayList<>();
            LinkedHashSet<String> seenRoots = new LinkedHashSet<>();
            File directMods = findFileCaseInsensitive(gameDir, "mods");
            if (directMods == null) {
                directMods = new File(gameDir, "mods");
            }
            if (directMods != null && (directMods.isDirectory()
                    || new File(directMods, "update/update.rpf").isFile()
                    || new File(directMods, "update.rpf").isFile())) {
                String rootKey = canonicalPathOf(directMods);
                if (seenRoots.add(rootKey)) {
                    modsRoots.add(directMods);
                }
            }
            // Only query OpenIVModSync active mods dirs scoped strictly to this exact gameDir
            // (never cross-contaminate another game version's mods/update/update.rpf).
            if (ctx != null) {
                ArrayList<String> modsDirs = OpenIVModSync.collectActiveModsDirs(ctx, gameDir.getAbsolutePath());
                if (modsDirs != null) {
                    String gameCanon = canonicalPathOf(gameDir);
                    for (String md : modsDirs) {
                        if (md == null || md.isEmpty()) continue;
                        File d = new File(md);
                        if (!d.isDirectory()
                                && !new File(d, "update/update.rpf").isFile()
                                && !new File(d, "update.rpf").isFile()) {
                            continue;
                        }
                        String dCanon = canonicalPathOf(d);
                        // Accept <gameDir>/mods OR (only when gameDir IS default app game dir) app-owned mods
                        boolean underActive = !gameCanon.isEmpty()
                                && (dCanon.equals(gameCanon) || dCanon.startsWith(gameCanon + File.separator));
                        if (!underActive && !isDefaultAppGameDir(ctx, gameCanon)) {
                            continue;
                        }
                        if (seenRoots.add(dCanon)) {
                            modsRoots.add(d);
                        }
                    }
                }
            }

            String[] relCandidates = { "update/update.rpf", "update.rpf" };
            for (File mr : modsRoots) {
                for (String rel : relCandidates) {
                    File cand = findFileCaseInsensitive(mr, rel);
                    if (cand == null) {
                        File direct = new File(mr, rel);
                        if (direct.isFile()) cand = direct;
                    }
                    if (cand != null && cand.isFile()) {
                        String key;
                        try { key = cand.getCanonicalPath(); } catch (Throwable t) { key = cand.getAbsolutePath(); }
                        if (seen.add(key)) {
                            out.add(cand);
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    /**
     * If the user has an OpenIV mods/update/update.rpf or flat mods/update.rpf overlay copy,
     * mirror dlclist.xml additions/removals into it so mods/update.rpf never shadows newly
     * installed DLC packs!
     */
    public static void syncModsUpdateDlcList(Context ctx, File gameDir, List<String> dlcPackNames, boolean add) {
        if (ctx == null) ctx = sCachedAppContext;
        if (gameDir == null || dlcPackNames == null || dlcPackNames.isEmpty()) return;
        try {
            List<File> modsUpdates = collectModsUpdateRpfFiles(ctx, gameDir);
            for (File cand : modsUpdates) {
                if (cand != null && cand.isFile() && cand.canWrite()) {
                    try {
                        ModsRpf7.patchUpdateRpfDlcList(ctx, null, cand, dlcPackNames, add, null, null);
                    } catch (Throwable ignored) {}
                }
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Selects which .oiv entries inside an archive (.zip/.rar/.7z) should be installed:
     *   - Drops uninstall / optional / old / legacy / backup OIVs (unless all match).
     *   - Prefers the shallowest directory depth (so root ERO1.9.4.oiv beats Old ver. 1.9.3/ERO1.9.3.oiv!).
     *   - If multiple sequential multi-part OIVs live in that shallowest level (e.g. RVO pt1..pt4),
     *     returns ALL of them sorted in natural numeric order!
     */
    public static List<ModsEngine.ArchiveEntryRef> selectOivEntriesToInstall(
            List<ModsEngine.ArchiveEntryRef> oivEntries) {
        if (oivEntries == null || oivEntries.isEmpty()) return Collections.emptyList();
        if (oivEntries.size() == 1) return Collections.singletonList(oivEntries.get(0));

        List<ModsEngine.ArchiveEntryRef> filtered = new ArrayList<>();
        for (ModsEngine.ArchiveEntryRef ref : oivEntries) {
            if (ref == null || ref.normPath == null) continue;
            if (!isDeprioritizedOivPath(ref.normPath)) {
                filtered.add(ref);
            }
        }
        if (filtered.isEmpty()) {
            filtered.addAll(oivEntries);
        }

        // Keep only entries at the shallowest directory depth
        int minDepth = Integer.MAX_VALUE;
        for (ModsEngine.ArchiveEntryRef ref : filtered) {
            int d = countChar(ref.normPath, '/');
            if (d < minDepth) minDepth = d;
        }
        List<ModsEngine.ArchiveEntryRef> shallow = new ArrayList<>();
        for (ModsEngine.ArchiveEntryRef ref : filtered) {
            if (countChar(ref.normPath, '/') == minDepth) {
                shallow.add(ref);
            }
        }
        if (shallow.size() == 1) return shallow;

        // Detect sequential multi-part OIVs (e.g. pt1..pt4, Part 1..4, disc1..2)
        int partTagged = 0;
        for (ModsEngine.ArchiveEntryRef ref : shallow) {
            if (extractPartNumber(leafName(ref.normPath)) >= 0) {
                partTagged++;
            }
        }
        if (partTagged >= 2 || shareCommonStemWithTrailingDigits(shallow)) {
            Collections.sort(shallow, new Comparator<ModsEngine.ArchiveEntryRef>() {
                @Override
                public int compare(ModsEngine.ArchiveEntryRef a, ModsEngine.ArchiveEntryRef b) {
                    String la = leafName(a.normPath);
                    String lb = leafName(b.normPath);
                    int pa = extractPartNumber(la);
                    int pb = extractPartNumber(lb);
                    if (pa >= 0 && pb >= 0 && pa != pb) {
                        return Integer.compare(pa, pb);
                    }
                    return naturalCompareIgnoreCase(la, lb);
                }
            });
            return shallow;
        }

        // Otherwise pick the single best candidate (highest version/natural name, tie-break largest)
        ModsEngine.ArchiveEntryRef best = shallow.get(0);
        for (int i = 1; i < shallow.size(); i++) {
            ModsEngine.ArchiveEntryRef cur = shallow.get(i);
            int cmp = naturalCompareIgnoreCase(leafName(cur.normPath), leafName(best.normPath));
            if (cmp > 0 || (cmp == 0 && cur.size > best.size)) {
                best = cur;
            }
        }
        return Collections.singletonList(best);
    }

    /**
     * Returns true if an archive entry path belongs to a low-priority / non-primary folder or file
     * (old/, optional/, backup/, extras/, screenshots/, readme, etc.).
     */
    public static boolean isLowPriorityArchivePath(String normPath) {
        if (normPath == null || normPath.isEmpty()) return false;
        String clean = normPath.replace('\\', '/').toLowerCase(Locale.ROOT);
        String[] segs = clean.split("/");
        for (int i = 0; i < segs.length; i++) {
            String seg = segs[i].trim();
            if (seg.isEmpty()) continue;
            if (seg.equals("old") || seg.startsWith("old ") || seg.startsWith("old_") || seg.startsWith("old-")
                    || seg.equals("optional") || seg.equals("optionals")
                    || seg.startsWith("optional ") || seg.startsWith("optional_") || seg.startsWith("optional-")
                    || seg.equals("backup") || seg.equals("backups")
                    || seg.startsWith("backup ") || seg.startsWith("backup_") || seg.startsWith("backup-")
                    || seg.equals("extra") || seg.equals("extras")
                    || seg.startsWith("extra ") || seg.startsWith("extras ") || seg.startsWith("extras_")
                    || seg.equals("legacy") || seg.equals("previous") || seg.equals("prev")
                    || seg.equals("outdated") || seg.equals("deprecated")
                    || seg.startsWith("uninstall") || seg.startsWith("remover")
                    || seg.contains("screenshot") || seg.contains("readme")) {
                return true;
            }
        }
        return false;
    }

    /**
     * Called from ModsEngine.planAndAdaptEntries when an archive contains one or more .oiv packages.
     * Supports both single-OIV archives (ERO 1.9.4.zip) and multi-part OIV archives (RVO pt1..pt4.rar).
     */
    public static ModsEngine.ArchivePlan planSelectedOivEntries(
            ModsEngine engine,
            Context ctx,
            List<ModsEngine.ArchiveEntryRef> oivEntries,
            ModsEngine.ArchiveReader reader,
            String archiveName,
            File workDir,
            File gameDir,
            AtomicBoolean cancel) throws IOException {
        List<ModsEngine.ArchiveEntryRef> selected = selectOivEntriesToInstall(oivEntries);
        if (selected.isEmpty()) {
            throw new ModsRpf7.ArchiveException(archiveName, "no installable OpenIV (.oiv) package found");
        }

        String mergedModName = null;
        ModsEngine.ArchivePlan merged = null;
        Set<String> seenPacks = new LinkedHashSet<>();

        int total = selected.size();
        for (int i = 0; i < total; i++) {
            ModsEngine.ArchiveEntryRef ref = selected.get(i);
            String leaf = leafName(ref.normPath);
            File partWorkDir = (total == 1) ? workDir : new File(workDir, "oiv_part_" + i);
            if (!partWorkDir.exists()) partWorkDir.mkdirs();

            File oivTemp = new File(partWorkDir, "nested_pkg_" + i + ".oiv");
            File materialized = reader.materialize(ref.index, oivTemp);

            if (engine != null) {
                if (total > 1) {
                    engine.appendLog("ModsRpf7: parsing OpenIV package (" + (i + 1) + "/" + total + ": " + leaf + ")");
                } else {
                    engine.appendLog("ModsRpf7: parsing OpenIV package (" + leaf + ")");
                }
            }

            ModsOiv.OivPlan plan = ModsOiv.parseAndPlan(ctx, null, materialized, leaf, partWorkDir, gameDir, cancel);
            try { materialized.delete(); } catch (Throwable ignored) {}

            if (merged == null) {
                mergedModName = (total > 1) ? stripMultiPartSuffix(plan.modName, archiveName) : plan.modName;
                merged = new ModsEngine.ArchivePlan(mergedModName, "oiv");
            }

            merged.stagedFiles.putAll(plan.stagedFiles);
            for (String pack : plan.dlcPackNames) {
                if (pack != null && !pack.isEmpty() && !PedDlcSupport.isStockDlcPackName(pack.toLowerCase(Locale.ROOT))) {
                    if (seenPacks.add(pack.toLowerCase(Locale.ROOT))) {
                        merged.dlcPackNames.add(pack);
                    }
                }
            }
            for (Map.Entry<String, Map<String, ModsRpf7.RpfEntryPatch>> re : plan.rpfPatches.entrySet()) {
                Map<String, ModsRpf7.RpfEntryPatch> dst = merged.rpfPatches.get(re.getKey());
                if (dst == null) {
                    dst = new LinkedHashMap<>();
                    merged.rpfPatches.put(re.getKey(), dst);
                }
                if (re.getValue() != null) dst.putAll(re.getValue());
            }
            merged.skippedWarnings.addAll(plan.skippedWarnings);
        }

        mirrorUpdate2Patches(ctx, gameDir, merged.rpfPatches);
        return merged;
    }

    private static String stripMultiPartSuffix(String planModName, String archiveName) {
        if (archiveName != null && !archiveName.trim().isEmpty()) {
            String base = stripExt(leafName(archiveName));
            String clean = base.replaceAll("[^A-Za-z0-9_\\- ]+", "").trim();
            if (clean.length() >= 3) return clean;
        }
        return planModName != null ? planModName : "oiv_mod";
    }

    private static boolean isDeprioritizedOivPath(String normPath) {
        String lo = ("/" + normPath.replace('\\', '/').toLowerCase(Locale.ROOT) + "/");
        for (String kw : OIV_SKIP_KEYWORDS) {
            if (lo.contains(kw)) return true;
        }
        return false;
    }

    private static int extractPartNumber(String leaf) {
        if (leaf == null) return -1;
        String stem = stripExt(leaf);
        Matcher m = OIV_PART_PATTERN.matcher(stem);
        int found = -1;
        while (m.find()) {
            String g = m.group(1) != null ? m.group(1) : m.group(2);
            if (g != null) {
                try { found = Integer.parseInt(g); } catch (NumberFormatException ignored) {}
            }
        }
        return found;
    }

    private static boolean shareCommonStemWithTrailingDigits(List<ModsEngine.ArchiveEntryRef> list) {
        if (list.size() < 2) return false;
        String commonStem = null;
        Set<Integer> nums = new HashSet<>(list.size() * 2);
        int minNum = Integer.MAX_VALUE;
        int maxNum = Integer.MIN_VALUE;
        for (ModsEngine.ArchiveEntryRef ref : list) {
            String stem = stripExt(leafName(ref.normPath)).toLowerCase(Locale.ROOT);
            Matcher m = TRAILING_NUM_PATTERN.matcher(stem);
            if (!m.matches()) return false;
            String prefix = m.group(1);
            if (prefix.length() < 2) return false;
            // Reject version suffixes like "mod_1.9" / "mod_1.10" or "mod_v1" / "mod_v2"
            if (prefix.endsWith(".") && Character.isDigit(prefix.charAt(prefix.length() - 2))) {
                return false;
            }
            if (prefix.endsWith("v") && !Character.isLetterOrDigit(prefix.charAt(prefix.length() - 2))) {
                return false;
            }
            if (prefix.endsWith("ver") || prefix.endsWith("ver.") || prefix.endsWith("ver_") || prefix.endsWith("ver ")) {
                return false;
            }
            int num;
            try {
                num = Integer.parseInt(m.group(2));
            } catch (NumberFormatException e) {
                return false;
            }
            if (commonStem == null) commonStem = prefix;
            else if (!commonStem.equals(prefix)) return false;
            if (!nums.add(num)) return false;
            if (num < minNum) minNum = num;
            if (num > maxNum) maxNum = num;
        }
        return minNum >= 0 && minNum <= 1 && (maxNum - minNum) == (list.size() - 1);
    }

    private static int naturalCompareIgnoreCase(String a, String b) {
        int ia = 0, ib = 0;
        int la = a.length(), lb = b.length();
        while (ia < la && ib < lb) {
            char ca = Character.toLowerCase(a.charAt(ia));
            char cb = Character.toLowerCase(b.charAt(ib));
            if (Character.isDigit(ca) && Character.isDigit(cb)) {
                long na = 0, nb = 0;
                while (ia < la && Character.isDigit(a.charAt(ia))) {
                    na = na * 10 + (a.charAt(ia++) - '0');
                }
                while (ib < lb && Character.isDigit(b.charAt(ib))) {
                    nb = nb * 10 + (b.charAt(ib++) - '0');
                }
                if (na != nb) return Long.compare(na, nb);
            } else {
                if (ca != cb) return Character.compare(ca, cb);
                ia++;
                ib++;
            }
        }
        return Integer.compare(la - ia, lb - ib);
    }

    // =========================================================================
    // 3. Skin / Ped / Clothing Unification (S3-S8)
    // =========================================================================

    public static void clearArchiveCustomPedStems() {
        ARCHIVE_CUSTOM_PED_STEMS.remove();
    }

    public static Set<String> collectCustomPedStems(List<ModsEngine.ArchiveEntryRef> entries) {
        LinkedHashSet<String> stems = new LinkedHashSet<>();
        if (entries != null) {
            for (ModsEngine.ArchiveEntryRef ref : entries) {
                if (ref == null || ref.normPath == null) continue;
                String leaf = leafName(ref.normPath).toLowerCase(Locale.ROOT);
                if (leaf.endsWith(".yft") && !leaf.endsWith("_hi.yft")) {
                    String stem = leaf.substring(0, leaf.length() - 4);
                    if (isValidPedFolderToken(stem) && !NON_PED_FOLDER_NAMES.contains(stem)) {
                        stems.add(stem);
                    }
                }
            }
        }
        ARCHIVE_CUSTOM_PED_STEMS.set(stems);
        return stems;
    }

    public static boolean isPedFolder(String rawFolder) {
        if (rawFolder == null || rawFolder.isEmpty()) return false;
        String lo = rawFolder.trim().toLowerCase(Locale.ROOT);
        if (NON_PED_FOLDER_NAMES.contains(lo)) return false;
        if (normalizeKnownStockPedFolder(lo, false) != null) return true;
        Set<String> custom = ARCHIVE_CUSTOM_PED_STEMS.get();
        if (custom != null) {
            if (custom.contains(lo)) return true;
            if (lo.endsWith("_p") && lo.length() > 3 && custom.contains(lo.substring(0, lo.length() - 2))) {
                return true;
            }
        }
        return false;
    }

    private static String normalizeKnownStockPedFolder(String lo, boolean isPropLeaf) {
        if (lo == null || lo.isEmpty()) return null;
        // Exact or human-annotated protagonist / MP folders ("player_zero_batman" -> "player_zero")
        String[] canonicals = {
            "player_zero", "player_one", "player_two",
            "mp_m_freemode_01", "mp_f_freemode_01",
            "p_michael_02", "p_franklin_02", "p_trevor_02"
        };
        for (String base : canonicals) {
            if (lo.equals(base)) {
                return isPropLeaf ? (base + "_p") : base;
            }
            if (lo.equals(base + "_p")) {
                return base + "_p";
            }
            if (lo.startsWith(base)) {
                char next = lo.charAt(base.length());
                if (next == '_' || next == ' ' || next == '-' || next == '(' || next == '.') {
                    // Preserve DLC-qualified MP clothing folder (e.g. mp_m_freemode_01_mp_m_heist3)
                    if ((base.equals("mp_m_freemode_01") || base.equals("mp_f_freemode_01"))
                            && lo.indexOf(' ') < 0 && lo.indexOf('(') < 0
                            && (lo.contains("_mp_") || lo.contains("_p_") || lo.contains("_male_") || lo.contains("_female_"))) {
                        return lo;
                    }
                    boolean hasP = isPropLeaf || lo.startsWith(base + "_p_") || lo.endsWith("_p");
                    return hasP ? (base + "_p") : base;
                }
            }
        }
        // Any standard GTA V ped archetype prefix (must be a clean identifier with no spaces/parens)
        if (isValidPedFolderToken(lo)) {
            if (lo.startsWith("a_c_") || lo.startsWith("a_f_") || lo.startsWith("a_m_")
                    || lo.startsWith("cs_") || lo.startsWith("csb_")
                    || lo.startsWith("g_f_") || lo.startsWith("g_m_")
                    || lo.startsWith("hc_") || lo.startsWith("ig_")
                    || lo.startsWith("mp_f_") || lo.startsWith("mp_g_")
                    || lo.startsWith("mp_m_") || lo.startsWith("mp_s_")
                    || lo.startsWith("s_f_") || lo.startsWith("s_m_")
                    || lo.startsWith("slod_") || lo.startsWith("u_f_") || lo.startsWith("u_m_")) {
                if (isPropLeaf && !lo.endsWith("_p")) return lo + "_p";
                return lo;
            }
        }
        return null;
    }

    /**
     * Unified stream-path resolver for both ModsEngine and ModsOiv:
     *   - Supports FiveM '^' notation (mp_m_freemode_01^jbib_000_u.ydd -> mp_m_freemode_01/jbib_000_u.ydd)
     *   - Always keeps non-component ped root files (<ped>.yft, <ped>.ymt, <ped>.ydd, <ped>.ytd) at RPF root
     *   - Preserves per-ped custom folders (<stem>/ and <stem>_p/) in multi-skin packs
     *   - Normalizes human-named stock ped folders (player_zero_batman/ -> player_zero/)
     *   - Routes orphan p_* prop files into <ped>_p/<leaf>
     */
    public static String deriveStreamResourcePath(String normPath, String inferredPedFolder) {
        if (normPath == null || normPath.isEmpty()) return "";
        String clean = normPath.replace('\\', '/');
        String[] parts = clean.split("/");
        String rawLeaf = parts[parts.length - 1];
        String leaf = rawLeaf.toLowerCase(Locale.ROOT);

        // 1. FiveM '^' notation: "<ped_or_dlc_folder>^<component_file>"
        int caret = leaf.indexOf('^');
        if (caret > 1 && caret + 1 < leaf.length()) {
            String prefix = leaf.substring(0, caret).trim();
            String comp = leaf.substring(caret + 1).trim();
            if (PedDlcSupport.isPedComponentLeaf(comp)) {
                boolean propLeaf = comp.startsWith("p_");
                String normPref = normalizeKnownStockPedFolder(prefix, propLeaf);
                if (normPref != null) return normPref + "/" + comp;
                if (isValidPedFolderToken(prefix)) {
                    if (propLeaf && !prefix.endsWith("_p")) return prefix + "_p/" + comp;
                    return prefix + "/" + comp;
                }
            } else if (!comp.isEmpty()) {
                return comp;
            }
        }

        // 2. Non-component files (<ped>.yft, <ped>.ymt, <ped>.ydd, <ped>.ytd, vehicle/weapon/map files)
        // MUST stay at root of stream/peds RPF so PEDSTREAM_FILE isn't broken!
        if (!PedDlcSupport.isPedComponentLeaf(leaf)) {
            return leaf;
        }

        boolean isPropLeaf = leaf.startsWith("p_");

        // 3. Check immediate parent folder (and grandparent if parent is generic like "textures"/"stream")
        Set<String> customStems = ARCHIVE_CUSTOM_PED_STEMS.get();
        for (int idx = parts.length - 2; idx >= 0 && idx >= parts.length - 3; idx--) {
            String dir = parts[idx].trim().toLowerCase(Locale.ROOT);
            if (dir.isEmpty() || NON_PED_FOLDER_NAMES.contains(dir)) continue;

            // Exact match against custom addon ped .yft stems (supports multi-skin packs + _p folders!)
            if (customStems != null && !customStems.isEmpty()) {
                if (customStems.contains(dir)) {
                    return (isPropLeaf ? (dir + "_p") : dir) + "/" + leaf;
                }
                if (dir.endsWith("_p") && dir.length() > 3 && customStems.contains(dir.substring(0, dir.length() - 2))) {
                    return dir + "/" + leaf;
                }
            }

            // Stock ped folder match & normalization
            String stockNorm = normalizeKnownStockPedFolder(dir, isPropLeaf);
            if (stockNorm != null) {
                return stockNorm + "/" + leaf;
            }
        }

        // 4. Fallback to archive-wide inferred ped folder
        if (inferredPedFolder != null && !inferredPedFolder.isEmpty()) {
            String inf = inferredPedFolder.trim().toLowerCase(Locale.ROOT);
            if (isPropLeaf && !inf.endsWith("_p")) {
                return inf + "_p/" + leaf;
            }
            return inf + "/" + leaf;
        }

        return leaf;
    }

    /**
     * Improved archive-wide ped folder inference (exact signature match to ModsEngine.inferPedFolderFromArchive):
     *   1. Records all custom .yft stems from resEntries for per-entry multi-skin matching.
     *   2. Returns null immediately if resEntries has NO ped component files (cars/weapons/maps untouched!).
     *   3. Prioritizes single custom .yft stem BEFORE readme.txt mentions (prevents readme hijacking addon peds).
     *   4. Recognizes all stock ped prefixes + MP Male / MP Female / Freemode / EUP keywords.
     */
    public static String inferPedFolderFromArchive(
            List<ModsEngine.ArchiveEntryRef> allEntries,
            ModsEngine.ArchiveReader reader,
            List<ModsEngine.ArchiveEntryRef> resEntries,
            String archiveName,
            File workDir) {
        if (resEntries == null || resEntries.isEmpty()) {
            clearArchiveCustomPedStems();
            return null;
        }
        Set<String> customStems = collectCustomPedStems(resEntries);

        boolean hasPedComponent = false;
        for (ModsEngine.ArchiveEntryRef ref : resEntries) {
            if (ref == null || ref.normPath == null) continue;
            String leaf = leafName(ref.normPath).toLowerCase(Locale.ROOT);
            int caret = leaf.indexOf('^');
            if (caret > 1 && caret + 1 < leaf.length()) {
                leaf = leaf.substring(caret + 1).trim();
            }
            if (PedDlcSupport.isPedComponentLeaf(leaf)) {
                hasPedComponent = true;
                break;
            }
        }
        if (!hasPedComponent) {
            return null;
        }

        // If archive has a single custom .yft stem (addon ped), prefer it over readme mentions!
        if (customStems.size() == 1) {
            return customStems.iterator().next();
        }

        // Check parent folders of resEntries for explicit stock ped folders
        for (ModsEngine.ArchiveEntryRef ref : resEntries) {
            if (ref == null || ref.normPath == null) continue;
            String[] segs = ref.normPath.replace('\\', '/').split("/");
            for (int i = segs.length - 2; i >= 0; i--) {
                String norm = normalizeKnownStockPedFolder(segs[i].trim().toLowerCase(Locale.ROOT), false);
                if (norm != null) {
                    return norm.endsWith("_p") ? norm.substring(0, norm.length() - 2) : norm;
                }
            }
        }

        // Check archive filename itself
        String fromName = inferStockPedFromText(archiveName);
        if (fromName != null) return fromName;

        // Scan readme / text entries inside allEntries (up to 64 KB each, max 4 files)
        if (allEntries != null && reader != null && workDir != null) {
            int scanned = 0;
            for (ModsEngine.ArchiveEntryRef ref : allEntries) {
                if (scanned >= 4) break;
                if (ref == null || ref.normPath == null || ref.size <= 0L || ref.size > 262144L) continue;
                String lo = ref.normPath.toLowerCase(Locale.ROOT);
                if (!lo.endsWith(".txt") && !lo.endsWith(".md") && !lo.endsWith(".nfo") && !lo.endsWith(".ini")) {
                    continue;
                }
                scanned++;
                File tmp = new File(workDir, "_ped_hint_" + scanned + ".txt");
                try {
                    File f = reader.materialize(ref.index, tmp);
                    if (f != null && f.isFile()) {
                        int max = (int) Math.min(65536L, f.length());
                        byte[] buf = new byte[max];
                        try (FileInputStream fis = new FileInputStream(f)) {
                            int got = readFully(fis, buf, 0, max);
                            if (got > 0) {
                                String hit = inferStockPedFromText(new String(buf, 0, got, StandardCharsets.UTF_8));
                                if (hit != null) return hit;
                            }
                        }
                    }
                } catch (Throwable ignored) {
                } finally {
                    try { tmp.delete(); } catch (Throwable ignored) {}
                }
            }
        }

        // If multi-skin custom pack with no single target, return first custom stem for orphan files
        if (!customStems.isEmpty()) {
            return customStems.iterator().next();
        }
        return null;
    }

    private static String inferStockPedFromText(String text) {
        if (text == null || text.isEmpty()) return null;
        Matcher m = STOCK_PED_ID_REGEX.matcher(text);
        if (m.find()) {
            String hit = m.group(1).toLowerCase(Locale.ROOT);
            return hit.endsWith("_p") ? hit.substring(0, hit.length() - 2) : hit;
        }
        String lo = text.toLowerCase(Locale.ROOT);
        if (lo.contains("mp female") || lo.contains("mp_female") || lo.contains("freemode female")) {
            return "mp_f_freemode_01";
        }
        if (lo.contains("mp male") || lo.contains("mp_male") || lo.contains("freemode male") || lo.contains("eup")) {
            return "mp_m_freemode_01";
        }
        if (lo.contains("franklin")) return "player_one";
        if (lo.contains("michael")) return "player_zero";
        if (lo.contains("trevor")) return "player_two";
        return null;
    }

    private static boolean isValidPedFolderToken(String s) {
        if (s == null || s.length() < 2 || s.length() > 64) return false;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            boolean ok = (c >= 'a' && c <= 'z') || (c >= '0' && c <= '9') || c == '_' || c == '-';
            if (!ok) return false;
        }
        return true;
    }

    // =========================================================================
    // 4. RPF7 Name Table Builder with Dynamic nameShift (0..8, up to 16 MB)
    // =========================================================================

    /**
     * Builds the RPF7 string table for a flattened BFS node list, automatically selecting
     * the minimal nameShift (0..8) so every node's shifted outNameOffset fits in 16 bits (<= 0xFFFF).
     * For normal archives (< 64 KB names), shift=0 produces byte-identical output to original writeRpf7.
     */
    public static byte[] buildRpf7NameTable(List<ModsRpf7.Node> flatNodes) throws IOException {
        for (int shift = 0; shift <= 8; shift++) {
            int align = 1 << shift;
            int mask = align - 1;
            ByteArrayOutputStream out = new ByteArrayOutputStream(Math.max(256, flatNodes.size() * 20));
            Map<String, Integer> seen = new HashMap<>(flatNodes.size() * 2);
            out.write(0); // Root empty name at offset 0
            while ((out.size() & mask) != 0) out.write(0);
            if (!flatNodes.isEmpty()) {
                flatNodes.get(0).outNameOffset = 0;
            }
            boolean fits = true;
            for (int i = 1; i < flatNodes.size(); i++) {
                ModsRpf7.Node node = flatNodes.get(i);
                String name = node.name != null ? node.name : "";
                Integer prev = seen.get(name);
                if (prev != null) {
                    node.outNameOffset = prev;
                } else {
                    while ((out.size() & mask) != 0) out.write(0);
                    int shiftedOff = out.size() >>> shift;
                    if (shiftedOff > 0xFFFF) {
                        fits = false;
                        break;
                    }
                    node.outNameOffset = shiftedOff;
                    seen.put(name, shiftedOff);
                    out.write(name.getBytes(StandardCharsets.US_ASCII));
                    out.write(0);
                }
            }
            if (!fits) continue;
            while ((out.size() & 15) != 0) out.write(0);
            // Verify RPF7 reader (ModsRpf7.parseTree) will compute this exact same shift from names.length!
            // parseTree rule: shift = 0; while ((namesLen >>> shift) > 0x10000 && shift < 8) shift++;
            int totalLen = out.size();
            int readerShift = 0;
            while ((totalLen >>> readerShift) > 0x10000 && readerShift < 8) {
                readerShift++;
            }
            if (readerShift == shift) {
                return out.toByteArray();
            }
            // If namesLen grew across boundary (e.g. > 65535 on shift=0), retry with readerShift!
        }
        throw new IOException("RPF7 name table exceeds 16 MB limit");
    }

    // =========================================================================
    // 5. Dual-Build TFIT2 Loader & Magic-Byte Sniffing
    // =========================================================================

    public static byte[] loadTfit2BlobDual(Context ctx) {
        return Rpf7Tfit2Loader.readFromContext(ctx);
    }

    /**
     * Sniffs archive container magic bytes (and ZIP EOCD for preamble/SFX ZIPs) to resolve
     * mismatched extensions symmetrically:
     *   - Promotes ZIP-structured OpenIV packages (root assembly.xml OR 1-level wrapper
     *     &lt;dir&gt;/assembly.xml + &lt;dir&gt;/content/) to ".oiv".
     *   - Demotes non-OIV ".oiv" ZIPs cleanly to ".zip".
     *   - Detects RAR, 7z, RPF7 regardless of filename extension.
     */
    public static String sniffArchiveLowerName(File file, String lowerName) {
        String safeLower = (lowerName != null) ? lowerName.toLowerCase(Locale.ROOT) : "";
        if (file == null || !file.isFile() || file.length() < 8L) return safeLower;
        byte[] h = new byte[8];
        try (FileInputStream fis = new FileInputStream(file)) {
            if (readFully(fis, h, 0, 8) < 8) return safeLower;
        } catch (IOException e) {
            return safeLower;
        }
        // RAR4 / RAR5: "Rar!\x1A\x07"
        if (h[0] == 'R' && h[1] == 'a' && h[2] == 'r' && h[3] == '!' && h[4] == 0x1A && h[5] == 0x07) {
            return safeLower.endsWith(".rar") ? safeLower : (safeLower + ".rar");
        }
        // 7-Zip: 37 7A BC AF 27 1C
        if (h[0] == 0x37 && h[1] == 0x7A && (h[2] & 0xFF) == 0xBC && (h[3] & 0xFF) == 0xAF
                && h[4] == 0x27 && h[5] == 0x1C) {
            return safeLower.endsWith(".7z") ? safeLower : (safeLower + ".7z");
        }
        // RPF7: "RPF7" LE (37 46 50 52)
        if (readLeInt(h, 0) == MAGIC_RPF7) {
            return safeLower.endsWith(".rpf") ? safeLower : (safeLower + ".rpf");
        }
        // ZIP / OIV at byte 0 ("PK\x03\x04", "PK\x05\x06", "PK\x07\x08")
        boolean pkMagic = (h[0] == 'P' && h[1] == 'K'
                && ((h[2] == 3 && h[3] == 4) || (h[2] == 5 && h[3] == 6) || (h[2] == 7 && h[3] == 8)));
        if (pkMagic) {
            int state = inspectZipOpenIvState(file);
            if (state == 1) {
                return promoteToOivName(safeLower);
            }
            return demoteToZipName(safeLower);
        }
        // Fallback for ZIPs with leading preamble / SFX bytes (byte 0 != PK\x03\x04)
        if (file.length() >= 22L && (safeLower.endsWith(".zip") || safeLower.endsWith(".oiv")
                || hasZipEocdInTail(file))) {
            int state = inspectZipOpenIvState(file);
            if (state == 1) {
                return promoteToOivName(safeLower);
            } else if (state == 0) {
                return demoteToZipName(safeLower);
            }
        }
        return safeLower;
    }

    private static String promoteToOivName(String lowerName) {
        if (lowerName.endsWith(".oiv")) return lowerName;
        if (lowerName.endsWith(".zip")) {
            return lowerName.substring(0, lowerName.length() - 4) + ".oiv";
        }
        return lowerName + ".oiv";
    }

    private static String demoteToZipName(String lowerName) {
        if (lowerName.endsWith(".oiv")) {
            return lowerName.substring(0, lowerName.length() - 4) + ".zip";
        }
        if (lowerName.endsWith(".zip")) return lowerName;
        return lowerName + ".zip";
    }

    /**
     * Checks in a single ZipFile pass whether a ZIP archive is an OpenIV package:
     *   - Root assembly.xml (case-insensitive, stripping leading '/', '\', './')
     *   - OR 1-level wrapper folder (&lt;dir&gt;/assembly.xml, with or without sibling content/ dir)
     * Tolerates leading ZIP preamble/SFX bytes via ZipFile's EOCD reader.
     */
    public static boolean isZipOpenIvPackage(File file) {
        return inspectZipOpenIvState(file) == 1;
    }

    /**
     * Returns: 1 = valid ZIP with OpenIV assembly.xml, 0 = valid non-OIV ZIP, -1 = not a valid ZIP.
     */
    private static int inspectZipOpenIvState(File file) {
        if (file == null || !file.isFile() || file.length() < 22L) return -1;
        try (ZipFile zf = new ZipFile(file)) {
            boolean hasWrappedAssembly = false;
            Enumeration<? extends ZipEntry> en = zf.entries();
            while (en.hasMoreElements()) {
                ZipEntry e = en.nextElement();
                if (e == null) continue;
                String raw = e.getName();
                if (raw == null || raw.isEmpty()) continue;
                String norm = normalizeZipEntryForOivCheck(raw);
                if (norm.isEmpty()) continue;

                boolean isDir = e.isDirectory() || norm.endsWith("/");
                String trimmed = isDir ? norm.substring(0, norm.length() - 1) : norm;
                if (trimmed.isEmpty()) continue;

                if (!isDir && "assembly.xml".equals(trimmed)) {
                    return 1;
                }

                int slash = trimmed.indexOf('/');
                if (!isDir && slash > 0) {
                    String firstSeg = trimmed.substring(0, slash);
                    if (!"__macosx".equals(firstSeg)) {
                        String rest = trimmed.substring(slash + 1);
                        if ("assembly.xml".equals(rest)) {
                            if (!isLowPriorityArchivePath(firstSeg)) {
                                return 1;
                            }
                            hasWrappedAssembly = true;
                        }
                    }
                }
            }
            return hasWrappedAssembly ? 1 : 0;
        } catch (Throwable ignored) {
            return -1;
        }
    }

    private static String normalizeZipEntryForOivCheck(String raw) {
        String p = raw.replace('\\', '/').trim();
        while (p.startsWith("/") || p.startsWith("./")) {
            if (p.startsWith("/")) p = p.substring(1);
            else p = p.substring(2);
        }
        while (p.contains("//")) p = p.replace("//", "/");
        return p.toLowerCase(Locale.ROOT);
    }

    private static boolean hasZipEocdInTail(File file) {
        long len = file.length();
        if (len < 22L) return false;
        int tailLen = (int) Math.min(len, 4096L);
        byte[] buf = new byte[tailLen];
        try (RandomAccessFile raf = new RandomAccessFile(file, "r")) {
            raf.seek(len - tailLen);
            int got = readFullyRaf(raf, buf, 0, tailLen);
            for (int i = got - 22; i >= 0; i--) {
                if (buf[i] == 'P' && buf[i + 1] == 'K' && buf[i + 2] == 5 && buf[i + 3] == 6) {
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    /**
     * Detects an unpacked OpenIV package tree (root assembly.xml OR 1-level wrapper dir containing
     * assembly.xml) inside an extracted folder and packs that tree into a temporary .oiv ZIP
     * using fast level-0 streaming so ModsOiv.parseAndPlan can install unpacked OIVs from
     * .zip/.rar/.7z archives. Returns null if no unpacked OIV tree is found or packing fails.
     */
    public static File repackUnpackedOivToTempZip(File rootDir, File cacheDir) {
        if (rootDir == null || !rootDir.isDirectory()) return null;
        File oivRoot = findUnpackedOivRootDir(rootDir);
        if (oivRoot == null) return null;

        File targetDir = cacheDir;
        if (targetDir == null) {
            targetDir = rootDir.getParentFile();
            if (targetDir == null) targetDir = new File(System.getProperty("java.io.tmpdir"));
        }
        if (!targetDir.exists()) targetDir.mkdirs();

        File out = new File(targetDir, "unpacked_oiv_" + System.nanoTime() + ".oiv");
        String outCanon = canonicalPathOf(out);
        byte[] copyBuf = new byte[65536];
        int[] writtenCount = new int[] { 0 };
        try (ZipOutputStream zos = new ZipOutputStream(new FileOutputStream(out))) {
            zos.setLevel(Deflater.NO_COMPRESSION); // Fast single-pass streaming, zero CPU overhead
            packDirToZip(oivRoot, "", outCanon, zos, copyBuf, writtenCount);
        } catch (Throwable t) {
            try { out.delete(); } catch (Throwable ignored) {}
            return null;
        }
        if (writtenCount[0] <= 0 || !out.isFile() || out.length() <= 22L) {
            try { out.delete(); } catch (Throwable ignored) {}
            return null;
        }
        return out;
    }

    private static File findUnpackedOivRootDir(File rootDir) {
        if (hasDirectFileIgnoreCase(rootDir, "assembly.xml")) {
            return rootDir;
        }
        File[] kids = rootDir.listFiles();
        if (kids == null) return null;
        File bestWithContent = null;
        File bestNoContent = null;
        for (File sub : kids) {
            if (sub == null || !sub.isDirectory()) continue;
            String name = sub.getName();
            if (name.startsWith(".") || "__MACOSX".equalsIgnoreCase(name)) continue;
            if (!hasDirectFileIgnoreCase(sub, "assembly.xml")) continue;
            boolean lowPrio = isLowPriorityArchivePath(name);
            boolean hasContent = hasDirectDirIgnoreCase(sub, "content");
            if (hasContent) {
                if (bestWithContent == null || (!lowPrio && isLowPriorityArchivePath(bestWithContent.getName()))) {
                    bestWithContent = sub;
                }
            } else {
                if (bestNoContent == null || (!lowPrio && isLowPriorityArchivePath(bestNoContent.getName()))) {
                    bestNoContent = sub;
                }
            }
        }
        return bestWithContent != null ? bestWithContent : bestNoContent;
    }

    private static boolean hasDirectFileIgnoreCase(File dir, String targetName) {
        File direct = new File(dir, targetName);
        if (direct.isFile()) return true;
        File[] kids = dir.listFiles();
        if (kids == null) return false;
        for (File k : kids) {
            if (k != null && k.isFile() && k.getName().equalsIgnoreCase(targetName)) return true;
        }
        return false;
    }

    private static boolean hasDirectDirIgnoreCase(File dir, String targetName) {
        File direct = new File(dir, targetName);
        if (direct.isDirectory()) return true;
        File[] kids = dir.listFiles();
        if (kids == null) return false;
        for (File k : kids) {
            if (k != null && k.isDirectory() && k.getName().equalsIgnoreCase(targetName)) return true;
        }
        return false;
    }

    private static void packDirToZip(File dir, String relPrefix, String outCanon,
                                     ZipOutputStream zos, byte[] buf, int[] count) throws IOException {
        File[] kids = dir.listFiles();
        if (kids == null) return;
        for (File f : kids) {
            if (f == null) continue;
            String name = f.getName();
            if (f.isDirectory()) {
                if ("__MACOSX".equalsIgnoreCase(name)) continue;
                String nextRel = relPrefix.isEmpty() ? name : (relPrefix + "/" + name);
                packDirToZip(f, nextRel, outCanon, zos, buf, count);
            } else if (f.isFile()) {
                if (canonicalPathOf(f).equals(outCanon)) continue;
                String entryName;
                if (relPrefix.isEmpty() && "assembly.xml".equalsIgnoreCase(name)) {
                    entryName = "assembly.xml";
                } else {
                    entryName = relPrefix.isEmpty() ? name : (relPrefix + "/" + name);
                }
                zos.putNextEntry(new ZipEntry(entryName));
                try (FileInputStream fis = new FileInputStream(f)) {
                    int n;
                    while ((n = fis.read(buf)) > 0) {
                        zos.write(buf, 0, n);
                    }
                }
                zos.closeEntry();
                count[0]++;
            }
        }
    }

    /**
     * Sniffs the first header bytes of a SAF ContentResolver stream ONLY when displayName has a
     * missing or unrecognized extension (e.g. extensionless SAF URIs or ".oiv.bin"/".zip.tmp"),
     * returning displayName with the detected canonical extension appended.
     */
    public static String sniffStreamExtension(Context ctx, Uri uri, String displayName) {
        String base = (displayName != null && !displayName.trim().isEmpty())
                ? displayName.trim() : "mod_file";
        String lo = base.toLowerCase(Locale.ROOT);
        if (hasKnownModExtension(lo)) {
            return displayName != null ? displayName : base;
        }
        if (ctx == null || uri == null) {
            return displayName != null ? displayName : base;
        }
        byte[] head = new byte[64];
        int got = 0;
        try {
            ContentResolver cr = ctx.getContentResolver();
            if (cr == null) return displayName != null ? displayName : base;
            try (InputStream is = cr.openInputStream(uri)) {
                if (is == null) return displayName != null ? displayName : base;
                while (got < head.length) {
                    int r = is.read(head, got, head.length - got);
                    if (r < 0) break;
                    got += r;
                }
            }
        } catch (Throwable ignored) {
            return displayName != null ? displayName : base;
        }
        if (got < 4) return displayName != null ? displayName : base;

        String ext = detectExtensionFromMagicBytes(head, got, lo);
        if (ext == null || ext.isEmpty()) {
            return displayName != null ? displayName : base;
        }
        return base + ext;
    }

    private static boolean hasKnownModExtension(String lo) {
        if (lo == null || lo.isEmpty()) return false;
        return lo.endsWith(".zip") || lo.endsWith(".rar") || lo.endsWith(".7z")
                || lo.endsWith(".oiv") || lo.endsWith(".rpf")
                || isRsc7Extension(lo)
                || lo.endsWith(".awc") || lo.endsWith(".oac") || lo.endsWith(".rel")
                || lo.endsWith(".gxt2") || lo.endsWith(".meta") || lo.endsWith(".xml")
                || lo.endsWith(".dat") || lo.endsWith(".cfg") || lo.endsWith(".ini")
                || lo.endsWith(".cut") || lo.endsWith(".nametable")
                || lo.endsWith(".obj") || lo.endsWith(".fbx") || lo.endsWith(".glb")
                || lo.endsWith(".gltf") || lo.endsWith(".dae") || lo.endsWith(".stl")
                || lo.endsWith(".ply") || lo.endsWith(".blend");
    }

    private static String detectExtensionFromMagicBytes(byte[] h, int len, String lowerBase) {
        // ZIP / OIV: PK\x03\x04 or PK\x05\x06
        if (h[0] == 'P' && h[1] == 'K' && ((h[2] == 3 && h[3] == 4) || (h[2] == 5 && h[3] == 6))) {
            if (lowerBase.contains(".oiv.")) return ".oiv";
            return ".zip";
        }
        // RAR4 / RAR5: "Rar!\x1A\x07"
        if (len >= 6 && h[0] == 'R' && h[1] == 'a' && h[2] == 'r' && h[3] == '!' && h[4] == 0x1A && h[5] == 0x07) {
            return ".rar";
        }
        // 7-Zip: 37 7A BC AF 27 1C
        if (len >= 6 && h[0] == 0x37 && h[1] == 0x7A && (h[2] & 0xFF) == 0xBC
                && (h[3] & 0xFF) == 0xAF && h[4] == 0x27 && h[5] == 0x1C) {
            return ".7z";
        }
        int magic = readLeInt(h, 0);
        // RPF7
        if (magic == MAGIC_RPF7) {
            return ".rpf";
        }
        // RSC7: preserve original RSC7 ext embedded before .bin/.tmp if present, else infer from version
        if (magic == MAGIC_RSC7) {
            String[] rscExts = { ".yft", ".ytd", ".ydr", ".ydd", ".ybn", ".ymap", ".ytyp", ".ymt",
                    ".ycd", ".ypt", ".ynv", ".yvr", ".ywr", ".yld", ".yed", ".ymf", ".ysc", ".ynd", ".yfd", ".ypdb" };
            for (String e : rscExts) {
                if (lowerBase.contains(e + ".")) return e;
            }
            if (len >= 8) {
                int ver = readLeInt(h, 4);
                if (ver == 162) return ".yft";
                if (ver == 13) return ".ytd";
                if (ver == 43) return ".ybn";
                if (ver == 46) return ".ycd";
                if (ver == 68) return ".ypt";
                if (ver == 2) return ".ymt";
            }
            return ".ydr";
        }
        // Binary PSO / RBF0 metadata
        if (magic == MAGIC_PSIN || magic == MAGIC_RBF0) {
            return ".meta";
        }
        // GLB ("glTF")
        if (magic == 0x46546C67) {
            return ".glb";
        }
        // Blender ("BLENDER")
        if (len >= 7 && h[0] == 'B' && h[1] == 'L' && h[2] == 'E' && h[3] == 'N'
                && h[4] == 'D' && h[5] == 'E' && h[6] == 'R') {
            return ".blend";
        }
        // Plain XML (UTF-8 / UTF-16LE / UTF-16BE + optional BOM)
        if (isPlainXmlBytes(h, len)) {
            if (lowerBase.contains(".meta")) return ".meta";
            return ".xml";
        }
        return null;
    }

    // =========================================================================
    // 6. OpenIV <xml> (Real XPath + Escaping) & <text> (Insert/Delete/Replace)
    // =========================================================================

    public static String patchXmlWithXPath(String xmlText, Element xmlCmdElement) {
        if (xmlText == null || xmlCmdElement == null) return xmlText;
        try {
            DocumentBuilderFactory dbf = DocumentBuilderFactory.newInstance();
            dbf.setNamespaceAware(false);
            dbf.setExpandEntityReferences(false);
            try { dbf.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true); } catch (Throwable ignored) {}
            DocumentBuilder db = dbf.newDocumentBuilder();
            String cleanXml = xmlText;
            while (!cleanXml.isEmpty() && cleanXml.charAt(0) == '\uFEFF') {
                cleanXml = cleanXml.substring(1);
            }
            Document doc = db.parse(new InputSource(new StringReader(cleanXml)));
            XPath xpath = XPathFactory.newInstance().newXPath();

            boolean modified = false;
            NodeList cmds = xmlCmdElement.getChildNodes();
            for (int i = 0; i < cmds.getLength(); i++) {
                Node cn = cmds.item(i);
                if (cn.getNodeType() != Node.ELEMENT_NODE) continue;
                Element cmd = (Element) cn;
                String op = cmd.getTagName().toLowerCase(Locale.ROOT);
                String xp = cmd.getAttribute("xpath");
                if (xp == null || xp.trim().isEmpty()) continue;

                NodeList targets = (NodeList) xpath.evaluate(xp.trim(), doc, XPathConstants.NODESET);
                if (targets == null || targets.getLength() == 0) continue;

                if ("remove".equals(op)) {
                    for (int t = targets.getLength() - 1; t >= 0; t--) {
                        Node target = targets.item(t);
                        Node parent = target.getParentNode();
                        if (parent != null) {
                            parent.removeChild(target);
                            modified = true;
                        }
                    }
                } else if ("add".equals(op)) {
                    String appendMode = cmd.getAttribute("append").toLowerCase(Locale.ROOT);
                    for (int t = 0; t < targets.getLength(); t++) {
                        Node target = targets.item(t);
                        Node parent = target.getParentNode();
                        Node refNode = null;
                        boolean useParent = false;
                        if ("first".equals(appendMode)) {
                            refNode = target.getFirstChild();
                        } else if ("before".equals(appendMode) && parent != null) {
                            refNode = target;
                            useParent = true;
                        } else if ("after".equals(appendMode) && parent != null) {
                            refNode = target.getNextSibling();
                            useParent = true;
                        }
                        NodeList kids = cmd.getChildNodes();
                        for (int k = 0; k < kids.getLength(); k++) {
                            Node imported = doc.importNode(kids.item(k), true);
                            if (useParent) {
                                parent.insertBefore(imported, refNode);
                            } else if ("first".equals(appendMode) && refNode != null) {
                                target.insertBefore(imported, refNode);
                            } else {
                                target.appendChild(imported);
                            }
                            modified = true;
                        }
                    }
                } else if ("replace".equals(op)) {
                    for (int t = 0; t < targets.getLength(); t++) {
                        Node target = targets.item(t);
                        if (target.getNodeType() == Node.ATTRIBUTE_NODE) {
                            target.setNodeValue(cmd.getTextContent());
                            modified = true;
                            continue;
                        }
                        Node parent = target.getParentNode();
                        if (parent == null) continue;
                        NodeList kids = cmd.getChildNodes();
                        boolean insertedElem = false;
                        for (int k = 0; k < kids.getLength(); k++) {
                            Node child = kids.item(k);
                            if (child.getNodeType() == Node.ELEMENT_NODE) {
                                parent.insertBefore(doc.importNode(child, true), target);
                                insertedElem = true;
                            }
                        }
                        if (insertedElem) {
                            parent.removeChild(target);
                            modified = true;
                        } else {
                            target.setTextContent(cmd.getTextContent());
                            modified = true;
                        }
                    }
                }
            }
            if (!modified) return xmlText;
            StringBuilder sb = new StringBuilder(xmlText.length() + 512);
            sb.append("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n");
            serializeNodeEscaped(doc.getDocumentElement(), sb);
            return ModsRpf7.adaptTextString(sb.toString());
        } catch (Throwable t) {
            return null; // Caller falls back to existing string patcher if XML isn't well-formed
        }
    }

    private static void serializeNodeEscaped(Node node, StringBuilder sb) {
        if (node == null) return;
        short type = node.getNodeType();
        if (type == Node.TEXT_NODE) {
            appendXmlEscaped(sb, node.getNodeValue(), false);
        } else if (type == Node.CDATA_SECTION_NODE) {
            sb.append("<![CDATA[").append(node.getNodeValue()).append("]]>");
        } else if (type == Node.COMMENT_NODE) {
            sb.append("<!--").append(node.getNodeValue()).append("-->");
        } else if (type == Node.ELEMENT_NODE) {
            String tag = node.getNodeName();
            sb.append('<').append(tag);
            NamedNodeMap attrs = node.getAttributes();
            if (attrs != null) {
                for (int i = 0; i < attrs.getLength(); i++) {
                    Node a = attrs.item(i);
                    sb.append(' ').append(a.getNodeName()).append("=\"");
                    appendXmlEscaped(sb, a.getNodeValue(), true);
                    sb.append('"');
                }
            }
            NodeList kids = node.getChildNodes();
            if (kids == null || kids.getLength() == 0) {
                sb.append(" />");
            } else {
                sb.append('>');
                for (int i = 0; i < kids.getLength(); i++) {
                    serializeNodeEscaped(kids.item(i), sb);
                }
                sb.append("</").append(tag).append('>');
            }
        }
    }

    private static void appendXmlEscaped(StringBuilder sb, String s, boolean attr) {
        if (s == null) return;
        for (int i = 0; i < s.length(); i++) {
            char c = s.charAt(i);
            if (c == '&') sb.append("&amp;");
            else if (c == '<') sb.append("&lt;");
            else if (c == '>') sb.append("&gt;");
            else if (attr && c == '"') sb.append("&quot;");
            else sb.append(c);
        }
    }

    /**
     * Full OpenIV <text> patcher supporting <add>, <insert where="Before|After" line="..." condition="Mask|Equal|Contains">,
     * <delete line="..." condition="...">, and <replace line="..." condition="..."> + x64->android adaptation.
     */
    public static String patchTextOpenIv(String originalText, Element textCmdElement) {
        if (originalText == null || textCmdElement == null) return originalText;
        String nl = originalText.contains("\r\n") ? "\r\n" : "\n";
        boolean trailingNewline = originalText.endsWith("\n");
        List<String> lines = new ArrayList<>();
        if (!originalText.isEmpty()) {
            String[] split = originalText.split("\\r?\\n", -1);
            int count = (trailingNewline && split.length > 0 && split[split.length - 1].isEmpty())
                    ? (split.length - 1) : split.length;
            for (int i = 0; i < count; i++) {
                lines.add(split[i]);
            }
        }
        boolean modified = false;

        NodeList cmds = textCmdElement.getChildNodes();
        for (int i = 0; i < cmds.getLength(); i++) {
            Node cn = cmds.item(i);
            if (cn.getNodeType() != Node.ELEMENT_NODE) continue;
            Element cmd = (Element) cn;
            String op = cmd.getTagName().toLowerCase(Locale.ROOT);
            String payload = cmd.getTextContent();
            if (payload == null) payload = "";
            payload = ModsRpf7.adaptTextString(payload);
            String lineSpec = cmd.getAttribute("line");
            String cond = cmd.getAttribute("condition").trim().toLowerCase(Locale.ROOT);
            String where = cmd.getAttribute("where").trim().toLowerCase(Locale.ROOT);

            if ("add".equals(op)) {
                lines.add(payload);
                modified = true;
            } else if ("insert".equals(op)) {
                int idx = findMatchingTextLine(lines, lineSpec, cond);
                if (idx >= 0) {
                    int pos = "before".equals(where) ? idx : (idx + 1);
                    lines.add(pos, payload);
                    modified = true;
                }
            } else if ("delete".equals(op)) {
                int idx = findMatchingTextLine(lines, lineSpec, cond);
                if (idx >= 0) {
                    lines.remove(idx);
                    modified = true;
                }
            } else if ("replace".equals(op)) {
                int idx = findMatchingTextLine(lines, lineSpec, cond);
                if (idx >= 0) {
                    lines.set(idx, payload);
                    modified = true;
                }
            }
        }
        if (!modified) return originalText;
        StringBuilder sb = new StringBuilder(originalText.length() + 256);
        for (int i = 0; i < lines.size(); i++) {
            if (i > 0) sb.append(nl);
            sb.append(lines.get(i));
        }
        if (trailingNewline && !lines.isEmpty()) {
            sb.append(nl);
        }
        return sb.toString();
    }

    private static int findMatchingTextLine(List<String> lines, String spec, String cond) {
        if (spec == null || spec.isEmpty()) return -1;
        // Numeric 1-based line number when condition is empty
        if (cond.isEmpty()) {
            try {
                int n = Integer.parseInt(spec.trim());
                int idx = n - 1;
                if (idx >= 0 && idx < lines.size()) return idx;
            } catch (NumberFormatException ignored) {}
        }
        String specTrim = spec.trim();
        boolean isEqual = "equal".equals(cond);
        boolean isContains = "contains".equals(cond);
        String specLower = isContains ? specTrim.toLowerCase(Locale.ROOT) : null;
        for (int i = 0; i < lines.size(); i++) {
            String cur = lines.get(i);
            if (isEqual) {
                if (cur.trim().equalsIgnoreCase(specTrim)) return i;
            } else if (isContains) {
                if (cur.toLowerCase(Locale.ROOT).contains(specLower)) return i;
            } else {
                // Default / "mask": zero-allocation O(N) wildcard '*' & '?' matching
                if (wildcardMatchIgnoreCase(cur.trim(), specTrim)) return i;
            }
        }
        return -1;
    }

    private static boolean wildcardMatchIgnoreCase(String text, String pattern) {
        int ti = 0, pi = 0, starIdx = -1, matchIdx = 0;
        int tLen = text.length(), pLen = pattern.length();
        while (ti < tLen) {
            if (pi < pLen && (pattern.charAt(pi) == '?'
                    || Character.toLowerCase(pattern.charAt(pi)) == Character.toLowerCase(text.charAt(ti)))) {
                ti++;
                pi++;
            } else if (pi < pLen && pattern.charAt(pi) == '*') {
                starIdx = pi++;
                matchIdx = ti;
            } else if (starIdx != -1) {
                pi = starIdx + 1;
                ti = ++matchIdx;
            } else {
                return false;
            }
        }
        while (pi < pLen && pattern.charAt(pi) == '*') {
            pi++;
        }
        return pi == pLen;
    }

    // =========================================================================
    // 7. 7-Zip Dictionary Clamping, Path Normalization & BCJ Offset
    // =========================================================================

    public static int decode7zLzma2DictSize(int propByte, long unpackSize, String archiveName) throws IOException {
        if (propByte > 40) {
            throw new ModsRpf7.ArchiveException(archiveName, "invalid LZMA2 dictionary property");
        }
        long dict = (propByte == 40) ? 0xFFFFFFFFL
                : ((long) (2 | (propByte & 1)) << (propByte / 2 + 11));
        return clamp7zDictSize(dict, unpackSize, archiveName, "LZMA2");
    }

    public static int clamp7zDictSize(long rawDict, long unpackSize, String archiveName, String codec) throws IOException {
        // Clamp dictionary allocation to actual folder unpackSize (fixes 7-Zip Ultra 128 MB dict on small mods!)
        long effective = rawDict;
        if (unpackSize > 0L && unpackSize < effective) {
            effective = unpackSize;
        }
        long maxAllowed = 128L * 1024L * 1024L;
        if (effective > maxAllowed) {
            throw new ModsRpf7.ArchiveException(archiveName,
                    codec + " dictionary too large (" + (effective / (1024L * 1024L)) + " MB)");
        }
        return (int) Math.max(4096L, effective);
    }

    public static String normalize7zArchivePath(String raw) {
        if (raw == null) return null;
        String p = raw.replace('\\', '/').trim();
        while (p.startsWith("/")) p = p.substring(1);
        if (p.isEmpty()) return null;
        String[] segs = p.split("/");
        StringBuilder sb = new StringBuilder(p.length());
        for (String seg : segs) {
            if (seg.isEmpty() || ".".equals(seg)) continue;
            if ("..".equals(seg)) return null;
            String clean = seg.replace(':', '_');
            if (sb.length() > 0) sb.append('/');
            sb.append(clean);
        }
        return sb.length() > 0 ? sb.toString() : null;
    }

    // =========================================================================
    // 8. 3D Model Fixes: TGA RLE + Grayscale, DDS DXT3/DX10/RGB24, glTF %20 URI
    // =========================================================================

    public static String urlDecodeUri(String uri) {
        if (uri == null || uri.indexOf('%') < 0) return uri;
        try {
            return URLDecoder.decode(uri.replace("+", "%2B"), "UTF-8");
        } catch (Throwable ignored) {
            return uri;
        }
    }

    /**
     * Two-pass downsampling Bitmap decoder (inJustDecodeBounds -> power-of-2 inSampleSize targeting
     * maxDim) to prevent 64-256 MB OOM crashes on 4K/8K 3D model textures.
     */
    public static Bitmap decodeBitmapDownsampled(byte[] bytes, int maxDim) {
        if (bytes == null || bytes.length == 0) return null;
        int limit = maxDim > 0 ? maxDim : MAX_TEX_DIM;
        try {
            BitmapFactory.Options opts = new BitmapFactory.Options();
            opts.inJustDecodeBounds = true;
            BitmapFactory.decodeByteArray(bytes, 0, bytes.length, opts);
            int w = opts.outWidth;
            int h = opts.outHeight;
            if (w <= 0 || h <= 0) return null;
            int sample = 1;
            while ((w / sample) > limit || (h / sample) > limit) {
                sample *= 2;
            }
            opts.inJustDecodeBounds = false;
            opts.inSampleSize = sample;
            opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
            return BitmapFactory.decodeByteArray(bytes, 0, bytes.length, opts);
        } catch (Throwable ignored) {
            return null;
        }
    }

    private static int computeDownsampleStep(int width, int height, int maxDim) {
        int step = 1;
        while ((width + step - 1) / step > maxDim || (height + step - 1) / step > maxDim) {
            step *= 2;
        }
        return step;
    }

    public static ModsModel3d.TextureImage decodeTgaFixed(String name, byte[] data) {
        if (data == null || data.length < 18) return null;
        int idLen = data[0] & 0xFF;
        int colorMapType = data[1] & 0xFF;
        int imageType = data[2] & 0xFF;
        if (colorMapType != 0) return null;
        if (imageType != 2 && imageType != 3 && imageType != 10 && imageType != 11) return null;

        int width = (data[12] & 0xFF) | ((data[13] & 0xFF) << 8);
        int height = (data[14] & 0xFF) | ((data[15] & 0xFF) << 8);
        int bpp = data[16] & 0xFF;
        int desc = data[17] & 0xFF;
        if (width <= 0 || height <= 0 || width > 8192 || height > 8192) return null;
        if (bpp != 8 && bpp != 24 && bpp != 32) return null;

        int bytesPerPx = bpp / 8;
        int src = 18 + idLen;
        if (src >= data.length) return null;
        boolean topOrigin = (desc & 0x20) != 0;

        int step = computeDownsampleStep(width, height, MAX_TEX_DIM);
        int outW = Math.max(1, (width + step - 1) / step);
        int outH = Math.max(1, (height + step - 1) / step);
        byte[] rgba = new byte[outW * outH * 4];

        if (imageType == 2 || imageType == 3) {
            if ((long) src + (long) width * height * bytesPerPx > data.length) return null;
            for (int oy = 0; oy < outH; oy++) {
                int dstY = oy * step;
                int sy = topOrigin ? dstY : (height - 1 - dstY);
                if (sy < 0 || sy >= height) continue;
                int rowSrcBase = src + sy * width * bytesPerPx;
                int rowOut = oy * outW * 4;
                for (int ox = 0; ox < outW; ox++) {
                    int sx = ox * step;
                    writeTgaPixel(data, rowSrcBase + sx * bytesPerPx, bytesPerPx, rgba, rowOut + ox * 4);
                }
            }
        } else {
            // RLE true-color (10) or RLE grayscale (11) — stride-sampled directly into <=512x512 buffer
            long totalPx = (long) width * height;
            long px = 0L;
            while (px < totalPx && src < data.length) {
                int hdr = data[src++] & 0xFF;
                int count = (hdr & 0x7F) + 1;
                if ((hdr & 0x80) != 0) {
                    if (src + bytesPerPx > data.length) break;
                    for (int k = 0; k < count && px < totalPx; k++, px++) {
                        int y = (int) (px / width);
                        int x = (int) (px % width);
                        int dstY = topOrigin ? y : (height - 1 - y);
                        if ((x % step) == 0 && (dstY % step) == 0) {
                            int ox = x / step;
                            int oy = dstY / step;
                            if (ox < outW && oy < outH) {
                                writeTgaPixel(data, src, bytesPerPx, rgba, (oy * outW + ox) * 4);
                            }
                        }
                    }
                    src += bytesPerPx;
                } else {
                    for (int k = 0; k < count && px < totalPx && src + bytesPerPx <= data.length; k++, px++) {
                        int y = (int) (px / width);
                        int x = (int) (px % width);
                        int dstY = topOrigin ? y : (height - 1 - y);
                        if ((x % step) == 0 && (dstY % step) == 0) {
                            int ox = x / step;
                            int oy = dstY / step;
                            if (ox < outW && oy < outH) {
                                writeTgaPixel(data, src, bytesPerPx, rgba, (oy * outW + ox) * 4);
                            }
                        }
                        src += bytesPerPx;
                    }
                }
            }
        }
        return new ModsModel3d.TextureImage(name, outW, outH, rgba);
    }

    private static void writeTgaPixel(byte[] src, int sOff, int bpp, byte[] dst, int dOff) {
        if (bpp == 1) {
            byte g = src[sOff];
            dst[dOff] = g;
            dst[dOff + 1] = g;
            dst[dOff + 2] = g;
            dst[dOff + 3] = (byte) 0xFF;
        } else {
            dst[dOff] = src[sOff + 2];     // R
            dst[dOff + 1] = src[sOff + 1]; // G
            dst[dOff + 2] = src[sOff];     // B
            dst[dOff + 3] = (bpp == 4) ? src[sOff + 3] : (byte) 0xFF;
        }
    }

    /**
     * Extended & downsampling DDS decoder supporting DXT1 (BC1), DXT3 (BC2), DXT5 (BC3),
     * DX10 extended header (BC1/BC2/BC3/RGBA/BGRA), and uncompressed 32-bit RGBA/BGRA & 24-bit RGB/BGR.
     * Directly stride-downsamples >512px textures to <=512x512 during decode so 2K/4K/8K DDS textures
     * allocate at most 1 MB.
     */
    public static ModsModel3d.TextureImage decodeDdsExtended(String name, byte[] data) {
        if (data == null || data.length < 128) return null;
        if (readLeInt(data, 0) != 0x20534444) return null; // "DDS "
        int height = readLeInt(data, 12);
        int width = readLeInt(data, 16);
        if (width <= 0 || height <= 0 || width > 8192 || height > 8192) return null;

        int pfFlags = readLeInt(data, 80);
        int fourCC = readLeInt(data, 84);
        int rgbBitCount = readLeInt(data, 88);
        int rMask = readLeInt(data, 92);
        int aMask = readLeInt(data, 104);
        int dataOff = 128;
        boolean hasAlpha = true;

        int mode = 0; // 1=BC1, 2=BC2(DXT3), 3=BC3(DXT5), 4=RGBA32, 5=BGRA32, 6=RGB24, 7=BGR24
        if ((pfFlags & 0x4) != 0) {
            if (fourCC == 0x31545844) { // DXT1
                mode = 1;
            } else if (fourCC == 0x33545844) { // DXT3
                mode = 2;
            } else if (fourCC == 0x35545844) { // DXT5
                mode = 3;
            } else if (fourCC == 0x30315844) { // DX10
                if (data.length < 148) return null;
                int dxgi = readLeInt(data, 128);
                dataOff = 148;
                if (dxgi == 71 || dxgi == 72) mode = 1;       // BC1
                else if (dxgi == 74 || dxgi == 75) mode = 2;  // BC2
                else if (dxgi == 77 || dxgi == 78) mode = 3;  // BC3
                else if (dxgi == 28 || dxgi == 29) mode = 4;  // R8G8B8A8
                else if (dxgi == 87 || dxgi == 91) mode = 5;  // B8G8R8A8
                else return null;
            } else {
                return null;
            }
        } else if ((pfFlags & 0x40) != 0 && rgbBitCount == 32) {
            mode = (rMask == 0x00FF0000) ? 5 : 4;
            hasAlpha = ((pfFlags & 0x1) != 0 || aMask != 0);
        } else if ((pfFlags & 0x40) != 0 && rgbBitCount == 24) {
            mode = (rMask == 0x00FF0000) ? 7 : 6;
        } else {
            return null;
        }

        int step = computeDownsampleStep(width, height, MAX_TEX_DIM);
        int outW = Math.max(1, (width + step - 1) / step);
        int outH = Math.max(1, (height + step - 1) / step);
        byte[] rgba = new byte[outW * outH * 4];

        if (mode == 4 || mode == 5) {
            if ((long) dataOff + (long) width * height * 4L > data.length) return null;
            for (int oy = 0; oy < outH; oy++) {
                int sy = oy * step;
                for (int ox = 0; ox < outW; ox++) {
                    int sx = ox * step;
                    int s = dataOff + (sy * width + sx) * 4;
                    int d = (oy * outW + ox) * 4;
                    if (mode == 4) {
                        rgba[d] = data[s]; rgba[d + 1] = data[s + 1]; rgba[d + 2] = data[s + 2];
                    } else {
                        rgba[d] = data[s + 2]; rgba[d + 1] = data[s + 1]; rgba[d + 2] = data[s];
                    }
                    rgba[d + 3] = hasAlpha ? data[s + 3] : (byte) 0xFF;
                }
            }
            return new ModsModel3d.TextureImage(name, outW, outH, rgba);
        }
        if (mode == 6 || mode == 7) {
            if ((long) dataOff + (long) width * height * 3L > data.length) return null;
            for (int oy = 0; oy < outH; oy++) {
                int sy = oy * step;
                for (int ox = 0; ox < outW; ox++) {
                    int sx = ox * step;
                    int s = dataOff + (sy * width + sx) * 3;
                    int d = (oy * outW + ox) * 4;
                    if (mode == 6) {
                        rgba[d] = data[s]; rgba[d + 1] = data[s + 1]; rgba[d + 2] = data[s + 2];
                    } else {
                        rgba[d] = data[s + 2]; rgba[d + 1] = data[s + 1]; rgba[d + 2] = data[s];
                    }
                    rgba[d + 3] = (byte) 0xFF;
                }
            }
            return new ModsModel3d.TextureImage(name, outW, outH, rgba);
        }

        // Block-compressed BC1 / BC2 (DXT3) / BC3 (DXT5) — stride-sampled blocks directly to <=512x512
        int bw = (width + 3) / 4;
        int bh = (height + 3) / 4;
        int blockSize = (mode == 1) ? 8 : 16;
        if ((long) dataOff + (long) bw * bh * blockSize > data.length) return null;
        int[] cR = new int[4], cG = new int[4], cB = new int[4], cA = new int[4];
        int[] aLut = new int[8];
        int blockStep = (step >= 4) ? (step / 4) : 1;
        int pxStep = (step >= 4) ? 4 : step;

        for (int by = 0; by < bh; by += blockStep) {
            for (int bx = 0; bx < bw; bx += blockStep) {
                int bo = dataOff + (by * bw + bx) * blockSize;
                int colorOff = (mode == 1) ? bo : (bo + 8);
                int c0 = (data[colorOff] & 0xFF) | ((data[colorOff + 1] & 0xFF) << 8);
                int c1 = (data[colorOff + 2] & 0xFF) | ((data[colorOff + 3] & 0xFF) << 8);
                cR[0] = ((c0 >> 11) & 31) * 255 / 31;
                cG[0] = ((c0 >> 5) & 63) * 255 / 63;
                cB[0] = (c0 & 31) * 255 / 31;
                cA[0] = 255;
                cR[1] = ((c1 >> 11) & 31) * 255 / 31;
                cG[1] = ((c1 >> 5) & 63) * 255 / 63;
                cB[1] = (c1 & 31) * 255 / 31;
                cA[1] = 255;
                if (mode != 1 || c0 > c1) {
                    cR[2] = (2 * cR[0] + cR[1]) / 3; cG[2] = (2 * cG[0] + cG[1]) / 3; cB[2] = (2 * cB[0] + cB[1]) / 3; cA[2] = 255;
                    cR[3] = (cR[0] + 2 * cR[1]) / 3; cG[3] = (cG[0] + 2 * cG[1]) / 3; cB[3] = (cB[0] + 2 * cB[1]) / 3; cA[3] = 255;
                } else {
                    cR[2] = (cR[0] + cR[1]) / 2; cG[2] = (cG[0] + cG[1]) / 2; cB[2] = (cB[0] + cB[1]) / 2; cA[2] = 255;
                    cR[3] = 0; cG[3] = 0; cB[3] = 0; cA[3] = 0;
                }
                int bits = readLeInt(data, colorOff + 4);
                long aBits = 0L;
                if (mode == 3) {
                    aLut[0] = data[bo] & 0xFF;
                    aLut[1] = data[bo + 1] & 0xFF;
                    if (aLut[0] > aLut[1]) {
                        for (int k = 1; k <= 6; k++) aLut[k + 1] = ((7 - k) * aLut[0] + k * aLut[1]) / 7;
                    } else {
                        for (int k = 1; k <= 4; k++) aLut[k + 1] = ((5 - k) * aLut[0] + k * aLut[1]) / 5;
                        aLut[6] = 0; aLut[7] = 255;
                    }
                    for (int k = 0; k < 6; k++) aBits |= ((long) (data[bo + 2 + k] & 0xFF)) << (k * 8);
                }

                for (int py = 0; py < 4; py += pxStep) {
                    int y = by * 4 + py;
                    if (y >= height) continue;
                    int oy = y / step;
                    if (oy >= outH) continue;
                    for (int px = 0; px < 4; px += pxStep) {
                        int x = bx * 4 + px;
                        if (x >= width) continue;
                        int ox = x / step;
                        if (ox >= outW) continue;
                        int pIdx = py * 4 + px;
                        int ci = (bits >>> (pIdx * 2)) & 3;
                        int alpha = cA[ci];
                        if (mode == 2) {
                            int ab = data[bo + (pIdx >>> 1)] & 0xFF;
                            int nib = ((pIdx & 1) == 0) ? (ab & 0xF) : (ab >>> 4);
                            alpha = nib * 17;
                        } else if (mode == 3) {
                            alpha = aLut[(int) ((aBits >>> (pIdx * 3)) & 7L)];
                        }
                        int d = (oy * outW + ox) * 4;
                        rgba[d] = (byte) cR[ci];
                        rgba[d + 1] = (byte) cG[ci];
                        rgba[d + 2] = (byte) cB[ci];
                        rgba[d + 3] = (byte) alpha;
                    }
                }
            }
        }
        return new ModsModel3d.TextureImage(name, outW, outH, rgba);
    }

    // =========================================================================
    // Low-Level Utility Helpers
    // =========================================================================

    public static File findFileCaseInsensitive(File root, String relPath) {
        if (root == null || relPath == null || relPath.isEmpty()) return null;
        File direct = new File(root, relPath);
        if (direct.exists()) return direct;
        String[] segs = relPath.replace('\\', '/').split("/");
        File cur = root;
        for (String seg : segs) {
            if (seg.isEmpty()) continue;
            File next = new File(cur, seg);
            if (next.exists()) {
                cur = next;
                continue;
            }
            File[] kids = cur.listFiles();
            if (kids == null) return null;
            File match = null;
            for (File k : kids) {
                if (k != null && k.getName().equalsIgnoreCase(seg)) {
                    match = k;
                    break;
                }
            }
            if (match == null) return null;
            cur = match;
        }
        return cur;
    }

    private static String relPathUnder(File root, File target, String fallback) {
        try {
            String rp = root.getAbsolutePath().replace('\\', '/');
            String tp = target.getAbsolutePath().replace('\\', '/');
            if (!rp.endsWith("/")) rp = rp + "/";
            if (tp.startsWith(rp)) return tp.substring(rp.length());
        } catch (Throwable ignored) {}
        return fallback;
    }

    private static String leafName(String path) {
        if (path == null) return "";
        String p = path.replace('\\', '/');
        int s = p.lastIndexOf('/');
        return s >= 0 ? p.substring(s + 1) : p;
    }

    private static String stripExt(String name) {
        int d = name.lastIndexOf('.');
        return d > 0 ? name.substring(0, d) : name;
    }

    private static int countChar(String s, char c) {
        if (s == null) return 0;
        int n = 0;
        for (int i = 0; i < s.length(); i++) {
            if (s.charAt(i) == c) n++;
        }
        return n;
    }

    private static int readFully(FileInputStream fis, byte[] buf, int off, int len) throws IOException {
        int tot = 0;
        while (tot < len) {
            int r = fis.read(buf, off + tot, len - tot);
            if (r < 0) break;
            tot += r;
        }
        return tot;
    }

    private static byte[] readFileBytes(File f) throws IOException {
        int len = (int) f.length();
        byte[] b = new byte[len];
        try (FileInputStream fis = new FileInputStream(f)) {
            int got = readFully(fis, b, 0, len);
            if (got < len) return Arrays.copyOf(b, got);
        }
        return b;
    }

    private static byte[] rawDeflate(byte[] input) {
        Deflater def = new Deflater(Deflater.DEFAULT_COMPRESSION, true);
        try {
            def.setInput(input);
            def.finish();
            ByteArrayOutputStream baos = new ByteArrayOutputStream(Math.max(256, input.length / 2));
            byte[] buf = new byte[8192];
            while (!def.finished()) {
                int n = def.deflate(buf);
                if (n <= 0) break;
                baos.write(buf, 0, n);
            }
            return baos.toByteArray();
        } finally {
            def.end();
        }
    }

    private static int readFullyRaf(RandomAccessFile raf, byte[] buf, int off, int len) throws IOException {
        int tot = 0;
        while (tot < len) {
            int r = raf.read(buf, off + tot, len - tot);
            if (r < 0) break;
            tot += r;
        }
        return tot;
    }

    private static int readLeInt(byte[] b, int o) {
        return (b[o] & 0xFF)
                | ((b[o + 1] & 0xFF) << 8)
                | ((b[o + 2] & 0xFF) << 16)
                | ((b[o + 3] & 0xFF) << 24);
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
        crc.update((s != null ? s : "").getBytes(StandardCharsets.UTF_8));
        return String.format(Locale.ROOT, "%08x", crc.getValue() & 0xFFFFFFFFL);
    }

    private static boolean isDefaultAppGameDir(Context ctx, String gameCanon) {
        if (ctx == null || gameCanon == null || gameCanon.isEmpty()) return false;
        try {
            File[] vols = ctx.getExternalFilesDirs(null);
            if (vols != null) {
                for (File vol : vols) {
                    if (vol == null) continue;
                    File g = findFileCaseInsensitive(vol, "game");
                    if (g == null) g = new File(vol, "game");
                    if (gameCanon.equals(canonicalPathOf(g))) return true;
                }
            }
        } catch (Throwable ignored) {}
        try {
            File ef = ctx.getExternalFilesDir("game");
            if (ef != null && gameCanon.equals(canonicalPathOf(ef))) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    private static void putLeInt(byte[] b, int o, int v) {
        b[o] = (byte) (v & 0xFF);
        b[o + 1] = (byte) ((v >>> 8) & 0xFF);
        b[o + 2] = (byte) ((v >>> 16) & 0xFF);
        b[o + 3] = (byte) ((v >>> 24) & 0xFF);
    }
}
