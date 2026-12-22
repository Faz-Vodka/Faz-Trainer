// SPDX-License-Identifier: GPL-3.0-only
// Added for FazTrainer, 2026-12-22.
package com.d4trainer.overlay;

import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.view.View;
import java.util.Arrays;

/** Performance HUD. Call frame(System.nanoTime()) once per presented GAME frame. */
public final class FazHud extends View {
    private static final int N = 600;
    private final float[] ms = new float[N];
    private int count, head;
    private long last, lastDraw;
    private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
    private final float dp;
    private float ramUsed, ramTotal, temp;

    public FazHud(Context c) {
        super(c);
        dp = c.getResources().getDisplayMetrics().density;
    }

    public synchronized void frame(long now) {
        if (last != 0) {
            ms[head] = (now - last) / 1e6f;
            head = (head + 1) % N;
            if (count < N) count++;
        }
        last = now;
        if (now - lastDraw > 500_000_000L) {
            lastDraw = now;
            postInvalidate();
        }
    }

    private void readSystem() {
        ActivityManager.MemoryInfo m = new ActivityManager.MemoryInfo();
        ((ActivityManager) getContext().getSystemService(Context.ACTIVITY_SERVICE)).getMemoryInfo(m);
        ramTotal = m.totalMem / 1073741824f;
        ramUsed = (m.totalMem - m.availMem) / 1073741824f;
        Intent b = getContext().registerReceiver(null, new IntentFilter(Intent.ACTION_BATTERY_CHANGED));
        if (b != null) temp = b.getIntExtra("temperature", 0) / 10f;
    }

    private void text(Canvas c, String s, float x, float y, float size, int color, Paint.Align a) {
        p.setTextSize(size * dp);
        p.setColor(color);
        p.setTextAlign(a);
        c.drawText(s, x * dp, y * dp, p);
    }

    private void row(Canvas c, String k, String v, float y) {
        text(c, k, 10, y, 9, 0xFFBBBBBB, Paint.Align.LEFT);
        text(c, v, 200, y, 9, 0xFFFFFFFF, Paint.Align.RIGHT);
    }

    private void box(Canvas c, float l, float t, float r, float b, int color) {
        p.setColor(color);
        c.drawRect(l * dp, t * dp, r * dp, b * dp, p);
    }

    @Override protected void onMeasure(int w, int h) {
        setMeasuredDimension((int) (210 * dp), (int) (196 * dp));
    }

    @Override protected synchronized void onDraw(Canvas c) {
        readSystem();
        float[] s = Arrays.copyOf(ms, count);
        Arrays.sort(s);
        float sum = 0;
        for (float v : s) sum += v;
        boolean ok = count > 0 && sum > 0;
        p.setTypeface(Typeface.DEFAULT_BOLD);
        box(c, 0, 0, 210, 196, 0xD9111216);
        text(c, "FazTrainer", 10, 16, 11, 0xFFFF7A1A, Paint.Align.LEFT);
        text(c, ok ? String.valueOf(Math.round(1000f * count / sum)) : "--", 10, 52, 36, 0xFFFFFFFF, Paint.Align.LEFT);
        text(c, "FPS", 90, 52, 11, 0xFFBBBBBB, Paint.Align.LEFT);
        for (int i = 0; i < Math.min(count, 190); i++) {
            float v = Math.min(ms[(head - 1 - i + N) % N], 66f);
            box(c, 199 - i, 100 - v * 0.6f, 200 - i, 100, 0xFFFF7A1A);
        }
        // "1% low" = FPS at the 99th percentile frame time, over the last 600 frames.
        row(c, "1% low", ok ? String.valueOf(Math.round(1000f / s[(int) ((count - 1) * 0.99f)])) : "--", 116);
        row(c, "0.1% low", ok ? String.valueOf(Math.round(1000f / s[(int) ((count - 1) * 0.999f)])) : "--", 130);
        row(c, "Frame time", ok ? String.format("%.1f ms", sum / count) : "--", 144);
        row(c, "Longest frame", ok ? String.format("%.1f ms", s[count - 1]) : "--", 158);
        row(c, "RAM", String.format("%.1f / %.1f GB", ramUsed, ramTotal), 172);
        row(c, "Battery temp", String.format("%.1f \u00B0C", temp), 186);
        postInvalidateDelayed(1000);
    }
}
