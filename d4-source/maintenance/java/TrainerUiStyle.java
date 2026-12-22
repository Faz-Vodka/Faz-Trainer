package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.media.AudioManager;
import android.os.Build;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.Gravity;
import android.view.HapticFeedbackConstants;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.WindowManager;
import android.view.inputmethod.InputMethodManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.d4trainer.overlay.TrainerOverlayService;
import com.d4trainer.perf.PerfRuntime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/**
 * D4 Trainer v2.6 — Modern Hybrid 2-Column Grid Overlay UI Engine.
 *
 * Midnight Cyan default + 7 WCAG-AA modern themes (Obsidian, Arctic, Emerald, Violet Pulse,
 * Monochrome, Dark, Light), standardized 18dp panel / 12dp card / 1dp hairline geometry,
 * rounded-square header action buttons & D4 badge, vector-icon root tab bar (Menu / Favorit /
 * Aktif / Riwayat), contextual footer with interactive pagination (< 1 / N >), cutout-safe
 * window clamping, and zero per-frame heap allocations.
 */
public final class TrainerUiStyle {
    public static final String MIGRATION_KEY = "d4t_hybrid_grid_v9";
    public static final String PREF_MENU_WIDTH_PCT = "custom_menu_width_pct";
    public static final String PREF_MENU_LENGTH_PCT = "custom_menu_length_pct";
    public static final int SIZE_MIN_PCT = 20;
    public static final int SIZE_MAX_PCT = 100;

    // Reusable static draw primitives (0 allocations inside onDraw)
    private static final Paint HDR_BG_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint ROW_BG_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint FTR_BG_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint FILL = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint STROKE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint TEXT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint LINE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint ORB_BODY_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint ORB_TINT_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint ORB_RIM_PAINT = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF TMP = new RectF();
    private static final RectF TMP2 = new RectF();
    private static final Path ICON_PATH = new Path();
    private static final RectF sHeaderSearchRect = new RectF();
    private static final RectF sFooterPrevRect = new RectF();
    private static final RectF sFooterNextRect = new RectF();
    private static boolean sInlineSearchOpen = false;
    private static boolean sLastHeaderHideSearch = false;

    // Interactive footer pagination state (for Vehicle Spawner Grid & paginated custom panels)
    private static c.l sPaginatedFooter = null;
    private static int sPageCur = 1;
    private static int sPageTextCur = -1, sPageTextTotal = -1;
    private static String sPageTextStr;
    private static int sPageTotal = 1;
    private static Runnable sPagePrevCb = null;
    private static Runnable sPageNextCb = null;
    private static int sFooterPressedBtn = 0; // 1 = prev, 2 = next

    private static Typeface sRegularTf;
    private static Typeface sMediumTf;
    private static Typeface sBoldTf;

    // Cached shaders (recreated ONLY if dimensions or colors change)
    private static Shader sHdrShader;
    private static int sHdrW = -1, sHdrH = -1, sHdrC1 = 0, sHdrC2 = 0;
    private static Shader sRowShader;
    private static float sRowL = -1f, sRowR = -1f;
    private static int sRowC1 = 0, sRowC2 = 0;
    private static Shader sFtrShader;
    private static int sFtrW = -1, sFtrH = -1, sFtrC1 = 0, sFtrC2 = 0;

    // Cached Concept A (CNC Anodized Squircle) floating D4 shaders (0 allocs per frame)
    private static Shader sOrbBodyShader;
    private static Shader sOrbTintShader;
    private static Shader sOrbRimShader;
    private static int sOrbW = -1, sOrbH = -1, sOrbFill = 0, sOrbAcc = 0, sOrbAlpha = -1, sOrbRawText = 0, sOrbFourCol = 0;
    private static boolean sOrbOpen = false, sOrbPress = false;

    // Cached custom width/length percentages (0 = Auto, 20..100 = custom; -1 = not yet loaded)
    private static volatile int sCustomWidthPct = -1;
    private static volatile int sCustomLengthPct = -1;

    // Cached AudioManager & ringer mode TTL (1500 ms)
    private static AudioManager sAudioManager;
    private static int sCachedRingerMode = AudioManager.RINGER_MODE_NORMAL;
    private static long sLastRingerCheckMs = 0L;

    // Cached WCAG contrast check
    private static int sContrastCacheSel = 0;
    private static int sContrastCacheBg = 0;
    private static boolean sContrastCacheOk = true;
    private static boolean sContrastCacheValid = false;

    // Floating Classic Navigation Pad window state
    private static FrameLayout sClassicPadWrap;
    private static LinearLayout sClassicPadInner;
    private static WindowManager.LayoutParams sClassicPadParams;
    private static WindowManager sClassicPadWm;
    private static volatile long sLastClassicPadTouchMs = 0L;

    // Zero-allocation last-string caches for hot onDraw localization
    private static int sLastHdrLanguage = -1;
    private static int sLastSubLanguage = -1;
    private static int sLastFtrLanguage = -1;
    private static boolean sLastHdrPeek = false;
    private static boolean sLastHdrCaps = false;
    private static String sLastHdrTitleIn, sLastHdrTitleOut;
    private static String sLastHdrSubIn, sLastHdrSubOut;
    private static String sLastFtrDescIn, sLastFtrDescOut;
    private static String sLastVerRaw, sLastVerFmt;
    private static final char[] FALLBACK_CHARS = new char[256];
    private static final float[] FALLBACK_WIDTH = new float[1];

    // 16-slot direct-mapped zero-allocation Auto-Shrink size cache
    private static final int FIT_CACHE_MASK = 15;
    private static final String[] sFitText = new String[16];
    private static final Typeface[] sFitTf = new Typeface[16];
    private static final float[] sFitOrig = new float[16];
    private static final float[] sFitMaxW = new float[16];
    private static final float[] sFitLs = new float[16];
    private static final float[] sFitSize = new float[16];
    private static final float[] sFitWidth = new float[16];
    private static final float[] sFitShift = new float[16];

    static {
        HDR_BG_PAINT.setStyle(Paint.Style.FILL);
        HDR_BG_PAINT.setColor(0xFFFFFFFF);
        HDR_BG_PAINT.setAlpha(255);
        ROW_BG_PAINT.setStyle(Paint.Style.FILL);
        ROW_BG_PAINT.setColor(0xFFFFFFFF);
        ROW_BG_PAINT.setAlpha(255);
        FTR_BG_PAINT.setStyle(Paint.Style.FILL);
        FTR_BG_PAINT.setColor(0xFFFFFFFF);
        FTR_BG_PAINT.setAlpha(255);
        FILL.setStyle(Paint.Style.FILL);
        STROKE.setStyle(Paint.Style.STROKE);
        STROKE.setStrokeCap(Paint.Cap.ROUND);
        STROKE.setStrokeJoin(Paint.Join.ROUND);
        TEXT.setTextAlign(Paint.Align.CENTER);
        LINE.setStyle(Paint.Style.FILL);
        ORB_BODY_PAINT.setStyle(Paint.Style.FILL);
        ORB_TINT_PAINT.setStyle(Paint.Style.FILL);
        ORB_RIM_PAINT.setStyle(Paint.Style.STROKE);
        ORB_RIM_PAINT.setStrokeCap(Paint.Cap.ROUND);
        ORB_RIM_PAINT.setStrokeJoin(Paint.Join.ROUND);
    }

    private TrainerUiStyle() {}

    private static Typeface regularFont() {
        if (sRegularTf == null) sRegularTf = Typeface.create("sans-serif", Typeface.NORMAL);
        return sRegularTf;
    }

    private static Typeface mediumFont() {
        if (sMediumTf == null) sMediumTf = Typeface.create("sans-serif-medium", Typeface.NORMAL);
        return sMediumTf;
    }

    private static Typeface boldFont() {
        if (sBoldTf == null) sBoldTf = Typeface.create("sans-serif", Typeface.BOLD);
        return sBoldTf;
    }

    private static float dpScale(c.w m, View v) {
        float density;
        if (m != null && m.n > 0) {
            density = m.n / 48.0f;
        } else if (v != null && v.getResources() != null) {
            density = v.getResources().getDisplayMetrics().density;
        } else {
            density = 2.5f;
        }
        float uiScale = (m != null && m.b > 0.5f) ? m.b : 1.0f;
        return Math.max(1.0f, density * uiScale);
    }

    private static int withAlpha(int color, int alpha) {
        return TrainerDesignTokens.withAlpha(color, alpha);
    }

    private static int panelAlphaFromTheme(g.a th) {
        return TrainerDesignTokens.panelAlpha(th);
    }

    private static int blendColor(int c1, int c2, float ratio) {
        return TrainerDesignTokens.blendColor(c1, c2, ratio);
    }

    private static int colorLuma(int argb) {
        return TrainerDesignTokens.colorLuma(argb);
    }

    private static int deriveGradientEnd(int argb, boolean light) {
        int a = (argb >>> 24) & 0xFF;
        int r = (argb >>> 16) & 0xFF;
        int g = (argb >>> 8) & 0xFF;
        int b = argb & 0xFF;
        if (light) {
            r = Math.max(0, Math.round(r * 0.88f));
            g = Math.max(0, Math.round(g * 0.90f));
            b = Math.max(0, Math.round(b * 0.94f));
        } else {
            r = Math.max(0, Math.round(r * 0.82f));
            g = Math.max(0, Math.round(g * 0.84f));
            b = Math.max(0, Math.round(b * 0.88f));
        }
        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    private static boolean hasDistinctRgb(int c1, int c2) {
        return c2 != 0 && (c1 & 0x00FFFFFF) != (c2 & 0x00FFFFFF);
    }

    private static c.v hostFromHeader(c.m header) {
        if (header != null && header.p != null && header.p.a instanceof c.v) {
            return (c.v) header.p.a;
        }
        return null;
    }

    private static c.v hostFromList(c.o view) {
        if (view != null && view.E != null && view.E.a instanceof c.v) {
            return (c.v) view.E.a;
        }
        return null;
    }

    private static c.v hostFromBar(c.C bar) {
        if (bar != null && bar.k != null && bar.k.a instanceof c.v) {
            return (c.v) bar.k.a;
        }
        return null;
    }

    /**
     * Returns the effective UI scale factor (default 1.0f) so View-based custom panels match
     * Canvas-based typography and spacing 1:1.
     */
    public static float uiScaleOf(c.v host) {
        if (host != null && host.t != null && host.t.b > 0.5f) {
            return host.t.b;
        }
        return 1.0f;
    }

    /**
     * MEDIUM #11: Returns true whenever a custom panel (Add-On Cars/Weapons, Vehicle Spawner Grid,
     * Manage List, Bodyguard, Save Position) is currently displayed in host.B.
     */
    public static boolean isCustomPanelVisible(c.v host) {
        return host != null && host.B != null && host.B.getVisibility() == View.VISIBLE;
    }

    // -------------------------------------------------------------------------
    // Auto-Fit Text Engine (16-slot zero-alloc cache)
    // -------------------------------------------------------------------------

    public static float measureRowRightControlWidth(
            c.o view, e.d item, float rowH, float fallbackW, boolean available) {
        if (!available || view == null || item == null || view.D == null) return fallbackW;
        c.w m = view.D;
        float s = dpScale(m, view);
        float gutter = s * 10f;
        switch (item.f) {
            case 1:  return s * 14f + gutter;
            case 2:  return s * TrainerDesignTokens.TOGGLE_WIDTH_DP + gutter;
            case 3:
            case 9:  return s * 58f + gutter;
            case 4:
            case 5:  return Math.min(view.getWidth() * 0.45f, rowH * 2.95f) + s * 8f;
            case 6:  return 0f;
            case 7: {
                String val = (item.u != null && !item.u.isEmpty())
                        ? item.u : D4TLocale.trExact("Tap to edit");
                if (val == null || val.isEmpty() || view.i == null) return 0f;
                return Math.min(view.i.measureText(val), Math.min(view.getWidth() * 0.42f, rowH * 2.50f)) + gutter;
            }
            case 8:  return fallbackW;
            case 10: {
                String val = item.w;
                if (val == null || val.isEmpty() || view.i == null) return 0f;
                return Math.min(view.i.measureText(val), Math.min(view.getWidth() * 0.42f, rowH * 2.75f)) + gutter;
            }
            default: return fallbackW;
        }
    }

    public static void drawAutoFitText(
            Canvas canvas, String text, TextPaint paint,
            float x, float baselineY, float maxW, char[] buf, float[] wOut) {
        if (canvas == null || text == null || text.isEmpty() || paint == null || maxW <= 4f) return;

        float origSize = paint.getTextSize();
        Typeface tf = paint.getTypeface();
        float ls = paint.getLetterSpacing();
        int slot = (System.identityHashCode(text) ^ Float.floatToRawIntBits(maxW)) & FIT_CACHE_MASK;

        if (sFitText[slot] == text
                && sFitTf[slot] == tf
                && sFitOrig[slot] == origSize
                && sFitLs[slot] == ls
                && Math.abs(sFitMaxW[slot] - maxW) < 0.5f) {
            float cachedSz = sFitSize[slot];
            if (cachedSz >= origSize) {
                canvas.drawText(text, x, baselineY, paint);
                return;
            }
            paint.setTextSize(cachedSz);
            float adjY = baselineY + sFitShift[slot];
            if (sFitWidth[slot] <= maxW) {
                canvas.drawText(text, x, adjY, paint);
            } else {
                drawEllipsizedText(canvas, text, paint, x, adjY, maxW, buf, wOut);
            }
            paint.setTextSize(origSize);
            return;
        }

        float w = paint.measureText(text);
        if (w <= maxW) {
            sFitText[slot] = text;
            sFitTf[slot] = tf;
            sFitOrig[slot] = origSize;
            sFitMaxW[slot] = maxW;
            sFitLs[slot] = ls;
            sFitSize[slot] = origSize;
            sFitWidth[slot] = w;
            sFitShift[slot] = 0f;
            canvas.drawText(text, x, baselineY, paint);
            return;
        }

        float origCenterOff = (paint.ascent() + paint.descent()) * 0.5f;
        float targetW = Math.max(4f, maxW - 1.5f);
        float minSize = Math.max(origSize * 0.52f, 8.5f);

        float lo = minSize;
        float hi = origSize;
        float bestSz = minSize;
        float bestW = w;

        float probe = Math.max(minSize, Math.min(origSize, origSize * (targetW / w) * 0.985f));
        paint.setTextSize(probe);
        float wp = paint.measureText(text);

        if (wp <= targetW) {
            lo = probe;
            bestSz = probe;
            bestW = wp;
        } else {
            hi = probe;
            float step = Math.max(minSize, probe * (targetW / wp) * 0.94f);
            paint.setTextSize(step);
            float ws = paint.measureText(text);
            int guard = 0;
            while (ws > targetW && step > minSize && guard < 3) {
                hi = step;
                step = Math.max(minSize, step * Math.min(0.90f, (targetW / ws) * 0.94f));
                paint.setTextSize(step);
                ws = paint.measureText(text);
                guard++;
            }
            lo = step;
            bestSz = step;
            bestW = ws;
        }

        if (bestW <= targetW && (hi - lo) > 0.35f) {
            for (int iter = 0; iter < 4 && (hi - lo) > 0.35f; iter++) {
                float mid = (lo + hi) * 0.5f;
                paint.setTextSize(mid);
                float wm = paint.measureText(text);
                if (wm <= targetW) {
                    lo = mid;
                    bestSz = mid;
                    bestW = wm;
                } else {
                    hi = mid;
                }
            }
        }

        paint.setTextSize(bestSz);
        float shift = origCenterOff - (paint.ascent() + paint.descent()) * 0.5f;
        float adjY = baselineY + shift;

        sFitText[slot] = text;
        sFitTf[slot] = tf;
        sFitOrig[slot] = origSize;
        sFitMaxW[slot] = maxW;
        sFitLs[slot] = ls;
        sFitSize[slot] = bestSz;
        sFitWidth[slot] = bestW;
        sFitShift[slot] = shift;

        if (bestW <= maxW) {
            canvas.drawText(text, x, adjY, paint);
        } else {
            drawEllipsizedText(canvas, text, paint, x, adjY, maxW, buf, wOut);
        }
        paint.setTextSize(origSize);
    }

    private static void drawEllipsizedText(
            Canvas canvas, String text, TextPaint paint,
            float x, float baselineY, float maxW, char[] buf, float[] wOut) {
        char[] useBuf = (buf != null && buf.length >= 2) ? buf : FALLBACK_CHARS;
        float[] useWOut = (wOut != null && wOut.length >= 1) ? wOut : FALLBACK_WIDTH;
        int len = text.length();
        int fit = paint.breakText(text, 0, len, true, maxW, useWOut);
        if (fit >= len) {
            canvas.drawText(text, 0, len, x, baselineY, paint);
        } else {
            int n = Math.min(Math.max(1, fit - 1), useBuf.length - 1);
            text.getChars(0, n, useBuf, 0);
            useBuf[n] = '\u2026';
            canvas.drawText(useBuf, 0, n + 1, x, baselineY, paint);
        }
    }

    // -------------------------------------------------------------------------
    // 8 Modern Themes (Midnight Cyan DEFAULT + Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Dark, Light)
    // -------------------------------------------------------------------------

    /**
     * Applies Midnight Cyan default palette (replaces all legacy defaults).
     */
    public static void applyObsidianDefaults(g.a t) {
        TrainerDesignTokens.applyDefaultTheme(t);
    }

    /**
     * Clears ALL legacy theme presets and installs the 8 modern themes:
     * Midnight Cyan (default), Obsidian, Arctic, Emerald, Violet Pulse, Monochrome, Dark, Light.
     */
    public static void augmentThemePresets(ArrayList<g.a> list) {
        TrainerDesignTokens.populateOnlyNewPresets(list);
    }

    /**
     * One-time upgrade migrating existing users cleanly to Midnight Cyan hybrid grid defaults.
     */
    public static void migrateThemeOnce(f.a prefs) {
        if (prefs == null || prefs.a == null || prefs.b == null) return;
        try {
            if (!prefs.a.getBoolean(MIGRATION_KEY, false)) {
                g.a fresh = g.a.g();
                TrainerDesignTokens.applyDefaultTheme(fresh);
                fresh.m();
                prefs.c = fresh;
                prefs.b.edit().putString("theme_json", fresh.o()).apply();
                prefs.a.edit().putBoolean(MIGRATION_KEY, true).apply();
            }
        } catch (Throwable ignored) {}
    }

    public static void polishHeaderPaint(c.m header, c.w m) {
        if (header == null || header.g == null || m == null) return;
        float s = dpScale(m, header);
        header.g.setStrokeWidth(Math.max(3.0f, s * 1.65f));
    }

    /**
     * 18dp rounded dark panel container with crisp 1dp hairline border (zero heavy blur/glow).
     */
    public static void stylePanelContainer(LinearLayout panel, c.w metrics) {
        if (panel == null || metrics == null) return;
        Context ctx = panel.getContext();
        float radius = Math.max(0f, (float) metrics.l);

        Drawable bg = panel.getBackground();
        GradientDrawable clipGd = (bg instanceof GradientDrawable) ? (GradientDrawable) bg : new GradientDrawable();
        clipGd.setColor(0x00000000);
        clipGd.setCornerRadius(radius);
        panel.setBackground(clipGd);
        panel.setClipToOutline(true);
        // Keep elevation at 0dp on all devices: the 1dp themed rim border defines the panel cleanly
        // without triggering a per-frame RenderThread hardware cast-shadow pass over the Vulkan game.
        panel.setElevation(0f);

        if (Build.VERSION.SDK_INT >= 23) {
            Drawable fg = panel.getForeground();
            GradientDrawable rim = (fg instanceof GradientDrawable) ? (GradientDrawable) fg : new GradientDrawable();
            rim.setColor(0x00000000);
            rim.setCornerRadius(radius);
            int accent = (metrics.a != null && metrics.a.n != 0)
                    ? metrics.a.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
            int borderCol = TrainerDesignTokens.blendColor(
                    TrainerDesignTokens.resolveCardBorder(metrics.a, false),
                    withAlpha(accent, 0xFF), 0.24f);
            rim.setStroke(Math.max(1, LauncherUiTheme.dp(ctx, TrainerDesignTokens.BORDER_WIDTH_DP)), borderCol);
            panel.setForeground(rim);
        }
    }

    // -------------------------------------------------------------------------
    // Header Search Controls (with MEDIUM #11 custom-panel suppression)
    // -------------------------------------------------------------------------

    public static boolean hitTestHeaderSearch(c.m header, float x, float y) {
        if (header == null || header.v) return false;
        if (isCustomPanelVisible(hostFromHeader(header))) return false;
        return sHeaderSearchRect.contains(x, y);
    }

    public static void onHeaderSearchClick(c.m header) {
        c.v host = hostFromHeader(header);
        if (host == null || host.n == null) return;
        if (isCustomPanelVisible(host)) return;
        host.o();
        if (sInlineSearchOpen || (host.i != null && !host.i.isEmpty())) {
            host.n.c();
            host.n.b();
            collapseInlineSearch(host.n);
            header.invalidate();
        } else {
            openInlineSearch(host);
            header.invalidate();
        }
    }

    public static void openInlineSearch(c.v host) {
        if (host == null || !host.u || host.n == null) return;
        // MEDIUM #11: Suppress global search while custom panels (Manage Car/Weapon, Spawner, Bodyguard) are visible
        if (isCustomPanelVisible(host)) return;
        if (host.v) {
            host.t(false);
        }
        sInlineSearchOpen = true;
        final c.C bar = host.n;
        if (bar.b != null) bar.b.setVisibility(View.VISIBLE);
        if (bar.d != null) bar.d.setVisibility(View.VISIBLE);
        if (bar.e != null) bar.e.setVisibility(View.GONE);
        if (bar.g != null) bar.g.setVisibility(View.VISIBLE);
        if (bar.k != null) bar.k.a(true);
        if (bar.c != null) {
            // Defensively re-enable search EditText if a previous custom panel disabled it
            bar.c.setEnabled(true);
            bar.c.setFocusable(true);
            bar.c.setFocusableInTouchMode(true);
            bar.c.post(new Runnable() {
                @Override
                public void run() {
                    bar.c.requestFocus();
                    try {
                        InputMethodManager imm = (InputMethodManager)
                                bar.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
                        if (imm != null) {
                            imm.showSoftInput(bar.c, InputMethodManager.SHOW_IMPLICIT);
                        }
                    } catch (RuntimeException ignored) {}
                }
            });
        }
        if (host.o != null && host.o.getVisibility() == View.VISIBLE) {
            host.o.requestLayout();
        }
        if (host.m != null) host.m.invalidate();
        reclampMenuWindowIfOverflow(host);
    }

    public static void collapseInlineSearch(c.C bar) {
        sInlineSearchOpen = false;
        if (bar == null) return;
        if (bar.b != null) bar.b.setVisibility(View.GONE);
        if (bar.d != null) bar.d.setVisibility(View.GONE);
        styleCategoryChips(bar);
        c.v host = hostFromBar(bar);
        if (host != null) {
            if (host.o != null && host.o.getVisibility() == View.VISIBLE) {
                host.o.requestLayout();
            }
            if (host.m != null) host.m.invalidate();
            reclampMenuWindowIfOverflow(host);
        }
    }

    public static boolean handleBackIfInlineSearchOpen(c.v host) {
        if (!sInlineSearchOpen || host == null || host.n == null) return false;
        host.n.c();
        host.n.b();
        collapseInlineSearch(host.n);
        return true;
    }

    private static boolean isRootTabId(String id) {
        return "main".equals(id)
                || "__favourites__".equals(id)
                || "__active__".equals(id)
                || "__recents__".equals(id);
    }

    // -------------------------------------------------------------------------
    // Header Renderer (Matches Reference Top-Left D4 Badge, Back Button & Rounded Icon Buttons)
    // -------------------------------------------------------------------------

    public static void drawModernHeader(c.m header, Canvas canvas) {
        if (header == null || canvas == null || header.o == null) return;
        int w = header.getWidth();
        int h = header.getHeight();
        if (w <= 0 || h <= 0) return;

        c.w m = header.o;
        g.a th = m.a;
        c.v host = hostFromHeader(header);
        boolean hideSearch = header.v || isCustomPanelVisible(host);
        boolean light = th != null && th.i();
        int accent = (th != null && th.n != 0) ? th.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int bgTop = (th != null && th.b != 0) ? th.b : TrainerDesignTokens.PRESETS[0].panelBg;
        int bgBot = (th != null && th.c != 0) ? th.c : bgTop;
        float s = dpScale(m, header);
        float fw = (float) w;
        float fh = (float) h;
        float cornerR = Math.max(0f, (float) m.l);
        float padX = s * TrainerDesignTokens.PADDING_DP;
        float btnSz = Math.min(fh * 0.56f, s * 30f);
        float btnGap = s * 6f;
        float btnRad = s * 8.5f;
        float btnTop = (fh - btnSz) * 0.5f;
        float btnBot = btnTop + btnSz;

        // Recompute hit-test rects when size OR hideSearch state changes
        if (w != header.y || h != header.z || hideSearch != sLastHeaderHideSearch) {
            header.y = w;
            header.z = h;
            sLastHeaderHideSearch = hideSearch;
            float backSz = Math.min(fh * 0.62f, s * 34f);
            header.j.set(padX, (fh - backSz) * 0.5f, padX + backSz, (fh + backSz) * 0.5f);
            header.l.set(fw - padX - btnSz, btnTop, fw - padX, btnBot);
            header.k.set(header.l.left - btnGap - btnSz, btnTop, header.l.left - btnGap, btnBot);
            if (hideSearch) {
                sHeaderSearchRect.setEmpty();
            } else {
                sHeaderSearchRect.set(header.k.left - btnGap - btnSz, btnTop, header.k.left - btnGap, btnBot);
            }
            header.c();
        }

        // 1. Clean matte dark header backdrop
        int hdrAlpha = Math.min(255, panelAlphaFromTheme(th) + 4);
        bgTop = withAlpha(bgTop, hdrAlpha);
        bgBot = withAlpha(bgBot, hdrAlpha);
        boolean useGrad = (th != null && th.z) || hasDistinctRgb(bgTop, bgBot);
        if (useGrad) {
            if (!hasDistinctRgb(bgTop, bgBot)) bgBot = deriveGradientEnd(bgTop, light);
            if (sHdrShader == null || sHdrW != w || sHdrH != h || sHdrC1 != bgTop || sHdrC2 != bgBot) {
                sHdrShader = new LinearGradient(0f, 0f, 0f, fh, bgTop, bgBot, Shader.TileMode.CLAMP);
                sHdrW = w; sHdrH = h; sHdrC1 = bgTop; sHdrC2 = bgBot;
            }
            HDR_BG_PAINT.setColor(0xFFFFFFFF);
            HDR_BG_PAINT.setAlpha(255);
            HDR_BG_PAINT.setShader(sHdrShader);
        } else {
            HDR_BG_PAINT.setShader(null);
            HDR_BG_PAINT.setColor(bgTop);
        }
        if (cornerR > 0f) {
            TMP.set(0f, 0f, fw, header.v ? fh : (fh + cornerR));
            canvas.drawRoundRect(TMP, cornerR, cornerR, HDR_BG_PAINT);
        } else {
            canvas.drawRect(0f, 0f, fw, fh, HDR_BG_PAINT);
        }

        // Collapsed border rim when peeked
        if (header.v && cornerR > 0f) {
            STROKE.setStrokeWidth(Math.max(1.0f, s * 1.0f));
            STROKE.setColor(withAlpha(accent, 0x88));
            TMP.set(s * 0.5f, s * 0.5f, fw - s * 0.5f, fh - s * 0.5f);
            canvas.drawRoundRect(TMP, cornerR, cornerR, STROKE);
        }

        int btnBg = TrainerDesignTokens.resolveCardSurface(th);
        int btnBorder = TrainerDesignTokens.resolveCardBorder(th, false);
        int iconPrimary = (th != null && th.d != 0) ? th.d : TrainerDesignTokens.PRESETS[0].textPrimary;
        int iconMuted = (th != null && th.j != 0) ? th.j : TrainerDesignTokens.PRESETS[0].textMuted;
        float borderW = Math.max(1.0f, s * TrainerDesignTokens.BORDER_WIDTH_DP);

        // 2. Right-side rounded-square icon buttons: [Search] [Minimize] [Close]
        if (!hideSearch && !sHeaderSearchRect.isEmpty()) {
            boolean pressed = header.x == 5;
            boolean active = sInlineSearchOpen;
            drawHeaderSquareButton(canvas, sHeaderSearchRect, btnRad, borderW,
                    (pressed || active) ? TrainerDesignTokens.resolveRunPillFill(th, pressed) : btnBg,
                    (pressed || active) ? withAlpha(accent, 0xCC) : btnBorder);
            TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_SEARCH,
                    sHeaderSearchRect.centerX(), sHeaderSearchRect.centerY(), s * 14.5f,
                    (pressed || active) ? accent : iconPrimary, s);
        }

        {
            boolean pressed = header.x == 2;
            drawHeaderSquareButton(canvas, header.k, btnRad, borderW,
                    pressed ? TrainerDesignTokens.resolveCardPressedSurface(th) : btnBg,
                    pressed ? withAlpha(accent, 0xBB) : btnBorder);
            TrainerVectorIcons.drawIcon(canvas,
                    header.v ? TrainerVectorIcons.ICON_EXPAND : TrainerVectorIcons.ICON_MINIMIZE,
                    header.k.centerX(), header.k.centerY(), s * 14f, iconPrimary, s);
        }

        {
            boolean pressed = header.x == 3;
            drawHeaderSquareButton(canvas, header.l, btnRad, borderW,
                    pressed ? (light ? 0x26DC2626 : 0x44EF4444) : btnBg,
                    pressed ? (light ? 0xCCDC2626 : 0xCCF87171) : btnBorder);
            TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_CLOSE,
                    header.l.centerX(), header.l.centerY(), s * 13.5f,
                    pressed ? (light ? 0xFFDC2626 : 0xFFFCA5A5) : iconPrimary, s);
        }

        // 3. Left Brand Emblem (Main Menu) OR Rounded-Square Back Button (Submenu)
        float rightLimit = (!hideSearch && !sHeaderSearchRect.isEmpty() ? sHeaderSearchRect.left : header.k.left) - s * 8f;
        float textLeft;

        if (!header.u) {
            // Matching Concept A CNC Anodized Squircle D4 emblem in header top-left
            float embSz = Math.min(fh * 0.64f, s * 35f);
            float embRad = embSz * 0.29f;
            float embT = (fh - embSz) * 0.5f;
            TMP.set(padX, embT, padX + embSz, embT + embSz);
            int cardTop = TrainerDesignTokens.blendColor(
                    TrainerDesignTokens.resolveCardSurface(th), 0xFFFFFFFF, 0.05f);
            FILL.setColor(withAlpha(cardTop, 0xF2));
            canvas.drawRoundRect(TMP, embRad, embRad, FILL);
            FILL.setColor(withAlpha(accent, 0x1E));
            canvas.drawRoundRect(TMP, embRad, embRad, FILL);
            STROKE.setStrokeWidth(Math.max(1.2f, s * 1.25f));
            STROKE.setColor(withAlpha(accent, 0xCC));
            canvas.drawRoundRect(TMP, embRad, embRad, STROKE);

            // Dual-tone D (crisp primary) + 4 (theme accent) + micro bottom accent strip
            TEXT.setTypeface(boldFont());
            TEXT.setTextSize(Math.max(s * 12.0f, embSz * 0.39f));
            TEXT.setTextAlign(Paint.Align.LEFT);
            float wD = TEXT.measureText("D");
            float w4 = TEXT.measureText("4");
            float gD4 = embSz * 0.02f;
            float sx = TMP.centerX() - (wD + w4 + gD4) * 0.5f;
            float baseD4 = (TMP.centerY() - embSz * 0.03f) - PerfRuntime.getFontCenterOffset(TEXT);
            TEXT.setColor(iconPrimary);
            canvas.drawText("D", sx, baseD4, TEXT);
            TEXT.setColor(accent);
            canvas.drawText("4", sx + wD + gD4, baseD4, TEXT);
            TEXT.setTextAlign(Paint.Align.CENTER);

            float barW = embSz * 0.30f;
            float barH = Math.max(2f, embSz * 0.065f);
            TMP2.set(TMP.centerX() - barW * 0.5f, TMP.top + embSz * 0.80f,
                     TMP.centerX() + barW * 0.5f, TMP.top + embSz * 0.80f + barH);
            FILL.setColor(accent);
            canvas.drawRoundRect(TMP2, barH * 0.5f, barH * 0.5f, FILL);

            textLeft = padX + embSz + s * 10f;
        } else {
            boolean pressed = header.x == 1;
            drawHeaderSquareButton(canvas, header.j, s * 9f, borderW,
                    pressed ? TrainerDesignTokens.resolveRunPillFill(th, true) : btnBg,
                    pressed ? withAlpha(accent, 0xCC) : btnBorder);
            TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_BACK,
                    header.j.centerX(), header.j.centerY(), s * 16f, accent, s);
            textLeft = header.j.right + s * 10f;
        }

        // 4. Title (upper) + Real Version/Submenu Subtitle (lower) — matching reference typography hierarchy!
        String rawTitle = (header.q != null && !header.q.isEmpty()) ? header.q : "D4 Trainer";
        if (!header.u && "D4 TRAINER".equalsIgnoreCase(rawTitle) && !m.c) {
            rawTitle = "D4 Trainer";
        }
        String rawSub;
        if (header.v) {
            rawSub = "Tap to expand";
        } else if (!header.u) {
            String ver = GameVersionDetector.getHeaderBadgeCached();
            if (ver != sLastVerRaw) {
                sLastVerRaw = ver;
                sLastVerFmt = (ver != null && !ver.isEmpty())
                        ? (ver.startsWith("v") ? ver : ("v" + ver))
                        : "v2.6";
            }
            rawSub = sLastVerFmt;
        } else {
            rawSub = resolveSubmenuHeaderSubtitle(host, header.s);
        }

        boolean isId = D4TLocale.isLocalized();
        String title;
        if (rawTitle == sLastHdrTitleIn && D4TLocale.languageIndex() == sLastHdrLanguage && header.v == sLastHdrPeek && m.c == sLastHdrCaps) {
            title = sLastHdrTitleOut;
        } else {
            sLastHdrTitleIn = rawTitle;
            sLastHdrLanguage = D4TLocale.languageIndex();
            sLastHdrPeek = header.v;
            sLastHdrCaps = m.c;
            String trTitle = isId ? D4TLocale.tr(rawTitle) : rawTitle;
            sLastHdrTitleOut = m.c ? trTitle.toUpperCase(java.util.Locale.ROOT) : trTitle;
            title = sLastHdrTitleOut;
        }

        String sub;
        if (rawSub == null || rawSub.isEmpty()) {
            sub = "";
        } else if (!isId || (!header.u && !header.v)) {
            sub = rawSub;
        } else if (rawSub.equals(sLastHdrSubIn) && D4TLocale.languageIndex() == sLastSubLanguage) {
            sub = sLastHdrSubOut;
        } else {
            sLastHdrSubIn = rawSub;
            sLastSubLanguage = D4TLocale.languageIndex();
            sLastHdrSubOut = D4TLocale.tr(rawSub);
            sub = sLastHdrSubOut;
        }

        boolean hasSub = !sub.isEmpty();
        boolean centreTitle = header.w;
        float availW = rightLimit - textLeft;
        if (availW > s * 10f) {
            canvas.save();
            canvas.clipRect(textLeft, 0f, rightLimit, fh);
            float drawX = centreTitle ? ((textLeft + rightLimit) * 0.5f) : textLeft;

            // Bold Primary Title on upper row (consistent FONT_HEADER_TITLE_DP = 15.5dp)
            TextPaint tp = header.d;
            float origTpSz = tp.getTextSize();
            tp.setTypeface(boldFont());
            tp.setTextSize(s * TrainerDesignTokens.FONT_HEADER_TITLE_DP);
            tp.setTextAlign(centreTitle ? Paint.Align.CENTER : Paint.Align.LEFT);
            tp.setColor(iconPrimary);
            float titleCy = hasSub ? (fh * 0.35f) : (fh * 0.50f);
            drawAutoFitText(canvas, title, tp, drawX, titleCy - PerfRuntime.getFontCenterOffset(tp),
                    availW, FALLBACK_CHARS, FALLBACK_WIDTH);
            tp.setTextSize(origTpSz);
            tp.setTextAlign(Paint.Align.LEFT);

            // Clean Muted Subtitle on lower row (consistent FONT_HEADER_SUB_DP = 11.5dp)
            if (hasSub) {
                TextPaint kp = header.f;
                float origKpSz = kp.getTextSize();
                kp.setTypeface(regularFont());
                kp.setTextSize(s * TrainerDesignTokens.FONT_HEADER_SUB_DP);
                kp.setTextAlign(centreTitle ? Paint.Align.CENTER : Paint.Align.LEFT);
                kp.setColor(header.v ? accent : iconMuted);
                float subCy = fh * 0.72f;
                drawAutoFitText(canvas, sub, kp, drawX, subCy - PerfRuntime.getFontCenterOffset(kp),
                        availW, FALLBACK_CHARS, FALLBACK_WIDTH);
                kp.setTextSize(origKpSz);
                kp.setTextAlign(Paint.Align.LEFT);
            }
            canvas.restore();
        }

        // 5. Crisp 1dp bottom hairline divider
        if (!header.v) {
            LINE.setColor(btnBorder);
            canvas.drawRect(0f, fh - borderW, fw, fh, LINE);
        }
    }

    private static void drawHeaderSquareButton(
            Canvas c, RectF rect, float rad, float borderW, int fillCol, int strokeCol) {
        FILL.setColor(fillCol);
        c.drawRoundRect(rect, rad, rad, FILL);
        STROKE.setStrokeWidth(borderW);
        STROKE.setColor(strokeCol);
        c.drawRoundRect(rect, rad, rad, STROKE);
    }

    private static String resolveSubmenuHeaderSubtitle(c.v host, String fallback) {
        if (host != null && host.i != null && !host.i.isEmpty()) {
            return D4TLocale.pick("Results for ", "Hasil untuk ") + "\"" + host.i + "\"";
        }
        String subId = (host != null && host.h != null) ? host.h : "";
        boolean isId = D4TLocale.isLocalized();
        if ("vehicle_ops".equals(subId)) return D4TLocale.pick("Spawn, Mods & Handling", "Spawn & Mod Kendaraan");
        if ("veh_spawner".equals(subId)) return D4TLocale.pick("Spawn & Categories", "Spawn & Kategori Mobil");
        if ("veh_categories".equals(subId)) return D4TLocale.pick("Browse by category", "Pilih kategori kendaraan");
        if (subId.startsWith("veh_cat_")) return D4TLocale.pick("Vehicle catalog", "Daftar kendaraan");
        if ("veh_addons".equals(subId)) return D4TLocale.pick("Add-On vehicles", "Daftar Add-On");
        if ("veh_manage_cars".equals(subId)) return D4TLocale.pick("Manage add-on list", "Kelola daftar mobil");
        if ("player_ops".equals(subId)) return D4TLocale.pick("Stats, God Mode & Skins", "Statistik, Kebal & Skin");
        if ("teleport_ops".equals(subId)) return D4TLocale.pick("Waypoint, IPL & Saved", "Waypoint, IPL & Posisi");
        if ("weapon_ops".equals(subId)) return D4TLocale.pick("Weapons, Ammo & Mods", "Senjata, Peluru & Mod");
        if ("weather_ops".equals(subId)) return D4TLocale.pick("Weather, Snow & Gravity", "Cuaca, Salju & Gravitasi");
        if ("time_ops".equals(subId)) return D4TLocale.pick("Clock & Time Scale", "Jam & Skala Waktu");
        if ("spooner_ops".equals(subId)) return D4TLocale.pick("Peds, Vehicles & Props", "Ped, Kendaraan & Objek");
        if ("misc_ops".equals(subId)) return D4TLocale.pick("HUD, Radio & Utilities", "HUD, Radio & Utilitas");
        if ("settings".equals(subId)) return D4TLocale.pick("Themes, Layout & Controls", "Tema, Tata Letak & Kontrol");
        if ("settings_themes".equals(subId)) return D4TLocale.pick("8 Modern Themes", "8 Tema Modern");
        if (fallback != null && fallback.startsWith("Main > ")) {
            return fallback.substring(7).replace(" > ", " \u203A ");
        }
        return (fallback != null) ? fallback : "";
    }

    // -------------------------------------------------------------------------
    // Footer Renderer + Interactive Pagination (< 1 / N >)
    // -------------------------------------------------------------------------

    public static void setFooterPagination(
            c.l footer, int pageOneBased, int totalPages, Runnable onPrev, Runnable onNext) {
        sPaginatedFooter = footer;
        sPageCur = Math.max(1, pageOneBased);
        sPageTotal = Math.max(1, totalPages);
        sPagePrevCb = onPrev;
        sPageNextCb = onNext;
        sFooterPressedBtn = 0;
        if (footer != null) footer.invalidate();
    }

    public static void clearFooterPagination() {
        sPaginatedFooter = null;
        sPageCur = 1;
        sPageTotal = 1;
        sPagePrevCb = null;
        sPageNextCb = null;
        sFooterPressedBtn = 0;
        sFooterPrevRect.setEmpty();
        sFooterNextRect.setEmpty();
    }

    public static boolean onFooterTouch(c.l footer, MotionEvent ev) {
        if (footer == null || ev == null || footer != sPaginatedFooter || sPageTotal <= 1) {
            return false;
        }
        float x = ev.getX();
        float y = ev.getY();
        int action = ev.getActionMasked();
        if (action == MotionEvent.ACTION_DOWN) {
            if (sFooterPrevRect.contains(x, y) && sPageCur > 1) {
                sFooterPressedBtn = 1;
                footer.invalidate();
                return true;
            }
            if (sFooterNextRect.contains(x, y) && sPageCur < sPageTotal) {
                sFooterPressedBtn = 2;
                footer.invalidate();
                return true;
            }
            return false;
        }
        if (action == MotionEvent.ACTION_UP) {
            int btn = sFooterPressedBtn;
            sFooterPressedBtn = 0;
            footer.invalidate();
            if (btn == 1 && sFooterPrevRect.contains(x, y) && sPagePrevCb != null) {
                footer.performClick();
                sPagePrevCb.run();
                return true;
            }
            if (btn == 2 && sFooterNextRect.contains(x, y) && sPageNextCb != null) {
                footer.performClick();
                sPageNextCb.run();
                return true;
            }
            return btn != 0;
        }
        if (action == MotionEvent.ACTION_CANCEL) {
            if (sFooterPressedBtn != 0) {
                sFooterPressedBtn = 0;
                footer.invalidate();
            }
            return true;
        }
        return sFooterPressedBtn != 0;
    }

    public static void drawModernFooter(c.l footer, Canvas canvas) {
        if (footer == null || canvas == null || footer.f == null) return;
        int w = footer.getWidth();
        int h = footer.getHeight();
        if (w <= 0 || h <= 0) return;

        c.w m = footer.f;
        g.a th = m.a;
        boolean light = th != null && th.i();
        float s = dpScale(m, footer);
        float fw = (float) w;
        float fh = (float) h;
        float cornerR = Math.max(0f, (float) m.l);
        int accent = (th != null && th.n != 0) ? th.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int textMuted = (th != null && th.v != 0) ? th.v : TrainerDesignTokens.PRESETS[0].textMuted;
        int textCounter = (th != null && th.t != 0) ? th.t : TrainerDesignTokens.PRESETS[0].textPrimary;

        // 1. Clean matte footer background
        int ftrAlpha = Math.min(255, panelAlphaFromTheme(th) + 4);
        int ftrTop = withAlpha(th != null && th.r != 0 ? th.r : TrainerDesignTokens.PRESETS[0].panelBg, ftrAlpha);
        int ftrBot = withAlpha(th != null && th.s != 0 ? th.s : ftrTop, ftrAlpha);
        if (th != null && th.z) {
            if (!hasDistinctRgb(ftrTop, ftrBot)) ftrBot = deriveGradientEnd(ftrTop, light);
            if (sFtrShader == null || sFtrW != w || sFtrH != h || sFtrC1 != ftrTop || sFtrC2 != ftrBot) {
                sFtrShader = new LinearGradient(0f, 0f, 0f, fh, ftrTop, ftrBot, Shader.TileMode.CLAMP);
                sFtrW = w; sFtrH = h; sFtrC1 = ftrTop; sFtrC2 = ftrBot;
            }
            FTR_BG_PAINT.setColor(0xFFFFFFFF);
            FTR_BG_PAINT.setAlpha(255);
            FTR_BG_PAINT.setShader(sFtrShader);
        } else {
            FTR_BG_PAINT.setShader(null);
            FTR_BG_PAINT.setColor(ftrTop);
        }
        if (cornerR > 0f) {
            TMP.set(0f, -cornerR, fw, fh);
            canvas.drawRoundRect(TMP, cornerR, cornerR, FTR_BG_PAINT);
        } else {
            canvas.drawRect(0f, 0f, fw, fh, FTR_BG_PAINT);
        }

        // 2. Crisp 1dp top hairline separator
        float lh = Math.max(1f, s * TrainerDesignTokens.BORDER_WIDTH_DP);
        LINE.setColor(TrainerDesignTokens.resolveCardBorder(th, false));
        canvas.drawRect(0f, 0f, fw, lh, LINE);

        float padX = s * TrainerDesignTokens.PADDING_DP;
        float cy = (fh + lh) * 0.5f;

        // 3. Right counter OR interactive < 1 / N > pagination controls
        String counter = (footer.g != null) ? footer.g : "";
        boolean showPager = (footer == sPaginatedFooter && sPageTotal > 1);
        float counterLeft = fw - padX;

        if (showPager) {
            float arrowBoxW = s * 24f;
            if (sPageTextCur != sPageCur || sPageTextTotal != sPageTotal || sPageTextStr == null) { sPageTextCur = sPageCur; sPageTextTotal = sPageTotal; sPageTextStr = sPageCur + " / " + sPageTotal; }
            String pageText = sPageTextStr;
            TEXT.setTypeface(mediumFont());
            TEXT.setTextSize(s * TrainerDesignTokens.FONT_FOOTER_DP);
            TEXT.setTextAlign(Paint.Align.CENTER);
            float txtW = Math.max(s * 36f, TEXT.measureText(pageText) + s * 10f);

            float nextR = fw - padX * 0.6f;
            float nextL = nextR - arrowBoxW;
            float txtCx = nextL - txtW * 0.5f;
            float prevR = nextL - txtW;
            float prevL = prevR - arrowBoxW;

            sFooterPrevRect.set(prevL, 0f, prevR, fh);
            sFooterNextRect.set(nextL, 0f, nextR, fh);

            int prevCol = (sPageCur > 1)
                    ? (sFooterPressedBtn == 1 ? accent : textCounter)
                    : withAlpha(textMuted, 0x55);
            int nextCol = (sPageCur < sPageTotal)
                    ? (sFooterPressedBtn == 2 ? accent : textCounter)
                    : withAlpha(textMuted, 0x55);

            TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_CHEVRON_LEFT,
                    sFooterPrevRect.centerX(), cy, s * 11f, prevCol, s);
            TEXT.setColor(textCounter);
            canvas.drawText(pageText, txtCx, cy - PerfRuntime.getFontCenterOffset(TEXT), TEXT);
            TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_CHEVRON_RIGHT,
                    sFooterNextRect.centerX(), cy, s * 11f, nextCol, s);

            counterLeft = prevL - s * 6f;
        } else {
            sFooterPrevRect.setEmpty();
            sFooterNextRect.setEmpty();
            if (!counter.isEmpty()) {
                TEXT.setTypeface(mediumFont());
                TEXT.setTextSize(s * TrainerDesignTokens.FONT_FOOTER_DP);
                TEXT.setTextAlign(Paint.Align.RIGHT);
                TEXT.setColor(textCounter);
                float cw = TEXT.measureText(counter);
                counterLeft = fw - padX - cw - s * 10f;
                canvas.drawText(counter, fw - padX, cy - PerfRuntime.getFontCenterOffset(TEXT), TEXT);
                TEXT.setTextAlign(Paint.Align.CENTER);
            }
        }

        // 4. Left ⓘ info circle icon + contextual description/hint (consistent FONT_FOOTER_DP = 11.2dp)
        float infoSz = s * 14f;
        float infoCx = padX + infoSz * 0.5f;
        TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_INFO_CIRCLE, infoCx, cy, infoSz, textMuted, s);

        String rawDesc = (footer.h != null && !footer.h.isEmpty())
                ? footer.h : "D4 Trainer \u2022 GTA V Android";
        boolean ftrIsId = D4TLocale.isLocalized();
        String desc;
        if (!ftrIsId || rawDesc.isEmpty()) {
            desc = rawDesc;
        } else if (rawDesc == sLastFtrDescIn && D4TLocale.languageIndex() == sLastFtrLanguage) {
            desc = sLastFtrDescOut;
        } else {
            sLastFtrLanguage = D4TLocale.languageIndex();
            sLastFtrDescIn = rawDesc;
            sLastFtrDescOut = D4TLocale.tr(rawDesc);
            desc = sLastFtrDescOut;
        }
        if (!desc.isEmpty() && footer.d != null) {
            TextPaint dp = footer.d;
            float origSz = dp.getTextSize();
            dp.setTypeface(regularFont());
            dp.setTextAlign(Paint.Align.LEFT);
            dp.setTextSize(s * TrainerDesignTokens.FONT_FOOTER_DP);
            dp.setColor(textMuted);
            float descLeft = padX + infoSz + s * 7f;
            float maxDescW = counterLeft - descLeft;
            if (maxDescW > s * 18f) {
                canvas.save();
                canvas.clipRect(descLeft, lh, counterLeft + s * 2f, fh);
                drawAutoFitText(canvas, desc, dp, descLeft, cy - PerfRuntime.getFontCenterOffset(dp),
                        maxDescW, FALLBACK_CHARS, FALLBACK_WIDTH);
                canvas.restore();
            }
            dp.setTextSize(origSz);
        }
    }

    // -------------------------------------------------------------------------
    // Floating D4 Button — Concept A: CNC Anodized Squircle (Zero-Alloc Canvas)
    // -------------------------------------------------------------------------

    public static void drawModernFloatingOrb(d.a orb, Canvas canvas) {
        if (orb == null || canvas == null) return;
        int w = orb.getWidth();
        int h = orb.getHeight();
        if (w <= 0 || h <= 0) return;

        float fw = (float) w;
        float fh = (float) h;
        float minDim = Math.min(fw, fh);
        float strokeW = (orb.j > 0)
                ? Math.max(1.6f, Math.min(minDim * 0.044f, (float) orb.j * 1.15f))
                : Math.max(1.4f, minDim * 0.032f);
        float pad = Math.max(2.0f, strokeW * 0.65f + 1.5f);
        float s = Math.max(8f, minDim - pad * 2f);
        float left = (fw - s) * 0.5f;
        float top = (fh - s) * 0.5f;
        float right = left + s;
        float bottom = top + s;
        float cx = fw * 0.5f;
        float cy = fh * 0.5f;

        float rad;
        if (orb.h == 2) {
            rad = s * 0.29f; // CNC Anodized Squircle (Concept A default)
        } else if (orb.h == 4) {
            rad = s * 0.16f; // Sharp squircle if user picks square in settings
        } else {
            rad = s * 0.50f; // Circle / pill if user explicitly switches shape in settings
        }

        boolean pressed = orb.m;
        boolean isOpen = orb.l;
        int baseAlpha = pressed ? Math.min(255, orb.k + 16) : Math.max(115, orb.k);
        int rawFill = orb.a.getColor();
        int rawRing = orb.b.getColor();
        int rawText = orb.c.getColor();
        int accent = (rawRing != 0) ? (rawRing | 0xFF000000)
                : ((rawText != 0) ? (rawText | 0xFF000000) : TrainerDesignTokens.PRESETS[0].accentPrimary);
        int baseRgb = (rawFill != 0) ? (rawFill | 0xFF000000) : TrainerDesignTokens.PRESETS[0].panelBg;
        boolean lightFill = colorLuma(baseRgb) > 155;

        // Rebuild cached Concept A shaders ONLY when size, theme colors, alpha, or state change
        if (sOrbBodyShader == null || sOrbTintShader == null || sOrbRimShader == null
                || sOrbW != w || sOrbH != h || sOrbFill != baseRgb || sOrbAcc != accent
                || sOrbRawText != rawText || sOrbAlpha != baseAlpha || sOrbOpen != isOpen || sOrbPress != pressed) {
            int liftedCard = TrainerDesignTokens.blendColor(baseRgb, lightFill ? 0xFFFFFFFF : 0xFF1F2D42, 0.34f);
            int topCol = withAlpha(
                    TrainerDesignTokens.blendColor(liftedCard, 0xFFFFFFFF, pressed ? 0.14f : 0.06f),
                    baseAlpha);
            int midCol = withAlpha(baseRgb, baseAlpha);
            int botCol = withAlpha(
                    TrainerDesignTokens.blendColor(baseRgb, lightFill ? 0xFF94A3B8 : 0xFF000000, lightFill ? 0.22f : 0.26f),
                    Math.min(255, baseAlpha + 8));

            sOrbBodyShader = new LinearGradient(
                    left, top, left, bottom,
                    new int[] { topCol, midCol, botCol },
                    new float[] { 0f, 0.55f, 1f },
                    Shader.TileMode.CLAMP);

            int tintAlpha = isOpen ? 0x3A : (pressed ? 0x32 : 0x22);
            sOrbTintShader = new RadialGradient(
                    cx, top + s * 0.14f, Math.max(4f, s * 0.74f),
                    withAlpha(accent, tintAlpha), withAlpha(accent, 0),
                    Shader.TileMode.CLAMP);

            int rimBorder = TrainerDesignTokens.blendColor(baseRgb, lightFill ? 0xFF64748B : 0xFFFFFFFF, lightFill ? 0.26f : 0.20f);
            int rimAcc2 = TrainerDesignTokens.blendColor(accent, 0xFF000000, 0.20f);
            sOrbRimShader = new LinearGradient(
                    left, top, right, bottom,
                    new int[] {
                        withAlpha(lightFill ? 0xFF94A3B8 : 0xFFFFFFFF, lightFill ? 0x88 : 0x52),
                        withAlpha(accent, isOpen ? 0xEE : 0xAC),
                        withAlpha(rimBorder, 0xEE),
                        withAlpha(rimAcc2, isOpen ? 0xDD : 0xB8)
                    },
                    new float[] { 0f, 0.35f, 0.74f, 1f },
                    Shader.TileMode.CLAMP);

            sOrbW = w;
            sOrbH = h;
            sOrbFill = baseRgb;
            sOrbAcc = accent;
            sOrbRawText = rawText;
            sOrbAlpha = baseAlpha;
            sOrbOpen = isOpen;
            sOrbPress = pressed;
            sOrbFourCol = (rawText != 0 && a.i.o(rawText | 0xFF000000, baseRgb) >= 3.0d)
                    ? (rawText | 0xFF000000) : accent;
        }

        // 1. Subtle grounded shadow cushion (pure crisp offset, 0 BlurMaskFilter lag)
        float shOff = Math.max(1.2f, s * 0.028f);
        TMP.set(left, top + shOff, right, bottom + shOff);
        FILL.setColor(withAlpha(0xFF000000, Math.round(baseAlpha * 0.34f)));
        canvas.drawRoundRect(TMP, rad, rad, FILL);

        // 2. Metallic anodized squircle body gradient
        orb.d.set(left, top, right, bottom);
        ORB_BODY_PAINT.setShader(sOrbBodyShader);
        ORB_BODY_PAINT.setAlpha(255);
        canvas.drawRoundRect(orb.d, rad, rad, ORB_BODY_PAINT);

        // 3. Subtle upper theme-tint wash (zero blinding glare on Arctic/Monochrome!)
        ORB_TINT_PAINT.setShader(sOrbTintShader);
        ORB_TINT_PAINT.setAlpha(255);
        canvas.drawRoundRect(orb.d, rad, rad, ORB_TINT_PAINT);

        // 4. Precision CNC metallic sweep bezel border
        ORB_RIM_PAINT.setShader(sOrbRimShader);
        ORB_RIM_PAINT.setStrokeWidth(strokeW);
        float halfSw = strokeW * 0.5f;
        TMP.set(left + halfSw, top + halfSw, right - halfSw, bottom - halfSw);
        canvas.drawRoundRect(TMP, rad, rad, ORB_RIM_PAINT);

        // 5. Recessed inner hairline specular ring
        float innerIns = s * 0.068f;
        TMP.set(left + innerIns, top + innerIns, right - innerIns, bottom - innerIns);
        STROKE.setStrokeWidth(Math.max(1.0f, s * 0.016f));
        STROKE.setColor(withAlpha(lightFill ? 0xFF000000 : 0xFFFFFFFF, lightFill ? 0x16 : 0x18));
        canvas.drawRoundRect(TMP, rad * 0.82f, rad * 0.82f, STROKE);

        // 6. Crisp Dual-Tone "D4" Monogram ("D" crisp foreground, "4" theme accent)
        float fz = Math.max(orb.c.getTextSize(), s * 0.37f);
        TEXT.setTypeface(boldFont());
        TEXT.setTextSize(fz);
        TEXT.setLetterSpacing(0f);
        TEXT.setTextAlign(Paint.Align.LEFT);
        float wD = TEXT.measureText("D");
        float w4 = TEXT.measureText("4");
        float gapD4 = s * 0.016f;
        float startX = cx - (wD + w4 + gapD4) * 0.5f;
        float textCy = cy - s * 0.03f;
        float baseY = textCy - PerfRuntime.getFontCenterOffset(TEXT);

        int dColor = lightFill ? 0xFF0F172A : 0xFFF4F8FC;
        int fourColor = (sOrbFourCol != 0) ? sOrbFourCol : accent;
        TEXT.setColor(dColor);
        canvas.drawText("D", startX, baseY, TEXT);
        TEXT.setColor(fourColor);
        canvas.drawText("4", startX + wD + gapD4, baseY, TEXT);
        TEXT.setTextAlign(Paint.Align.CENTER);

        // 7. Sleek bottom status accent pill bar (widens cleanly when Trainer menu is active!)
        float barW = s * (isOpen ? 0.34f : 0.22f);
        float barH = Math.max(2.2f, s * 0.056f);
        float barT = top + s * 0.80f;
        TMP.set(cx - barW * 0.5f, barT, cx + barW * 0.5f, barT + barH);
        FILL.setColor(withAlpha(fourColor, isOpen ? 0xFF : 0xC8));
        canvas.drawRoundRect(TMP, barH * 0.5f, barH * 0.5f, FILL);
    }

    // -------------------------------------------------------------------------
    // Legacy row helpers (preserved for compatibility; c.o delegates to TrainerHybridMenuView)
    // -------------------------------------------------------------------------

    public static void drawModernRowHighlight(
            Canvas canvas, c.o view, float top, float bottom, int stateFlags) {
        if (canvas == null || view == null || view.D == null || stateFlags == 0) return;
        float width = (float) view.getWidth();
        if (width <= 0f) return;
        boolean selected = (stateFlags & 1) != 0;
        boolean pressed = (stateFlags & 2) != 0;
        c.w m = view.D;
        g.a th = m.a;
        int accent = (th != null && th.n != 0) ? th.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        float s = dpScale(m, view);
        float marginX = s * 8f;
        float marginY = s * 2.5f;
        float rad = (m.l <= 0) ? 0f : Math.min(s * 12f, (float) m.l);
        TMP.set(marginX, top + marginY, width - marginX, bottom - marginY);
        if (selected || pressed) {
            FILL.setColor(withAlpha(accent, pressed ? 0x28 : 0x18));
            if (rad > 0f) canvas.drawRoundRect(TMP, rad, rad, FILL);
            else canvas.drawRect(TMP, FILL);
        }
    }

    public static String rootCategorySubtitleForId(String id, boolean isId) {
        if (id == null) return "";
        switch (id) {
            case "main_player":
            case "main_players":   return D4TLocale.pick("God Mode, Wanted, Skins", "Kebal, Bintang, Skin");
            case "main_vehicle":   return D4TLocale.pick("Spawn, Add-On, Nitro", "Spawn, Add-On, Nitro");
            case "main_teleport":  return D4TLocale.pick("Waypoint, IPL, Saved", "Waypoint, IPL, Posisi");
            case "main_weapon":    return D4TLocale.pick("Give Weapon, Ammo", "Senjata, Peluru, Aim");
            case "main_weather":   return D4TLocale.pick("Weather, Snow, Wind", "Cuaca, Salju, Angin");
            case "main_time":      return D4TLocale.pick("Clock, Freeze, Sync", "Jam, Bekukan, Sinkron");
            case "ext_main_world": return D4TLocale.pick("Traffic, Peds, Gravity", "Lalu Lintas, Gravitasi");
            case "main_spooner":   return D4TLocale.pick("Ped, Vehicle, Object", "Ped, Vehicle, Object");
            case "main_misc":      return D4TLocale.pick("HUD, Radio, Tools", "HUD, Radio, Utilitas");
            case "main_settings":  return D4TLocale.pick("Themes, Layout, Gamepad", "Tema, Tata Letak, Pad");
            default:               return "";
        }
    }

    public static boolean drawRootCategoryRow(
            c.o view, Canvas canvas, e.d item, TextPaint titlePaint,
            float x, float baselineY, float maxW) {
        return false;
    }

    public static int resolveRowTextColor(c.o view, boolean selected, boolean available) {
        if (view == null || view.D == null || view.D.a == null) {
            return available ? TrainerDesignTokens.PRESETS[0].textPrimary : TrainerDesignTokens.PRESETS[0].textMuted;
        }
        g.a th = view.D.a;
        if (!available) return th.j != 0 ? th.j : TrainerDesignTokens.PRESETS[0].textMuted;
        if (!selected) return th.i != 0 ? th.i : TrainerDesignTokens.PRESETS[0].textPrimary;
        int selCol = th.m != 0 ? th.m : th.i;
        int panelBg = withAlpha(th.h != 0 ? th.h : TrainerDesignTokens.PRESETS[0].panelBg, 0xFF);
        boolean ok;
        if (sContrastCacheValid && sContrastCacheSel == selCol && sContrastCacheBg == panelBg) {
            ok = sContrastCacheOk;
        } else {
            ok = a.i.o(selCol, panelBg) >= 2.15d;
            sContrastCacheSel = selCol;
            sContrastCacheBg = panelBg;
            sContrastCacheOk = ok;
            sContrastCacheValid = true;
        }
        return ok ? selCol : (th.i != 0 ? th.i : TrainerDesignTokens.PRESETS[0].textPrimary);
    }

    public static void drawSectionHeader(Canvas canvas, c.o view, String title, float top, float rowH, float width) {
        if (canvas == null || view == null || view.D == null) return;
        c.w m = view.D;
        float s = dpScale(m, view);
        float padX = s * TrainerDesignTokens.PADDING_DP;
        float cy = top + rowH * 0.58f;
        TEXT.setTypeface(boldFont());
        TEXT.setTextSize(s * TrainerDesignTokens.FONT_SECTION_DP);
        TEXT.setTextAlign(Paint.Align.LEFT);
        TEXT.setLetterSpacing(0.10f);
        TEXT.setColor(m.a != null && m.a.j != 0 ? m.a.j : TrainerDesignTokens.PRESETS[0].textMuted);
        String label = title != null ? D4TLocale.trExact(title) : "";
        canvas.drawText(label, padX, cy - PerfRuntime.getFontCenterOffset(TEXT), TEXT);
        TEXT.setLetterSpacing(0f);
        TEXT.setTextAlign(Paint.Align.CENTER);
    }

    public static void drawModernToggle(Canvas canvas, c.o view, boolean checked, float rightX, float centerY, float rowH) {
        if (canvas == null || view == null || view.D == null) return;
        c.w m = view.D;
        float s = dpScale(m, view);
        boolean light = m.a != null && m.a.i();
        float trackH = s * TrainerDesignTokens.TOGGLE_HEIGHT_DP;
        float trackW = s * TrainerDesignTokens.TOGGLE_WIDTH_DP;
        float left = rightX - trackW;
        float top = centerY - trackH * 0.5f;
        float rad = trackH * 0.5f;
        TMP.set(left, top, rightX, top + trackH);
        int onColor = (m.a != null && m.a.o != 0) ? m.a.o : TrainerDesignTokens.PRESETS[0].toggleOn;
        int offColor = (m.a != null && m.a.p != 0) ? m.a.p : TrainerDesignTokens.PRESETS[0].toggleOff;
        FILL.setColor(checked ? onColor : offColor);
        canvas.drawRoundRect(TMP, rad, rad, FILL);
        float inset = Math.max(s * 2.2f, trackH * 0.12f);
        float knobR = rad - inset;
        float knobX = checked ? (rightX - inset - knobR) : (left + inset + knobR);
        FILL.setColor(TrainerDesignTokens.resolveToggleKnobColor(checked ? onColor : offColor, checked, light));
        canvas.drawCircle(knobX, centerY, knobR, FILL);
    }

    public static void drawModernActionPill(
            Canvas canvas, c.o view, boolean pressed, boolean hasDots,
            float rightX, float centerY, float rowH) {
        if (canvas == null || view == null || view.D == null) return;
        c.w m = view.D;
        float s = dpScale(m, view);
        float ph = s * TrainerDesignTokens.RUN_PILL_HEIGHT_DP;
        float pw = s * 56f;
        TMP.set(rightX - pw, centerY - ph * 0.5f, rightX, centerY + ph * 0.5f);
        FILL.setColor(TrainerDesignTokens.resolveRunPillFill(m.a, pressed));
        canvas.drawRoundRect(TMP, s * 8f, s * 8f, FILL);
        STROKE.setStrokeWidth(Math.max(1f, s * 1.0f));
        STROKE.setColor(TrainerDesignTokens.resolveRunPillStroke(m.a, pressed));
        canvas.drawRoundRect(TMP, s * 8f, s * 8f, STROKE);
        int fg = TrainerDesignTokens.resolveRunPillText(m.a);
        TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_PLAY, TMP.left + s * 12f, centerY, s * 9f, fg, s);
        TEXT.setTypeface(boldFont());
        TEXT.setTextSize(s * TrainerDesignTokens.FONT_CONTROL_DP);
        TEXT.setTextAlign(Paint.Align.LEFT);
        TEXT.setColor(fg);
        canvas.drawText(D4TLocale.pick("RUN", "RUN"), TMP.left + s * 18.5f, centerY - PerfRuntime.getFontCenterOffset(TEXT), TEXT);
        TEXT.setTextAlign(Paint.Align.CENTER);
    }

    public static void drawModernChevron(Canvas canvas, c.o view, float rightX, float centerY, float rowH, boolean selected) {
        if (canvas == null || view == null || view.D == null) return;
        c.w m = view.D;
        float s = dpScale(m, view);
        int col = selected
                ? ((m.a != null && m.a.n != 0) ? m.a.n : TrainerDesignTokens.PRESETS[0].accentPrimary)
                : ((m.a != null && m.a.j != 0) ? m.a.j : TrainerDesignTokens.PRESETS[0].textMuted);
        TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_CHEVRON_RIGHT, rightX - s * 4f, centerY, s * 11f, col, s);
    }

    public static void drawModernOptionControl(
            c.o view, Canvas canvas, String value, float rightX, float centerY,
            int rowH, int textColor, boolean pressed, int pressedZone) {
        if (canvas == null || view == null || view.D == null) return;
        c.w m = view.D;
        float s = dpScale(m, view);
        int accent = (m.a != null && m.a.n != 0) ? m.a.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        float totalW = Math.min(view.getWidth() * 0.45f, rowH * 2.95f);
        float leftEdge = rightX - totalW;
        float btnH = s * 30f;
        TMP.set(leftEdge, centerY - btnH * 0.5f, rightX, centerY + btnH * 0.5f);
        FILL.setColor(TrainerDesignTokens.resolveControlSurface(m.a));
        canvas.drawRoundRect(TMP, s * 8f, s * 8f, FILL);
        int arrowCol = pressed ? accent : ((m.a != null && m.a.j != 0) ? m.a.j : TrainerDesignTokens.PRESETS[0].textMuted);
        TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_CHEVRON_LEFT, leftEdge + s * 12f, centerY, s * 10f, arrowCol, s);
        TrainerVectorIcons.drawIcon(canvas, TrainerVectorIcons.ICON_CHEVRON_RIGHT, rightX - s * 12f, centerY, s * 10f, arrowCol, s);
        if (value != null && !value.isEmpty() && view.i != null) {
            TextPaint vp = view.i;
            vp.setTypeface(mediumFont());
            vp.setColor(textColor != 0 ? textColor : TrainerDesignTokens.PRESETS[0].textPrimary);
            vp.setTextAlign(Paint.Align.CENTER);
            drawAutoFitText(canvas, D4TLocale.trExact(value), vp, (leftEdge + rightX) * 0.5f,
                    centerY - PerfRuntime.getFontCenterOffset(vp), Math.max(s * 18f, totalW - s * 44f), view.w, view.y);
        }
    }

    // -------------------------------------------------------------------------
    // Root Tab Bar (Menu / ★ Favorit / ✓ Aktif / ⏱ Riwayat) & Inline Global Search
    // -------------------------------------------------------------------------

    private static final class TabUnderlineDrawable extends Drawable {
        private final Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rf = new RectF();
        private int barHeightPx;
        private int insetPx;

        void setStyle(int color, int heightPx, int insetX) {
            paint.setColor(color);
            this.barHeightPx = Math.max(3, heightPx);
            this.insetPx = Math.max(0, insetX);
            invalidateSelf();
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            if (b.isEmpty()) return;
            float l = b.left + insetPx;
            float r = b.right - insetPx;
            if (r <= l) { l = b.left; r = b.right; }
            rf.set(l, b.bottom - barHeightPx, r, b.bottom);
            float rad = barHeightPx * 0.5f;
            canvas.drawRoundRect(rf, rad, rad, paint);
        }

        @Override public void setAlpha(int alpha) { paint.setAlpha(alpha); }
        @Override public void setColorFilter(ColorFilter cf) { paint.setColorFilter(cf); }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    /**
     * Lightweight compound drawable rendering crisp vector icons inside root tabs (★, ✓, ⏱).
     */
    private static final class TabIconDrawable extends Drawable {
        private final int iconId;
        private final int sizePx;
        private final float dp;
        private int color;

        TabIconDrawable(int iconId, int sizePx, float dp, int color) {
            this.iconId = iconId;
            this.sizePx = sizePx;
            this.dp = dp;
            this.color = color;
            setBounds(0, 0, sizePx, sizePx);
        }

        void setIconColor(int color) {
            if (this.color != color) {
                this.color = color;
                invalidateSelf();
            }
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            TrainerVectorIcons.drawIcon(canvas, iconId, b.exactCenterX(), b.exactCenterY(),
                    Math.min(b.width(), b.height()), color, dp);
        }

        @Override public int getIntrinsicWidth() { return sizePx; }
        @Override public int getIntrinsicHeight() { return sizePx; }
        @Override public void setAlpha(int alpha) {}
        @Override public void setColorFilter(ColorFilter cf) {}
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    public static void styleSearchBox(c.C bar, c.w m) {
        if (bar == null || m == null || bar.b == null) return;
        Context ctx = bar.getContext();
        int accent = (m.a != null && m.a.n != 0) ? m.a.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int panelBg = (m.a != null && m.a.h != 0) ? m.a.h : TrainerDesignTokens.PRESETS[0].panelBg;
        bar.setBackgroundColor(withAlpha(panelBg, panelAlphaFromTheme(m.a)));

        boolean hasQuery = bar.c != null && bar.c.getText() != null
                && !bar.c.getText().toString().trim().isEmpty();
        boolean showSearch = sInlineSearchOpen || hasQuery;
        bar.b.setVisibility(showSearch ? View.VISIBLE : View.GONE);
        if (bar.d != null) bar.d.setVisibility(showSearch ? View.VISIBLE : View.GONE);

        float boxRad = (m.l <= 0) ? 0f : Math.min(LauncherUiTheme.dpF(ctx, 10f), (float) m.l);
        PerfRuntime.reuseGradientDrawable(bar.b,
                TrainerDesignTokens.resolveControlSurface(m.a),
                boxRad,
                Math.max(1, LauncherUiTheme.dp(ctx, TrainerDesignTokens.BORDER_WIDTH_DP)),
                withAlpha(accent, 0x66));

        if (bar.c != null) {
            bar.c.setHint(D4TLocale.tr("Search features..."));
            bar.c.setTextSize(0, dpScale(m, bar) * TrainerDesignTokens.FONT_INPUT_DP);
        }

        if (bar.e != null) {
            bar.e.setFillViewport(true);
            bar.e.setPadding(0, 0, 0, 0);
        }
        if (bar.f != null) {
            int padH = LauncherUiTheme.dp(ctx, 8f);
            bar.f.setPadding(padH, 0, padH, 0);
            ViewGroup.LayoutParams flp = bar.f.getLayoutParams();
            if (flp != null && flp.width != ViewGroup.LayoutParams.MATCH_PARENT) {
                flp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                bar.f.setLayoutParams(flp);
            }
        }
        if (bar.g != null) {
            bar.g.setBackgroundColor(TrainerDesignTokens.resolveCardBorder(m.a, false));
        }
    }

    public static ArrayList<c.B> buildRootTabChips(c.v host) {
        ArrayList<c.B> tabs = new ArrayList<>(4);
        boolean isId = D4TLocale.isLocalized();
        tabs.add(new c.B("main", "Menu"));
        tabs.add(new c.B("__favourites__", D4TLocale.pick("Favs", "Favorit")));
        tabs.add(new c.B("__active__", D4TLocale.pick("Active", "Aktif")));
        tabs.add(new c.B("__recents__", D4TLocale.pick("History", "Riwayat")));
        return tabs;
    }

    // -------------------------------------------------------------------------
    // PART A Audit Fixes: HIGH #2, MEDIUM #8, MEDIUM #9 inside Active Tab
    // -------------------------------------------------------------------------

    public static void populateActiveCheatsView(final c.v host) {
        if (host == null || host.o == null || host.e == null) return;
        final ArrayList<e.d> activeToggles = new ArrayList<>();
        if (host.e.b != null) {
            for (e.d item : host.e.b.values()) {
                if (item == null || item.f != 2 || !item.r) continue;
                if (isNonCheatSettingsSubmenu(item.d) || isNonCheatItemId(item.a)) continue;
                activeToggles.add(item);
            }
        }

        ArrayList<e.h> rows = new ArrayList<>(activeToggles.size() + 1);
        if (!activeToggles.isEmpty()) {
            e.b b = new e.b(
                    "__active_disable_all__",
                    "__active__",
                    "Disable All Active Cheats",
                    3);
            b.e = "__active__ > Disable All Active Cheats";
            b.a(e.j.a);
            b.h = "Turn off every currently active cheat toggle at once.";
            e.d disableAll = new e.d(b);
            disableAll.y = new e.a() {
                @Override
                public void a() {
                    final ArrayList<e.d> classBItems = new ArrayList<>();
                    for (int i = 0; i < activeToggles.size(); i++) {
                        e.d it = activeToggles.get(i);
                        if (it == null || !it.r) continue;
                        if (it.g == e.j.b) {
                            // HIGH #2: Flip state immediately & dispatch native Class B disable via host.d.c
                            try {
                                it.b(false, false);
                            } catch (Throwable ignored) {}
                            classBItems.add(it);
                        } else {
                            try {
                                it.b(false, true);
                            } catch (Throwable ignored) {}
                        }
                    }
                    if (!classBItems.isEmpty() && host.d != null) {
                        final a.d bridge = host.d;
                        final int flags = host.n();
                        new Thread(new Runnable() {
                            @Override
                            public void run() {
                                for (int i = 0; i < classBItems.size(); i++) {
                                    e.d it = classBItems.get(i);
                                    try {
                                        bridge.c(it, 1, 0, 0.0f, "", flags);
                                    } catch (Throwable ignored) {}
                                }
                            }
                        }, "d4t-disable-active").start();
                    }
                    TrainerHybridMenuView.invalidateActiveStateCache();
                    host.q(false);
                    host.w(D4TLocale.trExact("All active cheats disabled"));
                }
            };
            rows.add(new e.h(disableAll, true, false, null, 0));

            // MEDIUM #9: Compute real availability via host.e.b(...) and pass false for unverified (NEVER host.j!)
            HashSet<String> seen = new HashSet<>();
            for (int i = 0; i < activeToggles.size(); i++) {
                e.d it = activeToggles.get(i);
                seen.clear();
                rows.add(host.buildActiveRow(it, seen));
            }
        }

        host.o.p(D4TLocale.trExact("No active cheats right now"));
        host.o.q(rows, 0, 0);
        host.z();
        if (host.n != null) {
            host.n.l = "__active__";
            host.n.d();
        }
        host.y(host.o.I, host.o.k());
        reclampMenuWindowIfOverflow(host);
    }

    /**
     * MEDIUM #8: Excludes ALL non-cheat preference submenus so default-ON preferences
     * never pollute the Active tab or get wiped by "Disable All Active Cheats".
     */
    private static boolean isNonCheatSettingsSubmenu(String parent) {
        if (parent == null) return false;
        return "settings".equals(parent)
                || parent.startsWith("settings_")
                || parent.startsWith("theme_")
                || parent.startsWith("gamepad_")
                || "d4t_settings".equals(parent)
                || "veh_spawn_settings".equals(parent)
                || "spooner_settings".equals(parent)
                || "misc_hud".equals(parent)
                || "veh_speedos".equals(parent);
    }

    /**
     * MEDIUM #8: Excludes non-cheat preference item IDs (Spawn Settings, Spooner Settings,
     * HUD/FPS, Speedometer, UI/Gamepad prefs).
     */
    private static boolean isNonCheatItemId(String id) {
        if (id == null) return false;
        return id.startsWith("set_")
                || id.startsWith("theme_")
                || id.startsWith("gp_")
                || id.startsWith("ui_")
                || id.startsWith("sp_set_")
                || id.startsWith("spn_set_")
                || id.startsWith("misc_hud_")
                || id.startsWith("veh_speedo_")
                || "ext_sp_at_player".equals(id)
                || "ext_sp_persist".equals(id)
                || "classic_nav".equals(id)
                || "tap_outside_close".equals(id)
                || "centre_title".equals(id)
                || "haptics_enabled".equals(id)
                || "menu_sounds".equals(id);
    }

    public static void styleCategoryChips(c.C bar) {
        if (bar == null || bar.j == null || bar.i == null || bar.h == null) return;
        Context ctx = bar.getContext();
        c.w m = bar.j;
        int accent = (m.a != null && m.a.n != 0) ? m.a.n : TrainerDesignTokens.PRESETS[0].accentPrimary;

        c.v host = hostFromBar(bar);
        boolean customPanel = isCustomPanelVisible(host);
        boolean hasQuery = bar.c != null && bar.c.getText() != null
                && !bar.c.getText().toString().trim().isEmpty();
        boolean showSearch = !customPanel && (sInlineSearchOpen || hasQuery);
        boolean visibilityChanged = false;
        if (bar.b != null) {
            int wantSearch = showSearch ? View.VISIBLE : View.GONE;
            if (bar.b.getVisibility() != wantSearch) {
                bar.b.setVisibility(wantSearch);
                visibilityChanged = true;
            }
        }
        if (bar.d != null) {
            int wantClear = showSearch ? View.VISIBLE : View.GONE;
            if (bar.d.getVisibility() != wantClear) bar.d.setVisibility(wantClear);
        }

        boolean showTabs = !customPanel && !showSearch && isRootTabId(bar.l);
        if (bar.e != null) {
            int wantTabs = showTabs ? View.VISIBLE : View.GONE;
            if (bar.e.getVisibility() != wantTabs) {
                bar.e.setVisibility(wantTabs);
                visibilityChanged = true;
            }
        }
        if (bar.g != null) {
            int wantDiv = (showSearch || showTabs) ? View.VISIBLE : View.GONE;
            if (bar.g.getVisibility() != wantDiv) {
                bar.g.setVisibility(wantDiv);
                visibilityChanged = true;
            }
        }

        if (visibilityChanged) {
            if (host != null && host.o != null && host.o.getVisibility() == View.VISIBLE) {
                host.o.requestLayout();
            }
        }

        if (!showTabs) return;

        int barH = Math.max(3, LauncherUiTheme.dp(ctx, 2.5f));
        int insetX = LauncherUiTheme.dp(ctx, 8f);
        int padH = LauncherUiTheme.dp(ctx, 4f);
        int activeTextCol = (m.a != null && m.a.d != 0) ? m.a.d : TrainerDesignTokens.PRESETS[0].textPrimary;
        int idleTextCol = (m.a != null && m.a.j != 0) ? m.a.j : TrainerDesignTokens.PRESETS[0].textMuted;
        float dp = dpScale(m, bar);
        int iconPx = Math.round(dp * 13.5f);
        int iconPad = Math.round(dp * 4.5f);

        int count = Math.min(bar.i.size(), bar.h.size());
        boolean isId = D4TLocale.isLocalized();
        float tabTextSz = dp * TrainerDesignTokens.FONT_TAB_DP;

        for (int idx = 0; idx < count; idx++) {
            TextView tv = (TextView) bar.i.get(idx);
            c.B chip = (c.B) bar.h.get(idx);
            boolean active = chip != null && chip.a != null && chip.a.equals(bar.l);

            if (chip != null) {
                String tabLabel = chipLabelFor(chip.a, chip.b, isId);
                if (tabLabel != null && !tabLabel.equals(tv.getText().toString())) {
                    tv.setText(tabLabel);
                }
            }

            ViewGroup.LayoutParams rawLp = tv.getLayoutParams();
            if (!(rawLp instanceof LinearLayout.LayoutParams)
                    || rawLp.width != 0
                    || ((LinearLayout.LayoutParams) rawLp).weight != 1.0f
                    || ((LinearLayout.LayoutParams) rawLp).rightMargin != 0) {
                LinearLayout.LayoutParams elp = new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.MATCH_PARENT, 1.0f);
                elp.rightMargin = 0;
                tv.setLayoutParams(elp);
            }

            tv.setMinWidth(0);
            tv.setGravity(Gravity.CENTER);
            tv.setPadding(padH, 0, padH, 0);
            tv.setTypeface(active ? boldFont() : mediumFont());
            tv.setTextSize(0, tabTextSz);

            // Attach crisp vector tab icon (★ Favorit, ✓ Aktif, ⏱ Riwayat) — lights up ONLY when active or features ON
            int iconId = tabIconFor(chip != null ? chip.a : null);
            if (iconId >= 0) {
                int iconCol;
                if ("__active__".equals(chip.a)) {
                    iconCol = (active || TrainerHybridMenuView.hasAnyActiveFeature(host)) ? accent : idleTextCol;
                } else {
                    iconCol = active ? accent : idleTextCol;
                }
                Drawable[] cur = tv.getCompoundDrawables();
                TabIconDrawable tid = (cur != null && cur[0] instanceof TabIconDrawable
                        && ((TabIconDrawable) cur[0]).iconId == iconId)
                        ? (TabIconDrawable) cur[0]
                        : new TabIconDrawable(iconId, iconPx, dp, iconCol);
                tid.setIconColor(iconCol);
                if (cur == null || cur[0] != tid) {
                    tv.setCompoundDrawables(tid, null, null, null);
                    tv.setCompoundDrawablePadding(iconPad);
                }
            } else {
                tv.setCompoundDrawables(null, null, null, null);
            }

            if (active) {
                tv.setTextColor(activeTextCol);
                Drawable bg = tv.getBackground();
                TabUnderlineDrawable ud = (bg instanceof TabUnderlineDrawable)
                        ? (TabUnderlineDrawable) bg
                        : new TabUnderlineDrawable();
                ud.setStyle(accent, barH, insetX);
                if (bg != ud) tv.setBackground(ud);
            } else {
                tv.setTextColor(idleTextCol);
                if (tv.getBackground() != null) tv.setBackground(null);
            }
        }
    }

    private static int tabIconFor(String id) {
        if ("__favourites__".equals(id)) return TrainerVectorIcons.ICON_STAR_FILLED;
        if ("__active__".equals(id))     return TrainerVectorIcons.ICON_CHECK_CIRCLE;
        if ("__recents__".equals(id))    return TrainerVectorIcons.ICON_CLOCK;
        return -1;
    }

    private static String chipLabelFor(String id, String fallback, boolean isId) {
        if (id != null) {
            switch (id) {
                case "main":           return "Menu";
                case "__favourites__": return D4TLocale.pick("Favs", "Favorit");
                case "__active__":     return D4TLocale.pick("Active", "Aktif");
                case "__recents__":    return D4TLocale.pick("History", "Riwayat");
                default: break;
            }
        }
        return isId ? D4TLocale.tr(fallback) : fallback;
    }

    // -------------------------------------------------------------------------
    // Window Positioning (MEDIUM #10 Cutout & System-Bar Safe Area Clamping!)
    // -------------------------------------------------------------------------

    private static final int[] TMP_MENU_XY = new int[2];
    private static int sLastScreenW = 0;
    private static int sLastScreenH = 0;
    private static int sLastSafeL = 0;
    private static int sLastSafeT = 0;
    private static int sLastSafeR = 0;
    private static int sLastSafeB = 0;
    private static int sModalSavedMenuX = 0;
    private static int sModalSavedMenuY = 0;
    private static boolean sModalMenuAnchorActive = false;
    private static View sMenuOpenedView = null;
    private static long sMenuOpenedMs = 0L;
    private static View sOutsideTouchView = null;
    private static View.OnTouchListener sOutsideTouchListener = null;
    private static c.v sPendingOutsideHost = null;
    private static long sPendingOutsideEvTs = 0L;

    private static final Runnable OUTSIDE_CLOSE_RUNNABLE = new Runnable() {
        @Override
        public void run() {
            c.v h = sPendingOutsideHost;
            long evTs = sPendingOutsideEvTs;
            sPendingOutsideHost = null;
            if (h == null || !h.u || h.v || h.w || isModalOpen(h)) return;
            if (h.c == null || !h.c.b("tap_outside_close", false)) return;
            if ((evTs - sMenuOpenedMs) < 280L) return;
            long padTs = sLastClassicPadTouchMs;
            if (Math.abs(padTs - evTs) <= 130L
                    || (SystemClock.uptimeMillis() - padTs) <= 130L) {
                return;
            }
            if (h.n != null) h.n.b();
            h.g();
        }
    };

    public static void notifyAuxiliaryOverlayTouch() {
        sLastClassicPadTouchMs = SystemClock.uptimeMillis();
    }

    private static boolean isModalOpen(c.v host) {
        return host != null && host.r != null
                && host.r.getVisibility() == View.VISIBLE
                && host.r.getChildCount() > 0;
    }

    private static void refreshSafeMetrics(Context ctx, WindowManager wm, boolean force) {
        if (!force && sLastSafeR > sLastSafeL && sLastSafeB > sLastSafeT && sLastScreenW > 0 && sLastScreenH > 0) {
            return;
        }
        int[] wh = a.i.t(ctx, wm);
        sLastScreenW = wh[0];
        sLastScreenH = wh[1];
        d.h safe = a.i.u(ctx, wm);
        if (safe != null && safe.b() > 0 && safe.a() > 0) {
            sLastSafeL = safe.a;
            sLastSafeT = safe.b;
            sLastSafeR = safe.c;
            sLastSafeB = safe.d;
        } else {
            int pad = a.i.r(ctx, 4.0f);
            sLastSafeL = pad;
            sLastSafeT = pad;
            sLastSafeR = Math.max(pad + 1, sLastScreenW - pad);
            sLastSafeB = Math.max(pad + 1, sLastScreenH - pad);
        }
    }

    /**
     * MEDIUM #10: Clamps menu overlay (x, y) strictly inside cutout & system-bar safe area a.i.u().
     */
    private static boolean computeMenuTargetXY(c.v host, int[] outXY, boolean refreshScreenMetrics) {
        if (host == null || host.a == null || host.b == null || host.t == null) return false;
        Context ctx = host.a.getOverlayContext();
        int minEdge = a.i.r(ctx, 4.0f);
        refreshSafeMetrics(ctx, host.b, refreshScreenMetrics);

        int safeL = sLastSafeL;
        int safeT = sLastSafeT;
        int safeR = sLastSafeR;
        int safeB = sLastSafeB;
        int safeW = Math.max(1, safeR - safeL);
        int safeH = Math.max(1, safeB - safeT);

        int offXDp = (host.c != null) ? host.c.c() : 12;
        int offYDp = (host.c != null) ? host.c.d() : 12;
        int marginX = a.i.r(ctx, (float) offXDp);
        int marginY = a.i.r(ctx, (float) offYDp);
        int defMargin = a.i.r(ctx, 12.0f);

        WindowManager.LayoutParams tp = TrainerOverlayService.g(host.a);
        int baseX = (tp != null) ? tp.x : safeL;
        int baseY = (tp != null) ? tp.y : safeT;

        int menuW = host.t.d;
        int menuH;
        if (host.v) {
            menuH = host.t.e + minEdge;
        } else {
            int listH;
            if (isCustomPanelVisible(host)) {
                listH = computeCustomPanelHeightPx(host);
            } else {
                listH = (host.o != null) ? host.o.j() : (host.t.m * host.t.h);
            }
            int footH = (host.t.i > 0) ? host.t.i : a.i.r(ctx, TrainerDesignTokens.FOOTER_HEIGHT_DP);
            int topBarH = measureVisibleSearchTabHeight(host);
            menuH = host.t.e + topBarH + listH + footH + a.i.r(ctx, 8.0f);
        }

        int minX = safeL;
        int maxX = Math.max(minX, safeR - menuW);
        int minY = safeT;
        int maxY = Math.max(minY, safeB - menuH);
        int orbHalf = a.i.r(ctx, 24.0f);
        int edgeSnap = a.i.r(ctx, 64.0f);

        boolean onRight = (tp != null) && (baseX + orbHalf > safeL + safeW / 2);
        int targetX;
        if (!onRight) {
            targetX = (baseX <= safeL + edgeSnap) ? (safeL + marginX) : (baseX + (marginX - defMargin));
        } else {
            targetX = (baseX + orbHalf * 2 >= safeR - edgeSnap)
                    ? (maxX - marginX)
                    : (Math.min(baseX, maxX) - (marginX - defMargin));
        }
        int finalX = Math.max(minX, Math.min(targetX, maxX));

        boolean onBottom = (tp != null) && (baseY + orbHalf > safeT + (safeH * 55) / 100);
        int targetY = onBottom ? (maxY - marginY) : (safeT + marginY);
        int finalY = Math.max(minY, Math.min(targetY, maxY));

        outXY[0] = finalX;
        outXY[1] = finalY;
        return true;
    }

    public static void applyMenuWindowPosition(final c.v host) {
        if (host == null || host.k == null || host.s == null || host.b == null || host.t == null) {
            return;
        }
        if (host.m != null && host.c != null) {
            boolean wantCentre = host.c.b("centre_title", false);
            if (host.m.w != wantCentre) {
                host.m.w = wantCentre;
                host.m.invalidate();
            }
        }
        LinearLayout classicPad = host.getClassicPad();
        if (classicPad != null && classicPad.getParent() == host.k) {
            host.k.removeView(classicPad);
        }
        if (isModalOpen(host)) {
            detachClassicNavPad(host);
            return;
        }

        host.k.setBackgroundColor(0);
        host.k.setClickable(false);
        if (sMenuOpenedView != host.k) {
            sMenuOpenedView = host.k;
            sMenuOpenedMs = SystemClock.uptimeMillis();
        }
        if (!computeMenuTargetXY(host, TMP_MENU_XY, true)) return;

        boolean tapOut = !host.v && host.c != null && host.c.b("tap_outside_close", false);
        int flags = (host.w ? 0x120 : 0x128) | (tapOut ? WindowManager.LayoutParams.FLAG_WATCH_OUTSIDE_TOUCH : 0);

        if (tapOut) {
            if (sOutsideTouchView != host.k || sOutsideTouchListener == null) {
                final c.v targetHost = host;
                sOutsideTouchListener = new View.OnTouchListener() {
                    @Override
                    public boolean onTouch(View v, MotionEvent ev) {
                        if (ev == null || ev.getActionMasked() != MotionEvent.ACTION_OUTSIDE) return false;
                        if (!targetHost.u || targetHost.v || targetHost.w || isModalOpen(targetHost)) return false;
                        if (targetHost.c == null || !targetHost.c.b("tap_outside_close", false)) return false;
                        long evTs = SystemClock.uptimeMillis();
                        if ((evTs - sMenuOpenedMs) < 280L) return false;
                        sPendingOutsideHost = targetHost;
                        sPendingOutsideEvTs = evTs;
                        v.removeCallbacks(OUTSIDE_CLOSE_RUNNABLE);
                        v.postDelayed(OUTSIDE_CLOSE_RUNNABLE, 35L);
                        return true;
                    }
                };
                sOutsideTouchView = host.k;
            }
            host.k.setOnTouchListener(sOutsideTouchListener);
        } else {
            host.k.removeCallbacks(OUTSIDE_CLOSE_RUNNABLE);
            if (sPendingOutsideHost == host) sPendingOutsideHost = null;
            host.k.setOnTouchListener(null);
            if (sOutsideTouchView == host.k) {
                sOutsideTouchView = null;
                sOutsideTouchListener = null;
            }
        }

        int nx = TMP_MENU_XY[0];
        int ny = TMP_MENU_XY[1];
        boolean layoutChanged = host.s.width != WindowManager.LayoutParams.WRAP_CONTENT
                || host.s.height != WindowManager.LayoutParams.WRAP_CONTENT
                || host.s.gravity != 0x800033
                || host.s.x != nx
                || host.s.y != ny
                || host.s.flags != flags;

        if (layoutChanged) {
            host.s.width = WindowManager.LayoutParams.WRAP_CONTENT;
            host.s.height = WindowManager.LayoutParams.WRAP_CONTENT;
            host.s.gravity = 0x800033;
            host.s.x = nx;
            host.s.y = ny;
            host.s.flags = flags;
            try {
                host.b.updateViewLayout(host.k, host.s);
            } catch (RuntimeException ignored) {}
        }
        syncClassicNavPad(host);
    }

    public static void reclampMenuWindowIfOverflow(c.v host) {
        if (host == null || !host.u || host.k == null || host.s == null || host.b == null || host.t == null) {
            return;
        }
        if (isModalOpen(host)) return;
        if (!computeMenuTargetXY(host, TMP_MENU_XY, false)) return;
        int nx = TMP_MENU_XY[0];
        int ny = TMP_MENU_XY[1];
        if (nx == host.s.x && ny == host.s.y) return;
        host.s.x = nx;
        host.s.y = ny;
        try {
            host.b.updateViewLayout(host.k, host.s);
        } catch (RuntimeException ignored) {}
    }

    // -------------------------------------------------------------------------
    // Full-screen Scrollable Modal Dialog Host
    // -------------------------------------------------------------------------

    public static void showModalDialog(c.v host, LinearLayout dialog, boolean focusable) {
        if (host == null || host.r == null || host.k == null || host.s == null || host.b == null || dialog == null) {
            return;
        }
        Context ctx = (host.a != null) ? host.a.getOverlayContext() : host.k.getContext();

        if (!sModalMenuAnchorActive) {
            sModalSavedMenuX = host.s.x;
            sModalSavedMenuY = host.s.y;
            sModalMenuAnchorActive = true;
            if (host.l != null) {
                host.l.setTranslationX((float) sModalSavedMenuX);
                host.l.setTranslationY((float) sModalSavedMenuY);
            }
        }
        detachClassicNavPad(host);
        refreshSafeMetrics(ctx, host.b, true);

        int safeW = Math.max(1, sLastSafeR - sLastSafeL);
        int sidePad = a.i.r(ctx, 28.0f);
        int maxW = Math.min(Math.max(a.i.r(ctx, 240.0f), safeW - sidePad), a.i.r(ctx, 420.0f));
        int vMargin = a.i.r(ctx, 16.0f);

        ViewParent prevParent = dialog.getParent();
        if (prevParent instanceof ViewGroup) {
            ((ViewGroup) prevParent).removeView(dialog);
        }

        ScrollView sv = new ScrollView(ctx);
        sv.setFillViewport(false);
        sv.setVerticalScrollBarEnabled(true);
        sv.setOverScrollMode(View.OVER_SCROLL_IF_CONTENT_SCROLLS);
        sv.addView(dialog, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        FrameLayout.LayoutParams lp = new FrameLayout.LayoutParams(
                maxW, ViewGroup.LayoutParams.WRAP_CONTENT, Gravity.CENTER);
        lp.topMargin = vMargin;
        lp.bottomMargin = vMargin;

        host.r.removeAllViews();
        host.r.addView(sv, lp);
        host.r.setVisibility(View.VISIBLE);
        host.r.bringToFront();

        host.w = focusable;
        host.k.setOnTouchListener(null);
        host.s.width = WindowManager.LayoutParams.MATCH_PARENT;
        host.s.height = WindowManager.LayoutParams.MATCH_PARENT;
        host.s.gravity = 0x800033;
        host.s.x = 0;
        host.s.y = 0;
        host.s.flags = focusable ? 0x120 : 0x128;
        host.s.softInputMode = focusable
                ? (WindowManager.LayoutParams.SOFT_INPUT_ADJUST_RESIZE
                   | WindowManager.LayoutParams.SOFT_INPUT_STATE_VISIBLE)
                : WindowManager.LayoutParams.SOFT_INPUT_ADJUST_PAN;

        try {
            host.b.updateViewLayout(host.k, host.s);
        } catch (RuntimeException ignored) {}
    }

    public static void dismissModalDialog(c.v host) {
        if (host == null) return;
        if (host.w && host.k != null) {
            try {
                InputMethodManager imm = (InputMethodManager)
                        host.k.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
                if (imm != null) {
                    imm.hideSoftInputFromWindow(host.k.getWindowToken(), 0);
                }
            } catch (RuntimeException ignored) {}
        }
        host.w = false;
        if (host.r != null) {
            host.r.removeAllViews();
            host.r.setVisibility(View.GONE);
        }
        if (sModalMenuAnchorActive) {
            sModalMenuAnchorActive = false;
            if (host.l != null) {
                host.l.setTranslationX(0f);
                host.l.setTranslationY(0f);
            }
        }
        if (host.u) {
            applyMenuWindowPosition(host);
        }
    }

    // -------------------------------------------------------------------------
    // Tactile Haptics & Audible Menu Sounds Feedback
    // -------------------------------------------------------------------------

    public static void performMenuFeedback(c.v host) {
        if (host == null || host.k == null || host.c == null) return;
        if (host.c.b("haptics_enabled", true)) {
            try {
                host.k.performHapticFeedback(
                        HapticFeedbackConstants.VIRTUAL_KEY,
                        HapticFeedbackConstants.FLAG_IGNORE_VIEW_SETTING);
            } catch (RuntimeException ignored) {}
        }
        if (host.c.b("menu_sounds", true)) {
            try {
                if (sAudioManager == null) {
                    Context ctx = host.k.getContext().getApplicationContext();
                    sAudioManager = (AudioManager) ctx.getSystemService(Context.AUDIO_SERVICE);
                }
                if (sAudioManager != null) {
                    long now = SystemClock.uptimeMillis();
                    if (sLastRingerCheckMs == 0L || (now - sLastRingerCheckMs) >= 1500L) {
                        sCachedRingerMode = sAudioManager.getRingerMode();
                        sLastRingerCheckMs = now;
                    }
                    if (sCachedRingerMode == AudioManager.RINGER_MODE_NORMAL) {
                        sAudioManager.playSoundEffect(AudioManager.FX_KEY_CLICK, 0.35f);
                    }
                }
            } catch (RuntimeException ignored) {}
        }
    }

    // -------------------------------------------------------------------------
    // Independent Floating Classic Navigation Pad Window (Safe-Area Clamped)
    // -------------------------------------------------------------------------

    private static int computeClassicPadAnchorX(c.v host, int safeL, int safeR, int padW, int margin) {
        int safeMid = (safeL + safeR) / 2;
        boolean menuOnRight = (host != null && host.s != null && host.t != null)
                && (host.s.x + host.t.d / 2 > safeMid);
        if (menuOnRight) {
            return safeL + margin;
        }
        return Math.max(safeL + margin, safeR - padW - margin);
    }

    public static void syncClassicNavPad(c.v host) {
        if (host == null) return;
        LinearLayout pad = host.getClassicPad();
        boolean wantShow = host.u && !host.v && !isModalOpen(host)
                && (host.a == null || !host.a.appHidden)
                && pad != null && host.b != null && host.c != null
                && host.c.b("classic_nav", false);

        if (!wantShow) {
            detachClassicNavPad(host);
            return;
        }

        Context ctx = (host.a != null) ? host.a.getOverlayContext() : pad.getContext();
        pad.setTranslationX(0f);
        pad.setTranslationY(0f);
        pad.setVisibility(View.VISIBLE);

        if (sClassicPadWrap != null && sClassicPadInner == pad && sClassicPadWm == host.b) {
            moveClassicNavPad(host);
            return;
        }

        detachClassicNavPad(host);

        ViewParent parent = pad.getParent();
        if (parent instanceof ViewGroup) {
            ((ViewGroup) parent).removeView(pad);
        }

        FrameLayout wrap = new FrameLayout(ctx) {
            @Override
            public boolean dispatchTouchEvent(MotionEvent ev) {
                sLastClassicPadTouchMs = SystemClock.uptimeMillis();
                return super.dispatchTouchEvent(ev);
            }
        };
        wrap.addView(pad, new FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        int type = (Build.VERSION.SDK_INT >= 26)
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        WindowManager.LayoutParams lp = new WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT,
                WindowManager.LayoutParams.WRAP_CONTENT,
                type,
                0x128,
                PixelFormat.TRANSLUCENT);
        lp.gravity = 0x800033;

        refreshSafeMetrics(ctx, host.b, false);
        int padW = a.i.r(ctx, 186.0f);
        int padH = a.i.r(ctx, 128.0f);
        int margin = a.i.r(ctx, 12.0f);
        int baseX = computeClassicPadAnchorX(host, sLastSafeL, sLastSafeR, padW, margin);
        int baseY = Math.max(sLastSafeT, sLastSafeB - padH - a.i.r(ctx, 12.0f));
        int maxX = Math.max(sLastSafeL, sLastSafeR - padW);
        int maxY = Math.max(sLastSafeT, sLastSafeB - padH);
        int cx = Math.max(sLastSafeL, Math.min(baseX + host.z, maxX));
        int cy = Math.max(sLastSafeT, Math.min(baseY + host.A, maxY));
        host.z = cx - baseX;
        host.A = cy - baseY;
        lp.x = cx;
        lp.y = cy;

        try {
            host.b.addView(wrap, lp);
            sClassicPadWrap = wrap;
            sClassicPadInner = pad;
            sClassicPadParams = lp;
            sClassicPadWm = host.b;
        } catch (RuntimeException ignored) {
            wrap.removeAllViews();
        }
    }

    public static void moveClassicNavPad(c.v host) {
        if (host == null || sClassicPadWrap == null || sClassicPadParams == null || sClassicPadWm == null) {
            return;
        }
        Context ctx = (host.a != null) ? host.a.getOverlayContext() : sClassicPadWrap.getContext();
        refreshSafeMetrics(ctx, sClassicPadWm, false);
        int padW = sClassicPadWrap.getWidth();
        int padH = sClassicPadWrap.getHeight();
        if (padW <= 0) padW = a.i.r(ctx, 186.0f);
        if (padH <= 0) padH = a.i.r(ctx, 128.0f);

        int margin = a.i.r(ctx, 12.0f);
        int baseX = computeClassicPadAnchorX(host, sLastSafeL, sLastSafeR, padW, margin);
        int baseY = Math.max(sLastSafeT, sLastSafeB - padH - a.i.r(ctx, 12.0f));
        int maxX = Math.max(sLastSafeL, sLastSafeR - padW);
        int maxY = Math.max(sLastSafeT, sLastSafeB - padH);

        int cx = Math.max(sLastSafeL, Math.min(baseX + host.z, maxX));
        int cy = Math.max(sLastSafeT, Math.min(baseY + host.A, maxY));
        host.z = cx - baseX;
        host.A = cy - baseY;

        if (sClassicPadParams.x != cx || sClassicPadParams.y != cy) {
            sClassicPadParams.x = cx;
            sClassicPadParams.y = cy;
            try {
                sClassicPadWm.updateViewLayout(sClassicPadWrap, sClassicPadParams);
            } catch (RuntimeException ignored) {}
        }
    }

    public static void onAppHiddenChanged(boolean hidden) {
        FrameLayout wrap = sClassicPadWrap;
        if (wrap != null) {
            int want = hidden ? View.GONE : View.VISIBLE;
            if (wrap.getVisibility() != want) wrap.setVisibility(want);
        }
    }

    public static void detachClassicNavPad(c.v host) {
        if (sClassicPadWrap != null && sClassicPadWm != null) {
            try {
                sClassicPadWm.removeViewImmediate(sClassicPadWrap);
            } catch (RuntimeException ignored) {}
        }
        if (sClassicPadWrap != null) sClassicPadWrap.removeAllViews();
        if (host != null) {
            LinearLayout pad = host.getClassicPad();
            if (pad != null) pad.setVisibility(View.GONE);
        }
        sClassicPadWrap = null;
        sClassicPadInner = null;
        sClassicPadParams = null;
        sClassicPadWm = null;
    }

    /**
     * Computes exact top bar (Search or Root Tab Bar + divider) height directly from logical state
     * so layout measurements never suffer from 1-frame stale visibility when navigating Main <-> Submenu.
     */
    public static int expectedTopBarHeightPx(c.v host, c.w m) {
        if (m == null) return 0;
        int divH = Math.max(0, m.j);
        if (host == null) {
            return (sInlineSearchOpen ? m.f : m.g) + divH;
        }
        boolean hasQuery = (host.i != null && !host.i.isEmpty())
                || (host.n != null && host.n.c != null && host.n.c.getText() != null
                    && !host.n.c.getText().toString().trim().isEmpty());
        if (sInlineSearchOpen || hasQuery) {
            return m.f + divH;
        }
        if (isRootTabId(host.h)) {
            return m.g + divH;
        }
        return 0;
    }

    private static int measureVisibleSearchTabHeight(c.v host) {
        if (host == null || host.t == null) return 0;
        return expectedTopBarHeightPx(host, host.t);
    }

    public static void onMenuDestroyed(c.v host) {
        sInlineSearchOpen = false;
        clearFooterPagination();
        VehicleSpawnerGridPanel.hide(host);
        TrainerHybridMenuView.onDetached(host != null ? host.o : null);
        detachClassicNavPad(host);
        sModalMenuAnchorActive = false;
        if (host != null && host.k != null) {
            host.k.removeCallbacks(OUTSIDE_CLOSE_RUNNABLE);
            host.k.setOnTouchListener(null);
        }
        if (sPendingOutsideHost == host) sPendingOutsideHost = null;
        sMenuOpenedView = null;
        sMenuOpenedMs = 0L;
        sOutsideTouchView = null;
        sOutsideTouchListener = null;
    }

    // -------------------------------------------------------------------------
    // Dynamic Sizing Engine (Optimized for 2-Column Hybrid Grid)
    // -------------------------------------------------------------------------

    public static int getCustomWidthPct(Context ctx) {
        int cached = sCustomWidthPct;
        if (cached >= 0) return cached;
        if (ctx == null) return 0;
        int val = ctx.getApplicationContext()
                .getSharedPreferences("d4t_settings_v1", Context.MODE_PRIVATE)
                .getInt(PREF_MENU_WIDTH_PCT, 0);
        if (val != 0) val = Math.max(SIZE_MIN_PCT, Math.min(SIZE_MAX_PCT, val));
        sCustomWidthPct = val;
        return val;
    }

    public static int getCustomLengthPct(Context ctx) {
        int cached = sCustomLengthPct;
        if (cached >= 0) return cached;
        if (ctx == null) return 0;
        int val = ctx.getApplicationContext()
                .getSharedPreferences("d4t_settings_v1", Context.MODE_PRIVATE)
                .getInt(PREF_MENU_LENGTH_PCT, 0);
        if (val != 0) val = Math.max(SIZE_MIN_PCT, Math.min(SIZE_MAX_PCT, val));
        sCustomLengthPct = val;
        return val;
    }

    public static void setCustomWidthPct(c.v host, int pct) {
        int clamped = Math.max(SIZE_MIN_PCT, Math.min(SIZE_MAX_PCT, pct));
        sCustomWidthPct = clamped;
        if (host != null && host.c != null && host.c.a != null) {
            host.c.a.edit().putInt(PREF_MENU_WIDTH_PCT, clamped).apply();
        }
        if (host != null && host.u) host.l();
    }

    public static void setCustomLengthPct(c.v host, int pct) {
        int clamped = Math.max(SIZE_MIN_PCT, Math.min(SIZE_MAX_PCT, pct));
        sCustomLengthPct = clamped;
        if (host != null && host.c != null && host.c.a != null) {
            host.c.a.edit().putInt(PREF_MENU_LENGTH_PCT, clamped).apply();
        }
        if (host != null && host.u) host.l();
    }

    public static void resetCustomSize(c.v host) {
        sCustomWidthPct = 0;
        sCustomLengthPct = 0;
        if (host != null && host.c != null && host.c.a != null) {
            host.c.a.edit()
                    .remove(PREF_MENU_WIDTH_PCT)
                    .remove(PREF_MENU_LENGTH_PCT)
                    .apply();
        }
        if (host != null && host.u) host.l();
    }

    /** Last automatic (default) menu width + the safe width it was computed against; used so the Width slider reports the TRUE default. */
    private static volatile int sAutoWidthPx = 0;
    private static volatile int sSizeSafeWPx = 0;

    public static int resolveMenuWidthPx(Context ctx, int defaultW, int safeW, float uiScale, boolean landscape) {
        if (ctx == null || safeW <= 0) return defaultW;
        int minW = Math.min(safeW, a.i.r(ctx, 220.0f));
        int maxW = Math.max(minW, safeW - a.i.r(ctx, 8.0f));
        // Default width = the original design width computed by the layout (defaultW, e.g. ~372dp x scale, <= 40% in
        // landscape / <= 94% or 460dp in portrait). It must NEVER be widened here.
        int autoW = Math.max(minW, Math.min(maxW, defaultW));
        sAutoWidthPx = autoW;
        sSizeSafeWPx = safeW;
        int pct = getCustomWidthPct(ctx);
        if (pct >= SIZE_MIN_PCT && pct <= SIZE_MAX_PCT) {
            float t = (pct - SIZE_MIN_PCT) / (float) (SIZE_MAX_PCT - SIZE_MIN_PCT);
            return Math.round(minW + t * (maxW - minW));
        }
        return autoW;
    }

    /**
     * Pure formula for canonical consistent outer Trainer panel height (Header + TopBar + Body + Footer).
     * Shared by Main Menu, Tabs, Search, every Submenu, and every Custom Panel so the Trainer window
     * NEVER shrinks when entering a submenu!
     */
    public static int computeConsistentTargetTotalHeightFormula(
            int screenH, boolean landscape, float dp,
            int headerH, int maxBarH, int footH, int outerMarginPx, int customLengthPct) {
        int safeH = Math.max(headerH + maxBarH + footH + Math.round(dp * 120f), screenH - outerMarginPx);
        int minTotalH = Math.min(safeH, headerH + maxBarH + footH + Math.round(dp * 140f));
        if (customLengthPct >= SIZE_MIN_PCT && customLengthPct <= SIZE_MAX_PCT) {
            float t = (customLengthPct - SIZE_MIN_PCT) / (float) (SIZE_MAX_PCT - SIZE_MIN_PCT);
            return Math.round(minTotalH + t * (safeH - minTotalH));
        }
        int desired;
        if (landscape) {
            desired = Math.min(Math.round(dp * 500f), Math.round(screenH * 0.86f));
            desired = Math.max(desired, Math.min(safeH, Math.round(dp * 330f)));
        } else {
            desired = Math.min(Math.round(dp * 520f), Math.round(screenH * 0.64f));
            desired = Math.max(desired, Math.min(safeH, Math.round(dp * 420f)));
        }
        return Math.max(minTotalH, Math.min(safeH, desired));
    }

    /**
     * Pure formula computing body height so (headerH + topBarH + bodyH + footH) == targetTotalH
     * pixel-for-pixel across Main Menu (topBarH > 0) and Submenus/Custom Panels (topBarH == 0).
     */
    public static int computeConsistentBodyHeightFormula(
            int targetTotalH, int headerH, int topBarH, int footH, int minBodyH) {
        return Math.max(minBodyH, targetTotalH - headerH - topBarH - footH);
    }

    private static int resolveEffectiveScreenHeightPx(Context ctx) {
        int dmW = ctx.getResources().getDisplayMetrics().widthPixels;
        int dmH = ctx.getResources().getDisplayMetrics().heightPixels;
        if (sLastSafeB > sLastSafeT && sLastScreenW > 0 && sLastScreenH > 0
                && (sLastScreenH >= sLastScreenW) == (dmH >= dmW)) {
            return Math.min(dmH, sLastSafeB - sLastSafeT);
        }
        if (sLastScreenH > 0 && sLastScreenW > 0
                && (sLastScreenH >= sLastScreenW) == (dmH >= dmW)) {
            return Math.min(sLastScreenH, dmH);
        }
        return dmH;
    }

    public static int computeConsistentTargetTotalHeightPx(Context ctx, c.w m) {
        if (ctx == null || m == null) return 0;
        int dmW = ctx.getResources().getDisplayMetrics().widthPixels;
        int dmH = ctx.getResources().getDisplayMetrics().heightPixels;
        boolean landscape = dmW > dmH;
        int screenH = resolveEffectiveScreenHeightPx(ctx);
        float dp = Math.max(1.0f, ctx.getResources().getDisplayMetrics().density * ((m.b > 0.5f) ? m.b : 1.0f));
        int footH = (m.i > 0) ? m.i : Math.round(dp * TrainerDesignTokens.FOOTER_HEIGHT_DP);
        int maxBarH = Math.max(m.f, m.g) + Math.max(0, m.j);
        int outerMargin = a.i.r(ctx, 16.0f);
        int pct = getCustomLengthPct(ctx);
        return computeConsistentTargetTotalHeightFormula(
                screenH, landscape, dp, m.e, maxBarH, footH, outerMargin, pct);
    }

    public static int computeConsistentBodyHeightPx(Context ctx, c.v host, c.w m) {
        if (ctx == null || m == null) return 1;
        int targetTotalH = computeConsistentTargetTotalHeightPx(ctx, m);
        float dp = Math.max(1.0f, ctx.getResources().getDisplayMetrics().density * ((m.b > 0.5f) ? m.b : 1.0f));
        int footH = (m.i > 0) ? m.i : Math.round(dp * TrainerDesignTokens.FOOTER_HEIGHT_DP);
        int topBarH = expectedTopBarHeightPx(host, m);
        int minBodyH = Math.max(m.h, Math.round(dp * 110.0f));
        return computeConsistentBodyHeightFormula(targetTotalH, m.e, topBarH, footH, minBodyH);
    }

    public static int computeListViewportHeight(c.o view) {
        if (view == null || view.D == null) return 0;
        Context ctx = view.getContext();
        return computeConsistentBodyHeightPx(ctx, hostFromList(view), view.D);
    }

    public static int computeCustomPanelHeightPx(c.v host) {
        if (host == null || host.t == null) return 1;
        Context ctx = (host.a != null) ? host.a.getOverlayContext() : null;
        if (ctx == null) return Math.max(1, host.t.m * host.t.h);
        return computeConsistentBodyHeightPx(ctx, host, host.t);
    }

    public static int getEffectiveWidthPct(c.v host) {
        Context ctx = (host != null && host.a != null) ? host.a.getOverlayContext() : null;
        int saved = getCustomWidthPct(ctx);
        if (saved >= SIZE_MIN_PCT && saved <= SIZE_MAX_PCT) return saved;
        if (ctx == null || host == null || host.t == null || host.b == null) return 50;
        int safeW;
        int curW;
        if (sAutoWidthPx > 0 && sSizeSafeWPx > 0) {
            // Same safeW/default width the layout engine used -> slider default always matches the real menu width.
            safeW = sSizeSafeWPx;
            curW = sAutoWidthPx;
        } else {
            int[] wh = a.i.t(ctx, host.b);
            safeW = Math.max(1, wh[0] - a.i.r(ctx, 16.0f));
            curW = host.t.d;
        }
        int minW = Math.min(safeW, a.i.r(ctx, 220.0f));
        int maxW = Math.max(minW + 1, safeW - a.i.r(ctx, 8.0f));
        float t = (curW - minW) / (float) (maxW - minW);
        int pct = Math.round(SIZE_MIN_PCT + Math.max(0f, Math.min(1f, t)) * (SIZE_MAX_PCT - SIZE_MIN_PCT));
        return Math.max(SIZE_MIN_PCT, Math.min(SIZE_MAX_PCT, pct));
    }

    public static int getEffectiveLengthPct(c.v host) {
        Context ctx = (host != null && host.a != null) ? host.a.getOverlayContext() : null;
        int saved = getCustomLengthPct(ctx);
        if (saved >= SIZE_MIN_PCT && saved <= SIZE_MAX_PCT) return saved;
        if (ctx == null || host == null || host.t == null || host.b == null) return 60;
        c.w m = host.t;
        int screenH = resolveEffectiveScreenHeightPx(ctx);
        float dp = Math.max(1.0f, ctx.getResources().getDisplayMetrics().density * ((m.b > 0.5f) ? m.b : 1.0f));
        int footH = (m.i > 0) ? m.i : Math.round(dp * TrainerDesignTokens.FOOTER_HEIGHT_DP);
        int maxBarH = Math.max(m.f, m.g) + Math.max(0, m.j);
        int safeH = Math.max(m.e + maxBarH + footH + Math.round(dp * 120f), screenH - a.i.r(ctx, 16.0f));
        int minTotalH = Math.min(safeH, m.e + maxBarH + footH + Math.round(dp * 140f));
        int curTotalH = computeConsistentTargetTotalHeightPx(ctx, m);
        float t = (curTotalH - minTotalH) / (float) Math.max(1, safeH - minTotalH);
        int pct = Math.round(SIZE_MIN_PCT + Math.max(0f, Math.min(1f, t)) * (SIZE_MAX_PCT - SIZE_MIN_PCT));
        return Math.max(SIZE_MIN_PCT, Math.min(SIZE_MAX_PCT, pct));
    }
}
