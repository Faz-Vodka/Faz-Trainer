package com.d4trainer.perf;
import android.graphics.Paint;
import android.graphics.Typeface;
import android.view.View;
public final class PerfRuntime {
    public static float getFontCenterOffset(Paint p) { return 0f; }
    public static Typeface getTypeface(String family, int style) { return null; }
    public static void reuseGradientDrawable(View v, int color, float radius, int strokeWidth, int strokeColor) {}
    public static void clearVehicleCache() {}
    public static void flushPendingPrefs(boolean sync) {}
}
