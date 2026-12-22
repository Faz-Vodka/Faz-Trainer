package com.d4trainer.plus;

import android.content.Context;
import java.io.File;
import java.io.IOException;
import java.io.RandomAccessFile;
import java.util.Locale;

/** Read-only checks of RPF7 tables. Unknown formats and oversized tables
 * are unverified, never classified as damaged solely for being unfamiliar. */
final class PackCheck {
    private static final int DIR = 0x7fffff00;
    private static final String FEMALE = "mpHeist4_female.rpf";
    private int left = 12 * 1024 * 1024;
    private int tables = 384;
    private String required = FEMALE;
    private boolean heistVerified;
    private boolean heistPresent;
    private boolean playerTable;
    int largeItems;
    long largeBytes;
    String biggestName;
    long biggestBytes;

    boolean heavy() { return biggestBytes >= (64L<<20) || largeBytes >= (256L<<20); }
    boolean hasPlayers() { return playerTable; }

    // A DLC can split android/models/cdimages across dlc.rpf, dlc1.rpf, dlc2.rpf, ...
    // Only report absence if every effective part was readable.
    String heistIssue(Context context, Iterable<File> files) {
        return requiredIssue(context,files,FEMALE);
    }

    String requiredIssue(Context context, Iterable<File> files, String requiredName) {
        required = requiredName;
        boolean seen = false, unknown = false;
        heistPresent = false;
        for (File part : files) {
            heistVerified = false;
            String issue = inspect(context, part, true);
            if (issue != null && !required.equals(issue)) return part.getPath() + "\n" + issue;
            if (!heistVerified) unknown = true;
            seen = true;
        }
        return seen && !unknown && !heistPresent ? required : null;
    }

    // RSC7 virtual/physical page counts. Top four bits encode version, not size.
    private static long bytes(int f) {
        long pages = ((f>>>27)&1) + 2*((f>>>26)&1) + 4*((f>>>25)&1) + 8*((f>>>24)&1)
                + 16*((f>>>17)&127) + 32*((f>>>11)&63) + 64*((f>>>7)&15)
                + 128*((f>>>5)&3) + 256*((f>>>4)&1);
        return pages * (512L << (f&15));
    }

    private void players(byte[] entries, byte[] names, int shift) {
        int folder = child(entries,names,shift,0,"player_one");
        if (folder < 0 || word(entries,folder+4) != DIR) return;
        playerTable = true;
        int first = word(entries,folder+8), n = word(entries,folder+12);
        for (int i = first; i < first+n; ++i) {
            int p = i*16;
            if (word(entries,p+4) >= 0) continue;
            long size = bytes(word(entries,p+8)) + bytes(word(entries,p+12));
            if (size < (16L<<20)) continue;
            String item = name(names,(word(entries,p)&65535)<<shift).toLowerCase(Locale.ROOT);
            if (!item.endsWith(".ydd") && !item.endsWith(".ytd")) continue;
            largeItems++;
            largeBytes += size;
            if (size > biggestBytes) { biggestBytes = size; biggestName = item; }
        }
    }

    boolean exhausted() { return left < 32 || tables <= 0; }

    String inspect(Context context, File file, boolean heist) {
        if (exhausted() || !file.isFile()) return null;
        try (RandomAccessFile f = new RandomAccessFile(file, "r")) {
            return table(context, f, 0, f.length(), file.getName(), 0, heist);
        } catch (IOException | RuntimeException unavailable) {
            return null;
        }
    }

    private static int word(byte[] b, int i) {
        return (b[i] & 255) | ((b[i+1] & 255) << 8) | ((b[i+2] & 255) << 16) | (b[i+3] << 24);
    }

    private static String name(byte[] names, int offset) {
        if (offset < 0 || offset >= names.length) return "";
        int end = offset;
        while (end < names.length && end - offset < 256 && names[end] != 0) end++;
        if (end == names.length || names[end] != 0) return "";
        return new String(names, offset, end-offset, java.nio.charset.StandardCharsets.UTF_8);
    }

    private static int child(byte[] entries, byte[] names, int shift, int parent, String wanted) {
        int a = word(entries, parent + 8), n = word(entries, parent + 12);
        for (int i = a; i < a+n; i++) {
            int p = i * 16;
            if (wanted.equalsIgnoreCase(name(names, (word(entries,p) & 65535) << shift))) return p;
        }
        return -1;
    }

    private String table(Context context, RandomAccessFile f, long base, long len,
                         String file, int depth, boolean heist) throws IOException {
        if (exhausted()) return null;
        --tables;
        if (len < 16) return file;
        f.seek(base);
        byte[] header = new byte[16];
        f.readFully(header);
        if (word(header,0) != 0x52504637) return depth == 0 ? file : null;
        int count = word(header,4), size = word(header,8), enc = word(header,12);
        if (count <= 0) return file;
        if (size <= 0 || (size >>> 28) != 0) return null;
        long bytes = 16L + count * 16L + size;
        if (bytes > len) return file;
        if (bytes > 2 * 1024 * 1024 || bytes > left) return null;
        boolean plain = enc == 0 || enc == 0x4e45504f || enc == 0x0fffffff;
        if (!plain && (!heist || context == null || len > Integer.MAX_VALUE)) return null;
        left -= (int)bytes;
        byte[] entries = new byte[count*16], names = new byte[size];
        f.readFully(entries);
        f.readFully(names);
        if (!plain && WeaponAddOnScanner.decryptRpfTocTables(context, enc, entries, names,
                file, (int)len) < 0) return null;
        if (word(entries,4) != DIR) return file;
        int shift = 0;
        while ((size >>> shift) > 65536) ++shift;
        for (int p = 0; p < entries.length; p += 16) {
            int w0 = word(entries,p), w1 = word(entries,p+4);
            int w2 = word(entries,p+8), w3 = word(entries,p+12);
            if (w1 == DIR) {
                if (w2 < 0 || w3 < 0 || (long)w2 + w3 > count ||
                        (w3 > 0 && w2 <= p/16 && p/16 < w2+w3)) return file;
                continue;
            }
            int packed = (w0 >>> 16) | ((w1 & 255) << 16);
            long offset = ((w1 >>> 8) & 0x7fffff) * 512L;
            long span = packed != 0 ? packed : (w1 < 0 ? 0 : Integer.toUnsignedLong(w2));
            if (w1 < 0 && packed == 0xffffff && offset <= len-16) {
                f.seek(base+offset);
                f.readFully(header);
                if (word(header,0) != 0x37435352) {
                    span = (header[7]&255L) | ((header[14]&255L)<<8)
                            | ((header[5]&255L)<<16) | ((header[2]&255L)<<24);
                    if (span < 16) return file;
                }
            }
            if (offset > len || span > len-offset || (span != 0 && offset < bytes)
                    || (w1 < 0 && packed > 0 && packed < 16)) {
                String bad = name(names,(w0 & 65535) << shift);
                return bad.isEmpty() ? file : bad;
            }
            if (depth >= 2 || w1 < 0 || w3 != 0 || (packed != 0 && w2 != 0 && packed != w2)) continue;
            String leaf = name(names,(w0 & 65535) << shift);
            if (!leaf.toLowerCase(Locale.ROOT).endsWith(".rpf")) continue;
            if (heist && !leaf.equalsIgnoreCase(required)) continue;
            if (depth == 0 && file.equalsIgnoreCase("androidv.rpf")
                    && !leaf.equalsIgnoreCase("streamedpeds_players.rpf")) continue;
            String problem = table(context, f, base+offset, span, leaf, depth+1, false);
            if (problem != null) return problem;
        }
        if (file.equalsIgnoreCase("streamedpeds_players.rpf")) players(entries, names, shift);
        if (heist) {
            heistVerified = true;
            int folder = child(entries,names,shift,0,"android");
            if (folder < 0 || word(entries,folder+4) != DIR) return required;
            for (String part : new String[]{"models","cdimages"}) {
                folder = child(entries,names,shift,folder,part);
                if (folder < 0 || word(entries,folder+4) != DIR) return required;
            }
            int item = child(entries,names,shift,folder,required);
            if (item < 0 || word(entries,item+4) == DIR) return required;
            heistPresent = true;
        }
        return null;
    }
}
