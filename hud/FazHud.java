// SPDX-License-Identifier: GPL-3.0-only. FazTrainer HUD, 2026-12-22. Every value shown is measured.
package com.d4trainer.overlay;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.*;
import android.os.*;
import android.view.*;
import java.io.*;
import java.util.*;

public final class FazHud extends View {
    private static final int N = 3000, W = 210;
    private final float[] ms = new float[N];
    private int count, head;
    private long stamp, cpuLast, wallLast;
    private int[] cfg = FazMenu.DEF.clone();
    private float unit = 1, ramUsed, ramTotal, ramLow, temp, clock, busy;
    private int cpu, thermal;
    private float[] mem = new float[5]; // graphics, native, java, code, other (GB)
    private float swap, pss;
    private Map<String, Long> threads = new HashMap<>();
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final Typeface medium, bold, heavy, slant;
    private float gpuLoad = -1, headroom = -1;
    private long headroomAt;
    private long gpuAt;
    private final Handler ticker = new Handler(Looper.getMainLooper());
    private int tickNo;
    private float downX, downY;
    private int startX, startY;
    private boolean dragging;

    public FazHud(Context c) {
        super(c);
        medium = font("Inter-Medium.otf");
        bold = font("Inter-Bold.otf");
        heavy = font("Inter-ExtraBold.otf");
        slant = font("Inter-ExtraBoldItalic.otf");
    }

    private Typeface font(String n) {
        try { return Typeface.createFromAsset(getContext().getAssets(), "fazfonts/" + n); }
        catch (RuntimeException e) { return Typeface.DEFAULT_BOLD; }
    }

    private final Runnable tick = new Runnable() {
        @Override public void run() {
            update();
            ticker.postDelayed(this, 1000);
        }
    };

    @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); ticker.post(tick); }

    @Override protected void onDetachedFromWindow() {
        ticker.removeCallbacks(tick);
        super.onDetachedFromWindow();
    }

    private boolean on(int i) { return cfg[i] == 1; }

    private static String line1(String path) {
        try (BufferedReader r = new BufferedReader(new FileReader(path))) { return r.readLine(); }
        catch (Exception e) { return null; }
    }

    private static float num(String s) {
        if (s == null) return -1;
        try { return Float.parseFloat(s.replaceAll("[^0-9.]", "")); }
        catch (NumberFormatException e) { return -1; }
    }

    /** Android hides the kernel GPU counters on many phones; Android 16 offers GPU headroom instead. */
    private void readGpu() {
        float v = num(line1("/sys/class/kgsl/kgsl-3d0/gpu_busy_percentage"));
        if (v < 0) {
            String raw = line1("/sys/class/kgsl/kgsl-3d0/gpubusy");
            if (raw != null) {
                String[] f = raw.trim().split("\\s+");
                if (f.length == 2 && num(f[1]) > 0) v = 100 * num(f[0]) / num(f[1]);
            }
        }
        if (v < 0 && Build.VERSION.SDK_INT >= 36) {
            if (SystemClock.elapsedRealtime() - gpuAt < 1100) return;
            gpuAt = SystemClock.elapsedRealtime();
            try {
                float room = getContext().getSystemService(android.os.health.SystemHealthManager.class).getGpuHeadroom(null);
                if (!Float.isNaN(room)) v = 100 - room;
                else return;
            } catch (Throwable unsupported) { v = -1; }
        }
        gpuLoad = v < 0 ? -1 : Math.min(100, v) / 100f;
    }

    private String fgLine; // only set while framegen is on but not yet generating
    private int fgShown;   // measured fps on screen with framegen, 0 = not active

    private void readFg() {
        File dir = getContext().getFilesDir(), f = new File(dir, "faz_fg.txt");
        fgShown = 0;
        if (!new File(dir, "faz_fg.on").exists()) { fgLine = null; return; }
        String l = System.currentTimeMillis() - f.lastModified() > 5000 ? null : line1(f.getPath());
        if (l == null) { fgLine = "FG 2x: belum berjalan"; return; }
        int at = l.indexOf("tampil=");
        if (l.startsWith("FG2x aktif") && at >= 0) {
            fgShown = (int) num(l.substring(at + 7));
            fgLine = null;
        } else {
            int cut = l.indexOf(" |");
            String s = l.substring(0, cut < 0 ? l.length() : cut).replace("FG2x", "FG 2x:");
            fgLine = s.length() > 42 ? s.substring(0, 42) : s;
        }
    }

    private void readFrames() {
        File f = new File(getContext().getFilesDir(), "faz_fps.txt");
        long t = f.lastModified();
        if (System.currentTimeMillis() - t > 3000) { count = head = 0; return; }
        if (t == stamp) return;
        stamp = t;
        String l = line1(f.getPath());
        if (l == null) return;
        for (String v : l.trim().split(" ")) {
            float n = num(v);
            if (n <= 0) continue;
            ms[head] = n;
            head = (head + 1) % N;
            if (count < N) count++;
        }
    }

    private void readSystem() {
        ActivityManager.MemoryInfo m = new ActivityManager.MemoryInfo();
        ((ActivityManager) getContext().getSystemService(Context.ACTIVITY_SERVICE)).getMemoryInfo(m);
        ramTotal = m.totalMem / 1073741824f;
        ramUsed = (m.totalMem - m.availMem) / 1073741824f;
        ramLow = m.threshold / 1073741824f;
        Intent b = getContext().registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (b != null) temp = b.getIntExtra("temperature", 0) / 10f;
        if (Build.VERSION.SDK_INT >= 29)
            thermal = ((PowerManager) getContext().getSystemService(Context.POWER_SERVICE)).getCurrentThermalStatus();
        if (Build.VERSION.SDK_INT >= 30 && SystemClock.elapsedRealtime() - headroomAt >= 2000) {
            headroomAt = SystemClock.elapsedRealtime();
            float v = ((PowerManager) getContext().getSystemService(Context.POWER_SERVICE)).getThermalHeadroom(0);
            if (!Float.isNaN(v)) headroom = v; // 1.0 = severe throttling threshold
        }
        float sum = 0;
        int n = 0;
        for (int i = 0; i < Runtime.getRuntime().availableProcessors(); i++) {
            String d = "/sys/devices/system/cpu/cpu" + i + "/cpufreq/";
            float cur = num(line1(d + "scaling_cur_freq")), max = num(line1(d + "cpuinfo_max_freq"));
            if (cur > 0 && max > 0) { sum += cur / max; n++; }
        }
        clock = n > 0 ? sum / n : -1;
    }

    /** Busiest thread of this process: share of one core since the last sample. */
    private void readThreads(long wall) {
        Map<String, Long> next = new HashMap<>();
        long top = 0;
        String[] ids = new File("/proc/self/task").list();
        if (ids == null) return;
        for (String id : ids) {
            String s = line1("/proc/self/task/" + id + "/stat");
            if (s == null) continue;
            String[] f = s.substring(s.lastIndexOf(')') + 2).split(" ");
            long ticks = Long.parseLong(f[11]) + Long.parseLong(f[12]);
            next.put(id, ticks);
            Long old = threads.get(id);
            if (old != null) top = Math.max(top, ticks - old);
        }
        threads = next;
        if (wall > 0) busy = Math.min(1f, top * 10f / wall); // 100 ticks per second
    }

    private void readMemory() {
        Debug.MemoryInfo d = new Debug.MemoryInfo();
        Debug.getMemoryInfo(d);
        String[] keys = {"graphics", "native-heap", "java-heap", "code", "private-other"};
        for (int i = 0; i < 5; i++) mem[i] = Math.max(0, num(d.getMemoryStat("summary." + keys[i]))) / 1048576f;
        swap = Math.max(0, num(d.getMemoryStat("summary.total-swap"))) / 1048576f;
        pss = d.getTotalPss() / 1048576f;
    }

    private void update() {
        cfg = FazMenu.load(getContext());
        setVisibility(on(0) ? VISIBLE : GONE);
        if (!on(0)) return;
        readFrames();
        readFg();
        readSystem();
        if (on(8)) readGpu();
        long now = SystemClock.elapsedRealtime(), used = android.os.Process.getElapsedCpuTime();
        long wall = wallLast == 0 ? 0 : now - wallLast;
        if (wall > 0) cpu = (int) (100 * (used - cpuLast) / (wall * Runtime.getRuntime().availableProcessors()));
        wallLast = now;
        cpuLast = used;
        if (on(8)) readThreads(wall);
        if (on(9) && tickNo++ % 6 == 0) readMemory(); // costly, every 6 s
        place();
        requestLayout();
        invalidate();
    }

    private android.util.DisplayMetrics screen() {
        android.util.DisplayMetrics d = new android.util.DisplayMetrics();
        ((WindowManager) getContext().getSystemService(Context.WINDOW_SERVICE)).getDefaultDisplay().getRealMetrics(d);
        return d;
    }

    private void place() {
        if (!(getLayoutParams() instanceof WindowManager.LayoutParams)) return;
        WindowManager.LayoutParams lp = (WindowManager.LayoutParams) getLayoutParams();
        measure(0, 0);
        int flag = WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE;
        lp.flags = on(11) ? (lp.flags & ~flag) | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL : lp.flags | flag;
        lp.flags |= WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
        if (Build.VERSION.SDK_INT >= 28) lp.layoutInDisplayCutoutMode = Build.VERSION.SDK_INT >= 30 ? 3 : 1;
        if (!dragging) {
            android.util.DisplayMetrics d = screen();
            lp.x = (d.widthPixels - getMeasuredWidth()) * cfg[1] / 100;
            lp.y = (d.heightPixels - getMeasuredHeight()) * cfg[2] / 100;
        }
        ((WindowManager) getContext().getSystemService(Context.WINDOW_SERVICE)).updateViewLayout(this, lp);
    }

    /** "Geser HUD" on: drag the panel anywhere; the position is saved on release. */
    @Override public boolean onTouchEvent(MotionEvent e) {
        if (!on(11)) return false;
        WindowManager.LayoutParams lp = (WindowManager.LayoutParams) getLayoutParams();
        android.util.DisplayMetrics d = screen();
        int maxX = Math.max(1, d.widthPixels - getWidth()), maxY = Math.max(1, d.heightPixels - getHeight());
        if (e.getAction() == MotionEvent.ACTION_DOWN) {
            dragging = true;
            downX = e.getRawX(); downY = e.getRawY(); startX = lp.x; startY = lp.y;
        } else if (e.getAction() == MotionEvent.ACTION_MOVE) {
            lp.x = Math.max(0, Math.min(maxX, startX + (int) (e.getRawX() - downX)));
            lp.y = Math.max(0, Math.min(maxY, startY + (int) (e.getRawY() - downY)));
            ((WindowManager) getContext().getSystemService(Context.WINDOW_SERVICE)).updateViewLayout(this, lp);
        } else {
            cfg[1] = Math.round(lp.x * 100f / maxX);
            cfg[2] = Math.round(lp.y * 100f / maxY);
            FazMenu.save(getContext(), 1, Math.round(lp.x * 100f / maxX));
            FazMenu.save(getContext(), 2, Math.round(lp.y * 100f / maxY));
            dragging = false;
        }
        return true;
    }

    private int height() {
        return 30 + (on(5) ? (fgLine != null ? 62 : 50) : 0) + (on(6) ? 64 : 0) + (on(7) ? 36 : 0) + (on(10) ? 36 : 0)
                + (on(8) ? (gpuLoad >= 0 ? 100 : 86) : 0) + (on(9) ? 98 : 0);
    }

    @Override protected void onMeasure(int w, int h) {
        android.util.DisplayMetrics d = getResources().getDisplayMetrics();
        unit = Math.min(d.widthPixels * 0.175f / W * cfg[3] / 100f, d.heightPixels * 0.98f / height());
        setMeasuredDimension((int) (W * unit), (int) (height() * unit));
    }

    private void text(Canvas c, String s, float x, float y, float size, int color, Typeface t, boolean right) {
        p.setTypeface(t);
        p.setTextSize(size);
        p.setColor(color);
        p.setTextAlign(right ? Paint.Align.RIGHT : Paint.Align.LEFT);
        c.drawText(s, x, y, p);
    }

    private void box(Canvas c, float l, float t, float r, float b, int color) {
        p.setColor(color);
        c.drawRect(l, t, r, b, p);
    }

    private void bar(Canvas c, String k, float frac, String v, float y) {
        text(c, k, 10, y, 8, 0xFFB5B1AE, medium, false);
        box(c, 80, y - 4.5f, 160, y - 2, 0x33FFFFFF);
        if (frac > 0) box(c, 80, y - 4.5f, 80 + 80 * Math.min(1, frac), y - 2, 0xFFFFFFFF);
        text(c, v, 200, y, 8, -1, bold, true);
    }

    private static String pct(float f) { return f < 0 ? "--" : Math.round(f * 100) + "%"; }

    private static String gb(float v) { return String.format(Locale.US, "%.1f GB", v); }

    @Override protected void onDraw(Canvas c) {
        c.scale(unit, unit);
        p.setColor((cfg[4] * 255 / 100) << 24 | 0x1A1715);
        c.drawRoundRect(0, 0, W, height(), 8, 8, p);
        Bitmap mark = FazNeon.logo(getContext());
        if (mark != null) c.drawBitmap(mark, null, new RectF(7, 4, 27, 24), p);
        text(c, "VodFa", 30, 18.5f, 13, 0xFFFFD000, slant, false);
        text(c, "2.6", 200, 17, 8, 0xFF9A9693, medium, true);

        float[] s = new float[count];
        for (int i = 0; i < count; i++) s[i] = ms[(head - 1 - i + N) % N];
        float recent = 0, worst = 0;
        int frames = 0;
        for (int i = 0; i < count && recent < 1000; i++) { recent += s[i]; frames++; }
        for (int i = 0, t = 0; i < count && t < 60000; i++) { worst = Math.max(worst, s[i]); t += (int) s[i]; }
        float[] sorted = s.clone();
        Arrays.sort(sorted);
        float fps = frames > 0 ? 1000 * frames / recent : 0;
        float y = 27;
        if (on(5)) {
            String big = fgShown > 0 ? String.valueOf(fgShown) : count > 0 ? String.valueOf(Math.round(fps)) : "--";
            text(c, big, 9, y + 31, 38, -1, slant, false);
            float x = 13 + p.measureText(big);
            text(c, "FPS", x, y + 15, 11, 0xFFB5B1AE, slant, false);
            text(c, fgShown > 0 ? "FG 2x aktif" : "real FPS", x, y + 29, 9, 0xFFB5B1AE, medium, false);
            android.util.DisplayMetrics d = getResources().getDisplayMetrics();
            text(c, "Layar " + d.widthPixels + " \u00D7 " + d.heightPixels, 10, y + 44, 8, -1, bold, false);
            if (fgLine != null) {
                text(c, fgLine, 10, y + 56, 8, 0xFFFFD000, bold, false);
                y += 12;
            }
            y += 50;
        }
        if (on(6)) {
            box(c, 0, y, W, y + 0.7f, 0x33FFFFFF);
            text(c, "Real frame time", 10, y + 12, 8, 0xFFB5B1AE, medium, false);
            text(c, count > 0 ? String.format(Locale.US, "%.1f ms", recent / frames) : "--", 200, y + 12, 8, -1, bold, true);
            box(c, 26, y + 18, W, y + 61, 0x2AFF6B14);
            text(c, "33", 10, y + 33, 7, 0xFF9A9693, medium, false);
            text(c, "17", 10, y + 47, 7, 0xFF9A9693, medium, false);
            text(c, "ms", 10, y + 59, 7, 0xFF9A9693, medium, false);
            p.setColor(0xFFFF6B14);
            p.setStrokeWidth(1);
            for (int i = 0; i + 1 < Math.min(count, 184); i++)
                c.drawLine(W - i, y + 61 - Math.min(s[i], 50) * 0.86f, W - 1 - i, y + 61 - Math.min(s[i + 1], 50) * 0.86f, p);
            y += 64;
        }
        if (on(7)) {
            text(c, "1% low", 10, y + 12, 8, 0xFFB5B1AE, medium, false);
            text(c, "0.1% low", 55, y + 12, 8, 0xFFB5B1AE, medium, false);
            text(c, "Longest, last minute", 110, y + 12, 8, 0xFFB5B1AE, medium, false);
            text(c, count > 0 ? "" + Math.round(1000 / sorted[(int) ((count - 1) * 0.99f)]) : "--", 10, y + 27, 11, -1, heavy, false);
            text(c, count > 0 ? "" + Math.round(1000 / sorted[(int) ((count - 1) * 0.999f)]) : "--", 55, y + 27, 11, -1, heavy, false);
            text(c, count > 0 ? String.format(Locale.US, "%.1f ms", worst) : "--", 110, y + 27, 11, -1, heavy, false);
            y += 36;
        }
        if (on(10)) {
            box(c, 0, y, W, y + 0.7f, 0x33FFFFFF);
            String head1 = "Performa normal", tip = "Tidak ada batasan terdeteksi";
            if (thermal >= 2) { head1 = "HP kepanasan"; tip = "Turunkan grafis atau dinginkan HP"; }
            else if (busy > 0.85f) { head1 = "CPU thread is the limit"; tip = "Kurangi kepadatan dan jarak pandang"; }
            else if (ramTotal - ramUsed < ramLow * 1.5f) { head1 = "RAM hampir penuh"; tip = "Tutup aplikasi lain"; }
            text(c, head1, 10, y + 15, 10, -1, heavy, false);
            text(c, tip, 10, y + 28, 8, 0xFFB5B1AE, medium, false);
            y += 36;
        }
        if (on(8)) {
            box(c, 0, y, W, y + 0.7f, 0x33FFFFFF);
            if (gpuLoad >= 0) bar(c, "GPU", gpuLoad, pct(gpuLoad), y + 14);
            else y -= 14;
            bar(c, "CPU (game)", cpu / 100f, cpu + "%", y + 28);
            bar(c, "CPU clock", clock, pct(clock), y + 42);
            bar(c, "Busiest thread", busy, pct(busy), y + 56);
            bar(c, "RAM", ramTotal > 0 ? ramUsed / ramTotal : 0, gb(ramUsed), y + 70);
            bar(c, "Suhu baterai", temp / 60, Math.round(temp) + " \u00B0C", y + 84);
            String[] level = {"Normal", "Ringan", "Sedang", "Berat", "Kritis", "Darurat", "Mati"};
            bar(c, "Thermal", headroom, (headroom < 0 ? "" : pct(headroom) + " ") + level[Math.max(0, Math.min(6, thermal))], y + 98);
            y += 100;
        }
        if (on(9)) {
            box(c, 0, y, W, y + 0.7f, 0x33FFFFFF);
            text(c, "MEMORI GAME", 10, y + 14, 8, 0xFFB5B1AE, bold, false);
            text(c, gb(pss) + " of " + gb(ramTotal), 200, y + 14, 8, -1, bold, true);
            int[] col = {0xFFFFFFFF, 0xFFCFCBC8, 0xFFA29E9B, 0xFF7C7875, 0xFF5A5653};
            String[] names = {"Graphics", "Native", "Java", "Code", "Other"};
            float total = 0, x = 10;
            for (float v : mem) total += v;
            box(c, 10, y + 20, 200, y + 24, 0x33FFFFFF);
            for (int i = 0; i < 5; i++) {
                float w = total > 0 ? 190 * mem[i] / total : 0;
                box(c, x, y + 20, x + w, y + 24, col[i]);
                x += w;
                float lx = i % 2 == 0 ? 10 : 110, ly = y + 36 + (i / 2) * 12;
                box(c, lx, ly - 5, lx + 5, ly, col[i]);
                text(c, names[i], lx + 9, ly, 8, 0xFFB5B1AE, medium, false);
                text(c, String.format(Locale.US, "%.1f", mem[i]), lx + 90, ly, 8, -1, bold, true);
            }
            text(c, "Swap", 10, y + 78, 8, 0xFFB5B1AE, medium, false);
            text(c, gb(swap), 200, y + 78, 8, -1, bold, true);
            text(c, "RAM tersedia", 10, y + 91, 8, 0xFFB5B1AE, medium, false);
            text(c, gb(ramTotal - ramUsed), 200, y + 91, 8, -1, bold, true);
        }
    }
}
