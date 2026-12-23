package com.d4trainer.overlay;

import android.content.SharedPreferences;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowManager;
import java.lang.reflect.Method;

/** Geser menu lewat judulnya; tarik sudut kanan bawah daftar untuk mengubah ukurannya. */
public final class FazResize {
    private static Object menu;
    private static boolean dragging, moving;
    private static float startX, startY, downX, downY;
    private static int startW, startH, lastW, lastH;
    private static int winX, winY, headX, headY;
    private static long lastApply;

    public static void menu(Object m) { menu = m; }

    private static Object field(Object o, String name) throws Exception {
        return o.getClass().getField(name).get(o);
    }

    /** Pakai lagi posisi tersimpan setiap kali menu disusun ulang. */
    public static void position(Object m) {
        try {
            View root = (View) field(m, "k");
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) field(m, "s");
            if (root == null || lp == null) return;
            SharedPreferences p = root.getContext().getSharedPreferences("faz_menu_pos", 0);
            int x = p.getInt("x", lp.x), y = p.getInt("y", lp.y);
            int flags = lp.flags | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
            if (x == lp.x && y == lp.y && flags == lp.flags) return;
            lp.x = x;
            lp.y = y;
            lp.flags = flags;
            ((WindowManager) field(m, "b")).updateViewLayout(root, lp);
        } catch (Exception ex) { android.util.Log.w("FazResize", ex); }
    }

    public static void keep(View v) {
        if (menu != null && !moving) v.post(() -> { if (!moving) position(menu); });
    }

    public static boolean header(View v, MotionEvent e) {
        int action = e.getActionMasked();
        float d = v.getResources().getDisplayMetrics().density;
        try {
            if (menu == null) return false;
            WindowManager.LayoutParams lp = (WindowManager.LayoutParams) field(menu, "s");
            View root = (View) field(menu, "k");
            if (lp == null || root == null) return false;
            if (action == MotionEvent.ACTION_DOWN) {
                moving = false;
                downX = e.getRawX();
                downY = e.getRawY();
                winX = lp.x;
                winY = lp.y;
                int[] at = new int[2];
                v.getLocationOnScreen(at);
                headX = at[0];
                headY = at[1];
                return false;
            }
            float dx = e.getRawX() - downX, dy = e.getRawY() - downY;
            if (action == MotionEvent.ACTION_MOVE) {
                if (!moving && Math.hypot(dx, dy) < 12 * d) return false;
                moving = true;
                int screenW = v.getResources().getDisplayMetrics().widthPixels;
                int screenH = v.getResources().getDisplayMetrics().heightPixels;
                // judul selalu tetap bisa dijangkau
                int x = Math.max(Math.round(60 * d) - v.getWidth(), Math.min(screenW - Math.round(60 * d), headX + Math.round(dx)));
                int y = Math.max(0, Math.min(screenH - v.getHeight(), headY + Math.round(dy)));
                lp.flags |= WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
                lp.x = winX + x - headX;
                lp.y = winY + y - headY;
                ((WindowManager) field(menu, "b")).updateViewLayout(root, lp);
                return true;
            }
            if (!moving) return false;
            moving = false;
            v.getContext().getSharedPreferences("faz_menu_pos", 0).edit().putInt("x", lp.x).putInt("y", lp.y).apply();
            return true;
        } catch (Exception ex) {
            android.util.Log.w("FazResize", ex);
            return false;
        }
    }

    public static boolean touch(View v, MotionEvent e) {
        int action = e.getActionMasked();
        float d = v.getResources().getDisplayMetrics().density;
        if (action == MotionEvent.ACTION_DOWN) {
            dragging = menu != null
                    && e.getX() > v.getWidth() - 44 * d && e.getY() > v.getHeight() - 44 * d;
            if (!dragging) return false;
            startX = e.getRawX();
            startY = e.getRawY();
            startW = lastW = call("getEffectiveWidthPct");
            startH = lastH = call("getEffectiveLengthPct");
            if (v.getParent() != null) v.getParent().requestDisallowInterceptTouchEvent(true);
            return true;
        }
        if (!dragging) return false;
        boolean end = action == MotionEvent.ACTION_UP || action == MotionEvent.ACTION_CANCEL;
        if (action != MotionEvent.ACTION_CANCEL && (end || e.getEventTime() - lastApply > 60)) {
            lastApply = e.getEventTime();
            float rangeW = v.getResources().getDisplayMetrics().widthPixels - 140 * d;
            float rangeH = v.getResources().getDisplayMetrics().heightPixels * 0.5f;  // lebih peka
            int w = clamp(startW + Math.round((e.getRawX() - startX) * 95 / rangeW));
            int h = clamp(startH + Math.round((e.getRawY() - startY) * 95 / rangeH));
            if (w != lastW) set("setCustomWidthPct", lastW = w);
            if (h != lastH) set("setCustomLengthPct", lastH = h);
        }
        if (end) dragging = false;
        return true;
    }

    private static int clamp(int p) { return Math.max(5, Math.min(100, p)); }

    private static Method find(String name) throws Exception {
        for (Method m : Class.forName("com.d4trainer.plus.TrainerUiStyle").getDeclaredMethods())
            if (m.getName().equals(name)) return m;
        throw new NoSuchMethodException(name);
    }

    private static int call(String name) {
        try { return (Integer) find(name).invoke(null, menu); }
        catch (Exception ex) { return 50; }
    }

    private static void set(String name, int pct) {
        try { find(name).invoke(null, menu, pct); }
        catch (Exception ex) { android.util.Log.w("FazResize", ex); }
    }
}
