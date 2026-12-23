// SPDX-License-Identifier: GPL-3.0-only. FazTrainer 2026-12-23: slanted tabs and buttons.
package com.d4trainer.overlay;

import android.graphics.*;

import android.graphics.drawable.Drawable;
import android.view.Gravity;
import android.view.View;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import android.app.Activity;
import android.content.Context;
import android.content.ContextWrapper;
import android.content.SharedPreferences;
import android.widget.HorizontalScrollView;
import java.lang.reflect.Method;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;

public final class FazVodka {
    private static final class Slant extends Drawable {
        private final Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path path = new Path();
        Slant(int color) {
            p.setColor(color);
            p.setPathEffect(new CornerPathEffect(8f));
        }
        @Override public void draw(Canvas c) {
            Rect b = getBounds();
            float k = b.height() * 0.18f;
            path.rewind();
            path.moveTo(b.left + k, b.top);
            path.lineTo(b.right, b.top);
            path.lineTo(b.right - k, b.bottom);
            path.lineTo(b.left, b.bottom);
            path.close();
            c.drawPath(path, p);
        }
        @Override public void setAlpha(int a) { p.setAlpha(a); }
        @Override public void setColorFilter(ColorFilter f) { p.setColorFilter(f); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /** Blue, cyan and navy become orange and warm black; greys, red and green stay. */
    public static int c(int color) {
        float[] h = new float[3];
        Color.colorToHSV(color, h);
        if (h[0] < 165 || h[0] > 270 || h[1] < 0.04f) return color;
        if (h[1] >= 0.4f && h[2] >= 0.45f) { h[0] = 24; h[1] = Math.min(h[1] + 0.2f, 0.92f); }
        else { h[0] = 25; h[1] = Math.min(h[1] * 0.4f, 0.18f); }
        return Color.HSVToColor(Color.alpha(color), h);
    }

    /** Switches: the green "on" colour turns orange too. */
    private static int sw(int color) {
        float[] h = new float[3];
        Color.colorToHSV(color, h);
        if (h[0] >= 90 && h[0] < 165 && h[1] >= 0.3f) { h[0] = 24; return Color.HSVToColor(Color.alpha(color), h); }
        return c(color);
    }

    public static void color(Paint p, int color) { p.setColor(c(color)); }
    public static void on(Paint p, int color) { p.setColor(sw(color)); }
    public static void color(android.graphics.drawable.GradientDrawable d, int color) { d.setColor(c(color)); }
    public static void on(android.graphics.drawable.GradientDrawable d, int color) { d.setColor(sw(color)); }
    public static void stroke(android.graphics.drawable.GradientDrawable d, int width, int color) { d.setStroke(width, c(color)); }
    public static void text(TextView v, int color) { v.setTextColor(c(color)); }
    public static void back(View v, int color) { v.setBackgroundColor(c(color)); }

    private static void set(View v, int color) {
        int l = v.getPaddingLeft(), t = v.getPaddingTop(), r = v.getPaddingRight(), b = v.getPaddingBottom();
        v.setBackground(new Slant(color));
        v.setPadding(l, t, r, b);
    }

    public static void tab(TextView v, boolean active) {
        if (v == null) return;
        v.setActivated(active);
        set(v, active ? 0xFFFA731A : 0x00000000);
        v.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD_ITALIC);
        v.setTextColor(active ? 0xFF140C07 : 0xFFB0A8A2);
    }

    /** Only the confirm button ("A") becomes the big orange play-style button. */
    public static void pill(View v, String key) {
        if (v == null || !"A".equals(key)) return;
        set(v, 0xFFFA731A);
        if (v instanceof TextView) {
            ((TextView) v).setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD_ITALIC);
            ((TextView) v).setTextColor(0xFF140C07);
        }
    }

    // ---- Vodka layout (2026-12-23) ----

    /** Settings: the left menu becomes a row of tabs above the content. */
    public static void sidebar(final View col) {
        if (col == null) return;
        col.post(() -> {
            View menu = col;
            // The column may sit inside a scroll view: move the outer box.
            while (menu.getParent() instanceof ScrollView) menu = (View) menu.getParent();
            if (!(col instanceof LinearLayout) || !(menu.getParent() instanceof LinearLayout)) return;
            LinearLayout list = (LinearLayout) col, root = (LinearLayout) menu.getParent();
            if (root.getOrientation() != LinearLayout.HORIZONTAL) return; // already done
            root.setOrientation(LinearLayout.VERTICAL);
            menu.setLayoutParams(new LinearLayout.LayoutParams(-1, -2));
            for (int i = 0; i < root.getChildCount(); i++) {
                View other = root.getChildAt(i);
                if (other == menu) continue;
                other.setLayoutParams(new LinearLayout.LayoutParams(-1, 0, 1f));
                split(other);
            }
            list.setOrientation(LinearLayout.HORIZONTAL);
            float d = list.getResources().getDisplayMetrics().density;
            list.setPadding((int) (8 * d), (int) (4 * d), (int) (8 * d), (int) (4 * d));
            for (int i = 0; i < list.getChildCount(); i++) {
                // Width follows the text, so the tabs sit together on the left.
                TextView name = first(list.getChildAt(i));
                int w = name == null ? (int) (130 * d)
                        : (int) (name.getPaint().measureText(name.getText().toString()) * 1.12f + 52 * d);
                LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(w, (int) (34 * d));
                lp.rightMargin = (int) (4 * d);
                list.getChildAt(i).setLayoutParams(lp);
            }
            list.setBackground(null);
            menu.setBackground(null);
            tabs = new WeakReference<>(list);
            for (int i = 0; i < list.getChildCount(); i++) {
                View row = list.getChildAt(i);
                slant(row, first(row), i == 0);
            }
        });
    }

    private static WeakReference<ViewGroup> tabs = new WeakReference<>(null);

    /** Called after every repaint of a launcher row; only the top tabs are changed. */
    public static void tabRow(View row, TextView label, boolean selected) {
        if (row != null && row.getParent() != null && row.getParent() == tabs.get())
            slant(row, label != null ? label : first(row), selected);
    }

    private static void slant(View row, TextView label, boolean selected) {
        set(row, selected ? 0xFFFA731A : 0x00000000);
        if (label == null) return;
        label.setGravity(Gravity.CENTER);
        label.setSingleLine(true);
        label.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD_ITALIC);
        label.setTextColor(selected ? 0xFF140C07 : 0xFFB0A8A2);
    }

    private static TextView first(View v) {
        if (v instanceof TextView) return (TextView) v;
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                TextView t = first(g.getChildAt(i));
                if (t != null) return t;
            }
        }
        return null;
    }

    /** Settings content: option rows on the left, device info and help in a side panel. */
    private static void split(View v) {
        if (!(v instanceof LinearLayout)) return;
        LinearLayout col = (LinearLayout) v;
        View scroll = null;
        for (int i = 0; i < col.getChildCount(); i++)
            if (col.getChildAt(i) instanceof ScrollView) scroll = col.getChildAt(i);
        if (scroll == null || col.getOrientation() != LinearLayout.VERTICAL) return;
        float d = col.getResources().getDisplayMetrics().density;
        LinearLayout side = new LinearLayout(col.getContext());
        side.setOrientation(LinearLayout.VERTICAL);
        for (int i = col.getChildCount() - 1; i >= 0; i--) {
            View child = col.getChildAt(i);
            if (child == scroll) continue;
            col.removeViewAt(i);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, -2);
            lp.bottomMargin = (int) (8 * d);
            side.addView(child, 0, lp);
        }
        col.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout left = new LinearLayout(col.getContext());
        left.setOrientation(LinearLayout.VERTICAL);
        int at = col.indexOfChild(scroll);
        col.removeViewAt(at);
        LinearLayout bar = new LinearLayout(col.getContext());
        HorizontalScrollView strip = new HorizontalScrollView(col.getContext());
        strip.setHorizontalScrollBarEnabled(false);
        strip.setVisibility(View.GONE);
        strip.addView(bar, new FrameLayout.LayoutParams(-2, -1));
        left.addView(strip, new LinearLayout.LayoutParams(-1, (int) (34 * d)));
        left.addView(scroll, new LinearLayout.LayoutParams(-1, 0, 1f));
        col.addView(left, at, new LinearLayout.LayoutParams(0, -1, 2f));
        presets(bar);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, -1, 1f);
        lp.leftMargin = (int) (10 * d);
        col.addView(side, lp);
    }

    /** The "PENGATURAN" chip repeats the active tab. */
    public static void badge(View v) {
        if (v != null) v.post(() -> v.setVisibility(View.GONE));
    }

    private static View row(View v, String title) {
        if (v.getClass().getName().endsWith("OptionRow")) {
            TextView t = first(v);
            return t != null && title.equalsIgnoreCase(t.getText().toString().trim()) ? v : null;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                View r = row(g.getChildAt(i), title);
                if (r != null) return r;
            }
        }
        return null;
    }

    /** Preset buttons that drive the app's own "graphics preset" row. */
    private static void presets(final LinearLayout bar) {
        final View[] found = new View[1];
        bar.getViewTreeObserver().addOnPreDrawListener(() -> {
            View strip = (View) bar.getParent();
            try {
                // The "graphics preset" row, found by its own title (not the "graphics" row).
                if (found[0] == null || !found[0].isAttachedToWindow()) {
                    String title = (String) Class.forName("com.d4trainer.plus.LauncherText")
                            .getMethod("word", String.class).invoke(null, "GRAPHICS PRESET");
                    found[0] = row((View) strip.getParent(), title);
                }
                final View row = found[0];
                if (row == null || !row.isShown()) {
                    if (strip.getVisibility() != View.GONE) strip.setVisibility(View.GONE);
                    return true;
                }
                final Method index = row.getClass().getDeclaredMethod("index");
                final Method step = row.getClass().getDeclaredMethod("step", int.class);
                index.setAccessible(true);
                step.setAccessible(true);
                if (bar.getChildCount() == 0) fill(bar, row, index, step);
                if (strip.getVisibility() != View.VISIBLE) strip.setVisibility(View.VISIBLE);
                int now = (Integer) index.invoke(row);
                for (int i = 0; i < bar.getChildCount(); i++) {
                    TextView b = (TextView) bar.getChildAt(i);
                    Boolean active = i == now;
                    if (!active.equals(b.getTag())) {
                        b.setTag(active);
                        set(b, active ? 0xFFFA731A : 0xFF1D1A18);
                        b.setTextColor(active ? 0xFF140C07 : 0xFFF2EEEA);
                        if (active) b.post(() -> ((HorizontalScrollView) strip)
                                .smoothScrollTo(b.getLeft() - strip.getWidth() / 3, 0));
                    }
                }
            } catch (Exception e) {
                // Row or methods not found: keep the bar hidden instead of showing dead buttons.
                android.util.Log.w("FazVodka", "preset bar", e);
                strip.setVisibility(View.GONE);
            }
            return true;
        });
    }

    private static void fill(LinearLayout bar, final View row, final Method index, final Method step)
            throws Exception {
        String[] names = (String[]) Class.forName("com.d4trainer.plus.LauncherText")
                .getMethod("presetNames").invoke(null);
        float d = bar.getResources().getDisplayMetrics().density;
        for (int i = 0; i < names.length; i++) {
            final int target = i, count = names.length;
            TextView b = new TextView(bar.getContext());
            b.setText(names[i]);
            b.setGravity(Gravity.CENTER);
            b.setSingleLine(true);
            b.setTextSize(12f);
            b.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD_ITALIC);
            b.setPadding((int) (16 * d), 0, (int) (16 * d), 0);
            b.setOnClickListener(v -> {
                try {
                    // Step one at a time, both ways, in case the row does not wrap around.
                    for (int dir = 1; dir >= -1; dir -= 2)
                        for (int n = 0; n < count && (Integer) index.invoke(row) != target; n++)
                            step.invoke(row, dir);
                } catch (Exception e) {
                    android.util.Log.w("FazVodka", "preset step", e);
                }
            });
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-2, -1);
            lp.rightMargin = (int) (2 * d);
            bar.addView(b, lp);
        }
    }

    private static final int ORANGE = 0xFFFA731A, INK = 0xFF140C07, WHITE = 0xFFF4F1EE, GREY = 0xFF9B938D;

    /** Home: sidebar, quick settings and a Play bar, drawn over the original page. */
    public static void home(final View page, final ViewGroup topBar) {
        if (page == null || topBar == null) return;
        page.post(() -> {
            try {
                build(page, topBar);
            } catch (Exception e) {
                android.util.Log.w("FazVodka", "home", e); // the original page stays usable
            }
        });
    }

    private static void build(final View page, ViewGroup topBar) throws Exception {
        // Nearest FrameLayout above the page: the overlay sits just above it, below later screens.
        View child = page;
        while (!(child.getParent() instanceof FrameLayout)) {
            if (!(child.getParent() instanceof View)) return;
            child = (View) child.getParent();
        }
        final FrameLayout host = (FrameLayout) child.getParent();
        if (host.findViewWithTag("faz_home") != null || !(page instanceof ViewGroup)) return;

        View found = null;
        ViewGroup root = (ViewGroup) page;
        for (int i = 0; i < root.getChildCount(); i++)
            if (root.getChildAt(i) instanceof FrameLayout && root.getChildAt(i).hasOnClickListeners())
                found = root.getChildAt(i);
        if (found == null) return;
        final View card = found;

        Context c = page.getContext();
        while (!(c instanceof Activity) && c instanceof ContextWrapper)
            c = ((ContextWrapper) c).getBaseContext();
        Field f = c.getClass().getDeclaredField("prefs");
        f.setAccessible(true);
        final SharedPreferences prefs = (SharedPreferences) f.get(c);
        final Class<?> profiles = Class.forName("com.d4trainer.plus.GraphicsProfiles");
        final String[] codes = (String[]) profiles.getMethod("presets").invoke(null);
        final String[] names = (String[]) Class.forName("com.d4trainer.plus.LauncherText")
                .getMethod("presetNames").invoke(null);
        if (prefs == null || codes.length != names.length) return;

        final java.util.List<TextView> tabs = new java.util.ArrayList<>();
        for (int i = 0; i < topBar.getChildCount(); i++) {
            View v = topBar.getChildAt(i);
            if (!(v instanceof TextView)) continue;
            String t = ((TextView) v).getText().toString();
            if (!t.equals("L1") && !t.equals("R1") && tabs.size() < 3) tabs.add((TextView) v);
        }

        final LinearLayout screen = column(page);
        screen.setTag("faz_home");
        screen.setBackgroundColor(0xFF0E0B0A);
        screen.setClickable(true);
        LinearLayout body = new LinearLayout(page.getContext());
        screen.addView(body, new LinearLayout.LayoutParams(-1, 0, 1f));

        // Sidebar
        LinearLayout side = column(page);
        side.setPadding(dp(page, 18), dp(page, 14), dp(page, 10), dp(page, 8));
        TextView logo = label(page, "VODFA", 26f, WHITE);
        logo.setTypeface(Typeface.DEFAULT_BOLD, Typeface.BOLD_ITALIC);
        side.addView(logo);
        TextView playItem = item(side, "\u25B6  Main", null);
        playItem.setBackground(round(page, 0xFF26211E));
        item(side, "\u2630  Pengaturan", v -> press(page, "PENGATURAN", "SETTINGS"));
        item(side, "\u263A  Akun", v -> press(page, "MASUK", "SIGN IN"));
        item(side, "\u2708  Channel D4", v -> press(page, "Join Channel"));
        item(side, "\u23FB  Keluar", v -> press(page, "EXIT GAME", "KELUAR GAME"));
        body.addView(side, new LinearLayout.LayoutParams(dp(page, 180), -1));

        // Quick settings
        LinearLayout main = column(page);
        main.setBackground(round(page, 0xFF181412));
        main.setPadding(dp(page, 24), dp(page, 12), dp(page, 24), dp(page, 8));
        LinearLayout.LayoutParams mainLp = new LinearLayout.LayoutParams(0, -1, 1f);
        mainLp.topMargin = dp(page, 10);
        mainLp.rightMargin = dp(page, 14);
        body.addView(main, mainLp);
        android.text.SpannableString head = new android.text.SpannableString("Siap untuk main");
        head.setSpan(new android.text.style.ForegroundColorSpan(ORANGE), 11, head.length(), 0);
        TextView title = label(page, "", 26f, WHITE);
        title.setText(head);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        main.addView(title);
        main.addView(label(page, "Pengaturan cepat tersimpan otomatis", 12f, GREY));

        String[] modes = new String[tabs.size()];
        for (int i = 0; i < modes.length; i++) modes[i] = tabs.get(i).getText().toString();
        final TextView[] mode = setting(main, "Mode", "Online, cerita, atau sandbox", modes,
                i -> tabs.get(i).performClick());
        final TextView[] preset = setting(main, "Preset grafis", "Kualitas gambar game", names, i -> {
            prefs.edit().putString("graphicsPreset", codes[i]).apply();
            try {
                profiles.getMethod("refreshAuto").invoke(null);
            } catch (Exception e) {
                android.util.Log.w("FazVodka", "refreshAuto", e);
            }
            screen.invalidate();
        });
        final TextView[] trainer = setting(main, "Trainer", "Menu trainer di dalam game",
                new String[] {"ON / OFF"}, i -> press(page, "TRAINER"));
        TextView all = label(page, "Semua pengaturan \u2192", 13f, GREY);
        all.setGravity(Gravity.END);
        all.setPadding(0, dp(page, 6), 0, 0);
        all.setOnClickListener(v -> press(page, "PENGATURAN", "SETTINGS"));
        main.addView(all, new LinearLayout.LayoutParams(-1, -2));

        // Bottom bar
        LinearLayout bar = new LinearLayout(page.getContext());
        bar.setGravity(Gravity.CENTER_VERTICAL);
        bar.setPadding(dp(page, 18), dp(page, 6), dp(page, 14), dp(page, 8));
        final TextView status = label(page, "", 13f, GREY);
        bar.addView(status, new LinearLayout.LayoutParams(0, -2, 1f));
        TextView play = label(page, "\u25B6  Play", 18f, INK);
        play.setTypeface(Typeface.DEFAULT_BOLD);
        play.setGravity(Gravity.CENTER);
        play.setBackground(round(page, ORANGE));
        play.setOnClickListener(v -> card.performClick());
        bar.addView(play, new LinearLayout.LayoutParams(dp(page, 170), dp(page, 44)));
        screen.addView(bar, new LinearLayout.LayoutParams(-1, -2));

        host.addView(screen, host.indexOfChild(child) + 1, new FrameLayout.LayoutParams(-1, -1));

        // The status line of the original page ("game ready" or what is missing).
        TextView line = null;
        for (int i = 0; i < root.getChildCount() && line == null; i++) {
            View v = root.getChildAt(i);
            if (v != card && v != topBar) line = first(v);
        }
        final TextView source = line;
        screen.getViewTreeObserver().addOnPreDrawListener(() -> {
            int show = page.isShown() && page.getAlpha() > 0.5f ? View.VISIBLE : View.GONE;
            if (screen.getVisibility() != show) screen.setVisibility(show);
            String now = prefs.getString("graphicsPreset", codes[0]);
            for (int i = 0; i < preset.length; i++) choose(preset[i], codes[i].equals(now));
            for (int i = 0; i < mode.length; i++) choose(mode[i], tabs.get(i).isActivated());
            TextView on = text(page, "ON", "OFF");
            if (on != null) {
                String state = on.getText().toString();
                if (!state.contentEquals(trainer[0].getText())) trainer[0].setText(state);
                choose(trainer[0], state.equalsIgnoreCase("ON"));
            }
            if (source != null && !source.getText().toString().contentEquals(status.getText()))
                status.setText(source.getText().toString());
            return true;
        });
        page.getViewTreeObserver().addOnGlobalLayoutListener(screen::invalidate);
    }

    private interface Pick { void at(int index); }

    /** One settings line: name and hint on the left, choices on the right. */
    private static TextView[] setting(LinearLayout into, String name, String hint, String[] choices,
                                      final Pick pick) {
        LinearLayout line = new LinearLayout(into.getContext());
        line.setGravity(Gravity.CENTER_VERTICAL);
        LinearLayout words = column(into);
        TextView title = label(into, name, 14f, WHITE);
        title.setTypeface(Typeface.DEFAULT_BOLD);
        words.addView(title);
        words.addView(label(into, hint, 11f, GREY));
        line.addView(words, new LinearLayout.LayoutParams(dp(into, 180), -2));

        LinearLayout group = new LinearLayout(into.getContext());
        group.setBackground(round(into, 0xFF100D0C));
        group.setPadding(dp(into, 3), dp(into, 3), dp(into, 3), dp(into, 3));
        TextView[] made = new TextView[choices.length];
        for (int i = 0; i < choices.length; i++) {
            final int at = i;
            made[i] = label(into, choices[i], 12f, GREY);
            made[i].setTypeface(Typeface.DEFAULT_BOLD);
            made[i].setGravity(Gravity.CENTER);
            made[i].setPadding(dp(into, 14), 0, dp(into, 14), 0);
            made[i].setOnClickListener(v -> pick.at(at));
            group.addView(made[i], new LinearLayout.LayoutParams(-2, dp(into, 30)));
        }
        HorizontalScrollView scroll = new HorizontalScrollView(into.getContext());
        scroll.setHorizontalScrollBarEnabled(false);
        scroll.addView(group, new FrameLayout.LayoutParams(-2, -2));
        LinearLayout right = new LinearLayout(into.getContext());
        right.setGravity(Gravity.END);
        right.addView(scroll, new LinearLayout.LayoutParams(-2, -2));
        line.addView(right, new LinearLayout.LayoutParams(0, -2, 1f));

        View rule = new View(into.getContext());
        rule.setBackgroundColor(0xFF2A2522);
        LinearLayout.LayoutParams ruleLp = new LinearLayout.LayoutParams(-1, 1);
        ruleLp.topMargin = dp(into, 4);
        into.addView(rule, ruleLp);
        into.addView(line, new LinearLayout.LayoutParams(-1, 0, 1f));
        return made;
    }

    private static void choose(TextView v, boolean active) {
        Boolean now = active;
        if (now.equals(v.getTag())) return;
        v.setTag(now);
        v.setBackground(active ? round(v, ORANGE) : null);
        v.setTextColor(active ? INK : GREY);
    }

    private static TextView item(LinearLayout into, String name, View.OnClickListener click) {
        TextView t = label(into, name, 14f, WHITE);
        t.setGravity(Gravity.CENTER_VERTICAL);
        t.setPadding(dp(into, 12), 0, 0, 0);
        t.setOnClickListener(click);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(-1, 0, 1f);
        lp.topMargin = dp(into, 4);
        into.addView(t, lp);
        return t;
    }

    private static LinearLayout column(View on) {
        LinearLayout l = new LinearLayout(on.getContext());
        l.setOrientation(LinearLayout.VERTICAL);
        return l;
    }

    private static int dp(View on, int value) {
        return (int) (value * on.getResources().getDisplayMetrics().density);
    }

    private static android.graphics.drawable.GradientDrawable round(View on, int color) {
        android.graphics.drawable.GradientDrawable g = new android.graphics.drawable.GradientDrawable();
        g.setColor(color);
        g.setCornerRadius(dp(on, 8));
        return g;
    }

    /** First TextView under v whose text is one of the given words. */
    private static TextView text(View v, String... words) {
        if (v instanceof TextView) {
            String t = ((TextView) v).getText().toString().trim();
            for (String w : words) if (t.equalsIgnoreCase(w)) return (TextView) v;
            return null;
        }
        if (v instanceof ViewGroup) {
            ViewGroup g = (ViewGroup) v;
            for (int i = 0; i < g.getChildCount(); i++) {
                TextView t = text(g.getChildAt(i), words);
                if (t != null) return t;
            }
        }
        return null;
    }

    /** Presses the original button that carries this text. */
    private static void press(View page, String... words) {
        View v = text(page, words);
        while (v != null && !v.hasOnClickListeners())
            v = v.getParent() instanceof View ? (View) v.getParent() : null;
        if (v != null) v.performClick();
        else android.widget.Toast.makeText(page.getContext(), words[0] + " tidak ditemukan",
                android.widget.Toast.LENGTH_SHORT).show();
    }

    private static TextView label(View on, String text, float sp, int color) {
        TextView t = new TextView(on.getContext());
        t.setText(text);
        t.setTextSize(sp);
        t.setTextColor(color);
        t.setSingleLine(true);
        return t;
    }
}
