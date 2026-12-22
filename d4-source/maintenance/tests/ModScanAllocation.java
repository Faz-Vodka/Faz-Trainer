package com.thegwchr.fuzzy;

import com.sun.management.ThreadMXBean;
import java.lang.management.ManagementFactory;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Arrays;
import java.util.zip.ZipEntry;
import java.util.zip.ZipFile;
import java.util.zip.ZipOutputStream;

// Host JVM only. Counts cumulative allocations on the calling thread, not resident memory.
public final class ModScanAllocation {
    public static void main(String[] args) throws Exception {
        ThreadMXBean bean = (ThreadMXBean) ManagementFactory.getThreadMXBean();
        if (!bean.isThreadAllocatedMemorySupported()) throw new UnsupportedOperationException();
        bean.setThreadAllocatedMemoryEnabled(true);
        long tid = Thread.currentThread().getId();
        Path file = Files.createTempFile(Path.of(args[0]),"scan-", ".zip");
        try {
            try (ZipOutputStream z = new ZipOutputStream(Files.newOutputStream(file))) {
                for (int i=0;i<1024;i++) {
                    z.putNextEntry(new ZipEntry("android/pack"+(i%16)+"/model"+i+".ytd"));
                    z.closeEntry();
                }
            }
            try (ZipFile zip = new ZipFile(file.toFile())) {
                long[] allocated = new long[15];
                for (int i=-10;i<allocated.length;i++) {
                    long start = bean.getThreadAllocatedBytes(tid);
                    if (!ModVault.explicit(zip)) throw new AssertionError("ZIP not recognized");
                    if (i>=0) allocated[i]=bean.getThreadAllocatedBytes(tid)-start;
                }
                Arrays.sort(allocated);
                System.out.println(allocated[allocated.length/2]);
            }
        } finally { Files.deleteIfExists(file); }
    }
}
