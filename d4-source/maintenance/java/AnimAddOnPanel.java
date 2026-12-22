package com.d4trainer.plus;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.InputType;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.d4trainer.perf.PerfRuntime;
import com.d4trainer.spawner.AddOnCarPanel;

import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Hybrid 2-Column Grid panel for "Animation Add-On" (anim_addons) and
 * "Manage Animation List" (anim_manage_list) — matching CarAddOnPanel & WeaponAddOnPanel:
 *   - Inline debounced (80ms) live search bar
 *   - Instant STOP, Playback Style (Loop / Upper Body / Play Once), Rescan & Manage controls
 *   - Recycled 12-card 2-column grid + < 1 / N > pagination (zero RAM/layout bloat)
 *   - Pure Canvas vector animation icons (zero bitmaps, zero allocations in onDraw)
 *   - Live in-game DOES_ANIM_DICT_EXIST mount verification + addon_anims_v1 persistence
 */
public final class AnimAddOnPanel {
    public static final String SUBMENU_ADDONS = "anim_addons";
    public static final String SUBMENU_MANAGE = "anim_manage_list";
    private static final String PREF_KEY      = "addon_anims_v1";
    private static final String PREF_MODE_KEY = "anim_play_mode";

    public static final int MODE_LOOP_FULL  = 0; // flag 1  (LOOP)
    public static final int MODE_LOOP_UPPER = 1; // flag 49 (LOOP | UPPERBODY | ALLOW_MOVEMENT)
    public static final int MODE_PLAY_ONCE  = 2; // flag 0  (ONCE)

    public static final String[] PLAYBACK_MODE_LABELS = {
        "Loop (Full Body)", "Upper Body (Walk)", "Play Once"
    };

    private static final int PAGE_SIZE = 12; // 6 rows x 2 columns
    private static final long SEARCH_DEBOUNCE_MS = 80L;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static WeakReference<EditText> sManageTitleEt = null;
    private static WeakReference<EditText> sManageDictEt  = null;
    private static WeakReference<EditText> sManageClipEt  = null;
    private static String sDraftTitle = "";
    private static String sDraftDict  = "";
    private static String sDraftClip  = "";

    private static volatile int sPlaybackMode = MODE_LOOP_FULL;
    private static volatile boolean sPlaybackModeLoaded = false;

    // Live in-game DOES_ANIM_DICT_EXIST cache (cleared on session disconnect / rescan)
    private static volatile String sLiveFilteredCsv = null;
    private static volatile Set<String> sLiveMountedDicts = null;
    private static volatile boolean sLiveFilterInFlight = false;

    private static AnimGridSession sActiveSession = null;

    // Reusable Canvas draw primitives (0 allocations inside onDraw)
    private static final Paint DRAW_FILL = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint DRAW_STROKE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path DRAW_PATH = new Path();
    private static final RectF DRAW_RECT = new RectF();

    static {
        DRAW_FILL.setStyle(Paint.Style.FILL);
        DRAW_STROKE.setStyle(Paint.Style.STROKE);
        DRAW_STROKE.setStrokeCap(Paint.Cap.ROUND);
        DRAW_STROKE.setStrokeJoin(Paint.Join.ROUND);
    }

    private AnimAddOnPanel() {}

    // -------------------------------------------------------------------------
    // Public Contract & Playback Mode Helpers
    // -------------------------------------------------------------------------

    public static boolean isCustomSubmenu(String submenuId) {
        return SUBMENU_ADDONS.equals(submenuId) || SUBMENU_MANAGE.equals(submenuId);
    }

    public static void resetLiveFilter() {
        sLiveFilteredCsv = null;
        sLiveMountedDicts = null;
        sLiveFilterInFlight = false;
    }

    public static int getPlaybackMode(f.a prefs) {
        if (!sPlaybackModeLoaded && prefs != null && prefs.a != null) {
            sPlaybackModeLoaded = true;
            try {
                int saved = prefs.a.getInt(PREF_MODE_KEY, MODE_LOOP_FULL);
                if (saved >= 0 && saved <= 2) sPlaybackMode = saved;
            } catch (Throwable ignored) {}
        }
        return sPlaybackMode;
    }

    public static void setPlaybackMode(f.a prefs, int mode) {
        int clamped = (mode < 0 || mode > 2) ? MODE_LOOP_FULL : mode;
        sPlaybackMode = clamped;
        sPlaybackModeLoaded = true;
        if (prefs != null && prefs.a != null) {
            try { prefs.a.edit().putInt(PREF_MODE_KEY, clamped).apply(); } catch (Throwable ignored) {}
        }
    }

    public static int getPlaybackFlags(f.a prefs) {
        int m = getPlaybackMode(prefs);
        if (m == MODE_LOOP_UPPER) return 49; // 1 (LOOP) | 16 (UPPERBODY) | 32 (ENABLE_PLAYER_CONTROL)
        if (m == MODE_PLAY_ONCE)  return 0;
        return 1; // LOOP
    }

    public static String shortModeChipLabel(int mode) {
        if (mode == MODE_LOOP_UPPER) return D4TLocale.pick("UPPER", "ATAS");
        if (mode == MODE_PLAY_ONCE)  return D4TLocale.pick("ONCE", "1X");
        return "LOOP";
    }

    public static void playAnim(final c.v host, final String dict, final String clip, final String displayName) {
        if (host == null || dict == null || clip == null) return;
        final String d = sanitizeToken(dict).toLowerCase(Locale.ROOT);
        final String c = sanitizeToken(clip);
        if (d.isEmpty() || c.isEmpty()) return;
        int flags = getPlaybackFlags(host.c);
        D4ExtClient.execAsync("ext_anim_play:" + d + "|" + c + "|" + flags, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(final String reply) {
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (reply != null && reply.contains("NOT_FOUND")) {
                            host.w(D4TLocale.tr("Add-on animation not mounted in game (check dlclist.xml / mods)"));
                        } else if (reply != null && reply.contains("NO_PED")) {
                            host.w(D4TLocale.tr("Player unavailable"));
                        } else if (displayName != null && !displayName.isEmpty()) {
                            host.w(D4TLocale.pick("Playing: ", "Memutar: ") + displayName);
                        }
                    }
                });
            }
        });
    }

    public static void stopAnim(c.v host) {
        D4ExtClient.execAsync("ext_anim_stop", false, null);
        if (host != null) {
            host.w(D4TLocale.tr("Animation stopped"));
        }
    }

    // -------------------------------------------------------------------------
    // Show Entrypoint
    // -------------------------------------------------------------------------

    public static void show(final c.v host) {
        if (host == null || !host.u || host.l == null || host.o == null
                || host.p == null || host.t == null) {
            return;
        }
        Context ctx = host.a.getOverlayContext();
        g.a theme = resolveTheme(host);
        if (theme == null) return;

        int panelW = host.t.d;
        int panelH = TrainerUiStyle.computeCustomPanelHeightPx(host);

        ScrollView sv = host.B;
        if (sv == null) {
            sv = new ScrollView(ctx);
            sv.setFillViewport(true);
            sv.setVerticalScrollBarEnabled(false);
            host.B = sv;
            host.l.removeView(host.p);
            host.l.addView(sv, new LinearLayout.LayoutParams(panelW, panelH));
            host.l.addView(host.p);
        } else {
            sv.setFillViewport(true);
            sv.setLayoutParams(new LinearLayout.LayoutParams(panelW, panelH));
        }

        if (SUBMENU_MANAGE.equals(host.h)) {
            captureDraftInputs();
            detachActiveSession();
        } else {
            clearDraftInputs();
        }

        host.o.setVisibility(View.GONE);
        sv.setVisibility(host.v ? View.GONE : View.VISIBLE);
        sv.setBackgroundColor(theme.h);
        sv.setOnScrollChangeListener(null);

        AddOnCarPanel.setGlobalSearchEnabled(host, false);

        ArrayList<String[]> saved = load(host.c);
        final List<AnimAddOnScanner.AddOnAnim> rawDetected = AnimAddOnScanner.getCachedAnims();
        final String dictsCsv = buildDictsCsv(rawDetected);
        if (!dictsCsv.isEmpty() && !dictsCsv.equals(sLiveFilteredCsv)) {
            requestLiveDictFilter(host, dictsCsv);
        }

        ArrayList<AnimAddOnScanner.AddOnAnim> unmountedAnims = new ArrayList<>();
        List<AnimAddOnScanner.AddOnAnim> detected = applyLiveFilter(rawDetected, dictsCsv, unmountedAnims);

        // Kick off zero-lag background scan or 3s TTL signature check
        AnimAddOnScanner.scanAsync(host.a, false, new AnimAddOnScanner.ScanCallback() {
            @Override
            public void onScanComplete(List<AnimAddOnScanner.AddOnAnim> anims) {
                String csv = buildDictsCsv(anims);
                if (!csv.isEmpty() && !csv.equals(sLiveFilteredCsv)) {
                    requestLiveDictFilter(host, csv);
                }
                if (host.u && (SUBMENU_ADDONS.equals(host.h) || SUBMENU_MANAGE.equals(host.h))) {
                    refreshAddOnsLiveOrRebuild(host);
                }
            }
        });

        if (SUBMENU_MANAGE.equals(host.h)) {
            sv.removeAllViews();
            LinearLayout content = new LinearLayout(ctx);
            content.setOrientation(LinearLayout.VERTICAL);
            int pad = a.i.r(ctx, 10.0f);
            content.setPadding(pad, pad, pad, pad);

            ArrayList<AnimAddOnScanner.AddOnAnim> allDetected = new ArrayList<>(detected.size() + unmountedAnims.size());
            allDetected.addAll(detected);
            allDetected.addAll(unmountedAnims);

            buildManage(host, content, ctx, theme, saved, allDetected);
            host.u(true);
            sv.addView(content);
            host.z();
            updateChrome(host,
                    saved.size() + " " + D4TLocale.tr("animations"),
                    D4TLocale.tr("Add or remove custom add-on animations."));
        } else {
            detachActiveSession();
            sv.removeAllViews();
            host.u(false);
            sv.scrollTo(0, 0);

            LinearLayout content = new LinearLayout(ctx);
            content.setOrientation(LinearLayout.VERTICAL);
            int padH = a.i.r(ctx, 10.0f);
            int padV = a.i.r(ctx, 8.0f);
            content.setPadding(padH, padV, padH, padV);

            final AnimGridSession session = new AnimGridSession(host, sv, ctx, theme);
            sActiveSession = session;
            session.buildInto(content, detected, unmountedAnims, saved);
            content.addOnAttachStateChangeListener(new View.OnAttachStateChangeListener() {
                @Override public void onViewAttachedToWindow(View v) {}
                @Override public void onViewDetachedFromWindow(View v) {
                    session.dispose();
                    if (sActiveSession == session) {
                        sActiveSession = null;
                    }
                }
            });

            sv.addView(content, new ScrollView.LayoutParams(
                    ScrollView.LayoutParams.MATCH_PARENT, ScrollView.LayoutParams.MATCH_PARENT));
            host.z();
            session.syncFooterChrome();
        }
    }

    private static void requestLiveDictFilter(final c.v host, final String dictsCsv) {
        if (sLiveFilterInFlight || dictsCsv == null || dictsCsv.isEmpty()) return;
        sLiveFilterInFlight = true;
        D4ExtClient.execAsync("ext_anim_filter_dicts:" + dictsCsv, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(final String reply) {
                sLiveFilterInFlight = false;
                if (reply == null || !reply.startsWith("OK:")) return;
                Set<String> mounted = new HashSet<>();
                String body = reply.substring(3).trim();
                if (!body.isEmpty()) {
                    String[] parts = body.split(",");
                    for (int i = 0; i < parts.length; i++) {
                        String p = parts[i].trim().toLowerCase(Locale.ROOT);
                        if (!p.isEmpty()) mounted.add(p);
                    }
                }
                sLiveMountedDicts = mounted;
                sLiveFilteredCsv = dictsCsv;
                MAIN.post(new Runnable() {
                    @Override
                    public void run() {
                        if (host != null && host.u && SUBMENU_ADDONS.equals(host.h)) {
                            refreshAddOnsLiveOrRebuild(host);
                        }
                    }
                });
            }
        });
    }

    private static String buildDictsCsv(List<AnimAddOnScanner.AddOnAnim> anims) {
        if (anims == null || anims.isEmpty()) return "";
        LinkedHashSet<String> unique = new LinkedHashSet<>();
        for (int i = 0; i < anims.size() && unique.size() < 512; i++) {
            AnimAddOnScanner.AddOnAnim a = anims.get(i);
            if (a != null && a.animDict != null && !a.animDict.isEmpty()) {
                unique.add(a.animDict.toLowerCase(Locale.ROOT));
            }
        }
        StringBuilder sb = new StringBuilder(unique.size() * 24);
        for (String d : unique) {
            if (sb.length() > 0) sb.append(',');
            sb.append(d);
        }
        return sb.toString();
    }

    private static List<AnimAddOnScanner.AddOnAnim> applyLiveFilter(
            List<AnimAddOnScanner.AddOnAnim> raw, String csvKey,
            List<AnimAddOnScanner.AddOnAnim> outUnmounted) {
        if (raw == null || raw.isEmpty()) return new ArrayList<>(0);
        Set<String> mounted = sLiveMountedDicts;
        if (mounted == null || csvKey == null || !csvKey.equals(sLiveFilteredCsv)) {
            return raw;
        }
        ArrayList<AnimAddOnScanner.AddOnAnim> out = new ArrayList<>(raw.size());
        for (int i = 0; i < raw.size(); i++) {
            AnimAddOnScanner.AddOnAnim a = raw.get(i);
            if (a == null) continue;
            if (mounted.contains(a.animDict.toLowerCase(Locale.ROOT))) {
                out.add(a);
            } else if (outUnmounted != null) {
                outUnmounted.add(a);
            }
        }
        return out;
    }

    private static void refreshAddOnsLiveOrRebuild(c.v host) {
        AnimGridSession cur = sActiveSession;
        if (cur != null && cur.isBoundTo(host) && SUBMENU_ADDONS.equals(host.h)) {
            ArrayList<String[]> saved = load(host.c);
            List<AnimAddOnScanner.AddOnAnim> raw = AnimAddOnScanner.getCachedAnims();
            String csv = buildDictsCsv(raw);
            ArrayList<AnimAddOnScanner.AddOnAnim> unmounted = new ArrayList<>();
            List<AnimAddOnScanner.AddOnAnim> mounted = applyLiveFilter(raw, csv, unmounted);
            cur.updateDataInPlace(mounted, unmounted, saved);
            return;
        }
        show(host);
    }

    private static void detachActiveSession() {
        AnimGridSession cur = sActiveSession;
        if (cur != null) {
            cur.dispose();
            sActiveSession = null;
        }
    }

    private static g.a resolveTheme(c.v host) {
        if (host == null) return null;
        if (host.t != null && host.t.a != null) return host.t.a;
        if (host.n != null && host.n.j != null && host.n.j.a != null) return host.n.j.a;
        return null;
    }

    private static void captureDraftInputs() {
        EditText t = sManageTitleEt != null ? sManageTitleEt.get() : null;
        EditText d = sManageDictEt != null ? sManageDictEt.get() : null;
        EditText c = sManageClipEt != null ? sManageClipEt.get() : null;
        if (t != null) sDraftTitle = t.getText() != null ? t.getText().toString() : "";
        if (d != null) sDraftDict  = d.getText() != null ? d.getText().toString() : "";
        if (c != null) sDraftClip  = c.getText() != null ? c.getText().toString() : "";
    }

    private static void clearDraftInputs() {
        sDraftTitle = "";
        sDraftDict  = "";
        sDraftClip  = "";
        sManageTitleEt = null;
        sManageDictEt  = null;
        sManageClipEt  = null;
    }

    private static void updateChrome(c.v host, String footerCount, String footerDesc) {
        if (host == null) return;
        if (host.n != null) {
            String tab = host.r(host.h);
            host.n.l = tab != null ? tab : "";
            host.n.d();
        }
        if (host.p != null) {
            host.p.g = footerCount != null ? footerCount : "";
            host.p.h = footerDesc != null ? footerDesc : "";
            host.p.b();
            host.p.invalidate();
        }
    }

    // -------------------------------------------------------------------------
    // Dynamic Theme Token Palette (reads 100% from g.a — matches all 6 themes!)
    // -------------------------------------------------------------------------

    private static final class Palette {
        final boolean light;
        final int cardBg;
        final int cardPressBg;
        final int searchBg;
        final int stageBg;
        final int border;
        final int accent;
        final int accentSoftBg;
        final int accentBorder;
        final int accentFg;
        final int warnColor;
        final int textPrimary;
        final int textMuted;
        final int cardRadiusPx;
        final int pillRadiusPx;
        final int strokePx;

        Palette(Context ctx, g.a theme) {
            this.light = theme.i();
            this.accent = theme.n != 0 ? (theme.n | 0xFF000000) : 0xFF14E0E8;
            this.cardBg = deriveCardBg(theme, light);
            this.cardPressBg = blendColor(cardBg, accent, light ? 0.16f : 0.20f);
            this.searchBg = deriveSearchBg(theme, cardBg, light);
            this.stageBg = light ? withAlpha(0x000F172A, 14) : withAlpha(0x00FFFFFF, 14);
            this.border = deriveHairlineBorder(theme, light);
            this.accentSoftBg = blendColor(cardBg, accent, light ? 0.14f : 0.18f);
            this.accentBorder = withAlpha(accent, light ? 140 : 155);
            this.accentFg = a.i.L(theme.i != 0 ? theme.i : 0xFFFFFFFF, accentSoftBg, 4.5d);
            this.warnColor = light ? 0xFFB45309 : 0xFFF59E0B;
            this.textPrimary = a.i.L(theme.i != 0 ? theme.i : (light ? 0xFF0F172A : 0xFFF1F5F9), cardBg, 4.5d);
            int rawMuted = theme.v != 0 ? theme.v : (theme.j != 0 ? theme.j : (light ? 0xFF64748B : 0xFF8B9DB5));
            this.textMuted = a.i.L(rawMuted, cardBg, 3.2d);
            int baseRadiusDp = (theme.w <= 0) ? 0 : 12;
            this.cardRadiusPx = a.i.r(ctx, (float) baseRadiusDp);
            this.pillRadiusPx = (theme.w <= 0) ? 0 : a.i.r(ctx, 10.0f);
            this.strokePx = Math.max(1, a.i.r(ctx, 1.0f));
        }
    }

    private static int deriveCardBg(g.a theme, boolean light) {
        int base = theme.h;
        int alpha = Math.min(248, Math.max(216, ((base >>> 24) & 0xFF) + 12));
        if (theme.f != 0 && rgbDistance(theme.f, base) >= 12) {
            return withAlpha(theme.f, alpha);
        }
        return withAlpha(blendColor(base, light ? 0xFFFFFFFF : 0xFF1E293B, light ? 0.35f : 0.24f), alpha);
    }

    private static int deriveSearchBg(g.a theme, int cardBg, boolean light) {
        int alpha = Math.min(246, Math.max(210, (cardBg >>> 24) & 0xFF));
        return withAlpha(blendColor(cardBg, light ? 0xFFE2E8F0 : 0xFF020617, light ? 0.26f : 0.28f), alpha);
    }

    private static int deriveHairlineBorder(g.a theme, boolean light) {
        if (theme.m != 0 && ((theme.m >>> 24) & 0xFF) >= 24) {
            return withAlpha(theme.m, light ? 72 : 56);
        }
        return light ? 0x260F172A : 0x24FFFFFF;
    }

    private static int withAlpha(int color, int alpha) {
        return ((alpha & 0xFF) << 24) | (color & 0x00FFFFFF);
    }

    private static int blendColor(int aCol, int bCol, float ratio) {
        float inv = 1.0f - ratio;
        int r = Math.round(((aCol >> 16) & 0xFF) * inv + ((bCol >> 16) & 0xFF) * ratio);
        int g = Math.round(((aCol >> 8) & 0xFF) * inv + ((bCol >> 8) & 0xFF) * ratio);
        int b = Math.round((aCol & 0xFF) * inv + (bCol & 0xFF) * ratio);
        return (aCol & 0xFF000000) | ((r & 0xFF) << 16) | ((g & 0xFF) << 8) | (b & 0xFF);
    }

    private static int rgbDistance(int c1, int c2) {
        return Math.abs(((c1 >> 16) & 0xFF) - ((c2 >> 16) & 0xFF))
                + Math.abs(((c1 >> 8) & 0xFF) - ((c2 >> 8) & 0xFF))
                + Math.abs((c1 & 0xFF) - (c2 & 0xFF));
    }

    private static StateListDrawable makeCardBg(int normalBg, int pressBg, int strokeCol, int strokePx, int radiusPx) {
        GradientDrawable norm = new GradientDrawable();
        norm.setColor(normalBg);
        norm.setCornerRadius(radiusPx);
        norm.setStroke(strokePx, strokeCol);

        GradientDrawable pressed = new GradientDrawable();
        pressed.setColor(pressBg);
        pressed.setCornerRadius(radiusPx);
        pressed.setStroke(strokePx, strokeCol);

        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[]{ android.R.attr.state_pressed }, pressed);
        sld.addState(new int[]{}, norm);
        return sld;
    }

    private static GradientDrawable makeRoundedBox(int bg, int strokeCol, int strokePx, int radiusPx) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(bg);
        gd.setCornerRadius(radiusPx);
        if (strokePx > 0 && strokeCol != 0) {
            gd.setStroke(strokePx, strokeCol);
        }
        return gd;
    }

    // -------------------------------------------------------------------------
    // Unified Entry Model & Recycled 12-Slot 2-Column Grid Session
    // -------------------------------------------------------------------------

    private static final class AnimEntry {
        final String displayName;
        final String animDict;
        final String animName;
        final String subtitle;
        final String searchKey;
        final boolean mounted;

        AnimEntry(String displayName, String animDict, String animName, String subtitle, boolean mounted) {
            this.displayName = displayName;
            this.animDict = animDict;
            this.animName = animName;
            this.subtitle = subtitle;
            this.mounted = mounted;
            this.searchKey = (displayName + " " + animDict + " " + animName + " " + subtitle)
                    .toLowerCase(Locale.ROOT);
        }
    }

    private static final class CardSlot {
        final LinearLayout root;
        final AnimThumbView thumb;
        final TextView titleTv;
        final TextView subTv;
        AnimEntry bound;

        CardSlot(LinearLayout root, AnimThumbView thumb, TextView titleTv, TextView subTv) {
            this.root = root;
            this.thumb = thumb;
            this.titleTv = titleTv;
            this.subTv = subTv;
        }
    }

    private static final class AnimGridSession {
        final c.v host;
        final ScrollView scrollView;
        final Context ctx;
        final Palette pal;

        final ArrayList<AnimEntry> allEntries = new ArrayList<>();
        final ArrayList<AnimEntry> filteredEntries = new ArrayList<>();
        final CardSlot[] slots = new CardSlot[PAGE_SIZE];
        final LinearLayout[] rowContainers = new LinearLayout[PAGE_SIZE / 2];

        EditText searchEt;
        TextView clearBtn;
        TextView modeBtn;
        TextView manageBtn;
        LinearLayout gridContainer;
        LinearLayout emptyContainer;
        TextView emptyTitleTv;
        TextView emptySubTv;
        LinearLayout pagerRow;
        TextView prevBtn;
        TextView pageLabelTv;
        TextView nextBtn;

        String query = "";
        int page = 0;
        int totalPages = 1;
        boolean disposed = false;

        final Runnable debouncedFilter = new Runnable() {
            @Override
            public void run() {
                if (disposed) return;
                page = 0;
                applyFilterAndRender(true);
            }
        };

        AnimGridSession(c.v host, ScrollView sv, Context ctx, g.a theme) {
            this.host = host;
            this.scrollView = sv;
            this.ctx = ctx;
            this.pal = new Palette(ctx, theme);
        }

        boolean isBoundTo(c.v h) {
            return !disposed && host == h && gridContainer != null;
        }

        void dispose() {
            disposed = true;
            MAIN.removeCallbacks(debouncedFilter);
        }

        void buildInto(LinearLayout parent,
                       List<AnimAddOnScanner.AddOnAnim> detected,
                       List<AnimAddOnScanner.AddOnAnim> unmounted,
                       ArrayList<String[]> saved) {
            rebuildEntryList(detected, unmounted, saved);

            // 1. Inline Search Bar
            parent.addView(buildSearchBar());

            // 2. Compact Action Bar (STOP | Mode Chip | Rescan | Manage)
            parent.addView(buildActionRow(saved.size()));

            // 3. Recycled 2-Column Card Grid
            gridContainer = new LinearLayout(ctx);
            gridContainer.setOrientation(LinearLayout.VERTICAL);
            LinearLayout.LayoutParams gridLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            gridLp.topMargin = a.i.r(ctx, 8.0f);
            parent.addView(gridContainer, gridLp);

            int gap = a.i.r(ctx, 8.0f);
            for (int r = 0; r < PAGE_SIZE / 2; r++) {
                LinearLayout row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
                if (r > 0) rlp.topMargin = gap;
                rowContainers[r] = row;

                CardSlot left = createCardSlot();
                CardSlot right = createCardSlot();
                slots[r * 2] = left;
                slots[r * 2 + 1] = right;

                LinearLayout.LayoutParams lpL = new LinearLayout.LayoutParams(
                        0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f);
                lpL.rightMargin = gap / 2;
                LinearLayout.LayoutParams lpR = new LinearLayout.LayoutParams(
                        0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f);
                lpR.leftMargin = gap - (gap / 2);

                row.addView(left.root, lpL);
                row.addView(right.root, lpR);
                gridContainer.addView(row, rlp);
            }

            // 4. Empty / Scanning State
            parent.addView(buildEmptyState());

            // 5. Pager Controls (< 1 / N >)
            parent.addView(buildPagerRow());

            applyFilterAndRender(false);
        }

        void updateDataInPlace(List<AnimAddOnScanner.AddOnAnim> detected,
                               List<AnimAddOnScanner.AddOnAnim> unmounted,
                               ArrayList<String[]> saved) {
            if (disposed) return;
            rebuildEntryList(detected, unmounted, saved);
            if (manageBtn != null) {
                manageBtn.setText(D4TLocale.pick("MANAGE", "KELOLA") + " (" + saved.size() + ")");
            }
            applyFilterAndRender(false);
        }

        private void rebuildEntryList(List<AnimAddOnScanner.AddOnAnim> detected,
                                      List<AnimAddOnScanner.AddOnAnim> unmounted,
                                      ArrayList<String[]> saved) {
            allEntries.clear();
            Set<String> seen = new HashSet<>();

            // Group 1: Auto-Detected Mounted Add-On Animations
            if (detected != null) {
                for (int i = 0; i < detected.size(); i++) {
                    AnimAddOnScanner.AddOnAnim a = detected.get(i);
                    if (a == null) continue;
                    String key = a.animDict.toLowerCase(Locale.ROOT) + "|" + a.animName.toLowerCase(Locale.ROOT);
                    if (!seen.add(key)) continue;
                    String sub = (a.sourcePack != null && !a.sourcePack.isEmpty())
                            ? ("Add-On \u2022 " + a.sourcePack)
                            : a.animDict;
                    allEntries.add(new AnimEntry(a.displayName, a.animDict, a.animName, sub, true));
                }
            }

            // Group 2: User-Saved Custom Add-On Animations
            if (saved != null) {
                for (int i = 0; i < saved.size(); i++) {
                    String[] row = saved.get(i);
                    if (row == null || row.length < 3) continue;
                    String key = row[1].toLowerCase(Locale.ROOT) + "|" + row[2].toLowerCase(Locale.ROOT);
                    if (!seen.add(key)) continue;
                    String sub = D4TLocale.pick("Saved", "Tersimpan") + " \u2022 " + row[1];
                    allEntries.add(new AnimEntry(row[0], row[1], row[2], sub, true));
                }
            }

            // Group 3: Detected on disk but not currently mounted in game
            if (unmounted != null) {
                for (int i = 0; i < unmounted.size(); i++) {
                    AnimAddOnScanner.AddOnAnim a = unmounted.get(i);
                    if (a == null) continue;
                    String key = a.animDict.toLowerCase(Locale.ROOT) + "|" + a.animName.toLowerCase(Locale.ROOT);
                    if (!seen.add(key)) continue;
                    String sub = D4TLocale.pick("Not Mounted", "Belum Mount")
                            + (a.sourcePack != null && !a.sourcePack.isEmpty() ? (" \u2022 " + a.sourcePack) : "");
                    allEntries.add(new AnimEntry(a.displayName, a.animDict, a.animName, sub, false));
                }
            }
        }

        private LinearLayout buildSearchBar() {
            LinearLayout box = new LinearLayout(ctx);
            box.setOrientation(LinearLayout.HORIZONTAL);
            box.setGravity(Gravity.CENTER_VERTICAL);
            box.setBackground(makeRoundedBox(pal.searchBg, pal.border, pal.strokePx, pal.pillRadiusPx));
            int padH = a.i.r(ctx, 10.0f);
            int padV = a.i.r(ctx, 4.0f);
            box.setPadding(padH, padV, padH, padV);

            TextView icon = new TextView(ctx);
            icon.setText("\uD83D\uDD0D");
            icon.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.0f);
            icon.setTextColor(pal.textMuted);
            LinearLayout.LayoutParams icLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            icLp.rightMargin = a.i.r(ctx, 6.0f);
            box.addView(icon, icLp);

            searchEt = new EditText(ctx);
            searchEt.setHint(D4TLocale.pick("Search Add-On Animation...", "Cari Add-On Animasi..."));
            searchEt.setHintTextColor(pal.textMuted);
            searchEt.setTextColor(pal.textPrimary);
            searchEt.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.0f);
            searchEt.setSingleLine(true);
            searchEt.setBackground(null);
            searchEt.setPadding(0, a.i.r(ctx, 4.0f), 0, a.i.r(ctx, 4.0f));
            searchEt.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
            searchEt.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
            searchEt.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                @Override
                public void onFocusChange(View v, boolean hasFocus) {
                    if (!disposed) host.u(hasFocus);
                }
            });
            searchEt.addTextChangedListener(new TextWatcher() {
                @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
                @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
                @Override
                public void afterTextChanged(Editable s) {
                    query = s != null ? s.toString().trim().toLowerCase(Locale.ROOT) : "";
                    if (clearBtn != null) {
                        clearBtn.setVisibility(query.isEmpty() ? View.GONE : View.VISIBLE);
                    }
                    MAIN.removeCallbacks(debouncedFilter);
                    MAIN.postDelayed(debouncedFilter, SEARCH_DEBOUNCE_MS);
                }
            });
            box.addView(searchEt, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            clearBtn = new TextView(ctx);
            clearBtn.setText("\u2715");
            clearBtn.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.0f);
            clearBtn.setTextColor(pal.textMuted);
            clearBtn.setPadding(a.i.r(ctx, 6.0f), a.i.r(ctx, 2.0f), a.i.r(ctx, 2.0f), a.i.r(ctx, 2.0f));
            clearBtn.setVisibility(View.GONE);
            clearBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (searchEt != null) searchEt.setText("");
                }
            });
            box.addView(clearBtn);
            return box;
        }

        private LinearLayout buildActionRow(int savedCount) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            rlp.topMargin = a.i.r(ctx, 7.0f);
            row.setLayoutParams(rlp);

            int gap = a.i.r(ctx, 5.0f);

            // 1. STOP button
            TextView stopBtn = makeToolbarPill(D4TLocale.pick("STOP", "STOP"), true);
            stopBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) { stopAnim(host); }
            });
            LinearLayout.LayoutParams lp1 = new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 0.9f);
            lp1.rightMargin = gap;
            row.addView(stopBtn, lp1);

            // 2. Mode chip (LOOP / UPPER / ONCE)
            modeBtn = makeToolbarPill(shortModeChipLabel(getPlaybackMode(host.c)), false);
            modeBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    int next = (getPlaybackMode(host.c) + 1) % 3;
                    setPlaybackMode(host.c, next);
                    modeBtn.setText(shortModeChipLabel(next));
                    host.w(D4TLocale.tr(PLAYBACK_MODE_LABELS[next]));
                }
            });
            LinearLayout.LayoutParams lp2 = new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f);
            lp2.rightMargin = gap;
            row.addView(modeBtn, lp2);

            // 3. RESCAN button
            TextView scanBtn = makeToolbarPill(D4TLocale.pick("SCAN", "SCAN"), false);
            scanBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    triggerRescan(host);
                }
            });
            LinearLayout.LayoutParams lp3 = new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 0.9f);
            lp3.rightMargin = gap;
            row.addView(scanBtn, lp3);

            // 4. MANAGE button
            manageBtn = makeToolbarPill(D4TLocale.pick("MANAGE", "KELOLA") + " (" + savedCount + ")", false);
            manageBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    host.h = SUBMENU_MANAGE;
                    show(host);
                }
            });
            row.addView(manageBtn, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.35f));
            return row;
        }

        private TextView makeToolbarPill(String label, boolean highlight) {
            TextView tv = new TextView(ctx);
            tv.setText(label);
            tv.setGravity(Gravity.CENTER);
            tv.setSingleLine(true);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            tv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
            tv.setTextColor(highlight ? pal.accentFg : pal.textPrimary);
            int bg = highlight ? pal.accentSoftBg : pal.cardBg;
            int bd = highlight ? pal.accentBorder : pal.border;
            tv.setBackground(makeCardBg(bg, pal.cardPressBg, bd, pal.strokePx, pal.pillRadiusPx));
            int pv = a.i.r(ctx, 6.5f);
            int ph = a.i.r(ctx, 4.0f);
            tv.setPadding(ph, pv, ph, pv);
            return tv;
        }

        private CardSlot createCardSlot() {
            LinearLayout card = new LinearLayout(ctx);
            card.setOrientation(LinearLayout.HORIZONTAL);
            card.setGravity(Gravity.CENTER_VERTICAL);
            card.setBackground(makeCardBg(pal.cardBg, pal.cardPressBg, pal.border, pal.strokePx, pal.cardRadiusPx));
            int padH = a.i.r(ctx, 8.0f);
            int padV = a.i.r(ctx, 8.0f);
            card.setPadding(padH, padV, padH, padV);

            AnimThumbView thumb = new AnimThumbView(ctx, pal);
            int thumbSz = a.i.r(ctx, 28.0f);
            LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(thumbSz, thumbSz);
            tLp.rightMargin = a.i.r(ctx, 7.0f);
            card.addView(thumb, tLp);

            LinearLayout textCol = new LinearLayout(ctx);
            textCol.setOrientation(LinearLayout.VERTICAL);

            TextView titleTv = new TextView(ctx);
            titleTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
            titleTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
            titleTv.setTextColor(pal.textPrimary);
            titleTv.setMaxLines(2);
            titleTv.setEllipsize(TextUtils.TruncateAt.END);
            textCol.addView(titleTv);

            TextView subTv = new TextView(ctx);
            subTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9.5f);
            subTv.setTextColor(pal.textMuted);
            subTv.setSingleLine(true);
            subTv.setEllipsize(TextUtils.TruncateAt.END);
            LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            sLp.topMargin = a.i.r(ctx, 1.5f);
            textCol.addView(subTv, sLp);

            card.addView(textCol, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            final CardSlot slot = new CardSlot(card, thumb, titleTv, subTv);
            card.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    AnimEntry e = slot.bound;
                    if (e == null) return;
                    if (!e.mounted) {
                        host.w(D4TLocale.tr("Add-on animation not mounted in game (check dlclist.xml / mods)"));
                        return;
                    }
                    playAnim(host, e.animDict, e.animName, e.displayName);
                }
            });
            return slot;
        }

        private LinearLayout buildEmptyState() {
            emptyContainer = new LinearLayout(ctx);
            emptyContainer.setOrientation(LinearLayout.VERTICAL);
            emptyContainer.setGravity(Gravity.CENTER);
            int pad = a.i.r(ctx, 18.0f);
            emptyContainer.setPadding(pad, pad, pad, pad);
            emptyContainer.setVisibility(View.GONE);

            emptyTitleTv = new TextView(ctx);
            emptyTitleTv.setGravity(Gravity.CENTER);
            emptyTitleTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
            emptyTitleTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
            emptyTitleTv.setTextColor(pal.textPrimary);
            emptyContainer.addView(emptyTitleTv);

            emptySubTv = new TextView(ctx);
            emptySubTv.setGravity(Gravity.CENTER);
            emptySubTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            emptySubTv.setTextColor(pal.textMuted);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            lp.topMargin = a.i.r(ctx, 6.0f);
            emptyContainer.addView(emptySubTv, lp);
            return emptyContainer;
        }

        private LinearLayout buildPagerRow() {
            pagerRow = new LinearLayout(ctx);
            pagerRow.setOrientation(LinearLayout.HORIZONTAL);
            pagerRow.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            lp.topMargin = a.i.r(ctx, 8.0f);
            pagerRow.setLayoutParams(lp);

            prevBtn = makeToolbarPill("\u25C0", false);
            prevBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (page > 0) {
                        page--;
                        renderPage(true);
                    }
                }
            });
            int btnW = a.i.r(ctx, 46.0f);
            pagerRow.addView(prevBtn, new LinearLayout.LayoutParams(btnW, LinearLayout.LayoutParams.WRAP_CONTENT));

            pageLabelTv = new TextView(ctx);
            pageLabelTv.setGravity(Gravity.CENTER);
            pageLabelTv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.0f);
            pageLabelTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
            pageLabelTv.setTextColor(pal.textMuted);
            int padH = a.i.r(ctx, 14.0f);
            pageLabelTv.setPadding(padH, 0, padH, 0);
            pagerRow.addView(pageLabelTv);

            nextBtn = makeToolbarPill("\u25B6", false);
            nextBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    if (page + 1 < totalPages) {
                        page++;
                        renderPage(true);
                    }
                }
            });
            pagerRow.addView(nextBtn, new LinearLayout.LayoutParams(btnW, LinearLayout.LayoutParams.WRAP_CONTENT));
            return pagerRow;
        }

        private void applyFilterAndRender(boolean resetScroll) {
            filteredEntries.clear();
            if (query.isEmpty()) {
                filteredEntries.addAll(allEntries);
            } else {
                for (int i = 0; i < allEntries.size(); i++) {
                    AnimEntry e = allEntries.get(i);
                    if (e.searchKey.contains(query)) {
                        filteredEntries.add(e);
                    }
                }
            }
            totalPages = Math.max(1, (filteredEntries.size() + PAGE_SIZE - 1) / PAGE_SIZE);
            if (page >= totalPages) page = totalPages - 1;
            if (page < 0) page = 0;
            renderPage(resetScroll);
        }

        private void renderPage(boolean resetScroll) {
            int total = filteredEntries.size();
            if (total == 0) {
                gridContainer.setVisibility(View.GONE);
                pagerRow.setVisibility(View.GONE);
                emptyContainer.setVisibility(View.VISIBLE);
                if (!AnimAddOnScanner.hasScannedOnce() && AnimAddOnScanner.isScanning() && query.isEmpty()) {
                    emptyTitleTv.setText(D4TLocale.tr("Scanning add-on animations..."));
                    emptySubTv.setText(D4TLocale.pick(
                            "Checking mods/ and custom animation DLC packs.",
                            "Memeriksa mods/ dan DLC animasi kustom."));
                } else if (!query.isEmpty()) {
                    emptyTitleTv.setText(D4TLocale.pick("No matching Add-On Animations", "Tidak ada Add-On Animasi yang cocok"));
                    emptySubTv.setText(D4TLocale.pick("Try a different search term.", "Coba kata kunci pencarian lain."));
                } else {
                    emptyTitleTv.setText(D4TLocale.pick("No Add-On Animations Installed", "Belum Ada Add-On Animasi"));
                    emptySubTv.setText(D4TLocale.pick(
                            "Install an animation add-on (.ycd DLC pack) into mods/ and tap SCAN, or add manually via MANAGE.",
                            "Pasang mod add-on animasi (.ycd DLC pack) di mods/ lalu tekan SCAN, atau tambah manual di KELOLA."));
                }
            } else {
                emptyContainer.setVisibility(View.GONE);
                gridContainer.setVisibility(View.VISIBLE);
                int start = page * PAGE_SIZE;
                for (int r = 0; r < PAGE_SIZE / 2; r++) {
                    int idxL = start + r * 2;
                    int idxR = idxL + 1;
                    boolean hasL = idxL < total;
                    boolean hasR = idxR < total;
                    rowContainers[r].setVisibility(hasL ? View.VISIBLE : View.GONE);
                    bindSlot(slots[r * 2], hasL ? filteredEntries.get(idxL) : null);
                    bindSlot(slots[r * 2 + 1], hasR ? filteredEntries.get(idxR) : null);
                }
                pagerRow.setVisibility(totalPages > 1 ? View.VISIBLE : View.GONE);
                pageLabelTv.setText((page + 1) + " / " + totalPages);
                prevBtn.setAlpha(page > 0 ? 1.0f : 0.38f);
                nextBtn.setAlpha((page + 1 < totalPages) ? 1.0f : 0.38f);
            }
            if (resetScroll && scrollView != null) {
                scrollView.scrollTo(0, 0);
            }
            syncFooterChrome();
        }

        private void bindSlot(CardSlot slot, AnimEntry entry) {
            slot.bound = entry;
            if (entry == null) {
                slot.root.setVisibility(View.INVISIBLE);
                return;
            }
            slot.root.setVisibility(View.VISIBLE);
            slot.root.setAlpha(entry.mounted ? 1.0f : 0.62f);
            slot.titleTv.setText(entry.displayName);
            slot.subTv.setText(entry.subtitle);
            slot.subTv.setTextColor(entry.mounted ? pal.textMuted : pal.warnColor);
            slot.thumb.setMounted(entry.mounted);
        }

        void syncFooterChrome() {
            int total = filteredEntries.size();
            String countStr = total + " " + D4TLocale.tr("animations")
                    + (totalPages > 1 ? (" \u2022 " + (page + 1) + "/" + totalPages) : "");
            updateChrome(host, countStr, D4TLocale.pick(
                    "Tap an Add-On Animation to play immediately.",
                    "Ketuk Add-On Animasi untuk langsung memutarnya."));
        }
    }

    // -------------------------------------------------------------------------
    // Pure Canvas Minimalist Vector Animation Icon (0 bitmaps, 0 allocs)
    // -------------------------------------------------------------------------

    private static final class AnimThumbView extends View {
        private final Palette pal;
        private boolean mounted = true;

        AnimThumbView(Context ctx, Palette pal) {
            super(ctx);
            this.pal = pal;
        }

        void setMounted(boolean m) {
            if (mounted != m) {
                mounted = m;
                invalidate();
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;

            float rad = w * 0.28f;
            DRAW_RECT.set(0f, 0f, w, h);
            DRAW_FILL.setColor(pal.stageBg);
            canvas.drawRoundRect(DRAW_RECT, rad, rad, DRAW_FILL);

            int fg = mounted ? pal.accent : pal.warnColor;
            float u = Math.min(w, h) / 24.0f;
            float ox = (w - 24f * u) * 0.5f;
            float oy = (h - 24f * u) * 0.5f;

            // Dynamic dancing/action stick-figure icon (head + raised arms + stride legs)
            DRAW_FILL.setColor(fg);
            canvas.drawCircle(ox + 12.2f * u, oy + 5.6f * u, 2.0f * u, DRAW_FILL);

            DRAW_STROKE.setColor(fg);
            DRAW_STROKE.setStrokeWidth(Math.max(1.5f, 1.9f * u));
            DRAW_PATH.reset();
            // Torso
            DRAW_PATH.moveTo(ox + 12.0f * u, oy + 8.4f * u);
            DRAW_PATH.lineTo(ox + 11.2f * u, oy + 14.0f * u);
            // Raised dynamic arms
            DRAW_PATH.moveTo(ox + 6.4f * u, oy + 11.6f * u);
            DRAW_PATH.lineTo(ox + 11.8f * u, oy + 9.4f * u);
            DRAW_PATH.lineTo(ox + 17.6f * u, oy + 7.2f * u);
            // Legs
            DRAW_PATH.moveTo(ox + 11.2f * u, oy + 14.0f * u);
            DRAW_PATH.lineTo(ox + 7.4f * u, oy + 19.2f * u);
            DRAW_PATH.moveTo(ox + 11.2f * u, oy + 14.0f * u);
            DRAW_PATH.lineTo(ox + 15.8f * u, oy + 18.8f * u);
            canvas.drawPath(DRAW_PATH, DRAW_STROKE);
        }
    }

    // -------------------------------------------------------------------------
    // Manage Animation List Submenu (Add manual / +Save detected / Delete)
    // -------------------------------------------------------------------------

    private static void buildManage(
            final c.v host, LinearLayout parent, final Context ctx, g.a theme,
            final ArrayList<String[]> saved,
            final List<AnimAddOnScanner.AddOnAnim> detected) {
        final Palette pal = new Palette(ctx, theme);
        int gap = a.i.r(ctx, 8.0f);

        // Top nav row: Back + Rescan
        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);
        TextView backBtn = makeManageBtn(ctx, pal, "\u2190 " + D4TLocale.pick("Back to Animations", "Kembali ke Animasi"), false);
        backBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.h = SUBMENU_ADDONS;
                show(host);
            }
        });
        LinearLayout.LayoutParams bLp = new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.3f);
        bLp.rightMargin = gap;
        topRow.addView(backBtn, bLp);

        TextView scanBtn = makeManageBtn(ctx, pal, D4TLocale.pick("Auto Scan", "Scan Otomatis"), true);
        scanBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { triggerRescan(host); }
        });
        topRow.addView(scanBtn, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));
        parent.addView(topRow);

        // Manual Add Card
        LinearLayout formCard = new LinearLayout(ctx);
        formCard.setOrientation(LinearLayout.VERTICAL);
        formCard.setBackground(makeRoundedBox(pal.cardBg, pal.border, pal.strokePx, pal.cardRadiusPx));
        int fPad = a.i.r(ctx, 10.0f);
        formCard.setPadding(fPad, fPad, fPad, fPad);
        LinearLayout.LayoutParams fLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        fLp.topMargin = gap;

        TextView formHdr = new TextView(ctx);
        formHdr.setText(D4TLocale.pick("ADD CUSTOM ANIMATION", "TAMBAH ANIMASI KUSTOM"));
        formHdr.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        formHdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
        formHdr.setTextColor(pal.accent);
        formCard.addView(formHdr);

        final EditText titleEt = makeInput(ctx, pal, D4TLocale.pick("Display Title (e.g. Custom Dance)", "Judul (cth: Dance Kustom)"), sDraftTitle);
        final EditText dictEt  = makeInput(ctx, pal, D4TLocale.pick("Anim Dict (e.g. custom@dance)", "Anim Dict (cth: custom@dance)"), sDraftDict);
        final EditText clipEt  = makeInput(ctx, pal, D4TLocale.pick("Anim Clip Name (e.g. dance_01)", "Anim Clip (cth: dance_01)"), sDraftClip);
        sManageTitleEt = new WeakReference<>(titleEt);
        sManageDictEt  = new WeakReference<>(dictEt);
        sManageClipEt  = new WeakReference<>(clipEt);

        LinearLayout.LayoutParams inpLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        inpLp.topMargin = a.i.r(ctx, 6.0f);
        formCard.addView(titleEt, inpLp);
        formCard.addView(dictEt, inpLp);
        formCard.addView(clipEt, inpLp);

        TextView addBtn = makeManageBtn(ctx, pal, "+ " + D4TLocale.pick("Add Animation", "Tambah Animasi"), true);
        addBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                String t = sanitizeField(titleEt.getText() != null ? titleEt.getText().toString() : "");
                String d = sanitizeToken(dictEt.getText() != null ? dictEt.getText().toString() : "").toLowerCase(Locale.ROOT);
                String c = sanitizeToken(clipEt.getText() != null ? clipEt.getText().toString() : "");
                if (d.isEmpty() || c.isEmpty()) {
                    host.w(D4TLocale.pick("Enter Anim Dict and Clip Name", "Isi Anim Dict dan Nama Clip"));
                    return;
                }
                if (t.isEmpty()) {
                    t = AnimAddOnScanner.formatDisplayName(d, c);
                }
                ArrayList<String[]> list = load(host.c);
                list.add(new String[]{ t, d, c });
                save(host.c, list);
                clearDraftInputs();
                a.i.w(host.a, clipEt);
                host.w(D4TLocale.pick("Added: ", "Ditambahkan: ") + t);
                show(host);
            }
        });
        LinearLayout.LayoutParams addLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        addLp.topMargin = a.i.r(ctx, 8.0f);
        formCard.addView(addBtn, addLp);
        parent.addView(formCard, fLp);

        // Saved List Section
        TextView savedHdr = new TextView(ctx);
        savedHdr.setText(D4TLocale.pick("SAVED ADD-ON ANIMATIONS", "ANIMASI ADD-ON TERSIMPAN") + " (" + saved.size() + ")");
        savedHdr.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        savedHdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
        savedHdr.setTextColor(pal.textMuted);
        LinearLayout.LayoutParams shLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        shLp.topMargin = a.i.r(ctx, 12.0f);
        parent.addView(savedHdr, shLp);

        if (saved.isEmpty()) {
            TextView none = new TextView(ctx);
            none.setText(D4TLocale.pick("No saved custom animations yet.", "Belum ada animasi kustom tersimpan."));
            none.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            none.setTextColor(pal.textMuted);
            none.setPadding(0, a.i.r(ctx, 4.0f), 0, a.i.r(ctx, 4.0f));
            parent.addView(none);
        } else {
            for (int i = 0; i < saved.size(); i++) {
                final int idx = i;
                final String[] item = saved.get(i);
                LinearLayout row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setGravity(Gravity.CENTER_VERTICAL);
                row.setBackground(makeRoundedBox(pal.cardBg, pal.border, pal.strokePx, pal.pillRadiusPx));
                int rp = a.i.r(ctx, 8.0f);
                row.setPadding(rp, rp, rp, rp);
                LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
                rlp.topMargin = a.i.r(ctx, 5.0f);

                LinearLayout info = new LinearLayout(ctx);
                info.setOrientation(LinearLayout.VERTICAL);
                TextView t1 = new TextView(ctx);
                t1.setText(item[0]);
                t1.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
                t1.setTextColor(pal.textPrimary);
                t1.setSingleLine(true);
                t1.setEllipsize(TextUtils.TruncateAt.END);
                info.addView(t1);
                TextView t2 = new TextView(ctx);
                t2.setText(item[1] + " / " + item[2]);
                t2.setTextSize(TypedValue.COMPLEX_UNIT_SP, 9.5f);
                t2.setTextColor(pal.textMuted);
                t2.setSingleLine(true);
                t2.setEllipsize(TextUtils.TruncateAt.END);
                info.addView(t2);
                row.addView(info, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

                TextView delBtn = makeManageBtn(ctx, pal, "\u2715", false);
                delBtn.setOnClickListener(new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        ArrayList<String[]> list = load(host.c);
                        if (idx >= 0 && idx < list.size()) {
                            list.remove(idx);
                            save(host.c, list);
                            show(host);
                        }
                    }
                });
                LinearLayout.LayoutParams dLp = new LinearLayout.LayoutParams(a.i.r(ctx, 34.0f), LinearLayout.LayoutParams.WRAP_CONTENT);
                dLp.leftMargin = a.i.r(ctx, 6.0f);
                row.addView(delBtn, dLp);
                parent.addView(row, rlp);
            }
        }

        // Auto-Detected Quick-Save Section
        if (detected != null && !detected.isEmpty()) {
            LinearLayout detRow = new LinearLayout(ctx);
            detRow.setOrientation(LinearLayout.HORIZONTAL);
            detRow.setGravity(Gravity.CENTER_VERTICAL);
            LinearLayout.LayoutParams dhLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            dhLp.topMargin = a.i.r(ctx, 12.0f);

            TextView detHdr = new TextView(ctx);
            detHdr.setText(D4TLocale.pick("AUTO-DETECTED ANIMATIONS", "ANIMASI TERDETEKSI OTOMATIS") + " (" + detected.size() + ")");
            detHdr.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            detHdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
            detHdr.setTextColor(pal.textMuted);
            detRow.addView(detHdr, new LinearLayout.LayoutParams(0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            TextView saveAllBtn = makeManageBtn(ctx, pal, "+ " + D4TLocale.pick("Save All", "Simpan Semua"), true);
            saveAllBtn.setOnClickListener(new View.OnClickListener() {
                @Override
                public void onClick(View v) {
                    ArrayList<String[]> list = load(host.c);
                    Set<String> existing = new HashSet<>();
                    for (String[] r : list) {
                        existing.add(r[1].toLowerCase(Locale.ROOT) + "|" + r[2].toLowerCase(Locale.ROOT));
                    }
                    int added = 0;
                    for (AnimAddOnScanner.AddOnAnim a : detected) {
                        String key = a.animDict.toLowerCase(Locale.ROOT) + "|" + a.animName.toLowerCase(Locale.ROOT);
                        if (existing.add(key)) {
                            list.add(new String[]{ sanitizeField(a.displayName), a.animDict, a.animName });
                            added++;
                        }
                    }
                    if (added > 0) save(host.c, list);
                    host.w(D4TLocale.pick("Saved ", "Tersimpan ") + added + " " + D4TLocale.tr("animations"));
                    show(host);
                }
            });
            detRow.addView(saveAllBtn);
            parent.addView(detRow, dhLp);
        }
    }

    private static EditText makeInput(Context ctx, Palette pal, String hint, String initial) {
        EditText et = new EditText(ctx);
        et.setHint(hint);
        et.setText(initial != null ? initial : "");
        et.setHintTextColor(pal.textMuted);
        et.setTextColor(pal.textPrimary);
        et.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f);
        et.setSingleLine(true);
        et.setBackground(makeRoundedBox(pal.searchBg, pal.border, pal.strokePx, pal.pillRadiusPx));
        int ph = a.i.r(ctx, 9.0f);
        int pv = a.i.r(ctx, 6.0f);
        et.setPadding(ph, pv, ph, pv);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        et.setImeOptions(EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        return et;
    }

    private static TextView makeManageBtn(Context ctx, Palette pal, String text, boolean accent) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        tv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", android.graphics.Typeface.BOLD));
        tv.setTextColor(accent ? pal.accentFg : pal.textPrimary);
        tv.setBackground(makeCardBg(
                accent ? pal.accentSoftBg : pal.cardBg,
                pal.cardPressBg,
                accent ? pal.accentBorder : pal.border,
                pal.strokePx, pal.pillRadiusPx));
        int ph = a.i.r(ctx, 8.0f);
        int pv = a.i.r(ctx, 7.0f);
        tv.setPadding(ph, pv, ph, pv);
        return tv;
    }

    private static void triggerRescan(final c.v host) {
        if (host == null) return;
        resetLiveFilter();
        host.w(D4TLocale.tr("Scanning add-on animations..."));
        AnimAddOnScanner.scanAsync(host.a, true, new AnimAddOnScanner.ScanCallback() {
            @Override
            public void onScanComplete(List<AnimAddOnScanner.AddOnAnim> anims) {
                int n = anims != null ? anims.size() : 0;
                String csv = buildDictsCsv(anims);
                if (!csv.isEmpty()) requestLiveDictFilter(host, csv);
                host.w(D4TLocale.pick("Detected ", "Terdeteksi ") + n + " " + D4TLocale.tr("animations"));
                if (host.u && (SUBMENU_ADDONS.equals(host.h) || SUBMENU_MANAGE.equals(host.h))) {
                    refreshAddOnsLiveOrRebuild(host);
                }
            }
        });
    }

    // -------------------------------------------------------------------------
    // Persistence (addon_anims_v1 in SharedPreferences)
    // -------------------------------------------------------------------------

    public static ArrayList<String[]> load(f.a prefs) {
        ArrayList<String[]> out = new ArrayList<>();
        if (prefs == null || prefs.a == null) return out;
        String raw = "";
        try { raw = prefs.a.getString(PREF_KEY, ""); } catch (Throwable ignored) {}
        if (raw == null || raw.isEmpty()) return out;
        String[] lines = raw.split("\n");
        LinkedHashMap<String, String[]> dedup = new LinkedHashMap<>();
        for (int i = 0; i < lines.length; i++) {
            String line = lines[i].trim();
            if (line.isEmpty()) continue;
            String[] parts = line.split("\t");
            if (parts.length < 3) continue;
            String t = sanitizeField(parts[0]);
            String d = sanitizeToken(parts[1]).toLowerCase(Locale.ROOT);
            String c = sanitizeToken(parts[2]);
            if (d.isEmpty() || c.isEmpty()) continue;
            if (t.isEmpty()) t = AnimAddOnScanner.formatDisplayName(d, c);
            dedup.put(d + "|" + c.toLowerCase(Locale.ROOT), new String[]{ t, d, c });
        }
        out.addAll(dedup.values());
        return out;
    }

    public static void save(f.a prefs, List<String[]> list) {
        if (prefs == null || prefs.a == null) return;
        StringBuilder sb = new StringBuilder();
        if (list != null) {
            for (int i = 0; i < list.size(); i++) {
                String[] r = list.get(i);
                if (r == null || r.length < 3) continue;
                String t = sanitizeField(r[0]);
                String d = sanitizeToken(r[1]).toLowerCase(Locale.ROOT);
                String c = sanitizeToken(r[2]);
                if (d.isEmpty() || c.isEmpty()) continue;
                if (t.isEmpty()) t = AnimAddOnScanner.formatDisplayName(d, c);
                if (sb.length() > 0) sb.append('\n');
                sb.append(t).append('\t').append(d).append('\t').append(c);
            }
        }
        try {
            prefs.a.edit().putString(PREF_KEY, sb.toString()).apply();
        } catch (Throwable ignored) {}
    }

    private static String sanitizeField(String s) {
        if (s == null) return "";
        return s.replace('\t', ' ').replace('\n', ' ').replace('\r', ' ').replace('|', ' ').trim();
    }

    private static String sanitizeToken(String s) {
        if (s == null) return "";
        String trimmed = s.trim();
        StringBuilder sb = new StringBuilder(trimmed.length());
        for (int i = 0; i < trimmed.length() && sb.length() < 120; i++) {
            char ch = trimmed.charAt(i);
            if ((ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')
                    || (ch >= '0' && ch <= '9') || ch == '_' || ch == '-' || ch == '@' || ch == '.' || ch == '/') {
                sb.append(ch);
            }
        }
        return sb.toString();
    }
}
