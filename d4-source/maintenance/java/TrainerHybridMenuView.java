package com.d4trainer.plus;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.SystemClock;
import android.text.TextPaint;
import android.view.MotionEvent;
import android.view.VelocityTracker;
import android.view.View;
import android.widget.OverScroller;
import com.d4trainer.bodyguard.BodyguardManager;
import com.d4trainer.perf.PerfRuntime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;

/**
 * D4 Trainer v2.6 — High-Performance 2-Column Hybrid Grid & List Canvas Engine for {@code c.o}.
 *
 * Features:
 *   - Pure 2-column rounded-card Grid on Main Menu (uniform height, icon, title, subtitle, chevron)
 *   - Hybrid 2-column Grid + Full-Width Span inside Submenus (Nav cards, Toggle pills, interactive
 *     Slider cards with live numeric readout, ▶ RUN action pills, Option steppers, Section headers)
 *   - Full-width Global Search Result cards with Origin Category Breadcrumb + live ON/OFF badge
 *   - In-place Canvas invalidation on toggle/slider change (ZERO view rebuild, 60–120 FPS scroll)
 *   - Full compatibility with D-pad, Classic Nav Pad, Gamepad, Favourites (long-press), and custom size
 */
public final class TrainerHybridMenuView {
    private static final int KIND_ROOT_CAT   = 0;
    private static final int KIND_NAV        = 1;
    private static final int KIND_TOGGLE     = 2;
    private static final int KIND_SLIDER     = 3;
    private static final int KIND_ACTION     = 4;
    private static final int KIND_OPTION     = 5;
    private static final int KIND_COLOR      = 6;
    private static final int KIND_TEXT       = 7;
    private static final int KIND_INFO       = 8;
    private static final int KIND_SECTION    = 9;
    private static final int KIND_SEARCH_ROW = 10;

    private static final int TOUCH_IDLE        = 0;
    private static final int TOUCH_SCROLL_V    = 1;
    private static final int TOUCH_SLIDER_DRAG = 2;

    private static final int ZONE_BODY         = 0;
    private static final int ZONE_SLIDER_TRACK = 1;
    private static final int ZONE_SLIDER_VAL   = 2;
    private static final int ZONE_OPT_LEFT     = 3;
    private static final int ZONE_OPT_RIGHT    = 4;
    private static final int ZONE_OPT_CENTER   = 5;

    // Shared static draw primitives (0 allocations inside onDraw)
    private static final Paint P_BG     = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_FILL   = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_STROKE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final TextPaint TP_TITLE = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private static final TextPaint TP_SUB   = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private static final TextPaint TP_BADGE = new TextPaint(Paint.ANTI_ALIAS_FLAG);
    private static final RectF TMP  = new RectF();
    private static final RectF TMP2 = new RectF();
    private static final char[] CHAR_BUF = new char[160];
    private static final float[] W_BUF   = new float[1];

    private static Typeface sRegTf;
    private static Typeface sMedTf;
    private static Typeface sBoldTf;

    // Single active overlay list state (cleared cleanly on detach / menu destroy)
    private static c.o sOwner;
    private static int sCols = 2;
    private static int sCount = 0;
    private static float[] sL = new float[64];
    private static float[] sT = new float[64];
    private static float[] sR = new float[64];
    private static float[] sB = new float[64];
    private static int[] sSpan = new int[64];
    private static int[] sKind = new int[64];
    private static String[][] sTitleLines = new String[64][];
    private static String[][] sSubLines = new String[64][];
    private static int[] sIconId = new int[64];
    private static final char[] HEX_BUF = new char[9];
    private static final char[] HEX_DIGITS = "0123456789ABCDEF".toCharArray();
    private static float[] sTextBlockH = new float[64];
    private static float[] sCardTextWidth = new float[64];
    private static float[] sTopBlockH = new float[64];
    private static float sTitleLineH = 0f;
    private static float sSubLineH = 0f;
    private static float sContentH = 0f;
    private static final String[] EMPTY_LINES = new String[0];

    public interface WidthMeasurer {
        float measure(String s);
    }

    private static final class PaintWidthMeasurer implements WidthMeasurer {
        TextPaint paint;
        @Override
        public float measure(String s) {
            return (paint != null && s != null) ? paint.measureText(s) : 0f;
        }
    }
    private static final PaintWidthMeasurer sPaintMeasurer = new PaintWidthMeasurer();

    // Layout cache invalidation keys
    private static List sCachedList;
    private static int sCachedListSize = -1;
    private static int sCachedWidth = -1;
    private static float sCachedScale = -1f;
    private static String sCachedSubId = "";
    private static boolean sCachedSearch = false;
    private static int sCachedLanguage = -1;

    // Zero-alloc cached active-feature / active-submenu tracker (O(1) per card in onDraw)
    private static final HashSet<String> sActiveSubmenus = new HashSet<>(32);
    private static e.i sSubmenuCacheReg = null;
    private static int sSubmenuCacheCount = -1;
    private static e.l[] sAllSubmenus = new e.l[0];
    private static boolean sActiveDirty = true;
    private static long sLastActiveScanMs = 0L;
    private static boolean sHasAnyActive = false;
    private static boolean sLastBgActive = false;

    // Touch & scroll interaction state
    private static VelocityTracker sVelocity;
    private static int sTouchMode = TOUCH_IDLE;
    private static int sDownIdx = -1;
    private static int sDownZone = ZONE_BODY;
    private static float sDownX, sDownY, sLastY;
    private static boolean sLongPressFired = false;
    private static Runnable sLongPressRunnable;
    private static long sLastClassAMs = 0L;
    private static e.d sClassAPending = null;
    private static int sLastFooterIdx = -1;
    private static long sLastSliderIpcMs = 0L;
    private static double sLastSliderIpcVal = Double.NaN;

    static {
        P_BG.setStyle(Paint.Style.FILL);
        P_FILL.setStyle(Paint.Style.FILL);
        P_STROKE.setStyle(Paint.Style.STROKE);
        P_STROKE.setStrokeCap(Paint.Cap.ROUND);
        P_STROKE.setStrokeJoin(Paint.Join.ROUND);
    }

    private TrainerHybridMenuView() {}

    private static Typeface regFont() {
        if (sRegTf == null) sRegTf = PerfRuntime.getTypeface("sans-serif", Typeface.NORMAL);
        return sRegTf;
    }

    private static Typeface medFont() {
        if (sMedTf == null) sMedTf = PerfRuntime.getTypeface("sans-serif-medium", Typeface.NORMAL);
        return sMedTf;
    }

    private static Typeface boldFont() {
        if (sBoldTf == null) sBoldTf = PerfRuntime.getTypeface("sans-serif", Typeface.BOLD);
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

    private static c.v hostOf(c.o view) {
        if (view != null && view.E != null && view.E.a instanceof c.v) {
            return (c.v) view.E.a;
        }
        return null;
    }

    private static boolean isSearchMode(c.v host) {
        return host != null && host.i != null && !host.i.isEmpty();
    }

    private static String currentSubmenuId(c.v host) {
        return (host != null && host.h != null) ? host.h : "main";
    }

    private static void ensureCapacity(int n) {
        if (sL.length >= n) return;
        int cap = Math.max(n + 16, sL.length * 2);
        sL = new float[cap];
        sT = new float[cap];
        sR = new float[cap];
        sB = new float[cap];
        sSpan = new int[cap];
        sKind = new int[cap];
        sTitleLines = new String[cap][];
        sSubLines = new String[cap][];
        sIconId = new int[cap];
        sTextBlockH = new float[cap];
        sCardTextWidth = new float[cap];
        sTopBlockH = new float[cap];
    }

    public static void invalidateLayout() {
        sCachedWidth = -1;
        sCachedList = null;
        sCachedListSize = -1;
        sActiveDirty = true;
    }

    public static void invalidateActiveStateCache() {
        sActiveDirty = true;
    }

    /**
     * Returns true if any gameplay/HUD feature in the trainer is currently ON (used by the
     * root "Aktif" tab checkmark so it lights up only when selected or at least one feature is ON).
     */
    public static boolean hasAnyActiveFeature(c.v host) {
        if (host == null) return false;
        refreshActiveSubmenusIfNeeded(host, true);
        return sHasAnyActive;
    }

    /**
     * Unified icon color rule across EVERY card in the Trainer:
     *   - Unavailable/locked -> muted
     *   - Active/ON (or submenu has an active child feature) OR currently pointed/selected/pressed -> theme accent
     *   - Idle/OFF -> crisp neutral (zero accidental blue/accent tint)
     */
    public static int resolveCardIconColor(boolean avail, boolean lit, int accent, int textPri, int textMuted) {
        if (!avail) return textMuted;
        if (lit) return accent;
        return TrainerDesignTokens.blendColor(textPri, textMuted, 0.22f);
    }

    /**
     * Option items whose index > 0 represents a live active mode/effect (index 0 = Off / Normal / Default).
     * Pure configuration selectors (e.g., Speedometer Unit, NOS Level, Language, Paint) return false
     * so their icons stay neutral unless pointed/selected.
     */
    public static boolean isActiveModeOption(e.d item) {
        if (item == null || item.f != 5 || item.t <= 0 || item.a == null) return false;
        String id = item.a;
        return "time_clock_mode".equals(id)
                || "ext_veh_sig".equals(id)
                || "ext_ptfx_loop".equals(id)
                || "ext_pl_mood".equals(id)
                || "ext_pl_walk".equals(id)
                || "ext_pl_tc".equals(id)
                || "ext_wpn_bswap".equals(id)
                || "ext_wpn_vshoot".equals(id)
                || "ext_wpn_pshoot".equals(id)
                || "ext_wpn_fxgun".equals(id)
                || "ext_wth_cloud".equals(id);
    }

    /**
     * Preference submenus whose default-ON settings must NOT bubble up to falsely illuminate
     * parent categories (e.g., Settings, Vehicle Spawn Settings, Spooner Settings).
     * Note: misc_hud (FPS/RAM) and veh_speedos (Speedometer) start OFF, so enabling them DOES light up
     * their parent categories!
     */
    static boolean isPreferenceSubmenuForBubble(String subId) {
        if (subId == null) return false;
        return "settings".equals(subId)
                || subId.startsWith("settings_")
                || subId.startsWith("theme_")
                || subId.startsWith("gamepad_")
                || "d4t_settings".equals(subId)
                || "veh_spawn_settings".equals(subId)
                || "spooner_settings".equals(subId);
    }

    static boolean isPreferenceItemForBubble(String id) {
        if (id == null) return false;
        return id.startsWith("set_")
                || id.startsWith("theme_")
                || id.startsWith("gp_")
                || id.startsWith("ui_")
                || id.startsWith("sp_set_")
                || id.startsWith("spn_set_")
                || "ext_sp_at_player".equals(id)
                || "ext_sp_persist".equals(id)
                || "classic_nav".equals(id)
                || "tap_outside_close".equals(id)
                || "centre_title".equals(id)
                || "haptics_enabled".equals(id)
                || "menu_sounds".equals(id);
    }

    /**
     * Pure deterministic active-submenu collector (zero per-call HashSet allocation; also unit-testable).
     * Walks flat submenu array and propagates active state up e.l.c parent chains to root categories.
     */
    static boolean collectActiveSubmenus(e.i reg, e.l[] flatSubmenus, boolean bodyguardActive, HashSet<String> out) {
        out.clear();
        if (reg == null || reg.a == null) return false;
        boolean any = false;
        if (flatSubmenus != null) {
            for (int si = 0; si < flatSubmenus.length; si++) {
                e.l sub = flatSubmenus[si];
                if (sub == null || sub.a == null || sub.d == null) continue;
                if (isPreferenceSubmenuForBubble(sub.a)) continue;
                ArrayList<e.d> items = sub.d;
                int n = items.size();
                for (int i = 0; i < n; i++) {
                    e.d it = items.get(i);
                    if (it == null || isPreferenceItemForBubble(it.a)) continue;
                    boolean on = (it.f == 2 && it.r) || isActiveModeOption(it);
                    if (on) {
                        markSubmenuAndAncestors(reg, sub.a, out);
                        any = true;
                        break;
                    }
                }
            }
        }
        if (bodyguardActive) {
            markSubmenuAndAncestors(reg, "player_bodyguard", out);
            any = true;
        }
        return any;
    }

    private static void markSubmenuAndAncestors(e.i reg, String subId, HashSet<String> out) {
        String cur = subId;
        int depth = 0;
        while (cur != null && !cur.isEmpty() && !"main".equals(cur) && depth < 10) {
            if (!out.add(cur)) break;
            e.l node = reg.f(cur);
            cur = (node != null) ? node.c : null;
            depth++;
        }
    }

    private static void refreshActiveSubmenusIfNeeded(c.v host, boolean force) {
        if (host == null || host.e == null || host.e.a == null) {
            sActiveSubmenus.clear();
            sHasAnyActive = false;
            return;
        }
        long now = 0L;
        try {
            now = SystemClock.uptimeMillis();
        } catch (Throwable ignored) {}
        e.i reg = host.e;
        int mapSize = reg.a.size();
        boolean regChanged = (reg != sSubmenuCacheReg || mapSize != sSubmenuCacheCount);
        if (!force && !sActiveDirty && !regChanged) {
            if ((now - sLastActiveScanMs) < 1000L) {
                return;
            }
            boolean bgNow = false;
            try {
                BodyguardManager bg = BodyguardManager.peekInstance();
                if (bg != null && (bg.getAliveCount() > 0 || bg.getPendingCount() > 0)) {
                    bgNow = true;
                }
            } catch (Throwable ignored) {}
            if (bgNow == sLastBgActive) {
                sLastActiveScanMs = now;
                return;
            }
        }
        if (regChanged) {
            sSubmenuCacheReg = reg;
            sSubmenuCacheCount = mapSize;
            sAllSubmenus = reg.a.values().toArray(new e.l[mapSize]);
        }
        boolean bgActive = false;
        try {
            BodyguardManager bg = BodyguardManager.peekInstance();
            if (bg != null && (bg.getAliveCount() > 0 || bg.getPendingCount() > 0)) {
                bgActive = true;
            }
        } catch (Throwable ignored) {}
        sLastBgActive = bgActive;
        sHasAnyActive = collectActiveSubmenus(reg, sAllSubmenus, bgActive, sActiveSubmenus);
        sActiveDirty = false;
        sLastActiveScanMs = now;
    }

    private static boolean isSubmenuActive(e.d item) {
        return item != null && item.f == 1 && item.e != null && sActiveSubmenus.contains(item.e);
    }

    private static boolean isRowFeatureActive(c.v host, e.d item, boolean avail) {
        if (!avail || item == null) return false;
        if (item.f == 2) return item.r;
        if (item.f == 1) return isSubmenuActive(item);
        if (item.f == 5) return isActiveModeOption(item);
        if (item.f == 3 || item.f == 9) return isActiveThemePreset(host, item);
        return false;
    }

    public static void onRowsChanged(c.o view, List rows, int sel, int scroll) {
        sOwner = view;
        cancelLongPress(view);
        sTouchMode = TOUCH_IDLE;
        sDownIdx = -1;
        invalidateLayout();
        if (view != null) {
            int w = (view.getWidth() > 0) ? view.getWidth() : (view.D != null ? view.D.d : 0);
            if (w > 0) {
                ensureLayout(view, w);
                clampScroll(view);
                ensureSelectedVisible(view);
            }
        }
    }

    public static void onThemeChanged(c.o view) {
        sOwner = view;
        invalidateLayout();
    }

    public static void onDetached(c.o view) {
        cancelLongPress(view);
        if (sVelocity != null) {
            sVelocity.recycle();
            sVelocity = null;
        }
        sTouchMode = TOUCH_IDLE;
        sDownIdx = -1;
        if (sOwner == view) {
            sOwner = null;
            sSubmenuCacheReg = null;
            sSubmenuCacheCount = -1;
            sAllSubmenus = new e.l[0];
            sActiveSubmenus.clear();
            sHasAnyActive = false;
            invalidateLayout();
        }
    }

    private static void cancelLongPress(View v) {
        if (sLongPressRunnable != null && v != null) {
            v.removeCallbacks(sLongPressRunnable);
        }
        sLongPressRunnable = null;
        sLongPressFired = false;
    }

    /**
     * Pure multi-line word-wrapping helper (zero ellipsis truncation, zero font shrinking).
     * Splits cleanly on spaces/newlines and breaks an oversized single token at character boundaries
     * so text ALWAYS fits inside card bounds while expanding the card downward cleanly.
     */
    public static String[] wrapLinesByMeasure(String text, float maxW, int maxLines, WidthMeasurer measurer) {
        if (text == null || measurer == null) return EMPTY_LINES;
        String trimmed = text.trim();
        if (trimmed.isEmpty()) return EMPTY_LINES;
        float limitW = Math.max(16f, maxW);
        int lineCap = Math.max(1, maxLines);

        if (trimmed.indexOf('\n') < 0 && measurer.measure(trimmed) <= limitW) {
            return new String[] { trimmed };
        }

        ArrayList<String> lines = new ArrayList<>(3);
        String[] paragraphs = trimmed.split("\n");
        for (int p = 0; p < paragraphs.length && lines.size() < lineCap; p++) {
            String para = paragraphs[p].trim();
            if (para.isEmpty()) continue;
            if (measurer.measure(para) <= limitW) {
                lines.add(para);
                continue;
            }
            String[] words = para.split("\\s+");
            StringBuilder cur = new StringBuilder();
            for (int wi = 0; wi < words.length && lines.size() < lineCap; wi++) {
                String word = words[wi];
                if (word.isEmpty()) continue;
                if (cur.length() == 0) {
                    if (measurer.measure(word) <= limitW) {
                        cur.append(word);
                    } else {
                        appendBrokenToken(word, limitW, lineCap, measurer, lines, cur);
                    }
                } else {
                    String candidate = cur.toString() + " " + word;
                    if (measurer.measure(candidate) <= limitW) {
                        cur.append(' ').append(word);
                    } else {
                        lines.add(cur.toString());
                        cur.setLength(0);
                        if (lines.size() >= lineCap) break;
                        if (measurer.measure(word) <= limitW) {
                            cur.append(word);
                        } else {
                            appendBrokenToken(word, limitW, lineCap, measurer, lines, cur);
                        }
                    }
                }
            }
            if (cur.length() > 0 && lines.size() < lineCap) {
                lines.add(cur.toString());
            }
        }
        return lines.isEmpty() ? EMPTY_LINES : lines.toArray(new String[lines.size()]);
    }

    private static void appendBrokenToken(
            String word, float limitW, int lineCap, WidthMeasurer measurer,
            ArrayList<String> lines, StringBuilder cur) {
        int len = word.length();
        int start = 0;
        while (start < len && lines.size() < lineCap) {
            int end = start + 1;
            while (end < len && measurer.measure(word.substring(start, end + 1)) <= limitW) {
                end++;
            }
            String chunk = word.substring(start, end);
            start = end;
            if (start < len) {
                lines.add(chunk);
            } else {
                cur.append(chunk);
            }
        }
    }

    private static String[] wrapText(String text, TextPaint paint, float maxW, int maxLines) {
        if (text == null || text.isEmpty() || paint == null) return EMPTY_LINES;
        sPaintMeasurer.paint = paint;
        return wrapLinesByMeasure(text, maxW, maxLines, sPaintMeasurer);
    }

    private static float measureLineHeight(TextPaint paint, float fallback) {
        if (paint == null) return fallback;
        Paint.FontMetrics fm = paint.getFontMetrics();
        float h = (fm != null) ? ((fm.descent - fm.ascent) * 1.12f) : 0f;
        return (h > 1f) ? h : fallback;
    }

    private static float computeTextWidthForCard(
            int kind, int span, float cardW, float dp, e.d item, boolean avail, boolean isId) {
        float padH = dp * 10.0f;
        switch (kind) {
            case KIND_SECTION:
                return Math.max(dp * 40f, cardW - dp * 14f);
            case KIND_ROOT_CAT:
                return Math.max(dp * 32f, cardW - padH * 2f - dp * 30f - dp * 4f - dp * 14f);
            case KIND_NAV:
                return Math.max(dp * 32f, cardW - padH * 2f - dp * 26f - dp * 4f - dp * 14f);
            case KIND_TOGGLE: {
                float togW = Math.min(dp * 42f, cardW * 0.27f);
                return Math.max(dp * 28f, cardW - padH * 2f - dp * 24f - dp * 4f - togW - dp * 6f);
            }
            case KIND_SLIDER:
                return Math.max(dp * 36f, cardW - padH * 2f - dp * 24f - dp * 4f);
            case KIND_ACTION: {
                float pillW = isExitGameItem(item)
                        ? Math.min(dp * 66f, Math.max(dp * 56f, cardW * 0.28f))
                        : Math.min(dp * 54f, Math.max(dp * 48f, cardW * 0.30f));
                return Math.max(dp * 28f, cardW - padH * 2f - dp * 24f - dp * 4f - pillW - dp * 6f);
            }
            case KIND_OPTION:
                if (span == 2) {
                    float ctrlW = Math.min(cardW * 0.46f, dp * 164f);
                    return Math.max(dp * 36f, cardW - padH * 2f - dp * 26f - dp * 4f - ctrlW - dp * 8f);
                }
                return Math.max(dp * 36f, cardW - padH * 2f - dp * 22f - dp * 4f);
            case KIND_COLOR: {
                TP_BADGE.setTypeface(medFont());
                TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
                float hexW = TP_BADGE.measureText("#FFFFFFFF") + dp * 8f;
                return Math.max(dp * 36f, cardW - padH * 2f - dp * 24f - dp * 10f - hexW);
            }
            case KIND_TEXT: {
                String val = (item != null && item.u != null && !item.u.isEmpty())
                        ? item.u : D4TLocale.trExact("Tap to edit");
                TP_BADGE.setTypeface(medFont());
                TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
                float pillW = Math.min(cardW * 0.42f, Math.max(dp * 66f, TP_BADGE.measureText(val) + dp * 18f));
                return Math.max(dp * 36f, cardW - padH * 2f - dp * 26f - dp * 4f - pillW - dp * 8f);
            }
            case KIND_INFO: {
                float rightRes = 0f;
                String rv = (item != null && item.w != null) ? item.w : "";
                if (!rv.isEmpty()) {
                    TP_BADGE.setTypeface(medFont());
                    TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
                    rightRes = Math.min(cardW * 0.44f, TP_BADGE.measureText(rv)) + dp * 10f;
                }
                return Math.max(dp * 36f, cardW - padH * 2f - dp * 24f - dp * 4f - rightRes);
            }
            case KIND_SEARCH_ROW: {
                float rightRes;
                if (!avail) {
                    rightRes = dp * 24f;
                } else if (item != null && item.f == 2) {
                    rightRes = dp * 50f;
                } else if (item != null && item.f == 1) {
                    rightRes = dp * 18f;
                } else if (item != null && (item.f == 3 || item.f == 9)) {
                    rightRes = dp * 62f;
                } else if (item != null && (item.f == 4 || item.f == 5 || item.f == 6)) {
                    String val = (item.f == 5) ? currentOptionLabel(item, isId) : formatNumericValue(item);
                    TP_BADGE.setTypeface(medFont());
                    TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
                    rightRes = Math.min(cardW * 0.34f, Math.max(dp * 44f, TP_BADGE.measureText(val) + dp * 16f)) + dp * 8f;
                } else {
                    rightRes = 0f;
                }
                return Math.max(dp * 36f, cardW - padH * 2f - dp * 26f - dp * 4f - rightRes);
            }
            default:
                return Math.max(dp * 36f, cardW - padH * 2f);
        }
    }

    /**
     * Public pure-logic adaptive row balancer (testable directly on JVM).
     * Guarantees ZERO orphaned half-width cards and ZERO empty horizontal voids:
     *   - Isolated single half-width card (run len == 1) -> promoted to Full Width (span = 2)
     *   - Odd grid run (run len == 3, 5, 7...) -> final card promoted to Full Width (span = 2)
     *   - Even grid run (run len == 2, 4, 6...) -> kept as balanced 2-column pairs
     */
    public static void balanceAdaptiveSpans(int[] spans, int[] kinds, int count, int cols) {
        if (spans == null || kinds == null || count <= 0 || cols <= 1) return;
        int i = 0;
        while (i < count) {
            if (spans[i] == 1 && kinds[i] != KIND_SECTION) {
                int runStart = i;
                while (i < count && spans[i] == 1 && kinds[i] != KIND_SECTION) {
                    i++;
                }
                int runLen = i - runStart;
                if (runLen == 1) {
                    spans[runStart] = 2;
                } else if ((runLen & 1) == 1) {
                    spans[i - 1] = 2;
                }
            } else {
                i++;
            }
        }
    }

    /**
     * Two-Pass Smart Adaptive Layout Engine:
     *   Pass 1 — Classifies each row and chooses preferred span based on item count, container width,
     *            control complexity, and wrapped text compactness (preventing tall skinny cards).
     *   Pass 2 — Balances contiguous half-width runs via {@link #balanceAdaptiveSpans} so NO row
     *            ever leaves an orphaned half-width card with empty space beside it.
     *   Pass 3 — Wraps text at final card widths (ZERO ellipsis, ZERO font shrinking) and computes
     *            exact balanced geometry. Runs ONLY on submenu/width/scale/language changes (0 allocs in onDraw).
     */
    private static void ensureLayout(c.o view, int widthPx) {
        if (view == null || view.D == null || widthPx <= 0) return;
        List rows = view.F;
        int n = (rows != null) ? rows.size() : 0;
        c.v host = hostOf(view);
        boolean search = isSearchMode(host);
        String subId = currentSubmenuId(host);
        float dp = dpScale(view.D, view);
        boolean isId = D4TLocale.isLocalized();

        if (sOwner == view
                && sCachedList == rows
                && sCachedListSize == n
                && sCachedWidth == widthPx
                && Math.abs(sCachedScale - dp) < 0.01f
                && sCachedSearch == search
                && sCachedLanguage == D4TLocale.languageIndex()
                && subId.equals(sCachedSubId)) {
            return;
        }

        sOwner = view;
        sCachedList = rows;
        sCachedListSize = n;
        sCachedWidth = widthPx;
        sCachedScale = dp;
        sCachedSearch = search;
        sCachedLanguage = D4TLocale.languageIndex();
        sCachedSubId = subId;
        sCount = n;
        if (n == 0) {
            sContentH = 0f;
            return;
        }

        ensureCapacity(n);
        for (int ii = 0; ii < n; ii++) {
            e.h ir = (e.h) rows.get(ii);
            sIconId[ii] = (ir != null && ir.a != null) ? TrainerVectorIcons.resolveIconForItem(ir.a, subId) : TrainerVectorIcons.ICON_LOCK;
        }
        float pad = dp * TrainerDesignTokens.PADDING_DP;
        float gap = dp * TrainerDesignTokens.GRID_GAP_DP;
        boolean allowTwoCol = (widthPx / dp) >= 256.0f;
        sCols = allowTwoCol ? 2 : 1;
        float availW = Math.max(dp * 120f, widthPx - pad * 2f);
        float colW = (sCols == 2) ? (availW - gap) * 0.5f : availW;
        boolean isRootMain = !search && "main".equals(subId);

        float titleSz = dp * TrainerDesignTokens.FONT_CARD_TITLE_DP;
        float subSz = dp * TrainerDesignTokens.FONT_CARD_SUB_DP;
        float secSz = dp * TrainerDesignTokens.FONT_SECTION_DP;
        TP_TITLE.setTypeface(boldFont());
        TP_TITLE.setTextSize(titleSz);
        sTitleLineH = measureLineHeight(TP_TITLE, titleSz * 1.24f);
        TP_SUB.setTypeface(regFont());
        TP_SUB.setTextSize(subSz);
        sSubLineH = measureLineHeight(TP_SUB, subSz * 1.26f);

        // Pass 1: Classify kinds, count non-section cards, and pick content-aware preferred spans
        int nonSectionCount = 0;
        for (int i = 0; i < n; i++) {
            e.h row = (e.h) rows.get(i);
            e.d item = (row != null) ? row.a : null;
            int kind = classifyKind(item, isRootMain, search);
            sKind[i] = kind;
            if (kind != KIND_SECTION) nonSectionCount++;
        }

        for (int i = 0; i < n; i++) {
            e.h row = (e.h) rows.get(i);
            e.d item = (row != null) ? row.a : null;
            boolean avail = (row != null) && row.b;
            int kind = sKind[i];
            int span = computeSpan(item, kind, sCols, isRootMain);
            sTitleLines[i] = null;
            sSubLines[i] = null;

            if (sCols == 2 && span == 1) {
                if (!isRootMain && nonSectionCount <= 1) {
                    // Single-item page: always Full-Width Card
                    span = 2;
                } else if (kind != KIND_ROOT_CAT) {
                    float probeTextW = computeTextWidthForCard(kind, 1, colW, dp, item, avail, isId);
                    if ((kind == KIND_SLIDER || kind == KIND_OPTION) && colW < dp * 172f) {
                        // Sliders & option capsules need generous horizontal space for accurate touch control
                        span = 2;
                    } else if (probeTextW < dp * 86f) {
                        // Prevent cramped text next to toggles, RUN pills, or chevrons
                        span = 2;
                    } else {
                        // Probe multi-line wrap at half-width: long titles/descriptions belong in Full-Width Cards
                        String title = displayTitle(item, isId);
                        String sub = subtitleForCard(item, kind, isRootMain, search, isId);
                        TP_TITLE.setTypeface(boldFont());
                        TP_TITLE.setTextSize(titleSz);
                        String[] tProbe = wrapText(title, TP_TITLE, probeTextW, 6);
                        TP_SUB.setTypeface(regFont());
                        TP_SUB.setTextSize(subSz);
                        String[] sProbe = (sub != null && !sub.isEmpty())
                                ? wrapText(sub, TP_SUB, probeTextW, 6) : EMPTY_LINES;
                        if (tProbe.length > 2 || sProbe.length > 2 || (tProbe.length + sProbe.length) > 3) {
                            span = 2;
                        } else {
                            // Cache probe lines so Pass 3 avoids re-wrapping if span stays 1!
                            sTitleLines[i] = tProbe;
                            sSubLines[i] = sProbe;
                        }
                    }
                }
            }
            sSpan[i] = span;
        }

        // Pass 2: Eliminate EVERY orphaned half-width card and odd trailing gap
        balanceAdaptiveSpans(sSpan, sKind, n, sCols);

        // Pass 3: Final wrap at final card widths + exact balanced coordinate placement
        float subGap = dp * 3.0f;
        float padV = dp * 10.0f;
        float cursorY = pad;
        int col = 0;
        float rowMaxH = 0f;

        for (int i = 0; i < n; i++) {
            e.h row = (e.h) rows.get(i);
            e.d item = (row != null) ? row.a : null;
            boolean avail = (row != null) && row.b;
            int kind = sKind[i];
            int span = sSpan[i];

            float cardW = (span == 2 || sCols == 1) ? availW : colW;
            float textW = computeTextWidthForCard(kind, span, cardW, dp, item, avail, isId);

            String[] tLines;
            String[] sLines;
            if (span == 1 && sCols == 2 && sTitleLines[i] != null && sSubLines[i] != null) {
                // Reuse exact probe-wrapped lines from Pass 1 (zero redundant work!)
                tLines = sTitleLines[i];
                sLines = sSubLines[i];
            } else {
                String title = displayTitle(item, isId);
                String sub = subtitleForCard(item, kind, isRootMain, search, isId);
                if (kind == KIND_SECTION) {
                    TP_SUB.setTypeface(boldFont());
                    TP_SUB.setTextSize(secSz);
                    TP_SUB.setLetterSpacing(0.08f);
                    tLines = wrapText(title, TP_SUB, textW, 3);
                    TP_SUB.setLetterSpacing(0f);
                    TP_SUB.setTypeface(regFont());
                    TP_SUB.setTextSize(subSz);
                    sLines = EMPTY_LINES;
                } else {
                    TP_TITLE.setTypeface(boldFont());
                    TP_TITLE.setTextSize(titleSz);
                    tLines = wrapText(title, TP_TITLE, textW, 6);
                    TP_SUB.setTypeface(regFont());
                    TP_SUB.setTextSize(subSz);
                    sLines = (sub != null && !sub.isEmpty()) ? wrapText(sub, TP_SUB, textW, 6) : EMPTY_LINES;
                }
                sTitleLines[i] = tLines;
                sSubLines[i] = sLines;
            }

            float textBlockH;
            if (kind == KIND_SECTION) {
                textBlockH = Math.max(1, tLines.length) * sSubLineH;
            } else {
                float thBlock = Math.max(1, tLines.length) * sTitleLineH;
                float shBlock = (sLines.length > 0) ? (subGap + sLines.length * sSubLineH) : 0f;
                textBlockH = thBlock + shBlock;
            }
            sTextBlockH[i] = textBlockH;
            sCardTextWidth[i] = textW;

            float minH = computeCardHeight(kind, span, dp);
            float cardH;
            if (kind == KIND_SECTION) {
                cardH = Math.max(minH, textBlockH + dp * 10f);
                sTopBlockH[i] = cardH;
            } else if (kind == KIND_SLIDER) {
                float botCtrlH = dp * 30f;
                float topH = padV + Math.max(dp * 24f, textBlockH) + dp * 6f;
                cardH = Math.max(minH, topH + botCtrlH);
                sTopBlockH[i] = cardH - botCtrlH;
            } else if (kind == KIND_OPTION && span == 1) {
                float botCtrlH = dp * 38f;
                float topH = padV + Math.max(dp * 22f, textBlockH) + dp * 6f;
                cardH = Math.max(minH, topH + botCtrlH);
                sTopBlockH[i] = cardH - botCtrlH;
            } else {
                cardH = Math.max(minH, padV * 2f + textBlockH);
                sTopBlockH[i] = cardH;
            }

            if (span == 2 && col != 0) {
                cursorY += rowMaxH + gap;
                col = 0;
                rowMaxH = 0f;
            }

            if (span == 2 || sCols == 1) {
                sL[i] = pad;
                sR[i] = pad + availW;
                sT[i] = cursorY;
                sB[i] = cursorY + cardH;
                sSpan[i] = sCols;
                cursorY += cardH + gap;
                col = 0;
                rowMaxH = 0f;
            } else {
                float left = pad + (col == 1 ? (colW + gap) : 0f);
                sL[i] = left;
                sR[i] = left + colW;
                sT[i] = cursorY;
                sB[i] = cursorY + cardH;
                sSpan[i] = 1;
                if (cardH > rowMaxH) rowMaxH = cardH;

                if (col == 1) {
                    // Equalize heights of both cards in the same 2-col row for crisp visual alignment!
                    if (i > 0 && sSpan[i - 1] == 1 && Math.abs(sT[i - 1] - cursorY) < 0.5f) {
                        sB[i - 1] = cursorY + rowMaxH;
                        syncTopBlockAfterResize(i - 1, rowMaxH, dp);
                    }
                    sB[i] = cursorY + rowMaxH;
                    syncTopBlockAfterResize(i, rowMaxH, dp);
                    cursorY += rowMaxH + gap;
                    col = 0;
                    rowMaxH = 0f;
                } else {
                    col = 1;
                }
            }
        }

        if (col == 1) {
            cursorY += rowMaxH + gap;
        }
        sContentH = Math.max(0f, cursorY - gap + pad);
    }

    private static void syncTopBlockAfterResize(int idx, float finalCardH, float dp) {
        if (idx < 0 || idx >= sCount) return;
        if (sKind[idx] == KIND_SLIDER) {
            sTopBlockH[idx] = Math.max(dp * 28f, finalCardH - dp * 30f);
        } else if (sKind[idx] == KIND_OPTION && sSpan[idx] == 1) {
            sTopBlockH[idx] = Math.max(dp * 26f, finalCardH - dp * 38f);
        } else {
            sTopBlockH[idx] = finalCardH;
        }
    }

    private static String subtitleForCard(e.d item, int kind, boolean isRootMain, boolean isSearch, boolean isId) {
        if (item == null || kind == KIND_SECTION || kind == KIND_INFO) return "";
        return shortSubtitleFor(item, isRootMain && kind == KIND_ROOT_CAT, isSearch, isId);
    }

    private static int classifyKind(e.d item, boolean isRootMain, boolean isSearch) {
        if (item == null) return KIND_INFO;
        if (item.f == 11) return KIND_SECTION;
        if (isSearch) return KIND_SEARCH_ROW;
        if (isRootMain && item.f == 1 && isRootCategoryId(item.a)) return KIND_ROOT_CAT;
        switch (item.f) {
            case 1:  return KIND_NAV;
            case 2:  return KIND_TOGGLE;
            case 3:
            case 9:  return KIND_ACTION;
            case 4:
            case 6:  return KIND_SLIDER;
            case 5:  return KIND_OPTION;
            case 7:  return KIND_TEXT;
            case 8:  return KIND_COLOR;
            case 10:
            default: return KIND_INFO;
        }
    }

    private static boolean isRootCategoryId(String id) {
        if (id == null) return false;
        return "main_player".equals(id) || "main_players".equals(id)
                || "main_vehicle".equals(id) || "main_teleport".equals(id)
                || "main_weapon".equals(id) || "main_weather".equals(id)
                || "main_time".equals(id) || "ext_main_world".equals(id)
                || "main_spooner".equals(id) || "main_misc".equals(id)
                || "main_settings".equals(id);
    }

    private static boolean isExitGameItem(e.d item) {
        return item != null && "ext_main_exit_game".equals(item.a);
    }

    private static int computeSpan(e.d item, int kind, int cols, boolean isRootMain) {
        if (cols <= 1 || item == null) return 1;
        if (isRootMain && kind == KIND_ROOT_CAT) return 1;
        if (kind == KIND_SECTION || kind == KIND_INFO || kind == KIND_COLOR
                || kind == KIND_TEXT || kind == KIND_SEARCH_ROW) {
            return 2;
        }
        if ("__active_disable_all__".equals(item.a) || isExitGameItem(item)) return 2;
        if (kind == KIND_OPTION) {
            if (item.q != null) {
                for (int i = 0; i < item.q.size(); i++) {
                    String opt = item.q.get(i);
                    if (opt != null && opt.length() > 14) return 2;
                }
            }
            if (item.b != null && item.b.length() > 22) return 2;
        }
        return 1;
    }

    private static float computeCardHeight(int kind, int span, float dp) {
        switch (kind) {
            case KIND_SECTION:    return dp * 28f;
            case KIND_ROOT_CAT:   return dp * 66f;
            case KIND_NAV:        return dp * 66f;
            case KIND_TOGGLE:     return dp * 68f;
            case KIND_SLIDER:     return dp * 78f;
            case KIND_ACTION:     return (span == 2) ? (dp * 58f) : (dp * 68f);
            case KIND_OPTION:     return (span == 2) ? (dp * 60f) : (dp * 80f);
            case KIND_COLOR:      return dp * 58f;
            case KIND_TEXT:       return dp * 58f;
            case KIND_INFO:       return dp * 52f;
            case KIND_SEARCH_ROW: return dp * 62f;
            default:              return dp * 64f;
        }
    }

    /**
     * Computes viewport height for {@code c.o} using the canonical consistent panel height engine
     * so Main Menu, Tabs, Search, and EVERY Submenu keep the EXACT same outer Trainer window size!
     */
    public static int computeViewportHeight(c.o view) {
        if (view == null || view.D == null) return 0;
        return TrainerUiStyle.computeConsistentBodyHeightPx(view.getContext(), hostOf(view), view.D);
    }

    public static void clampScroll(c.o view) {
        if (view == null || view.D == null) return;
        int w = (view.getWidth() > 0) ? view.getWidth() : view.D.d;
        ensureLayout(view, w);
        int vpH = view.getHeight() > 0 ? view.getHeight() : computeViewportHeight(view);
        int maxScroll = Math.max(0, Math.round(sContentH) - vpH);
        if (view.L < 0) view.L = 0;
        if (view.L > maxScroll) view.L = maxScroll;
    }

    public static void ensureSelectedVisible(c.o view) {
        if (view == null || view.D == null || sCount == 0) return;
        int w = (view.getWidth() > 0) ? view.getWidth() : view.D.d;
        ensureLayout(view, w);
        int idx = view.I;
        if (idx < 0 || idx >= sCount) return;
        int vpH = computeViewportHeight(view);
        float dp = dpScale(view.D, view);
        float margin = dp * 8f;
        int top = Math.max(0, Math.round(sT[idx] - margin));
        int bot = Math.round(sB[idx] + margin);
        if (top < view.L) {
            view.L = top;
        } else if (bot > view.L + vpH) {
            view.L = bot - vpH;
        }
        clampScroll(view);
    }

    public static void computeScroll(c.o view) {
        if (view == null || view.z == null) return;
        OverScroller sc = view.z;
        if (sc.computeScrollOffset()) {
            view.L = sc.getCurrY();
            clampScroll(view);
            view.postInvalidateOnAnimation();
        }
    }

    // -------------------------------------------------------------------------
    // Rendering (Zero Per-Frame Heap Allocations)
    // -------------------------------------------------------------------------

    public static void onDraw(c.o view, Canvas canvas) {
        if (view == null || canvas == null || view.D == null) return;
        int w = view.getWidth();
        int h = view.getHeight();
        if (w <= 0 || h <= 0) return;

        c.w m = view.D;
        g.a th = m.a;
        float dp = dpScale(m, view);
        boolean light = th != null && th.i();
        int panelBg = TrainerDesignTokens.withAlpha(
                (th != null && th.h != 0) ? th.h : TrainerDesignTokens.PRESETS[0].panelBg,
                TrainerDesignTokens.panelAlpha(th));

        // 1. Matte dark panel body backdrop
        P_BG.setColor(panelBg);
        canvas.drawRect(0f, 0f, w, h, P_BG);

        ensureLayout(view, w);
        if (sCount == 0 || view.F == null || view.F.isEmpty()) {
            drawEmptyState(view, canvas, w, h, th, dp);
            return;
        }

        int scrollY = view.L;
        c.v host = hostOf(view);
        refreshActiveSubmenusIfNeeded(host, false);
        String subId = currentSubmenuId(host);
        boolean isId = D4TLocale.isLocalized();
        float cardR = (m.l <= 0) ? 0f : Math.min(dp * TrainerDesignTokens.CARD_RADIUS_DP, (float) m.l);
        float borderW = Math.max(1.0f, dp * TrainerDesignTokens.BORDER_WIDTH_DP);

        // 2. Render only visible cards in viewport
        for (int i = 0; i < sCount; i++) {
            float top = sT[i] - scrollY;
            float bot = sB[i] - scrollY;
            if (bot < -4f) continue;
            if (top > h + 4f) break;

            e.h row = (e.h) view.F.get(i);
            if (row == null || row.a == null) continue;
            boolean selected = (i == view.I);
            boolean pressed = (i == view.J);
            boolean pinned = (view.G != null && row.a.a != null && view.G.contains(row.a.a));

            drawCard(canvas, view, host, subId, row, i, sKind[i], sSpan[i],
                    sL[i], top, sR[i], bot, cardR, borderW,
                    selected, pressed, pinned, isId, th, light, dp);
        }

        // 3. Minimal vertical scrollbar thumb when content scrolls
        if (sContentH > h + dp * 4f) {
            float trackPad = dp * 6f;
            float trackH = Math.max(dp * 20f, h - trackPad * 2f);
            float thumbH = Math.max(dp * 24f, trackH * (h / sContentH));
            float maxScroll = Math.max(1f, sContentH - h);
            float frac = Math.max(0f, Math.min(1f, scrollY / maxScroll));
            float thumbTop = trackPad + frac * (trackH - thumbH);
            float barW = Math.max(2.5f, dp * 2.5f);
            float barR = w - dp * 3.0f;
            TMP.set(barR - barW, thumbTop, barR, thumbTop + thumbH);
            int acc = (th != null && th.n != 0) ? th.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
            P_FILL.setColor(TrainerDesignTokens.withAlpha(acc, 0x58));
            canvas.drawRoundRect(TMP, barW * 0.5f, barW * 0.5f, P_FILL);
        }
    }

    private static void drawCard(
            Canvas c, c.o view, c.v host, String subId, e.h row, int idx, int kind, int span,
            float l, float t, float r, float b, float cardR, float borderW,
            boolean selected, boolean pressed, boolean pinned,
            boolean isId, g.a th, boolean light, float dp) {
        e.d item = row.a;
        boolean avail = row.b;
        int accent = (th != null && th.n != 0) ? th.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int textPri = avail
                ? ((th != null && th.i != 0) ? th.i : TrainerDesignTokens.PRESETS[0].textPrimary)
                : ((th != null && th.j != 0) ? th.j : TrainerDesignTokens.PRESETS[0].textMuted);
        int textMuted = (th != null && th.j != 0) ? th.j : TrainerDesignTokens.PRESETS[0].textMuted;

        // Section Header (multi-line auto-wrapped, consistent FONT_SECTION_DP = 11.5dp)
        if (kind == KIND_SECTION) {
            float cy = (t + b) * 0.5f;
            float pillW = Math.max(2.5f, dp * 2.8f);
            float pillH = dp * 12f;
            TMP.set(l + dp * 2f, cy - pillH * 0.5f, l + dp * 2f + pillW, cy + pillH * 0.5f);
            P_FILL.setColor(accent);
            c.drawRoundRect(TMP, pillW * 0.5f, pillW * 0.5f, P_FILL);

            TP_SUB.setTypeface(boldFont());
            TP_SUB.setTextSize(dp * TrainerDesignTokens.FONT_SECTION_DP);
            TP_SUB.setTextAlign(Paint.Align.LEFT);
            TP_SUB.setLetterSpacing(0.08f);
            TP_SUB.setColor(textMuted);
            String[] lines = sTitleLines[idx];
            if (lines != null && lines.length > 0) {
                float totalH = lines.length * sSubLineH;
                float lineTop = cy - totalH * 0.5f;
                float centerOff = PerfRuntime.getFontCenterOffset(TP_SUB);
                for (int li = 0; li < lines.length; li++) {
                    float lineCy = lineTop + (li + 0.5f) * sSubLineH;
                    c.drawText(lines[li], l + dp * 10f, lineCy - centerOff, TP_SUB);
                }
            }
            TP_SUB.setLetterSpacing(0f);
            return;
        }

        // Card container shell (12dp radius + 1dp hairline border)
        boolean exitCard = isExitGameItem(item);
        int dangerAcc = light ? 0xFFD32F2F : 0xFFEF5350;
        boolean activeToggle = (kind == KIND_TOGGLE && item.r && avail);
        boolean activeTheme = isActiveThemePreset(host, item);
        boolean activeSub = ((kind == KIND_ROOT_CAT || kind == KIND_NAV) && avail && isSubmenuActive(item));
        boolean activeOpt = (kind == KIND_OPTION && avail && isActiveModeOption(item));
        boolean activeSearchItem = (kind == KIND_SEARCH_ROW && isRowFeatureActive(host, item, avail));
        boolean activeFeature = activeToggle || activeSub || activeOpt || activeSearchItem;

        TMP.set(l, t, r, b);
        int cardFill;
        if (exitCard) {
            if (pressed) {
                cardFill = TrainerDesignTokens.withAlpha(
                        TrainerDesignTokens.blendColor(TrainerDesignTokens.resolveCardPressedSurface(th), dangerAcc, 0.16f), 0xF5);
            } else if (selected) {
                cardFill = TrainerDesignTokens.withAlpha(
                        TrainerDesignTokens.blendColor(TrainerDesignTokens.resolveCardSurface(th), dangerAcc, 0.10f), 0xF2);
            } else {
                cardFill = TrainerDesignTokens.resolveCardSurface(th);
            }
        } else if (pressed) {
            cardFill = TrainerDesignTokens.resolveCardPressedSurface(th);
        } else if (selected || activeTheme) {
            cardFill = TrainerDesignTokens.withAlpha(
                    TrainerDesignTokens.blendColor(TrainerDesignTokens.resolveCardSurface(th), accent, 0.08f), 0xF2);
        } else {
            cardFill = TrainerDesignTokens.resolveCardSurface(th);
        }
        P_FILL.setColor(cardFill);
        if (cardR > 0f) c.drawRoundRect(TMP, cardR, cardR, P_FILL);
        else c.drawRect(TMP, P_FILL);

        int strokeCol;
        if (exitCard) {
            if (pressed) {
                strokeCol = TrainerDesignTokens.withAlpha(dangerAcc, 0xEB);
            } else if (selected) {
                strokeCol = TrainerDesignTokens.withAlpha(dangerAcc, 0xB8);
            } else {
                strokeCol = TrainerDesignTokens.withAlpha(dangerAcc, 0x48);
            }
        } else if (pressed) {
            strokeCol = TrainerDesignTokens.withAlpha(accent, 0xE6);
        } else if (selected || activeTheme) {
            strokeCol = TrainerDesignTokens.withAlpha(accent, 0x9E);
        } else if (activeFeature) {
            strokeCol = TrainerDesignTokens.withAlpha(accent, 0x62);
        } else {
            strokeCol = TrainerDesignTokens.resolveCardBorder(th, false);
        }
        P_STROKE.setStrokeWidth(borderW);
        P_STROKE.setColor(strokeCol);
        float halfB = borderW * 0.5f;
        TMP.set(l + halfB, t + halfB, r - halfB, b - halfB);
        if (cardR > 0f) c.drawRoundRect(TMP, cardR, cardR, P_STROKE);
        else c.drawRect(TMP, P_STROKE);

        // Subtle favorite indicator star on top-right corner of pinned submenu items
        if (pinned && kind != KIND_ROOT_CAT) {
            TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_STAR_FILLED,
                    r - dp * 8.5f, t + dp * 8.5f, dp * 8.0f, accent, dp);
        }

        float padH = dp * 10.0f;
        float cy = (t + b) * 0.5f;
        float cardW = r - l;
        int iconId = avail ? (idx < sIconId.length ? sIconId[idx] : TrainerVectorIcons.resolveIconForItem(item, subId)) : TrainerVectorIcons.ICON_LOCK;

        // Dispatch specialized card body renderer using cached pre-wrapped lines (ZERO per-frame allocs!)
        switch (kind) {
            case KIND_ROOT_CAT:
                drawNavOrRootCard(c, idx, iconId, l, t, r, b, padH, cy, true, avail, selected, pressed, activeSub, accent, textPri, textMuted, dp);
                break;
            case KIND_NAV:
                drawNavOrRootCard(c, idx, iconId, l, t, r, b, padH, cy, false, avail, selected, pressed, activeSub, accent, textPri, textMuted, dp);
                break;
            case KIND_TOGGLE:
                drawToggleCard(c, idx, item, iconId, l, t, r, b, padH, cy, selected, pressed, avail, th, accent, textPri, textMuted, light, dp);
                break;
            case KIND_SLIDER:
                drawSliderCard(c, idx, item, iconId, l, t, r, b, padH, selected, pressed, avail, th, accent, textPri, textMuted, dp);
                break;
            case KIND_ACTION:
                drawActionCard(c, idx, item, iconId, l, t, r, b, padH, cy, selected, pressed, activeTheme, avail, th, accent, textPri, textMuted, isId, dp);
                break;
            case KIND_OPTION:
                drawOptionCard(c, idx, item, iconId, l, t, r, b, padH, cy, span, selected, pressed, activeOpt, avail, th, accent, textPri, textMuted, isId, dp);
                break;
            case KIND_COLOR:
                drawColorCard(c, idx, item, l, t, r, b, padH, cy, textPri, textMuted, dp);
                break;
            case KIND_TEXT:
                drawTextCard(c, idx, item, iconId, l, t, r, b, padH, cy, selected, pressed, avail, th, accent, textPri, textMuted, dp);
                break;
            case KIND_SEARCH_ROW:
                drawSearchCard(c, idx, item, iconId, l, t, r, b, padH, cy, selected, pressed, activeSearchItem, avail, th, accent, textPri, textMuted, isId, dp);
                break;
            case KIND_INFO:
            default:
                drawInfoCard(c, idx, item, iconId, l, t, r, b, padH, cy, cardW, selected, pressed, avail, accent, textPri, textMuted, dp);
                break;
        }
    }

    private static void drawNavOrRootCard(
            Canvas c, int idx, int iconId,
            float l, float t, float r, float b, float padH, float cy,
            boolean isRoot, boolean avail, boolean selected, boolean pressed, boolean hasActiveChild,
            int accent, int textPri, int textMuted, float dp) {
        float iconSlot = dp * (isRoot ? 30f : 26f);
        float iconSz = dp * (isRoot ? 22f : 20f);
        float iconCx = l + padH + iconSlot * 0.42f;

        boolean lit = selected || pressed || hasActiveChild;
        int iconCol = resolveCardIconColor(avail, lit, accent, textPri, textMuted);
        TrainerVectorIcons.drawIcon(c, iconId, iconCx, cy, iconSz, iconCol, dp);

        // Right chevron
        float chevX = r - padH - dp * 3f;
        TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_CHEVRON_RIGHT,
                chevX, cy, dp * 11f, (avail && lit) ? accent : textMuted, dp);

        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    private static void drawToggleCard(
            Canvas c, int idx, e.d item, int iconId,
            float l, float t, float r, float b, float padH, float cy,
            boolean selected, boolean pressed, boolean avail, g.a th, int accent, int textPri, int textMuted,
            boolean light, float dp) {
        float cardW = r - l;
        float togW = Math.min(dp * 42f, cardW * 0.27f);
        float togH = Math.max(dp * 20f, Math.min(dp * TrainerDesignTokens.TOGGLE_HEIGHT_DP, togW * 0.56f));
        float togR = r - padH;
        float togL = togR - togW;
        float togT = cy - togH * 0.5f;
        float togRad = togH * 0.5f;

        boolean checked = item.r;
        int onCol = (th != null && th.o != 0) ? th.o : accent;
        int offCol = (th != null && th.p != 0) ? th.p : TrainerDesignTokens.PRESETS[0].toggleOff;

        TMP2.set(togL, togT, togR, togT + togH);
        P_FILL.setColor(checked ? onCol : offCol);
        c.drawRoundRect(TMP2, togRad, togRad, P_FILL);

        float inset = Math.max(dp * 2.2f, togH * 0.12f);
        float knobR = togRad - inset;
        float knobX = checked ? (togR - inset - knobR) : (togL + inset + knobR);
        P_FILL.setColor(TrainerDesignTokens.resolveToggleKnobColor(checked ? onCol : offCol, checked, light));
        c.drawCircle(knobX, cy, knobR, P_FILL);

        // Left icon: lights up in theme accent ONLY when feature is ON or currently pointed/pressed
        float iconSlot = dp * 24f;
        float iconCx = l + padH + iconSlot * 0.40f;
        int iconCol = resolveCardIconColor(avail, checked || selected || pressed, accent, textPri, textMuted);
        TrainerVectorIcons.drawIcon(c, iconId, iconCx, cy, dp * 19f, iconCol, dp);

        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    private static void drawSliderCard(
            Canvas c, int idx, e.d item, int iconId,
            float l, float t, float r, float b, float padH,
            boolean selected, boolean pressed, boolean avail, g.a th, int accent, int textPri, int textMuted, float dp) {
        // Top band: Icon + multi-line wrapped Title & Subtitle centered above the slider track
        float topBandH = Math.max(dp * 28f, sTopBlockH[idx]);
        float topCy = t + topBandH * 0.52f;
        float iconSlot = dp * 24f;
        float iconCx = l + padH + iconSlot * 0.40f;
        int iconCol = resolveCardIconColor(avail, selected || pressed, accent, textPri, textMuted);
        TrainerVectorIcons.drawIcon(c, iconId, iconCx, topCy, dp * 19f, iconCol, dp);

        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, topCy, textPri, textMuted, dp);

        // Bottom band: Interactive Slider Track + Accent Fill + Crisp Thumb + Numeric Value
        float slCy = b - dp * 16.5f;
        String valStr = formatNumericValue(item);
        TP_BADGE.setTypeface(medFont());
        TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
        TP_BADGE.setTextAlign(Paint.Align.RIGHT);
        TP_BADGE.setColor(avail ? textPri : textMuted);
        float valW = Math.min(dp * 48f, TP_BADGE.measureText(valStr) + dp * 4f);
        float valRight = r - padH;
        c.drawText(valStr, valRight, slCy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);

        float trackL = l + padH + dp * 2f;
        float trackR = valRight - valW - dp * 6f;
        if (trackR > trackL + dp * 24f) {
            float trackH = Math.max(dp * TrainerDesignTokens.SLIDER_TRACK_HEIGHT_DP, 3.5f);
            float trackRad = trackH * 0.5f;
            float norm = normalizedSliderValue(item);
            float thumbX = trackL + norm * (trackR - trackL);

            int trackBg = (th != null && th.p != 0) ? th.p : TrainerDesignTokens.PRESETS[0].toggleOff;
            TMP2.set(trackL, slCy - trackRad, trackR, slCy + trackRad);
            P_FILL.setColor(trackBg);
            c.drawRoundRect(TMP2, trackRad, trackRad, P_FILL);

            if (thumbX > trackL + 1f) {
                TMP2.set(trackL, slCy - trackRad, thumbX, slCy + trackRad);
                P_FILL.setColor(avail ? accent : textMuted);
                c.drawRoundRect(TMP2, trackRad, trackRad, P_FILL);
            }

            float thumbR = dp * (TrainerDesignTokens.SLIDER_THUMB_DIAM_DP * 0.5f);
            P_FILL.setColor(0xFFFFFFFF);
            c.drawCircle(thumbX, slCy, thumbR, P_FILL);
            P_STROKE.setStrokeWidth(Math.max(1f, dp * 1.1f));
            P_STROKE.setColor(TrainerDesignTokens.withAlpha(accent, 0xCC));
            c.drawCircle(thumbX, slCy, thumbR, P_STROKE);
        }
    }

    private static void drawActionCard(
            Canvas c, int idx, e.d item, int iconId,
            float l, float t, float r, float b, float padH, float cy,
            boolean selected, boolean pressed, boolean activeTheme, boolean avail, g.a th,
            int accent, int textPri, int textMuted, boolean isId, float dp) {
        float cardW = r - l;
        boolean exitCard = isExitGameItem(item);
        int dangerAcc = (th != null && th.i()) ? 0xFFD32F2F : 0xFFEF5350;
        float pillH = dp * TrainerDesignTokens.RUN_PILL_HEIGHT_DP;
        float pillW = exitCard
                ? Math.min(dp * 66f, Math.max(dp * 56f, cardW * 0.28f))
                : Math.min(dp * 54f, Math.max(dp * 48f, cardW * 0.30f));
        float pillR = r - padH;
        float pillL = pillR - pillW;
        float pillT = cy - pillH * 0.5f;
        float pillRad = dp * 8f;

        TMP2.set(pillL, pillT, pillR, pillT + pillH);
        if (exitCard) {
            P_FILL.setColor(TrainerDesignTokens.withAlpha(dangerAcc, pressed ? 0x46 : 0x22));
            c.drawRoundRect(TMP2, pillRad, pillRad, P_FILL);
            P_STROKE.setStrokeWidth(Math.max(1f, dp * 1.1f));
            P_STROKE.setColor(TrainerDesignTokens.withAlpha(dangerAcc, pressed ? 0xEB : 0x7A));
            c.drawRoundRect(TMP2, pillRad, pillRad, P_STROKE);

            TP_BADGE.setTypeface(boldFont());
            TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
            TP_BADGE.setTextAlign(Paint.Align.CENTER);
            TP_BADGE.setColor(dangerAcc);
            c.drawText(D4TLocale.pick("EXIT", "KELUAR"), TMP2.centerX(), cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);
        } else if (activeTheme) {
            P_FILL.setColor(accent);
            c.drawRoundRect(TMP2, pillRad, pillRad, P_FILL);
            int chkCol = (TrainerDesignTokens.colorLuma(accent) > 145) ? 0xFF0A121C : 0xFFFFFFFF;
            TP_BADGE.setTypeface(boldFont());
            TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
            TP_BADGE.setTextAlign(Paint.Align.CENTER);
            TP_BADGE.setColor(chkCol);
            c.drawText(D4TLocale.pick("ON", "AKTIF"), TMP2.centerX(), cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);
        } else {
            boolean lightBg = (th != null && th.i());
            P_FILL.setColor(avail ? TrainerDesignTokens.resolveRunPillFill(th, pressed) : (lightBg ? 0x180F172A : 0x22FFFFFF));
            c.drawRoundRect(TMP2, pillRad, pillRad, P_FILL);
            P_STROKE.setStrokeWidth(Math.max(1f, dp * 1.1f));
            P_STROKE.setColor(avail ? TrainerDesignTokens.resolveRunPillStroke(th, pressed) : TrainerDesignTokens.withAlpha(textMuted, 0x60));
            c.drawRoundRect(TMP2, pillRad, pillRad, P_STROKE);

            int runFg = avail ? TrainerDesignTokens.resolveRunPillText(th) : textMuted;
            float playSz = dp * 8.5f;
            float playCx = pillL + dp * 11.5f;
            TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_PLAY, playCx, cy, playSz, runFg, dp);

            TP_BADGE.setTypeface(boldFont());
            TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
            TP_BADGE.setTextAlign(Paint.Align.LEFT);
            TP_BADGE.setColor(runFg);
            c.drawText(D4TLocale.pick("RUN", "RUN"), playCx + dp * 6.0f, cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);
        }

        // Left icon (or live theme color swatch for theme_preset_*)
        float iconSlot = dp * 24f;
        float iconCx = l + padH + iconSlot * 0.42f;
        int presetSwatch = themeSwatchColorFor(item);
        if (presetSwatch != 0) {
            boolean lightBg = (th != null && th.i());
            float swR = dp * 9.5f;
            P_FILL.setColor(presetSwatch);
            c.drawCircle(iconCx, cy, swR, P_FILL);
            P_STROKE.setStrokeWidth(Math.max(1.2f, dp * 1.2f));
            int swRing = lightBg
                    ? (activeTheme ? 0xFF0F172A : 0x660F172A)
                    : (activeTheme ? 0xFFFFFFFF : TrainerDesignTokens.withAlpha(0xFFFFFFFF, 0x66));
            P_STROKE.setColor(swRing);
            c.drawCircle(iconCx, cy, swR, P_STROKE);
        } else {
            int iconAcc = exitCard ? dangerAcc : accent;
            int iconCol = resolveCardIconColor(avail, activeTheme || selected || pressed, iconAcc, textPri, textMuted);
            TrainerVectorIcons.drawIcon(c, iconId, iconCx, cy, dp * 19f, iconCol, dp);
        }

        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    private static void drawOptionCard(
            Canvas c, int idx, e.d item, int iconId,
            float l, float t, float r, float b, float padH, float cy, int span,
            boolean selected, boolean pressed, boolean activeOpt, boolean avail, g.a th,
            int accent, int textPri, int textMuted, boolean isId, float dp) {
        String val = currentOptionLabel(item, isId);
        boolean lit = activeOpt || selected || pressed;
        int iconCol = resolveCardIconColor(avail, lit, accent, textPri, textMuted);
        if (span == 2) {
            float iconSlot = dp * 26f;
            float iconCx = l + padH + iconSlot * 0.40f;
            TrainerVectorIcons.drawIcon(c, iconId, iconCx, cy, dp * 19f, iconCol, dp);

            float ctrlW = Math.min((r - l) * 0.46f, dp * 164f);
            float ctrlH = dp * 30f;
            float ctrlR = r - padH;
            float ctrlL = ctrlR - ctrlW;
            drawOptionCapsule(c, ctrlL, cy - ctrlH * 0.5f, ctrlR, cy + ctrlH * 0.5f, val, lit, pressed, avail, th, accent, textPri, textMuted, dp);

            float textL = l + padH + iconSlot + dp * 4f;
            drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
        } else {
            // Stacked 2-col card: wrapped title + subtitle top, ‹ Value › capsule anchored bottom
            float topBandH = Math.max(dp * 26f, sTopBlockH[idx]);
            float topCy = t + topBandH * 0.52f;
            float iconSlot = dp * 22f;
            TrainerVectorIcons.drawIcon(c, iconId, l + padH + iconSlot * 0.40f, topCy, dp * 17f, iconCol, dp);
            float textL = l + padH + iconSlot + dp * 4f;
            drawWrappedTitleAndSub(c, idx, textL, topCy, textPri, textMuted, dp);

            float ctrlB = b - dp * 8f;
            float ctrlT = ctrlB - dp * 28f;
            drawOptionCapsule(c, l + padH, ctrlT, r - padH, ctrlB, val, lit, pressed, avail, th, accent, textPri, textMuted, dp);
        }
    }

    private static void drawOptionCapsule(
            Canvas c, float l, float t, float r, float b, String val,
            boolean lit, boolean pressed, boolean avail, g.a th, int accent, int textPri, int textMuted, float dp) {
        float rad = dp * 8f;
        float cy = (t + b) * 0.5f;
        TMP2.set(l, t, r, b);
        P_FILL.setColor(TrainerDesignTokens.resolveControlSurface(th));
        c.drawRoundRect(TMP2, rad, rad, P_FILL);
        P_STROKE.setStrokeWidth(Math.max(1f, dp * 0.9f));
        P_STROKE.setColor(pressed ? TrainerDesignTokens.withAlpha(accent, 0xCC) : TrainerDesignTokens.resolveCardBorder(th, false));
        c.drawRoundRect(TMP2, rad, rad, P_STROKE);

        float arrowPad = dp * 13f;
        int arrowCol = (avail && lit) ? accent : textMuted;
        TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_CHEVRON_LEFT, l + arrowPad, cy, dp * 9.5f, arrowCol, dp);
        TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_CHEVRON_RIGHT, r - arrowPad, cy, dp * 9.5f, arrowCol, dp);

        TP_BADGE.setTypeface(medFont());
        TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
        TP_BADGE.setTextAlign(Paint.Align.CENTER);
        TP_BADGE.setColor(avail ? textPri : textMuted);
        float maxW = Math.max(dp * 20f, (r - l) - arrowPad * 2.4f);
        TrainerUiStyle.drawAutoFitText(c, val, TP_BADGE, (l + r) * 0.5f,
                cy - PerfRuntime.getFontCenterOffset(TP_BADGE), maxW, CHAR_BUF, W_BUF);
    }

    private static void drawColorCard(
            Canvas c, int idx, e.d item, float l, float t, float r, float b, float padH, float cy,
            int textPri, int textMuted, float dp) {
        float swSz = dp * 24f;
        float swL = l + padH;
        TMP2.set(swL, cy - swSz * 0.5f, swL + swSz, cy + swSz * 0.5f);
        P_FILL.setColor(item.v);
        c.drawRoundRect(TMP2, dp * 6f, dp * 6f, P_FILL);
        P_STROKE.setStrokeWidth(Math.max(1f, dp * 1.0f));
        P_STROKE.setColor(TrainerDesignTokens.colorLuma(textPri) < 128 ? 0x440F172A : 0x55FFFFFF);
        c.drawRoundRect(TMP2, dp * 6f, dp * 6f, P_STROKE);

        HEX_BUF[0] = '#';
        for (int hi = 0; hi < 8; hi++) HEX_BUF[1 + hi] = HEX_DIGITS[(item.v >>> (28 - hi * 4)) & 0xF];
        TP_BADGE.setTypeface(medFont());
        TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
        TP_BADGE.setTextAlign(Paint.Align.RIGHT);
        TP_BADGE.setColor(textMuted);
        c.drawText(HEX_BUF, 0, 9, r - padH, cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);

        float textL = swL + swSz + dp * 10f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    private static void drawTextCard(
            Canvas c, int idx, e.d item, int iconId, float l, float t, float r, float b, float padH, float cy,
            boolean selected, boolean pressed, boolean avail, g.a th, int accent, int textPri, int textMuted, float dp) {
        float iconSlot = dp * 26f;
        int iconCol = resolveCardIconColor(avail, selected || pressed, accent, textPri, textMuted);
        TrainerVectorIcons.drawIcon(c, iconId, l + padH + iconSlot * 0.40f, cy, dp * 19f, iconCol, dp);

        String val = (item.u != null && !item.u.isEmpty()) ? item.u : D4TLocale.trExact("Tap to edit");
        TP_BADGE.setTypeface(medFont());
        TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
        float pillW = Math.min((r - l) * 0.42f, Math.max(dp * 66f, TP_BADGE.measureText(val) + dp * 18f));
        float pillH = dp * 28f;
        float pillR = r - padH;
        float pillL = pillR - pillW;
        TMP2.set(pillL, cy - pillH * 0.5f, pillR, cy + pillH * 0.5f);
        P_FILL.setColor(TrainerDesignTokens.resolveControlSurface(th));
        c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_FILL);
        P_STROKE.setStrokeWidth(Math.max(1f, dp * 0.9f));
        P_STROKE.setColor(TrainerDesignTokens.resolveCardBorder(th, false));
        c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_STROKE);
        TP_BADGE.setTextAlign(Paint.Align.CENTER);
        TP_BADGE.setColor((item.u != null && !item.u.isEmpty()) ? textPri : textMuted);
        TrainerUiStyle.drawAutoFitText(c, val, TP_BADGE, TMP2.centerX(),
                cy - PerfRuntime.getFontCenterOffset(TP_BADGE), pillW - dp * 10f, CHAR_BUF, W_BUF);

        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    private static void drawInfoCard(
            Canvas c, int idx, e.d item, int iconId, float l, float t, float r, float b, float padH, float cy,
            float cardW, boolean selected, boolean pressed, boolean avail, int accent, int textPri, int textMuted, float dp) {
        String rightVal = (item.w != null) ? item.w : "";
        if (!rightVal.isEmpty()) {
            TP_BADGE.setTypeface(medFont());
            TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
            TP_BADGE.setTextAlign(Paint.Align.RIGHT);
            TP_BADGE.setColor(accent);
            float maxValW = cardW * 0.44f;
            TrainerUiStyle.drawAutoFitText(c, rightVal, TP_BADGE, r - padH,
                    cy - PerfRuntime.getFontCenterOffset(TP_BADGE), maxValW, CHAR_BUF, W_BUF);
        }

        float iconSlot = dp * 24f;
        int iconCol = (avail && (selected || pressed)) ? accent : textMuted;
        TrainerVectorIcons.drawIcon(c, iconId, l + padH + iconSlot * 0.40f, cy, dp * 17f, iconCol, dp);
        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    /**
     * Global Search result card: Wrapped Feature name + Origin Category breadcrumb + live ON/OFF badge or action pill!
     */
    private static void drawSearchCard(
            Canvas c, int idx, e.d item, int iconId,
            float l, float t, float r, float b, float padH, float cy,
            boolean selected, boolean pressed, boolean activeSearchItem, boolean avail, g.a th,
            int accent, int textPri, int textMuted, boolean isId, float dp) {
        float iconSlot = dp * 26f;
        boolean exitCard = isExitGameItem(item);
        int dangerAcc = (th != null && th.i()) ? 0xFFD32F2F : 0xFFEF5350;
        boolean lit = activeSearchItem || selected || pressed;
        int iconCol = resolveCardIconColor(avail, lit, exitCard ? dangerAcc : accent, textPri, textMuted);
        TrainerVectorIcons.drawIcon(c, iconId, l + padH + iconSlot * 0.40f, cy, dp * 19f, iconCol, dp);

        float rightLimit = r - padH;
        if (!avail) {
            TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_LOCK,
                    rightLimit - dp * 8f, cy, dp * 15f, textMuted, dp);
        } else if (item.f == 2) {
            boolean on = item.r;
            String badge = on ? "ON" : "OFF";
            float bw = dp * 42f;
            float bh = dp * 24f;
            float bl = rightLimit - bw;
            TMP2.set(bl, cy - bh * 0.5f, rightLimit, cy + bh * 0.5f);
            int bgCol = on ? ((th != null && th.o != 0) ? th.o : accent)
                           : ((th != null && th.p != 0) ? th.p : TrainerDesignTokens.PRESETS[0].toggleOff);
            P_FILL.setColor(bgCol);
            c.drawRoundRect(TMP2, bh * 0.5f, bh * 0.5f, P_FILL);
            int fgCol = on
                    ? ((TrainerDesignTokens.colorLuma(bgCol) > 155) ? 0xFF0A121C : 0xFFFFFFFF)
                    : textMuted;
            TP_BADGE.setTypeface(boldFont());
            TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
            TP_BADGE.setTextAlign(Paint.Align.CENTER);
            TP_BADGE.setColor(fgCol);
            c.drawText(badge, TMP2.centerX(), cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);
        } else if (item.f == 1) {
            TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_CHEVRON_RIGHT,
                    rightLimit - dp * 4f, cy, dp * 11f, lit ? accent : textMuted, dp);
        } else if (item.f == 3 || item.f == 9) {
            float bw = exitCard ? dp * 60f : dp * 54f;
            float bh = dp * 26f;
            float bl = rightLimit - bw;
            TMP2.set(bl, cy - bh * 0.5f, rightLimit, cy + bh * 0.5f);
            if (exitCard) {
                P_FILL.setColor(TrainerDesignTokens.withAlpha(dangerAcc, pressed ? 0x46 : 0x22));
                c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_FILL);
                P_STROKE.setStrokeWidth(Math.max(1f, dp * 1.0f));
                P_STROKE.setColor(TrainerDesignTokens.withAlpha(dangerAcc, pressed ? 0xEB : 0x7A));
                c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_STROKE);
                TP_BADGE.setTypeface(boldFont());
                TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
                TP_BADGE.setTextAlign(Paint.Align.CENTER);
                TP_BADGE.setColor(dangerAcc);
                c.drawText(D4TLocale.pick("EXIT", "KELUAR"), TMP2.centerX(), cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);
            } else {
                P_FILL.setColor(TrainerDesignTokens.resolveRunPillFill(th, pressed));
                c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_FILL);
                P_STROKE.setStrokeWidth(Math.max(1f, dp * 1.0f));
                P_STROKE.setColor(TrainerDesignTokens.resolveRunPillStroke(th, pressed));
                c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_STROKE);
                int runFg = TrainerDesignTokens.resolveRunPillText(th);
                TrainerVectorIcons.drawIcon(c, TrainerVectorIcons.ICON_PLAY, bl + dp * 11.5f, cy, dp * 8.5f, runFg, dp);
                TP_BADGE.setTypeface(boldFont());
                TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
                TP_BADGE.setTextAlign(Paint.Align.LEFT);
                TP_BADGE.setColor(runFg);
                c.drawText(D4TLocale.pick("RUN", "RUN"), bl + dp * 17.5f, cy - PerfRuntime.getFontCenterOffset(TP_BADGE), TP_BADGE);
            }
        } else if (item.f == 4 || item.f == 5 || item.f == 6) {
            String val = (item.f == 5) ? currentOptionLabel(item, isId) : formatNumericValue(item);
            TP_BADGE.setTypeface(medFont());
            TP_BADGE.setTextSize(dp * TrainerDesignTokens.FONT_CONTROL_DP);
            float bw = Math.min((r - l) * 0.34f, Math.max(dp * 44f, TP_BADGE.measureText(val) + dp * 16f));
            float bh = dp * 24f;
            float bl = rightLimit - bw;
            TMP2.set(bl, cy - bh * 0.5f, rightLimit, cy + bh * 0.5f);
            P_FILL.setColor(TrainerDesignTokens.resolveControlSurface(th));
            c.drawRoundRect(TMP2, dp * 7f, dp * 7f, P_FILL);
            TP_BADGE.setTextAlign(Paint.Align.CENTER);
            TP_BADGE.setColor(accent);
            TrainerUiStyle.drawAutoFitText(c, val, TP_BADGE, TMP2.centerX(),
                    cy - PerfRuntime.getFontCenterOffset(TP_BADGE), bw - dp * 8f, CHAR_BUF, W_BUF);
        }

        float textL = l + padH + iconSlot + dp * 4f;
        drawWrappedTitleAndSub(c, idx, textL, cy, textPri, textMuted, dp);
    }

    /**
     * Draws pre-wrapped multi-line title & subtitle at uniform FONT_CARD_TITLE_DP / FONT_CARD_SUB_DP.
     * Vertically centered around {@code cy} with ZERO per-frame allocations and ZERO ellipsis clipping!
     */
    private static void drawWrappedTitleAndSub(
            Canvas c, int idx, float x, float cy, int titleCol, int subCol, float dp) {
        String[] tLines = sTitleLines[idx];
        String[] sLines = sSubLines[idx];
        int tCount = (tLines != null) ? tLines.length : 0;
        int sCountLines = (sLines != null) ? sLines.length : 0;
        if (tCount == 0 && sCountLines == 0) return;

        float subGap = dp * 3.0f;
        float totalH = sTextBlockH[idx];
        float curTop = cy - totalH * 0.5f;

        if (tCount > 0) {
            TP_TITLE.setTypeface(boldFont());
            TP_TITLE.setTextSize(dp * TrainerDesignTokens.FONT_CARD_TITLE_DP);
            TP_TITLE.setTextAlign(Paint.Align.LEFT);
            TP_TITLE.setColor(titleCol);
            float centerOff = PerfRuntime.getFontCenterOffset(TP_TITLE);
            for (int i = 0; i < tCount; i++) {
                float lineCy = curTop + (i + 0.5f) * sTitleLineH;
                c.drawText(tLines[i], x, lineCy - centerOff, TP_TITLE);
            }
            curTop += tCount * sTitleLineH;
        }

        if (sCountLines > 0) {
            if (tCount > 0) curTop += subGap;
            TP_SUB.setTypeface(regFont());
            TP_SUB.setTextSize(dp * TrainerDesignTokens.FONT_CARD_SUB_DP);
            TP_SUB.setTextAlign(Paint.Align.LEFT);
            TP_SUB.setColor(subCol);
            float centerOff = PerfRuntime.getFontCenterOffset(TP_SUB);
            for (int i = 0; i < sCountLines; i++) {
                float lineCy = curTop + (i + 0.5f) * sSubLineH;
                c.drawText(sLines[i], x, lineCy - centerOff, TP_SUB);
            }
        }
    }

    private static void drawEmptyState(c.o view, Canvas c, int w, int h, g.a th, float dp) {
        c.v host = hostOf(view);
        int accent = (th != null && th.n != 0) ? th.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int textPri = (th != null && th.i != 0) ? th.i : TrainerDesignTokens.PRESETS[0].textPrimary;
        int textMuted = (th != null && th.j != 0) ? th.j : TrainerDesignTokens.PRESETS[0].textMuted;
        float cx = w * 0.5f;
        float cy = h * 0.44f;

        int ico = TrainerVectorIcons.ICON_INFO_CIRCLE;
        if (isSearchMode(host)) ico = TrainerVectorIcons.ICON_SEARCH;
        else if (host != null && "__favourites__".equals(host.h)) ico = TrainerVectorIcons.ICON_STAR;
        else if (host != null && "__active__".equals(host.h)) ico = TrainerVectorIcons.ICON_CHECK_CIRCLE;
        else if (host != null && "__recents__".equals(host.h)) ico = TrainerVectorIcons.ICON_CLOCK;

        float badgeR = dp * 22f;
        P_FILL.setColor(TrainerDesignTokens.withAlpha(accent, 0x1E));
        c.drawCircle(cx, cy - dp * 14f, badgeR, P_FILL);
        TrainerVectorIcons.drawIcon(c, ico, cx, cy - dp * 14f, dp * 22f, accent, dp);

        String msg = (view.H != null && !view.H.isEmpty())
                ? D4TLocale.trExact(view.H)
                : D4TLocale.trExact("No options available");
        TP_TITLE.setTypeface(medFont());
        TP_TITLE.setTextSize(dp * TrainerDesignTokens.FONT_CARD_TITLE_DP);
        TP_TITLE.setTextAlign(Paint.Align.CENTER);
        TP_TITLE.setColor(textPri);
        float maxW = Math.max(dp * 80f, w - dp * 32f);
        TrainerUiStyle.drawAutoFitText(c, msg, TP_TITLE, cx, cy + dp * 22f, maxW, CHAR_BUF, W_BUF);

        if (isSearchMode(host)) {
            String hint = D4TLocale.pick("Try another keyword (e.g. god, nitro, weapon)", "Coba kata kunci lain (mis. god, nitro, weapon)");
            TP_SUB.setTypeface(regFont());
            TP_SUB.setTextSize(dp * TrainerDesignTokens.FONT_CARD_SUB_DP);
            TP_SUB.setTextAlign(Paint.Align.CENTER);
            TP_SUB.setColor(textMuted);
            TrainerUiStyle.drawAutoFitText(c, hint, TP_SUB, cx, cy + dp * 42f, maxW, CHAR_BUF, W_BUF);
        }
    }

    // -------------------------------------------------------------------------
    // Touch, Slider Drag, Tap, Long-Press Favorite, and Momentum Scroll
    // -------------------------------------------------------------------------

    public static boolean onTouchEvent(final c.o view, MotionEvent ev) {
        if (view == null || ev == null || view.D == null) return false;
        if (view.F == null || view.F.isEmpty()) return true;

        int w = view.getWidth();
        ensureLayout(view, w > 0 ? w : view.D.d);

        if (sVelocity == null) sVelocity = VelocityTracker.obtain();
        sVelocity.addMovement(ev);

        float x = ev.getX();
        float y = ev.getY();
        int action = ev.getActionMasked();
        float dp = dpScale(view.D, view);

        switch (action) {
            case MotionEvent.ACTION_DOWN: {
                if (view.z != null) view.z.forceFinished(true);
                sDownX = x;
                sDownY = y;
                sLastY = y;
                sTouchMode = TOUCH_IDLE;
                sLongPressFired = false;
                sLastSliderIpcMs = 0L;
                sLastSliderIpcVal = Double.NaN;
                sLastClassAMs = 0L;
                sClassAPending = null;
                sLastFooterIdx = -1;

                int idx = hitTestCard(x, y + view.L);
                sDownIdx = idx;
                view.J = idx;
                sDownZone = hitTestCardZone(view, idx, x, y + view.L, dp);
                view.K = sDownZone;

                if (idx >= 0 && idx < sCount) {
                    e.h row = (e.h) view.F.get(idx);
                    if (row != null && row.a != null && row.a.f != 11) {
                        view.r(idx, false);
                        // Immediate slider scrub if touching directly on the slider track!
                        if (sDownZone == ZONE_SLIDER_TRACK && row.b) {
                            sTouchMode = TOUCH_SLIDER_DRAG;
                            applySliderFromTouch(view, idx, row, x, dp, false);
                        } else if (sKind[idx] != KIND_ROOT_CAT && !isExitGameItem(row.a) && c.o.m(row.a)) {
                            scheduleLongPressFavorite(view, idx);
                        }
                    }
                }
                view.invalidate();
                return true;
            }

            case MotionEvent.ACTION_MOVE: {
                float dx = x - sDownX;
                float dy = y - sDownY;
                float slop = Math.max(dp * 6f, (float) view.A);

                if (sTouchMode == TOUCH_IDLE) {
                    if (Math.abs(dy) > slop && Math.abs(dy) >= Math.abs(dx)) {
                        cancelLongPress(view);
                        sTouchMode = TOUCH_SCROLL_V;
                        view.J = -1;
                    } else if (Math.abs(dx) > slop && sDownIdx >= 0 && sDownIdx < sCount
                            && sKind[sDownIdx] == KIND_SLIDER) {
                        e.h row = (e.h) view.F.get(sDownIdx);
                        if (row != null && row.b) {
                            cancelLongPress(view);
                            sTouchMode = TOUCH_SLIDER_DRAG;
                            view.J = -1;
                        }
                    } else if (Math.abs(dx) > slop || Math.abs(dy) > slop) {
                        cancelLongPress(view);
                    }
                }

                if (sTouchMode == TOUCH_SCROLL_V) {
                    int deltaY = Math.round(sLastY - y);
                    sLastY -= deltaY;
                    view.L += deltaY;
                    clampScroll(view);
                    view.invalidate();
                    return true;
                }

                if (sTouchMode == TOUCH_SLIDER_DRAG && sDownIdx >= 0 && sDownIdx < sCount) {
                    e.h row = (e.h) view.F.get(sDownIdx);
                    if (row != null && row.b) {
                        applySliderFromTouch(view, sDownIdx, row, x, dp, false);
                        view.invalidate();
                    }
                    return true;
                }
                return true;
            }

            case MotionEvent.ACTION_UP: {
                cancelLongPress(view);
                if (sTouchMode == TOUCH_SCROLL_V) {
                    if (sVelocity != null && view.z != null) {
                        sVelocity.computeCurrentVelocity(1000, (float) view.C);
                        int vy = Math.round(sVelocity.getYVelocity());
                        if (Math.abs(vy) >= view.B) {
                            int vpH = computeViewportHeight(view);
                            int maxScroll = Math.max(0, Math.round(sContentH) - vpH);
                            view.z.fling(0, view.L, 0, -vy, 0, 0, 0, maxScroll);
                            view.postInvalidateOnAnimation();
                        }
                    }
                } else if (sTouchMode == TOUCH_SLIDER_DRAG) {
                    if (sDownIdx >= 0 && sDownIdx < sCount) {
                        e.h row = (e.h) view.F.get(sDownIdx);
                        if (row != null && row.b) {
                            applySliderFromTouch(view, sDownIdx, row, x, dp, true);
                        }
                    }
                } else if (!sLongPressFired && sDownIdx >= 0 && sDownIdx < sCount) {
                    int upIdx = hitTestCard(x, y + view.L);
                    if (upIdx == sDownIdx) {
                        view.performClick();
                        handleCardTap(view, sDownIdx, sDownZone, x, dp);
                    }
                }
                resetTouchState(view);
                view.invalidate();
                return true;
            }

            case MotionEvent.ACTION_CANCEL: {
                cancelLongPress(view);
                resetTouchState(view);
                view.invalidate();
                return true;
            }

            default:
                return true;
        }
    }

    private static void resetTouchState(c.o view) {
        sTouchMode = TOUCH_IDLE;
        sDownIdx = -1;
        sDownZone = ZONE_BODY;
        sLongPressFired = false;
        if (view != null) {
            view.J = -1;
            view.K = 0;
        }
        if (sVelocity != null) {
            sVelocity.recycle();
            sVelocity = null;
        }
    }

    private static int hitTestCard(float x, float contentY) {
        for (int i = 0; i < sCount; i++) {
            if (contentY >= sT[i] && contentY <= sB[i] && x >= sL[i] && x <= sR[i]) {
                return i;
            }
        }
        return -1;
    }

    private static int hitTestCardZone(c.o view, int idx, float x, float contentY, float dp) {
        if (idx < 0 || idx >= sCount) return ZONE_BODY;
        int kind = sKind[idx];
        float l = sL[idx], t = sT[idx], r = sR[idx], b = sB[idx];
        if (kind == KIND_SLIDER) {
            float sliderSplitY = t + Math.max(dp * 28f, sTopBlockH[idx]);
            if (contentY >= sliderSplitY) {
                if (x >= r - dp * 52f) return ZONE_SLIDER_VAL;
                return ZONE_SLIDER_TRACK;
            }
            return ZONE_BODY;
        }
        if (kind == KIND_OPTION) {
            if (sSpan[idx] == 2) {
                float ctrlW = Math.min((r - l) * 0.46f, dp * 164f);
                float ctrlL = (r - dp * 10.0f) - ctrlW;
                if (x >= ctrlL) {
                    float rel = (x - ctrlL) / Math.max(1f, ctrlW);
                    if (rel < 0.30f) return ZONE_OPT_LEFT;
                    if (rel > 0.70f) return ZONE_OPT_RIGHT;
                    return ZONE_OPT_CENTER;
                }
            } else {
                float rel = (x - l) / Math.max(1f, r - l);
                if (rel < 0.32f) return ZONE_OPT_LEFT;
                if (rel > 0.68f) return ZONE_OPT_RIGHT;
                return ZONE_OPT_CENTER;
            }
        }
        return ZONE_BODY;
    }

    private static void handleCardTap(c.o view, int idx, int zone, float x, float dp) {
        c.v host = hostOf(view);
        if (host == null || idx < 0 || idx >= sCount) return;
        e.h row = (e.h) view.F.get(idx);
        if (row == null || row.a == null || row.a.f == 11) return;

        int kind = sKind[idx];
        if (kind == KIND_SLIDER && row.b) {
            if (zone == ZONE_SLIDER_TRACK) {
                applySliderFromTouch(view, idx, row, x, dp, true);
                return;
            }
            // Tap on numeric readout or top of slider opens exact keyboard numeric input modal
            host.o();
            host.m(row.a);
            return;
        }
        if (kind == KIND_OPTION && row.b) {
            if (zone == ZONE_OPT_LEFT) {
                host.c(-1, row);
            } else if (zone == ZONE_OPT_RIGHT) {
                host.c(1, row);
            } else {
                c.v.a(host, row);
            }
            onPostCardAction(host);
            return;
        }

        // Standard exact callback for Nav, Toggle, Action, Confirm, Text, Color, Info, Search!
        c.v.a(host, row);
        onPostCardAction(host);
    }

    private static void onPostCardAction(c.v host) {
        sActiveDirty = true;
        if (host != null && host.n != null && host.n.e != null && host.n.e.getVisibility() == View.VISIBLE) {
            TrainerUiStyle.styleCategoryChips(host.n);
        }
    }

    private static void applySliderFromTouch(c.o view, int idx, e.h row, float touchX, float dp, boolean isFinal) {
        if (view == null || row == null || row.a == null || idx < 0 || idx >= sCount) return;
        e.d item = row.a;
        float padH = dp * 10.5f;
        float trackL = sL[idx] + padH + dp * 2f;
        float trackR = sR[idx] - padH - dp * 46f;
        if (trackR <= trackL + dp * 12f) trackR = sR[idx] - padH;
        float norm = (touchX - trackL) / Math.max(1f, trackR - trackL);
        norm = Math.max(0f, Math.min(1f, norm));

        // Type 6 sliders use existing PerfRuntime.onSliderTouch (via c.t.c)
        if (item.f == 6 && view.E != null) {
            view.E.c(idx, row, norm);
            return;
        }

        // Type 4 numeric steppers / sliders: smooth live scrubbing!
        double min = item.l;
        double max = item.m;
        double step = item.n;
        double val = min + (max - min) * norm;
        if (step > 0.0) {
            val = min + Math.round((val - min) / step) * step;
        }
        val = Math.max(min, Math.min(max, val));

        c.v host = hostOf(view);
        if (host == null) return;

        if (item.g == e.j.b) {
            // Native Class B slider: update visual immediately, throttle native IPC during drag, always commit on UP
            boolean changed = Math.abs(val - item.s) > 1e-7;
            if (changed) {
                item.e(val, false);
                if (sLastFooterIdx != idx) { sLastFooterIdx = idx; host.y(idx, row); }
            }
            long now = SystemClock.uptimeMillis();
            boolean shouldDispatch = isFinal
                    ? (Double.isNaN(sLastSliderIpcVal) || Math.abs(val - sLastSliderIpcVal) > 1e-7)
                    : (changed && (now - sLastSliderIpcMs >= 45L));
            if (shouldDispatch && host.d != null) {
                sLastSliderIpcMs = now;
                sLastSliderIpcVal = val;
                final double sendVal = val;
                final int flags = host.n();
                host.d.c(item, 2, (int) Math.round(sendVal), (float) sendVal, "", flags);
            }
        } else {
            // Class A slider: visual instant, callback (relayout + prefs apply) throttled to 32ms, always committed on UP
            long nowA = SystemClock.uptimeMillis();
            if (Math.abs(val - item.s) > 1e-7) {
                item.e(val, false);
                if (sLastFooterIdx != idx) { sLastFooterIdx = idx; host.y(idx, row); }
                sClassAPending = item;
            }
            if (sClassAPending == item && (isFinal || nowA - sLastClassAMs >= 32L)) {
                sClassAPending = null;
                sLastClassAMs = nowA;
                if (item.z != null) item.z.b(item);
            }
        }
    }

    private static void scheduleLongPressFavorite(final c.o view, final int idx) {
        cancelLongPress(view);
        sLongPressRunnable = new Runnable() {
            @Override
            public void run() {
                if (sTouchMode != TOUCH_IDLE || sDownIdx != idx || view == null || view.F == null) return;
                if (idx < 0 || idx >= view.F.size()) return;
                e.h row = (e.h) view.F.get(idx);
                if (row == null || !row.b || row.a == null || !c.o.m(row.a)) return;
                sLongPressFired = true;
                toggleFavourite(view, row.a);
            }
        };
        view.postDelayed(sLongPressRunnable, 520L);
    }

    private static void toggleFavourite(c.o view, e.d item) {
        c.v host = hostOf(view);
        if (host == null || host.c == null || host.c.a == null || item == null || item.a == null) return;
        host.o();
        String csv = host.c.f("favourites_csv", "");
        List existing = f.a.k(csv);
        ArrayList<String> list = new ArrayList<>();
        if (existing != null) {
            for (int i = 0; i < existing.size(); i++) {
                Object o = existing.get(i);
                if (o instanceof String) list.add((String) o);
            }
        }
        boolean pinned;
        if (list.remove(item.a)) {
            pinned = false;
        } else {
            list.add(0, item.a);
            while (list.size() > 50) list.remove(list.size() - 1);
            pinned = true;
        }
        host.c.a.edit().putString("favourites_csv", f.a.j(list)).apply();
        if (view.G != null) {
            view.G.clear();
            view.G.addAll(list);
        }
        view.invalidate();
        if (pinned) {
            host.w(D4TLocale.trExact("Pinned to Favourites") + ": " + displayTitle(item, D4TLocale.isLocalized()));
        } else {
            host.w(D4TLocale.trExact("Removed from Favourites"));
        }
        if ("__favourites__".equals(host.h)) {
            host.q(false);
        }
    }

    // -------------------------------------------------------------------------
    // Helpers (Zero heavy allocs in steady state)
    // -------------------------------------------------------------------------

    private static String displayTitle(e.d item, boolean isId) {
        if (item == null || item.b == null) return "";
        return isId ? D4TLocale.trExact(item.b) : item.b;
    }

    private static String formatNumericValue(e.d item) {
        if (item == null) return "";
        String s = item.a();
        if (s != null && !s.isEmpty()) return s;
        return String.valueOf(Math.round(item.s));
    }

    private static float normalizedSliderValue(e.d item) {
        if (item == null) return 0f;
        double span = item.m - item.l;
        if (span <= 1e-9) return 0f;
        double n = (item.s - item.l) / span;
        return (float) Math.max(0.0, Math.min(1.0, n));
    }

    private static String currentOptionLabel(e.d item, boolean isId) {
        if (item == null || item.q == null || item.q.isEmpty()) return "";
        if (("ext_nos_pos".equals(item.a) && NitroSpeedoHud.isCustom(true)) ||
            ("veh_speedo_pos".equals(item.a) && NitroSpeedoHud.isCustom(false))) {
            return D4TLocale.trExact("Custom Position");
        }
        int idx = Math.max(0, Math.min(item.t, item.q.size() - 1));
        String raw = item.q.get(idx);
        if (raw == null) return "";
        return isId ? D4TLocale.trExact(raw) : raw;
    }

    private static boolean isActiveThemePreset(c.v host, e.d item) {
        if (host == null || host.c == null || item == null || item.a == null) return false;
        if (!item.a.startsWith("theme_preset_")) return false;
        g.a cur = host.c.g();
        return cur != null && cur.a != null && cur.a.equals(item.b);
    }

    private static int themeSwatchColorFor(e.d item) {
        if (item == null || item.a == null || !item.a.startsWith("theme_preset_")) return 0;
        try {
            int idx = Integer.parseInt(item.a.substring("theme_preset_".length()));
            if (idx >= 0 && idx < TrainerDesignTokens.PRESETS.length) {
                TrainerDesignTokens.ThemeSpec spec = TrainerDesignTokens.PRESETS[idx];
                if (TrainerDesignTokens.THEME_DARK.equals(spec.name)) return 0xFF181B20;
                if (TrainerDesignTokens.THEME_LIGHT.equals(spec.name)) return 0xFFF8FAFC;
                return spec.accentPrimary;
            }
        } catch (NumberFormatException ignored) {}
        return 0;
    }

    private static String shortSubtitleFor(e.d item, boolean isRoot, boolean isSearch, boolean isId) {
        if (item == null) return "";
        if (isRoot && item.a != null) {
            return TrainerUiStyle.rootCategorySubtitleForId(item.a, isId);
        }
        if (isSearch) {
            return formatOriginBreadcrumb(item.c, isId);
        }
        if (item.a != null && item.a.startsWith("theme_preset_")) {
            return D4TLocale.pick("Tap to apply theme", "Ketuk untuk terapkan tema");
        }
        String raw = item.h;
        if (raw == null || raw.isEmpty()) {
            return formatOriginBreadcrumb(item.c, isId);
        }
        String tr = isId ? D4TLocale.trExact(raw) : raw;
        int dot = tr.indexOf('.');
        if (dot > 8 && dot < 42) {
            return tr.substring(0, dot);
        }
        return tr;
    }

    private static String formatOriginBreadcrumb(String crumb, boolean isId) {
        if (crumb == null || crumb.isEmpty()) return "";
        String s = crumb;
        if (s.startsWith("Main > ")) {
            s = s.substring(7);
        }
        int lastSep = s.lastIndexOf(" > ");
        if (lastSep > 0) {
            s = s.substring(0, lastSep);
        }
        if ("main".equalsIgnoreCase(s)) {
            return D4TLocale.pick("Main Menu", "Menu Utama");
        }
        s = s.replace(" > ", " \u203A ");
        return isId ? D4TLocale.trExact(s) : s;
    }
}
