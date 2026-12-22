package com.d4trainer.plus;

import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.content.Context;
import android.os.Build;
import android.os.Debug;
import android.os.SystemClock;
import android.system.Os;
import android.system.OsConstants;
import java.io.FileInputStream;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.util.concurrent.ForkJoinPool;

/** Game process only. No file writes, Activity references or per-frame polling. */
public final class GamePressure implements Runnable {
    private static final GamePressure INSTANCE = new GamePressure();
    private ActivityManager manager;
    private ActivityManager.MemoryInfo info;
    private String session;
    private volatile boolean busy;
    private volatile long nextCheck;
    private long nextTrim;
    private boolean recorded;
    private long lastReport, nextReport;
    private boolean heavy;
    private long pageSize, lastRss, lastAllocated, nextPurge;
    private int purges;
    private static final long MIB = 1L << 20;

    public static void start(Context context, String engine, int tier, boolean mods) {
        if (Build.VERSION.SDK_INT < 30 || context == null) return;
        try {
            INSTANCE.manager = context.getApplicationContext().getSystemService(ActivityManager.class);
            INSTANCE.info = new ActivityManager.MemoryInfo();
            INSTANCE.heavy = LaunchCheck.heavy(context);
            INSTANCE.session = "D4-25M engine=" + engine + " tier=" + tier + " mods=" + mods
                    + " large=" + INSTANCE.heavy;
            INSTANCE.record("");
        } catch (RuntimeException ignored) {}
    }

    private void record(String detail) {
        try {
            if (manager != null)
                {
                    byte[] bytes=(session+detail).getBytes(StandardCharsets.US_ASCII);
                    manager.setProcessStateSummary(bytes.length<=128?bytes:java.util.Arrays.copyOf(bytes,128));
                }
        } catch (RuntimeException ignored) {}
    }

    public static void appendSession(StringBuilder report, ApplicationExitInfo exit) {
        try {
            byte[] data = exit.getProcessStateSummary();
            if (data == null || data.length > 128) return;
            String s = new String(data, StandardCharsets.US_ASCII);
            if (s.startsWith("D4-25S ") || s.startsWith("D4-25M ")) report.append(s).append('\n');
        } catch (RuntimeException ignored) {}
    }

    // Called by the existing two-second battery callback while resumed.
    public static void sample() {
        GamePressure self = INSTANCE;
        if (self.manager == null || self.busy || SystemClock.elapsedRealtime() < self.nextCheck) return;
        self.busy = true;
        try {
            ForkJoinPool.commonPool().execute(self);
        } catch (RuntimeException ignored) { self.busy = false; }
    }

    static boolean critical(boolean low, long available, long threshold) {
        return low && available > 0 && available <= threshold;
    }

    // Observe our process only. Prefer a short statm read over walking smaps.
    private final byte[] statm = new byte[96];

    // The first two fields are page counts. Require a complete resident field.
    static long residentFromStatm(byte[] data, int length, long pageBytes) {
        if (pageBytes <= 0) return 0;
        int i = 0;
        while (i < length && data[i] >= '0' && data[i] <= '9') i++;
        if (i == 0 || i == length || data[i] != ' ') return 0;
        while (i < length && data[i] == ' ') i++;
        long pages = 0;
        for (; i < length; i++) {
            int digit = data[i] - '0';
            if (data[i] == ' ') return pages <= Long.MAX_VALUE / pageBytes ? pages * pageBytes : 0;
            if (digit < 0 || digit > 9 || pages > (Long.MAX_VALUE - digit) / 10) return 0;
            pages = pages * 10 + digit;
        }
        return 0;
    }

    private long residentBytes() {
        try (FileInputStream in = new FileInputStream("/proc/self/statm")) {
            if (pageSize <= 0) pageSize = Os.sysconf(OsConstants._SC_PAGESIZE);
            int n = in.read(statm);
            return n > 0 ? residentFromStatm(statm,n,pageSize) : 0;
        } catch (IOException | RuntimeException unavailable) { return 0; }
    }

    static boolean shouldPurge(long idle, long rss, long priorRss, long released,
                               long available, long threshold) {
        if (idle < 16*MIB) return false;
        boolean tight = threshold > 0 && available > 0 && available <= threshold + 256*MIB;
        boolean grew = priorRss > 0 && rss - priorRss >= 64*MIB;
        return tight || grew || released >= 16*MIB || (rss >= 3072*MIB && idle >= 64*MIB);
    }

    static boolean nearLimit(long rss,long free,long limit){
        return rss>=2048*MIB && free>0 && limit>0 && free<=limit+768*MIB;
    }

    private void observeLargeAssets(long now, boolean low) {
        long rss = residentBytes();
        long allocated = Debug.getNativeHeapAllocatedSize();
        long idle = Debug.getNativeHeapFreeSize();
        boolean near=nearLimit(rss,info.availMem,info.threshold);
        boolean due = now >= nextPurge && (low || (near && idle>=24*MIB) || shouldPurge(idle, rss, lastRss,
                lastAllocated - allocated, info.availMem, info.threshold));
        lastAllocated = allocated;
        lastRss = rss;
        boolean purged = false;
        if (due) {
            nextPurge = now + (near ? 8000 : 12000);
            purged = D4ExtBridge.nativePurgeIdleHeap();
            if (purged) purges++;
        }
        if ((low && !recorded) || (now>=nextReport && (near || Math.abs(rss-lastReport)>=256*MIB || (purged && purges==1)))) {
            lastReport=rss;
            nextReport=now+30000;
            recorded = low;
            record(" rssMiB=" + (rss>>20) + " idleMiB=" + (idle>>20)
                    + " free=" + (info.availMem>>20) + " lim=" + (info.threshold>>20) + " p=" + purges);
        }
        if (low || near || (info.threshold > 0 && info.availMem < info.threshold + 512*MIB))
            nextCheck = now + (near ? 2000 : 4000);
    }

    @Override public void run() {
        long now = SystemClock.elapsedRealtime();
        nextCheck = now + 8000;
        try {
            manager.getMemoryInfo(info);
            boolean low = critical(info.lowMemory, info.availMem, info.threshold);
            // Lossless idle native-heap purge on background worker applies to all sessions
            // (guarded by idle >= 16 MiB, pressure/growth heuristics, and a 12s cooldown).
            observeLargeAssets(now, low);
            if (!low || now < nextTrim) return;
            nextTrim = now + 30000;
            D4ExtBridge.onTrimMemory(15);
        } catch (RuntimeException | LinkageError ignored) {
            nextCheck = now + 60000;
        } finally { busy = false; }
    }
}
