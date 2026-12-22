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
import android.os.SystemClock;
import android.text.Editable;
import android.text.InputType;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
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
import java.util.List;
import java.util.Locale;
import java.util.Set;

/**
 * Redesigned Hybrid 2-Column Grid panel for "Add-On Vehicle" (veh_addons) and
 * "Manage Car List" (veh_manage_cars):
 *   - Inline debounced (~80ms) live search bar with clear action
 *   - 2-column uniform rounded cards (12dp radius, 1dp hairline borders, theme-aware tokens)
 *   - Lightweight Canvas-drawn vehicle silhouettes (zero PNG/bitmap allocation)
 *   - Recycled 12-card view pool + < 1 / N > pagination for zero RAM/layout bloat with 200+ add-ons
 *   - 100% real detected Add-On vehicles (CarAddOnScanner) + saved custom cars (addon_cars_v1)
 */
public final class CarAddOnPanel {
    public static final String SUBMENU_ADDONS = "veh_addons";
    public static final String SUBMENU_MANAGE = "veh_manage_cars";

    private static final int PAGE_SIZE = 12; // 6 rows x 2 columns
    private static final long SEARCH_DEBOUNCE_MS = 80L;

    // Vehicle silhouette classes (pure Canvas vector, zero bitmaps)
    private static final int VTYPE_SEDAN = 0;
    private static final int VTYPE_SPORT = 1;
    private static final int VTYPE_SUV   = 2;
    private static final int VTYPE_BIKE  = 3;
    private static final int VTYPE_HELI  = 4;
    private static final int VTYPE_PLANE = 5;
    private static final int VTYPE_BOAT  = 6;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static volatile String sLiveMaskKey = null;
    private static volatile String sLiveMask = null;
    private static volatile int sLiveMaskValidCount = 0;
    private static volatile long sLastZeroMaskMs = 0L;
    private static volatile long sLastLiveCheckMs = 0L;
    private static volatile boolean sLiveMaskHasUnmounted = false;
    private static volatile boolean sLiveCheckRunning = false;

    private static WeakReference<EditText> sManageTitleEt = null;
    private static WeakReference<EditText> sManageCodeEt = null;
    private static String sDraftTitle = "";
    private static String sDraftCode = "";

    private static AddOnGridSession sActiveSession = null;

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

    private CarAddOnPanel() {}

    // -------------------------------------------------------------------------
    // Public Interface Contract (100% preserved)
    // -------------------------------------------------------------------------

    public static void resetLiveFilter() {
        sLiveMaskKey = null;
        sLiveMask = null;
        sLiveMaskValidCount = 0;
        sLastZeroMaskMs = 0L;
        sLastLiveCheckMs = 0L;
        sLiveMaskHasUnmounted = false;
        sLiveCheckRunning = false;
    }

    public static boolean isCustomSubmenu(String submenuId) {
        return SUBMENU_ADDONS.equals(submenuId) || SUBMENU_MANAGE.equals(submenuId);
    }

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

        ArrayList<String[]> saved = loadSafe(host.c);
        final List<CarAddOnScanner.AddOnCar> rawDetected = CarAddOnScanner.getCachedCars();
        final String activeSub = host.h;
        final String codesCsv = buildCodesCsv(rawDetected);

        triggerLiveFilterCheckIfNeeded(host, activeSub, rawDetected, codesCsv);

        Set<String> unloadedCodes = new HashSet<>();
        ArrayList<CarAddOnScanner.AddOnCar> unmountedCars = new ArrayList<>();
        List<CarAddOnScanner.AddOnCar> detected = applyLiveFilter(rawDetected, codesCsv, unmountedCars, unloadedCodes);

        // Kick off zero-lag background scan (or 3s TTL signature check) on BOTH screens
        CarAddOnScanner.scanAsync(host.a, false, new CarAddOnScanner.ScanCallback() {
            @Override
            public void onScanComplete(List<CarAddOnScanner.AddOnCar> cars) {
                if (host.u && activeSub != null && activeSub.equals(host.h)) {
                    if (SUBMENU_MANAGE.equals(host.h)) {
                        if (!isManageInputActive()) show(host);
                    } else {
                        refreshAddOnsLiveOrRebuild(host);
                    }
                }
            }
        });

        // Custom panels have their own inline search bar (also prevents disabled global search leak)
        AddOnCarPanel.setGlobalSearchEnabled(host, false);

        if (SUBMENU_MANAGE.equals(host.h)) {
            sv.removeAllViews();
            LinearLayout content = new LinearLayout(ctx);
            content.setOrientation(LinearLayout.VERTICAL);
            int pad = a.i.r(ctx, 10.0f);
            content.setPadding(pad, pad, pad, pad);

            ArrayList<CarAddOnScanner.AddOnCar> allDetected = new ArrayList<>(detected.size() + unmountedCars.size());
            allDetected.addAll(detected);
            allDetected.addAll(unmountedCars);
            buildManage(host, content, ctx, theme, allDetected, saved, unloadedCodes);
            host.u(true);
            sv.addView(content);
            host.z();
            updateChrome(host,
                    (allDetected.size() + saved.size()) + " " + D4TLocale.tr("cars"),
                    D4TLocale.tr("Add or remove custom add-on vehicles."));
        } else {
            // Build or cleanly rebuild the 2-column hybrid grid session
            detachActiveSession();
            sv.removeAllViews();
            host.u(false);
            sv.scrollTo(0, 0);

            LinearLayout content = new LinearLayout(ctx);
            content.setOrientation(LinearLayout.VERTICAL);
            int padH = a.i.r(ctx, 10.0f);
            int padV = a.i.r(ctx, 8.0f);
            content.setPadding(padH, padV, padH, padV);

            final AddOnGridSession session = new AddOnGridSession(host, sv, ctx, theme);
            sActiveSession = session;
            session.buildInto(content, detected, unmountedCars, saved, unloadedCodes);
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

    private static void triggerLiveFilterCheckIfNeeded(
            final c.v host, final String activeSub,
            List<CarAddOnScanner.AddOnCar> rawDetected, final String codesCsv) {
        long nowMs = SystemClock.uptimeMillis();
        boolean needLiveCheck = D4ExtClient.isConnected() && !rawDetected.isEmpty() && !sLiveCheckRunning
                && (!codesCsv.equals(sLiveMaskKey)
                    || (sLiveMaskValidCount == 0 && (nowMs - sLastZeroMaskMs) >= 2500L)
                    || (sLiveMaskHasUnmounted && (nowMs - sLastLiveCheckMs) >= 5000L));
        if (!needLiveCheck) return;

        sLiveCheckRunning = true;
        final int expectLen = rawDetected.size();
        D4ExtClient.execAsync("ext_veh_filter_models:" + codesCsv, true, new D4ExtClient.ReplyCallback() {
            @Override public void onReply(String res) {
                sLiveCheckRunning = false;
                if (res != null && res.startsWith("OK:")) {
                    String mask = res.substring(3);
                    if (mask.length() == expectLen) {
                        int ones = 0;
                        for (int k = 0; k < mask.length(); k++) {
                            if (mask.charAt(k) == '1') ones++;
                        }
                        boolean changed = !mask.equals(sLiveMask) || !codesCsv.equals(sLiveMaskKey);
                        sLiveMaskKey = codesCsv;
                        sLiveMask = mask;
                        sLiveMaskValidCount = ones;
                        long doneMs = SystemClock.uptimeMillis();
                        sLastLiveCheckMs = doneMs;
                        sLiveMaskHasUnmounted = (ones < expectLen);
                        if (ones == 0) {
                            sLastZeroMaskMs = doneMs;
                        }
                        if (changed && host.u && activeSub != null && activeSub.equals(host.h)) {
                            if (SUBMENU_MANAGE.equals(host.h)) {
                                if (!isManageInputActive()) show(host);
                            } else {
                                refreshAddOnsLiveOrRebuild(host);
                            }
                        }
                    }
                }
            }
        });
    }

    private static void refreshAddOnsLiveOrRebuild(c.v host) {
        AddOnGridSession cur = sActiveSession;
        if (cur != null && cur.isBoundTo(host) && SUBMENU_ADDONS.equals(host.h)) {
            ArrayList<String[]> saved = loadSafe(host.c);
            List<CarAddOnScanner.AddOnCar> rawDetected = CarAddOnScanner.getCachedCars();
            String codesCsv = buildCodesCsv(rawDetected);
            Set<String> unloadedCodes = new HashSet<>();
            ArrayList<CarAddOnScanner.AddOnCar> unmountedCars = new ArrayList<>();
            List<CarAddOnScanner.AddOnCar> detected = applyLiveFilter(rawDetected, codesCsv, unmountedCars, unloadedCodes);
            cur.updateDataInPlace(detected, unmountedCars, saved, unloadedCodes);
            triggerLiveFilterCheckIfNeeded(host, SUBMENU_ADDONS, rawDetected, codesCsv);
            return;
        }
        show(host);
    }

    private static void detachActiveSession() {
        AddOnGridSession cur = sActiveSession;
        if (cur != null) {
            cur.dispose();
            sActiveSession = null;
        }
    }

    // -------------------------------------------------------------------------
    // Live-Filter & Draft Helpers (100% preserved)
    // -------------------------------------------------------------------------

    private static g.a resolveTheme(c.v host) {
        if (host == null) return null;
        if (host.t != null && host.t.a != null) return host.t.a;
        if (host.n != null && host.n.j != null && host.n.j.a != null) return host.n.j.a;
        return null;
    }

    private static boolean isManageInputActive() {
        EditText t = sManageTitleEt != null ? sManageTitleEt.get() : null;
        EditText c = sManageCodeEt != null ? sManageCodeEt.get() : null;
        if (t != null && (t.hasFocus() || t.getText().length() > 0)) return true;
        if (c != null && (c.hasFocus() || c.getText().length() > 0)) return true;
        return false;
    }

    private static void captureDraftInputs() {
        EditText t = sManageTitleEt != null ? sManageTitleEt.get() : null;
        EditText c = sManageCodeEt != null ? sManageCodeEt.get() : null;
        if (t != null) sDraftTitle = t.getText() != null ? t.getText().toString() : "";
        if (c != null) sDraftCode = c.getText() != null ? c.getText().toString() : "";
    }

    private static void clearDraftInputs() {
        sDraftTitle = "";
        sDraftCode = "";
        sManageTitleEt = null;
        sManageCodeEt = null;
    }

    private static String buildCodesCsv(List<CarAddOnScanner.AddOnCar> cars) {
        if (cars == null || cars.isEmpty()) return "";
        StringBuilder sb = new StringBuilder(cars.size() * 12);
        for (int i = 0; i < cars.size(); i++) {
            if (i > 0) sb.append(',');
            sb.append(cars.get(i).modelCode);
        }
        return sb.toString();
    }

    private static List<CarAddOnScanner.AddOnCar> applyLiveFilter(
            List<CarAddOnScanner.AddOnCar> raw, String csvKey,
            List<CarAddOnScanner.AddOnCar> outUnmounted, Set<String> outUnloaded) {
        if (raw == null || raw.isEmpty()) return raw;
        String mask = (csvKey != null && csvKey.equals(sLiveMaskKey)) ? sLiveMask : null;
        if (mask == null || mask.length() != raw.size()) return raw;
        int validCount = 0;
        for (int i = 0; i < mask.length(); i++) {
            if (mask.charAt(i) == '1') validCount++;
        }
        ArrayList<CarAddOnScanner.AddOnCar> out = new ArrayList<>(raw.size());
        for (int i = 0; i < raw.size(); i++) {
            CarAddOnScanner.AddOnCar car = raw.get(i);
            boolean liveOk = (mask.charAt(i) == '1');
            if (!liveOk) {
                if (car.fromFallback) {
                    if (validCount > 0) continue;
                    out.add(car);
                    continue;
                }
                if (outUnloaded != null) {
                    outUnloaded.add(car.modelCode.toLowerCase(Locale.ROOT));
                }
                if (validCount > 0 && outUnmounted != null) {
                    outUnmounted.add(car);
                    continue;
                }
            }
            out.add(car);
        }
        return out;
    }

    private static void spawnDetectedCar(final c.v host, final CarAddOnScanner.AddOnCar car, Set<String> unloadedCodes) {
        if (host == null || car == null) return;
        if (sLiveMaskValidCount > 0 && unloadedCodes != null
                && unloadedCodes.contains(car.modelCode.toLowerCase(Locale.ROOT))) {
            if (D4ExtClient.isConnected()) {
                final String code = car.modelCode;
                D4ExtClient.sendLatest(car, "ext_veh_is_valid:" + code, new D4ExtClient.ReplyCallback() {
                    @Override public void onReply(String res) {
                        String trimmed = (res != null) ? res.trim() : "";
                        if ("0".equals(trimmed)) {
                            host.w(D4TLocale.tr("Add-on not mounted in game (check dlclist.xml / mods)") + ": " + code);
                        } else if ("1".equals(trimmed)) {
                            resetLiveFilter();
                            DualVehicleCatalog.spawnAddOn(host, code);
                        } else {
                            host.w("Vehicle spawn unavailable");
                        }
                    }
                });
                return;
            }
            host.w(D4TLocale.tr("Add-on not mounted in game (check dlclist.xml / mods)") + ": " + car.modelCode);
            return;
        }
        DualVehicleCatalog.spawnAddOn(host, car.modelCode);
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
        final int panelBg;
        final int cardBg;
        final int cardPressBg;
        final int searchBg;
        final int stageBg;
        final int border;
        final int accent;
        final int accentSoftBg;
        final int accentBorder;
        final int accentFg;
        final int textPrimary;
        final int textMuted;
        final int warnMuted;
        final int cardRadiusPx;
        final int pillRadiusPx;
        final int strokePx;

        Palette(Context ctx, g.a theme) {
            this.light = theme.i();
            this.panelBg = theme.h;
            this.accent = theme.n != 0 ? (theme.n | 0xFF000000) : 0xFF14E0E8;
            this.cardBg = deriveCardBg(theme, light);
            this.cardPressBg = blendColor(cardBg, accent, light ? 0.16f : 0.20f);
            this.searchBg = deriveSearchBg(theme, cardBg, light);
            this.stageBg = light
                    ? withAlpha(0x000F172A, 14)
                    : withAlpha(0x00FFFFFF, 14);
            this.border = deriveHairlineBorder(theme, light);
            this.accentSoftBg = blendColor(cardBg, accent, light ? 0.14f : 0.18f);
            this.accentBorder = withAlpha(accent, light ? 140 : 155);
            this.accentFg = a.i.L(theme.i != 0 ? theme.i : 0xFFFFFFFF, accentSoftBg, 4.5d);
            this.textPrimary = a.i.L(theme.i != 0 ? theme.i : (light ? 0xFF0F172A : 0xFFF1F5F9), cardBg, 4.5d);
            int rawMuted = theme.v != 0 ? theme.v : (theme.j != 0 ? theme.j : (light ? 0xFF64748B : 0xFF8B9DB5));
            this.textMuted = a.i.L(rawMuted, cardBg, 3.2d);
            this.warnMuted = a.i.L(light ? 0xFFB45309 : 0xFFFBBF24, cardBg, 3.2d);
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
        return withAlpha(shiftRgb(base, light ? -10 : 14), alpha);
    }

    private static int deriveSearchBg(g.a theme, int cardBg, boolean light) {
        int base = theme.h;
        int alpha = Math.min(245, Math.max(210, (cardBg >>> 24) & 0xFF));
        return withAlpha(shiftRgb(base, light ? -5 : 8), alpha);
    }

    private static int deriveHairlineBorder(g.a theme, boolean light) {
        int q = theme.q;
        int qa = (q >>> 24) & 0xFF;
        if (q != 0 && qa >= 20) {
            int capped = Math.min(light ? 56 : 64, Math.max(28, qa));
            return withAlpha(q, capped);
        }
        return light ? 0x260F172A : 0x28FFFFFF;
    }

    private static int rgbDistance(int c1, int c2) {
        int dr = Math.abs(((c1 >>> 16) & 0xFF) - ((c2 >>> 16) & 0xFF));
        int dg = Math.abs(((c1 >>> 8) & 0xFF) - ((c2 >>> 8) & 0xFF));
        int db = Math.abs((c1 & 0xFF) - (c2 & 0xFF));
        return (dr + dg + db) / 3;
    }

    private static int shiftRgb(int argb, int delta) {
        int a = (argb >>> 24) & 0xFF;
        int r = clamp255(((argb >>> 16) & 0xFF) + delta);
        int g = clamp255(((argb >>> 8) & 0xFF) + delta);
        int b = clamp255((argb & 0xFF) + delta);
        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    private static int blendColor(int bg, int fg, float ratio) {
        int a = (bg >>> 24) & 0xFF;
        float inv = 1.0f - ratio;
        int r = clamp255(Math.round(((bg >>> 16) & 0xFF) * inv + ((fg >>> 16) & 0xFF) * ratio));
        int g = clamp255(Math.round(((bg >>> 8) & 0xFF) * inv + ((fg >>> 8) & 0xFF) * ratio));
        int b = clamp255(Math.round((bg & 0xFF) * inv + (fg & 0xFF) * ratio));
        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    private static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((clamp255(alpha)) << 24);
    }

    private static int clamp255(int v) {
        return v < 0 ? 0 : (v > 255 ? 255 : v);
    }

    private static StateListDrawable makeCardSelector(
            int normalBg, int pressBg, int normalBorder, int pressBorder, int radiusPx, int strokePx) {
        GradientDrawable pressed = new GradientDrawable();
        pressed.setColor(pressBg);
        pressed.setCornerRadius((float) radiusPx);
        pressed.setStroke(strokePx, pressBorder);

        GradientDrawable normal = new GradientDrawable();
        normal.setColor(normalBg);
        normal.setCornerRadius((float) radiusPx);
        normal.setStroke(strokePx, normalBorder);

        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[] { android.R.attr.state_pressed }, pressed);
        sld.addState(new int[] { android.R.attr.state_focused }, pressed);
        sld.addState(new int[] {}, normal);
        return sld;
    }

    // -------------------------------------------------------------------------
    // Unified Add-On Car Entry Model + Recycled 12-Slot 2-Column Grid Session
    // -------------------------------------------------------------------------

    private static final class CarEntry {
        final String displayName;
        final String modelCode;
        final String subtitle;
        final String searchBlob;
        final int vehicleType;
        final boolean unmounted;
        final CarAddOnScanner.AddOnCar detectedCar; // null if saved-only

        CarEntry(String displayName, String modelCode, String subtitle,
                 String searchBlob, int vehicleType, boolean unmounted,
                 CarAddOnScanner.AddOnCar detectedCar) {
            this.displayName = displayName;
            this.modelCode = modelCode;
            this.subtitle = subtitle;
            this.searchBlob = searchBlob;
            this.vehicleType = vehicleType;
            this.unmounted = unmounted;
            this.detectedCar = detectedCar;
        }
    }

    private static final class CardSlot {
        final LinearLayout root;
        final VehicleThumbView thumb;
        final TextView titleTv;
        final TextView subTv;
        CarEntry bound;

        CardSlot(LinearLayout root, VehicleThumbView thumb, TextView titleTv, TextView subTv) {
            this.root = root;
            this.thumb = thumb;
            this.titleTv = titleTv;
            this.subTv = subTv;
        }
    }

    private static final class AddOnGridSession {
        final WeakReference<c.v> hostRef;
        final WeakReference<ScrollView> svRef;
        final Context ctx;
        final Palette pal;

        final List<CarEntry> allEntries = new ArrayList<>();
        final List<CarEntry> filteredEntries = new ArrayList<>();
        Set<String> unloadedCodes = new HashSet<>();

        final LinearLayout[] gridRows = new LinearLayout[PAGE_SIZE / 2];
        final CardSlot[] slots = new CardSlot[PAGE_SIZE];

        EditText searchEt;
        TextView clearBtn;
        TextView manageLabelTv;
        LinearLayout searchWrap;
        GradientDrawable searchBgDrawable;
        SearchIconView searchIcon;
        LinearLayout emptyWrap;
        TextView emptyTitleTv;
        TextView emptySubTv;
        LinearLayout pagerWrap;
        TextView pagerInfoTv;
        TextView pagerPrevBtn;
        TextView pagerLabelTv;
        TextView pagerNextBtn;

        String currentQuery = "";
        int currentPage = 0;
        int totalPages = 1;
        final int gridGapPx;
        boolean disposed = false;

        final Runnable filterRunnable = new Runnable() {
            @Override public void run() {
                if (disposed) return;
                applyFilterAndBind(true);
            }
        };

        AddOnGridSession(c.v host, ScrollView sv, Context ctx, g.a theme) {
            this.hostRef = new WeakReference<>(host);
            this.svRef = new WeakReference<>(sv);
            this.ctx = ctx;
            this.pal = new Palette(ctx, theme);
            this.gridGapPx = a.i.r(ctx, 8.0f);
        }

        boolean isBoundTo(c.v host) {
            if (disposed || host == null) return false;
            c.v h = hostRef.get();
            ScrollView sv = svRef.get();
            return h == host && sv != null && sv == host.B && sv.getChildCount() > 0;
        }

        void dispose() {
            disposed = true;
            MAIN.removeCallbacks(filterRunnable);
        }

        void buildInto(LinearLayout parent,
                       List<CarAddOnScanner.AddOnCar> detected,
                       List<CarAddOnScanner.AddOnCar> unmountedCars,
                       ArrayList<String[]> saved,
                       Set<String> unloaded) {
            final c.v host = hostRef.get();
            if (host == null) return;

            int gap = a.i.r(ctx, 8.0f);

            // 1. Inline Search Bar ("🔍 Cari Add-On Vehicle...")
            buildSearchBar(parent, host, gap);

            // 2. Compact Action Strip (Manage Car List + Rescan)
            buildActionStrip(parent, host, saved.size(), gap);

            // 3. Recycled 2-Column Grid (6 rows x 2 uniform cards = 12 slots max in RAM)
            buildRecycledGrid(parent, host, gap);

            // 4. Empty / Scanning State Box
            buildEmptyState(parent, gap);

            // 5. Flexible spacer to anchor pagination bar neatly at bottom of panel
            View flexSpacer = new View(ctx);
            parent.addView(flexSpacer, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, 0, 1.0f));

            // 6. Pagination Footer Bar (ⓘ hint + < 1 / N > when > 1 page)
            buildPaginationBar(parent, host);

            rebuildEntryList(detected, unmountedCars, saved, unloaded);
            applyFilterAndBind(false);
        }

        void updateDataInPlace(List<CarAddOnScanner.AddOnCar> detected,
                               List<CarAddOnScanner.AddOnCar> unmountedCars,
                               ArrayList<String[]> saved,
                               Set<String> unloaded) {
            if (disposed) return;
            if (manageLabelTv != null) {
                manageLabelTv.setText(D4TLocale.pick("Manage Car List", "Kelola Daftar Mobil")
                        + " (" + saved.size() + ")");
            }
            rebuildEntryList(detected, unmountedCars, saved, unloaded);
            applyFilterAndBind(false);
        }

        private void rebuildEntryList(List<CarAddOnScanner.AddOnCar> detected,
                                      List<CarAddOnScanner.AddOnCar> unmountedCars,
                                      ArrayList<String[]> saved,
                                      Set<String> unloaded) {
            allEntries.clear();
            unloadedCodes = unloaded != null ? unloaded : new HashSet<String>();

            // Index saved custom cars by lowercase modelCode so custom titles override cleanly without duplicates
            LinkedHashMap<String, String[]> savedByCode = new LinkedHashMap<>();
            if (saved != null) {
                for (String[] entry : saved) {
                    if (entry != null && entry.length >= 2 && entry[1] != null) {
                        String codeKey = entry[1].trim().toLowerCase(Locale.ROOT);
                        if (!codeKey.isEmpty() && !savedByCode.containsKey(codeKey)) {
                            savedByCode.put(codeKey, entry);
                        }
                    }
                }
            }

            Set<String> addedCodes = new HashSet<>();

            // Group 1: Auto-Detected Mounted Add-On Cars (primary)
            if (detected != null) {
                for (int i = 0; i < detected.size(); i++) {
                    CarAddOnScanner.AddOnCar car = detected.get(i);
                    String codeKey = car.modelCode.toLowerCase(Locale.ROOT);
                    addedCodes.add(codeKey);
                    String[] customSaved = savedByCode.get(codeKey);
                    String title = (customSaved != null && customSaved[0] != null && !customSaved[0].isEmpty())
                            ? customSaved[0] : car.displayName;
                    String sub = formatDetectedSubtitle(car.sourcePack, car.modelCode);
                    String blob = (title + " " + car.modelCode + " " + (car.sourcePack != null ? car.sourcePack : ""))
                            .toLowerCase(Locale.ROOT);
                    int vType = classifyVehicleType(car.modelCode, title, car.sourcePack);
                    allEntries.add(new CarEntry(title, car.modelCode, sub, blob, vType, false, car));
                }
            }

            // Group 2: Saved Custom Cars not already shown in mounted auto-detected list
            for (String[] entry : savedByCode.values()) {
                String title = entry[0];
                String code = entry[1];
                String codeKey = code.toLowerCase(Locale.ROOT);
                if (addedCodes.contains(codeKey)) continue;
                addedCodes.add(codeKey);
                String sub = D4TLocale.pick("Saved Add-On", "Add-On Tersimpan") + " \u2022 " + code;
                String blob = (title + " " + code + " saved custom").toLowerCase(Locale.ROOT);
                int vType = classifyVehicleType(code, title, "");
                allEntries.add(new CarEntry(title, code, sub, blob, vType, false, null));
            }

            // Group 3: Unmounted disk-only detected cars (kept visible with live-check spawn)
            if (unmountedCars != null) {
                for (int i = 0; i < unmountedCars.size(); i++) {
                    CarAddOnScanner.AddOnCar car = unmountedCars.get(i);
                    String codeKey = car.modelCode.toLowerCase(Locale.ROOT);
                    if (addedCodes.contains(codeKey)) continue;
                    addedCodes.add(codeKey);
                    String sub = D4TLocale.pick("Not Mounted", "Belum Ter-mount") + " \u2022 " + car.modelCode;
                    String blob = (car.displayName + " " + car.modelCode + " " + (car.sourcePack != null ? car.sourcePack : ""))
                            .toLowerCase(Locale.ROOT);
                    int vType = classifyVehicleType(car.modelCode, car.displayName, car.sourcePack);
                    allEntries.add(new CarEntry(car.displayName, car.modelCode, sub, blob, vType, true, car));
                }
            }
        }

        private void buildSearchBar(LinearLayout parent, final c.v host, int gap) {
            searchWrap = new LinearLayout(ctx);
            searchWrap.setOrientation(LinearLayout.HORIZONTAL);
            searchWrap.setGravity(Gravity.CENTER_VERTICAL);
            int padH = a.i.r(ctx, 10.0f);
            searchWrap.setPadding(padH, 0, a.i.r(ctx, 6.0f), 0);
            searchWrap.setMinimumHeight(a.i.r(ctx, 38.0f));
            applySearchBoxBg(false);

            searchIcon = new SearchIconView(ctx, pal.textMuted);
            int iconSz = a.i.r(ctx, 16.0f);
            LinearLayout.LayoutParams iconLp = new LinearLayout.LayoutParams(iconSz, iconSz);
            iconLp.rightMargin = a.i.r(ctx, 8.0f);
            searchWrap.addView(searchIcon, iconLp);

            float uiScale = TrainerUiStyle.uiScaleOf(host);
            searchEt = new EditText(ctx);
            searchEt.setBackground(null);
            searchEt.setSingleLine(true);
            searchEt.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
            searchEt.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
            searchEt.setHint(D4TLocale.pick("Search Add-On Vehicle...", "Cari Add-On Vehicle..."));
            searchEt.setTextColor(pal.textPrimary);
            searchEt.setHintTextColor(pal.textMuted);
            searchEt.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_INPUT_DP * uiScale);
            searchEt.setTypeface(PerfRuntime.getTypeface("sans-serif", 0));
            searchEt.setPadding(0, a.i.r(ctx, 6.0f), 0, a.i.r(ctx, 6.0f));
            searchEt.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    AddOnCarPanel.focusInput(host, searchEt);
                    applySearchBoxBg(true);
                }
            });
            searchEt.setOnFocusChangeListener(new View.OnFocusChangeListener() {
                @Override public void onFocusChange(View v, boolean hasFocus) {
                    applySearchBoxBg(hasFocus);
                    if (!hasFocus) {
                        host.u(false);
                    }
                }
            });
            searchEt.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                @Override public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (actionId == EditorInfo.IME_ACTION_SEARCH || actionId == EditorInfo.IME_ACTION_DONE) {
                        dismissSearchFocus(host);
                        return true;
                    }
                    return false;
                }
            });
            searchEt.addTextChangedListener(new TextWatcher() {
                @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
                @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
                @Override public void afterTextChanged(Editable s) {
                    if (disposed) return;
                    String next = s != null ? s.toString().trim() : "";
                    if (clearBtn != null) {
                        clearBtn.setVisibility(next.isEmpty() ? View.GONE : View.VISIBLE);
                    }
                    if (!next.equals(currentQuery)) {
                        currentQuery = next;
                        MAIN.removeCallbacks(filterRunnable);
                        MAIN.postDelayed(filterRunnable, SEARCH_DEBOUNCE_MS);
                    }
                }
            });
            searchWrap.addView(searchEt, new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            clearBtn = new TextView(ctx);
            clearBtn.setText("\u2715");
            clearBtn.setTextColor(pal.textMuted);
            clearBtn.setTextSize(12.0f);
            clearBtn.setGravity(Gravity.CENTER);
            int clrSz = a.i.r(ctx, 28.0f);
            clearBtn.setVisibility(View.GONE);
            clearBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    searchEt.setText("");
                    dismissSearchFocus(host);
                    MAIN.removeCallbacks(filterRunnable);
                    currentQuery = "";
                    applyFilterAndBind(true);
                }
            });
            searchWrap.addView(clearBtn, new LinearLayout.LayoutParams(clrSz, clrSz));

            LinearLayout.LayoutParams wrapLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            wrapLp.bottomMargin = gap;
            parent.addView(searchWrap, wrapLp);
        }

        private void applySearchBoxBg(boolean focused) {
            if (searchWrap == null) return;
            if (searchBgDrawable == null) {
                searchBgDrawable = new GradientDrawable();
                searchBgDrawable.setColor(pal.searchBg);
                searchBgDrawable.setCornerRadius((float) pal.pillRadiusPx);
                searchWrap.setBackground(searchBgDrawable);
            }
            searchBgDrawable.setStroke(pal.strokePx, focused ? pal.accentBorder : pal.border);
            if (searchIcon != null) {
                searchIcon.setTintColor(focused ? pal.accent : pal.textMuted);
            }
        }

        private void dismissSearchFocus(c.v host) {
            if (searchEt != null) {
                searchEt.clearFocus();
                a.i.w(host.a, searchEt);
            }
            applySearchBoxBg(false);
            host.u(false);
        }

        private void buildActionStrip(LinearLayout parent, final c.v host, int savedCount, int gap) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            int btnH = a.i.r(ctx, 34.0f);
            int padH = a.i.r(ctx, 10.0f);

            // Manage Car List pill (accent-tinted surface + 1dp accent hairline border)
            LinearLayout managePill = new LinearLayout(ctx);
            managePill.setOrientation(LinearLayout.HORIZONTAL);
            managePill.setGravity(Gravity.CENTER);
            managePill.setPadding(padH, 0, padH, 0);
            managePill.setBackground(makeCardSelector(
                    pal.accentSoftBg, pal.cardPressBg, pal.accentBorder, pal.accent,
                    pal.pillRadiusPx, pal.strokePx));

            ActionIconView manageIcon = new ActionIconView(ctx, ActionIconView.ICON_MANAGE, pal.accent);
            int icSz = a.i.r(ctx, 14.0f);
            LinearLayout.LayoutParams miLp = new LinearLayout.LayoutParams(icSz, icSz);
            miLp.rightMargin = a.i.r(ctx, 6.0f);
            managePill.addView(manageIcon, miLp);

            manageLabelTv = new TextView(ctx);
            manageLabelTv.setText(D4TLocale.pick("Manage Car List", "Kelola Daftar Mobil") + " (" + savedCount + ")");
            manageLabelTv.setTextColor(pal.accentFg);
            manageLabelTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP,
                    TrainerDesignTokens.FONT_CONTROL_DP * TrainerUiStyle.uiScaleOf(host));
            manageLabelTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
            manageLabelTv.setSingleLine(true);
            manageLabelTv.setEllipsize(TextUtils.TruncateAt.END);
            managePill.addView(manageLabelTv);

            managePill.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    dismissSearchFocus(host);
                    host.j(SUBMENU_MANAGE);
                }
            });

            LinearLayout.LayoutParams manageLp = new LinearLayout.LayoutParams(0, btnH, 1.0f);
            manageLp.rightMargin = gap;
            row.addView(managePill, manageLp);

            // Rescan pill (subtle elevated surface + 1dp hairline border)
            LinearLayout rescanPill = new LinearLayout(ctx);
            rescanPill.setOrientation(LinearLayout.HORIZONTAL);
            rescanPill.setGravity(Gravity.CENTER);
            rescanPill.setPadding(padH, 0, padH, 0);
            rescanPill.setBackground(makeCardSelector(
                    pal.cardBg, pal.cardPressBg, pal.border, pal.accentBorder,
                    pal.pillRadiusPx, pal.strokePx));

            ActionIconView refreshIcon = new ActionIconView(ctx, ActionIconView.ICON_REFRESH, pal.textPrimary);
            LinearLayout.LayoutParams riLp = new LinearLayout.LayoutParams(icSz, icSz);
            riLp.rightMargin = a.i.r(ctx, 5.0f);
            rescanPill.addView(refreshIcon, riLp);

            TextView rescanTv = new TextView(ctx);
            rescanTv.setText(D4TLocale.pick("Rescan", "Pindai Ulang"));
            rescanTv.setTextColor(pal.textPrimary);
            rescanTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP,
                    TrainerDesignTokens.FONT_CONTROL_DP * TrainerUiStyle.uiScaleOf(host));
            rescanTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
            rescanTv.setSingleLine(true);
            rescanPill.addView(rescanTv);

            rescanPill.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    dismissSearchFocus(host);
                    triggerForceScan(host, SUBMENU_ADDONS);
                }
            });

            row.addView(rescanPill, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT, btnH));

            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            rowLp.bottomMargin = gap;
            parent.addView(row, rowLp);
        }

        private void buildRecycledGrid(LinearLayout parent, final c.v host, int gap) {
            int rowCount = PAGE_SIZE / 2;
            float uiScale = TrainerUiStyle.uiScaleOf(host);
            int cardMinH = a.i.r(ctx, 64.0f);
            int padH = a.i.r(ctx, 9.0f);
            int padV = a.i.r(ctx, 9.0f);
            int thumbW = a.i.r(ctx, 44.0f);
            int thumbH = a.i.r(ctx, 32.0f);
            int thumbGap = a.i.r(ctx, 8.0f);

            for (int r = 0; r < rowCount; r++) {
                LinearLayout row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                row.setBaselineAligned(false);
                row.setVisibility(View.GONE);
                gridRows[r] = row;

                for (int col = 0; col < 2; col++) {
                    int idx = r * 2 + col;
                    LinearLayout card = new LinearLayout(ctx);
                    card.setOrientation(LinearLayout.HORIZONTAL);
                    card.setGravity(Gravity.CENTER_VERTICAL);
                    card.setMinimumHeight(cardMinH);
                    card.setPadding(padH, padV, padH, padV);
                    card.setBackground(makeCardSelector(
                            pal.cardBg, pal.cardPressBg, pal.border, pal.accentBorder,
                            pal.cardRadiusPx, pal.strokePx));

                    VehicleThumbView thumb = new VehicleThumbView(ctx, pal);
                    LinearLayout.LayoutParams tLp = new LinearLayout.LayoutParams(thumbW, thumbH);
                    tLp.rightMargin = thumbGap;
                    card.addView(thumb, tLp);

                    LinearLayout textCol = new LinearLayout(ctx);
                    textCol.setOrientation(LinearLayout.VERTICAL);
                    textCol.setGravity(Gravity.CENTER_VERTICAL);

                    TextView titleTv = new TextView(ctx);
                    titleTv.setTextColor(pal.textPrimary);
                    titleTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP * uiScale);
                    titleTv.setTypeface(PerfRuntime.getTypeface("sans-serif", 1));
                    titleTv.setSingleLine(false);
                    titleTv.setMaxLines(4);
                    titleTv.setIncludeFontPadding(false);
                    textCol.addView(titleTv);

                    TextView subTv = new TextView(ctx);
                    subTv.setTextColor(pal.textMuted);
                    subTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_SUB_DP * uiScale);
                    subTv.setTypeface(PerfRuntime.getTypeface("sans-serif", 0));
                    subTv.setSingleLine(false);
                    subTv.setMaxLines(4);
                    subTv.setIncludeFontPadding(false);
                    LinearLayout.LayoutParams sLp = new LinearLayout.LayoutParams(
                            LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
                    sLp.topMargin = a.i.r(ctx, 2.5f);
                    textCol.addView(subTv, sLp);

                    card.addView(textCol, new LinearLayout.LayoutParams(
                            0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

                    final CardSlot slot = new CardSlot(card, thumb, titleTv, subTv);
                    card.setOnClickListener(new View.OnClickListener() {
                        @Override public void onClick(View v) {
                            CarEntry entry = slot.bound;
                            if (entry == null) return;
                            host.o();
                            dismissSearchFocus(host);
                            if (entry.detectedCar != null) {
                                spawnDetectedCar(host, entry.detectedCar, unloadedCodes);
                            } else {
                                DualVehicleCatalog.spawnAddOn(host, entry.modelCode);
                            }
                        }
                    });
                    slots[idx] = slot;

                    LinearLayout.LayoutParams cLp = new LinearLayout.LayoutParams(
                            0, LinearLayout.LayoutParams.MATCH_PARENT, 1.0f);
                    if (col == 0) cLp.rightMargin = gap;
                    row.addView(card, cLp);
                }

                LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
                rowLp.bottomMargin = gap;
                parent.addView(row, rowLp);
            }
        }

        private void buildEmptyState(LinearLayout parent, int gap) {
            emptyWrap = new LinearLayout(ctx);
            emptyWrap.setOrientation(LinearLayout.VERTICAL);
            emptyWrap.setGravity(Gravity.CENTER);
            int padH = a.i.r(ctx, 16.0f);
            int padV = a.i.r(ctx, 20.0f);
            emptyWrap.setPadding(padH, padV, padH, padV);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(pal.cardBg);
            bg.setCornerRadius((float) pal.cardRadiusPx);
            bg.setStroke(pal.strokePx, pal.border);
            emptyWrap.setBackground(bg);

            VehicleThumbView icon = new VehicleThumbView(ctx, pal);
            icon.bind(VTYPE_SPORT, true);
            LinearLayout.LayoutParams iLp = new LinearLayout.LayoutParams(
                    a.i.r(ctx, 56.0f), a.i.r(ctx, 38.0f));
            iLp.bottomMargin = a.i.r(ctx, 8.0f);
            emptyWrap.addView(icon, iLp);

            emptyTitleTv = new TextView(ctx);
            emptyTitleTv.setTextColor(pal.textPrimary);
            emptyTitleTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP);
            emptyTitleTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
            emptyTitleTv.setGravity(Gravity.CENTER);
            emptyWrap.addView(emptyTitleTv);

            emptySubTv = new TextView(ctx);
            emptySubTv.setTextColor(pal.textMuted);
            emptySubTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_SUB_DP);
            emptySubTv.setGravity(Gravity.CENTER);
            LinearLayout.LayoutParams subLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            subLp.topMargin = a.i.r(ctx, 4.0f);
            emptyWrap.addView(emptySubTv, subLp);

            emptyWrap.setVisibility(View.GONE);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            lp.topMargin = a.i.r(ctx, 4.0f);
            lp.bottomMargin = gap;
            parent.addView(emptyWrap, lp);
        }

        private void buildPaginationBar(LinearLayout parent, final c.v host) {
            pagerWrap = new LinearLayout(ctx);
            pagerWrap.setOrientation(LinearLayout.HORIZONTAL);
            pagerWrap.setGravity(Gravity.CENTER_VERTICAL);
            int padH = a.i.r(ctx, 10.0f);
            int padV = a.i.r(ctx, 6.0f);
            pagerWrap.setPadding(padH, padV, a.i.r(ctx, 6.0f), padV);
            GradientDrawable bg = new GradientDrawable();
            bg.setColor(pal.searchBg);
            bg.setCornerRadius((float) pal.pillRadiusPx);
            bg.setStroke(pal.strokePx, pal.border);
            pagerWrap.setBackground(bg);

            ActionIconView infoIc = new ActionIconView(ctx, ActionIconView.ICON_INFO, pal.textMuted);
            int icSz = a.i.r(ctx, 14.0f);
            LinearLayout.LayoutParams icLp = new LinearLayout.LayoutParams(icSz, icSz);
            icLp.rightMargin = a.i.r(ctx, 6.0f);
            pagerWrap.addView(infoIc, icLp);

            pagerInfoTv = new TextView(ctx);
            pagerInfoTv.setTextColor(pal.textMuted);
            pagerInfoTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP,
                    TrainerDesignTokens.FONT_FOOTER_DP * TrainerUiStyle.uiScaleOf(host));
            pagerInfoTv.setSingleLine(false);
            pagerInfoTv.setMaxLines(2);
            pagerWrap.addView(pagerInfoTv, new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            int navW = a.i.r(ctx, 32.0f);
            int navH = a.i.r(ctx, 28.0f);

            pagerPrevBtn = makePagerArrowBtn("\u2039", navW, navH);
            pagerPrevBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (currentPage > 0) {
                        host.o();
                        currentPage--;
                        bindCurrentPage(true);
                    }
                }
            });
            pagerWrap.addView(pagerPrevBtn, new LinearLayout.LayoutParams(navW, navH));

            pagerLabelTv = new TextView(ctx);
            pagerLabelTv.setTextColor(pal.textPrimary);
            pagerLabelTv.setTextSize(11.5f);
            pagerLabelTv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
            pagerLabelTv.setGravity(Gravity.CENTER);
            pagerLabelTv.setMinWidth(a.i.r(ctx, 44.0f));
            pagerWrap.addView(pagerLabelTv, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));

            pagerNextBtn = makePagerArrowBtn("\u203A", navW, navH);
            pagerNextBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    if (currentPage + 1 < totalPages) {
                        host.o();
                        currentPage++;
                        bindCurrentPage(true);
                    }
                }
            });
            pagerWrap.addView(pagerNextBtn, new LinearLayout.LayoutParams(navW, navH));

            pagerWrap.setVisibility(View.GONE);
            LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            lp.topMargin = a.i.r(ctx, 2.0f);
            parent.addView(pagerWrap, lp);
        }

        private TextView makePagerArrowBtn(String glyph, int w, int h) {
            TextView tv = new TextView(ctx);
            tv.setText(glyph);
            tv.setTextSize(17.0f);
            tv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
            tv.setGravity(Gravity.CENTER);
            tv.setIncludeFontPadding(false);
            tv.setMinWidth(w);
            tv.setMinHeight(h);
            tv.setBackground(makeCardSelector(
                    pal.cardBg, pal.cardPressBg, pal.border, pal.accentBorder,
                    a.i.r(ctx, 8.0f), pal.strokePx));
            return tv;
        }

        void applyFilterAndBind(boolean resetPage) {
            if (disposed) return;
            filteredEntries.clear();
            String q = currentQuery != null ? currentQuery.trim().toLowerCase(Locale.ROOT) : "";
            if (q.isEmpty()) {
                filteredEntries.addAll(allEntries);
            } else {
                for (int i = 0; i < allEntries.size(); i++) {
                    CarEntry e = allEntries.get(i);
                    if (e.searchBlob.contains(q)) {
                        filteredEntries.add(e);
                    }
                }
            }
            totalPages = Math.max(1, (filteredEntries.size() + PAGE_SIZE - 1) / PAGE_SIZE);
            if (resetPage || currentPage >= totalPages) {
                currentPage = 0;
            }
            bindCurrentPage(false);
        }

        private void bindCurrentPage(boolean scrollTop) {
            int total = filteredEntries.size();
            if (total == 0) {
                for (int r = 0; r < gridRows.length; r++) {
                    gridRows[r].setVisibility(View.GONE);
                }
                for (int i = 0; i < slots.length; i++) {
                    slots[i].bound = null;
                }
                emptyWrap.setVisibility(View.VISIBLE);
                if (!CarAddOnScanner.hasScannedOnce() && CarAddOnScanner.isScanning() && currentQuery.isEmpty()) {
                    emptyTitleTv.setText(D4TLocale.tr("Scanning add-on cars..."));
                    emptySubTv.setText(D4TLocale.pick(
                            "Inspecting active mods & dlcpacks folders.",
                            "Memeriksa folder mods & dlcpacks yang aktif."));
                } else if (!currentQuery.isEmpty()) {
                    emptyTitleTv.setText(D4TLocale.pick(
                            "No matching Add-On Vehicles",
                            "Tidak ada Add-On Vehicle yang cocok"));
                    emptySubTv.setText("\"" + currentQuery + "\"");
                } else {
                    emptyTitleTv.setText(D4TLocale.pick(
                            "No Add-On Vehicles Installed",
                            "Belum Ada Add-On Vehicle"));
                    emptySubTv.setText(D4TLocale.tr(
                            "No add-on cars detected automatically. Install vehicle mods or use Manage Car List."));
                }
                pagerWrap.setVisibility(View.GONE);
                syncFooterChrome();
                return;
            }

            emptyWrap.setVisibility(View.GONE);
            int start = currentPage * PAGE_SIZE;
            int end = Math.min(total, start + PAGE_SIZE);
            int pageCount = end - start;

            int rowCount = PAGE_SIZE / 2;
            for (int r = 0; r < rowCount; r++) {
                int leftIdx = r * 2;
                int rightIdx = leftIdx + 1;
                if (leftIdx >= pageCount) {
                    gridRows[r].setVisibility(View.GONE);
                    slots[leftIdx].bound = null;
                    slots[rightIdx].bound = null;
                    continue;
                }
                gridRows[r].setVisibility(View.VISIBLE);
                bindSlot(slots[leftIdx], filteredEntries.get(start + leftIdx));
                LinearLayout.LayoutParams leftLp =
                        (LinearLayout.LayoutParams) slots[leftIdx].root.getLayoutParams();
                if (rightIdx < pageCount) {
                    if (leftLp != null && leftLp.rightMargin != gridGapPx) {
                        leftLp.rightMargin = gridGapPx;
                        slots[leftIdx].root.setLayoutParams(leftLp);
                    }
                    bindSlot(slots[rightIdx], filteredEntries.get(start + rightIdx));
                } else {
                    // Adaptive full-width span on odd final card (ZERO empty right-hand gap!)
                    if (leftLp != null && leftLp.rightMargin != 0) {
                        leftLp.rightMargin = 0;
                        slots[leftIdx].root.setLayoutParams(leftLp);
                    }
                    slots[rightIdx].bound = null;
                    slots[rightIdx].root.setVisibility(View.GONE);
                    slots[rightIdx].root.setClickable(false);
                    slots[rightIdx].root.setEnabled(false);
                }
            }

            if (totalPages > 1) {
                pagerWrap.setVisibility(View.VISIBLE);
                pagerInfoTv.setText((start + 1) + "\u2013" + end + " / " + total + " "
                        + D4TLocale.tr("cars"));
                pagerLabelTv.setText((currentPage + 1) + " / " + totalPages);
                boolean hasPrev = currentPage > 0;
                boolean hasNext = (currentPage + 1) < totalPages;
                pagerPrevBtn.setEnabled(hasPrev);
                pagerPrevBtn.setTextColor(hasPrev ? pal.accent : withAlpha(pal.textMuted, 96));
                pagerNextBtn.setEnabled(hasNext);
                pagerNextBtn.setTextColor(hasNext ? pal.accent : withAlpha(pal.textMuted, 96));
            } else {
                pagerWrap.setVisibility(View.GONE);
            }

            if (scrollTop) {
                ScrollView sv = svRef.get();
                if (sv != null) sv.scrollTo(0, 0);
            }
            syncFooterChrome();
        }

        private void bindSlot(CardSlot slot, CarEntry entry) {
            slot.bound = entry;
            slot.root.setVisibility(View.VISIBLE);
            slot.root.setClickable(true);
            slot.root.setEnabled(true);
            slot.titleTv.setText(entry.displayName);
            slot.subTv.setText(entry.subtitle);
            slot.subTv.setTextColor(entry.unmounted ? pal.warnMuted : pal.textMuted);
            slot.thumb.bind(entry.vehicleType, entry.unmounted);
        }

        void syncFooterChrome() {
            c.v host = hostRef.get();
            if (host == null) return;
            String countStr = (totalPages > 1)
                    ? ((currentPage + 1) + " / " + totalPages)
                    : (filteredEntries.size() + " " + D4TLocale.tr("cars"));
            String descStr = D4TLocale.tr("Tap a car to spawn using Spawn Settings.");
            updateChrome(host, countStr, descStr);
        }
    }

    private static String formatDetectedSubtitle(String sourcePack, String modelCode) {
        if (sourcePack != null) {
            String p = sourcePack.trim();
            String lo = p.toLowerCase(Locale.ROOT);
            if (!p.isEmpty()
                    && !lo.equals("mods")
                    && !lo.equals("update.rpf")
                    && !lo.equals("update2.rpf")
                    && !lo.equals(modelCode != null ? modelCode.toLowerCase(Locale.ROOT) : "")) {
                return "Add-On \u2022 " + p;
            }
        }
        return "Vehicle Add-On";
    }

    // -------------------------------------------------------------------------
    // Vehicle Silhouette Classifier (pure string matching, 0 allocations)
    // -------------------------------------------------------------------------

    private static int classifyVehicleType(String modelCode, String displayName, String sourcePack) {
        String s = ((modelCode != null ? modelCode : "") + " "
                + (displayName != null ? displayName : "") + " "
                + (sourcePack != null ? sourcePack : "")).toLowerCase(Locale.ROOT);

        if (containsAny(s, "heli", "chopper", "apache", "blackhawk", "uh60", "mh60", "ah64",
                "ec135", "as350", "aw139", "bell4", "maverick", "buzzard", "cargobob",
                "valkyrie", "akula", "savage", "sparrow", "frogger", "havok", "volatus", "conada")) {
            return VTYPE_HELI;
        }
        if (containsAny(s, "boat", "yacht", "ship", "jetski", "jetmax", "seashark", "speedboat",
                "dinghy", "submersible", "submarine", "frigate", "destroyer", "ferry",
                "tug", "longfin", "marquis")) {
            return VTYPE_BOAT;
        }
        if (containsAny(s, "plane", "jet", "boeing", "airbus", "cessna", "f16", "f18", "f22",
                "f35", "su27", "su35", "su57", "mig15", "mig21", "mig29", "mig31", "c130",
                "hercules", "spitfire", "lazer", "hydra", "raiju", "titan", "shamal", "luxor",
                "dodo", "besra", "avenger", "blimp")) {
            return VTYPE_PLANE;
        }
        if (containsAny(s, "bike", "moto", "scooter", "pcx", "nmax", "aerox", "vario", "beat",
                "mio", "vespa", "ninja", "zx10", "zx6", "zx25", "h2r", "cbr", "cb150", "crf", "klx",
                "r1m", "yzf", "mt07", "mt09", "gsxr", "gsx", "s1000rr", "panigale", "ducati",
                "kawasaki", "yamaha", "ktm", "harley", "aprilia", "hayabusa", "rxking", "satria",
                "vixion", "bati", "hakuchou", "faggio", "sanchez", "oppressor", "akuma", "shinobi",
                "reever", "manchez", "pcj", "vader", "shotaro", "rrocket", "diablous")) {
            return VTYPE_BIKE;
        }
        if (containsAny(s, "suv", "truck", "pickup", "van", "bus", "jeep", "hummer", "g63", "g500",
                "gwagon", "urus", "escalade", "tahoe", "suburban", "landcruiser", "fortuner",
                "pajero", "hilux", "ranger", "raptor", "ram1500", "ram2500", "dodge_ram", "trx",
                "f150", "f250", "f350", "silverado", "defender", "wrangler", "bronco", "rubicon",
                "sprinter", "transit", "hiace", "innova", "avanza", "xpander", "x5", "x6", "x7",
                "q7", "q8", "cayenne", "macan", "gle", "gls", "velar", "evoque", "scania", "actros",
                "hino", "canter", "fuso", "ambulance", "firetruck", "police", "sheriff", "granger",
                "baller", "cavalcade", "sandking", "insurgent", "nightshark", "dubsta", "patriot",
                "burrito", "youga", "boxville")) {
            return VTYPE_SUV;
        }
        if (containsAny(s, "ferrari", "lambo", "aventador", "huracan", "revuelto", "porsche",
                "911", "gt3", "gt2", "mclaren", "bugatti", "chiron", "veyron", "koenigsegg",
                "pagani", "supra", "gtr", "r32", "r33", "r34", "r35", "rx7", "rx8", "nsx",
                "corvette", "viper", "aston", "r8", "amg", "m2", "m3", "m4", "m5", "m8",
                "f8", "488", "458", "812", "sf90", "720s", "765lt", "p1", "silvia", "s13", "s14",
                "s15", "ae86", "350z", "370z", "mustang", "camaro", "challenger", "charger",
                "hellcat", "zl1", "z06", "zr1", "srt", "drift", "jdm", "lbwk", "widebody",
                "super", "sport", "gt", "rs", "turbo", "zentorno", "adder", "elegy", "turismo",
                "infernus", "cheetah", "krieger", "emerus", "ignus", "sultan", "jester", "banshee")) {
            return VTYPE_SPORT;
        }
        return VTYPE_SEDAN;
    }

    private static boolean containsAny(String haystack, String... needles) {
        for (int i = 0; i < needles.length; i++) {
            if (haystack.contains(needles[i])) return true;
        }
        return false;
    }

    // -------------------------------------------------------------------------
    // Lightweight Pure-Canvas Vector Views (ZERO Bitmaps, ZERO onDraw Allocs)
    // -------------------------------------------------------------------------

    private static final class VehicleThumbView extends View {
        private final Palette pal;
        private int vType = VTYPE_SEDAN;
        private boolean muted = false;

        VehicleThumbView(Context ctx, Palette pal) {
            super(ctx);
            this.pal = pal;
        }

        void bind(int type, boolean unmounted) {
            if (this.vType != type || this.muted != unmounted) {
                this.vType = type;
                this.muted = unmounted;
                invalidate();
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            float w = getWidth();
            float h = getHeight();
            if (w <= 2f || h <= 2f) return;

            float rad = h * 0.24f;
            DRAW_RECT.set(0f, 0f, w, h);
            DRAW_FILL.setColor(pal.stageBg);
            c.drawRoundRect(DRAW_RECT, rad, rad, DRAW_FILL);

            // Harmonious body tint derived from theme accent & primary foreground
            int bodyCol;
            if (muted) {
                bodyCol = withAlpha(pal.textMuted, 170);
            } else {
                float tintMix = (vType == VTYPE_SPORT || vType == VTYPE_BIKE || vType == VTYPE_PLANE)
                        ? 0.42f : 0.22f;
                bodyCol = blendColor(pal.textPrimary, pal.accent, tintMix);
            }
            int glassCol = pal.light ? withAlpha(0x000F172A, 120) : withAlpha(0x00070B12, 185);
            int wheelCol = pal.light ? 0xFF1E293B : 0xFF0A0F18;
            int rimCol = withAlpha(pal.accent, muted ? 120 : 210);
            int gleamCol = withAlpha(pal.accent, muted ? 95 : 225);

            switch (vType) {
                case VTYPE_BIKE:
                    drawBike(c, w, h, bodyCol, wheelCol, rimCol, gleamCol);
                    break;
                case VTYPE_HELI:
                    drawHeli(c, w, h, bodyCol, glassCol, gleamCol);
                    break;
                case VTYPE_PLANE:
                    drawPlane(c, w, h, bodyCol, glassCol, gleamCol);
                    break;
                case VTYPE_BOAT:
                    drawBoat(c, w, h, bodyCol, glassCol, gleamCol);
                    break;
                case VTYPE_SUV:
                    drawSuv(c, w, h, bodyCol, glassCol, wheelCol, rimCol, gleamCol);
                    break;
                case VTYPE_SPORT:
                    drawSportCar(c, w, h, bodyCol, glassCol, wheelCol, rimCol, gleamCol);
                    break;
                default:
                    drawSedan(c, w, h, bodyCol, glassCol, wheelCol, rimCol, gleamCol);
                    break;
            }
        }

        private static void drawSportCar(Canvas c, float w, float h,
                                         int bodyCol, int glassCol, int wheelCol, int rimCol, int gleamCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.10f, h * 0.67f);
            DRAW_PATH.lineTo(w * 0.12f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.16f, h * 0.39f); // Rear spoiler lip
            DRAW_PATH.lineTo(w * 0.23f, h * 0.44f);
            DRAW_PATH.lineTo(w * 0.38f, h * 0.31f); // Fastback roofline
            DRAW_PATH.lineTo(w * 0.59f, h * 0.31f);
            DRAW_PATH.lineTo(w * 0.74f, h * 0.45f); // Low sleek hood
            DRAW_PATH.lineTo(w * 0.89f, h * 0.53f);
            DRAW_PATH.lineTo(w * 0.91f, h * 0.67f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Side window canopy
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.31f, h * 0.45f);
            DRAW_PATH.lineTo(w * 0.41f, h * 0.35f);
            DRAW_PATH.lineTo(w * 0.57f, h * 0.35f);
            DRAW_PATH.lineTo(w * 0.68f, h * 0.46f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(glassCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Headlight glint
            DRAW_FILL.setColor(gleamCol);
            DRAW_RECT.set(w * 0.83f, h * 0.53f, w * 0.89f, h * 0.59f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);

            drawWheel(c, w * 0.27f, h * 0.68f, h * 0.145f, wheelCol, rimCol);
            drawWheel(c, w * 0.74f, h * 0.68f, h * 0.145f, wheelCol, rimCol);
        }

        private static void drawSedan(Canvas c, float w, float h,
                                      int bodyCol, int glassCol, int wheelCol, int rimCol, int gleamCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.11f, h * 0.68f);
            DRAW_PATH.lineTo(w * 0.12f, h * 0.50f);
            DRAW_PATH.lineTo(w * 0.24f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.34f, h * 0.31f);
            DRAW_PATH.lineTo(w * 0.62f, h * 0.31f);
            DRAW_PATH.lineTo(w * 0.73f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.88f, h * 0.51f);
            DRAW_PATH.lineTo(w * 0.89f, h * 0.68f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.29f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.37f, h * 0.35f);
            DRAW_PATH.lineTo(w * 0.60f, h * 0.35f);
            DRAW_PATH.lineTo(w * 0.68f, h * 0.47f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(glassCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            DRAW_FILL.setColor(gleamCol);
            DRAW_RECT.set(w * 0.83f, h * 0.53f, w * 0.88f, h * 0.59f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);

            drawWheel(c, w * 0.28f, h * 0.69f, h * 0.14f, wheelCol, rimCol);
            drawWheel(c, w * 0.73f, h * 0.69f, h * 0.14f, wheelCol, rimCol);
        }

        private static void drawSuv(Canvas c, float w, float h,
                                    int bodyCol, int glassCol, int wheelCol, int rimCol, int gleamCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.12f, h * 0.68f);
            DRAW_PATH.lineTo(w * 0.14f, h * 0.28f);
            DRAW_PATH.lineTo(w * 0.60f, h * 0.28f);
            DRAW_PATH.lineTo(w * 0.70f, h * 0.44f);
            DRAW_PATH.lineTo(w * 0.88f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.89f, h * 0.68f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            DRAW_FILL.setColor(glassCol);
            DRAW_RECT.set(w * 0.19f, h * 0.33f, w * 0.40f, h * 0.47f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.44f, h * 0.33f);
            DRAW_PATH.lineTo(w * 0.58f, h * 0.33f);
            DRAW_PATH.lineTo(w * 0.66f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.44f, h * 0.47f);
            DRAW_PATH.close();
            c.drawPath(DRAW_PATH, DRAW_FILL);

            DRAW_FILL.setColor(gleamCol);
            DRAW_RECT.set(w * 0.83f, h * 0.50f, w * 0.88f, h * 0.57f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);

            drawWheel(c, w * 0.28f, h * 0.70f, h * 0.155f, wheelCol, rimCol);
            drawWheel(c, w * 0.74f, h * 0.70f, h * 0.155f, wheelCol, rimCol);
        }

        private static void drawBike(Canvas c, float w, float h,
                                     int bodyCol, int wheelCol, int rimCol, int gleamCol) {
            drawWheel(c, w * 0.26f, h * 0.68f, h * 0.165f, wheelCol, rimCol);
            drawWheel(c, w * 0.74f, h * 0.68f, h * 0.165f, wheelCol, rimCol);

            // Fork + chassis frame
            DRAW_STROKE.setColor(bodyCol);
            DRAW_STROKE.setStrokeWidth(Math.max(2f, h * 0.085f));
            c.drawLine(w * 0.26f, h * 0.68f, w * 0.46f, h * 0.52f, DRAW_STROKE);
            c.drawLine(w * 0.63f, h * 0.34f, w * 0.74f, h * 0.68f, DRAW_STROKE);

            // Sport fairing & tank/seat body
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.23f, h * 0.48f);
            DRAW_PATH.lineTo(w * 0.43f, h * 0.46f);
            DRAW_PATH.lineTo(w * 0.58f, h * 0.33f);
            DRAW_PATH.lineTo(w * 0.73f, h * 0.43f);
            DRAW_PATH.lineTo(w * 0.64f, h * 0.56f);
            DRAW_PATH.lineTo(w * 0.45f, h * 0.59f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Headlight glint
            DRAW_FILL.setColor(gleamCol);
            c.drawCircle(w * 0.72f, h * 0.42f, h * 0.055f, DRAW_FILL);
        }

        private static void drawHeli(Canvas c, float w, float h, int bodyCol, int glassCol, int gleamCol) {
            // Top rotor blade & mast
            DRAW_STROKE.setColor(gleamCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.5f, h * 0.065f));
            c.drawLine(w * 0.20f, h * 0.24f, w * 0.86f, h * 0.24f, DRAW_STROKE);
            c.drawLine(w * 0.54f, h * 0.24f, w * 0.54f, h * 0.37f, DRAW_STROKE);

            // Landing skids
            DRAW_STROKE.setColor(bodyCol);
            c.drawLine(w * 0.36f, h * 0.76f, w * 0.76f, h * 0.76f, DRAW_STROKE);
            c.drawLine(w * 0.44f, h * 0.64f, w * 0.42f, h * 0.76f, DRAW_STROKE);
            c.drawLine(w * 0.66f, h * 0.64f, w * 0.68f, h * 0.76f, DRAW_STROKE);

            // Tail boom + pod body
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.14f, h * 0.46f);
            DRAW_PATH.lineTo(w * 0.16f, h * 0.34f);
            DRAW_PATH.lineTo(w * 0.22f, h * 0.44f);
            DRAW_PATH.lineTo(w * 0.42f, h * 0.42f);
            DRAW_PATH.lineTo(w * 0.54f, h * 0.35f);
            DRAW_PATH.lineTo(w * 0.72f, h * 0.38f);
            DRAW_PATH.lineTo(w * 0.82f, h * 0.55f);
            DRAW_PATH.lineTo(w * 0.74f, h * 0.65f);
            DRAW_PATH.lineTo(w * 0.42f, h * 0.64f);
            DRAW_PATH.lineTo(w * 0.36f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.14f, h * 0.50f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Cockpit canopy
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.58f, h * 0.40f);
            DRAW_PATH.lineTo(w * 0.70f, h * 0.41f);
            DRAW_PATH.lineTo(w * 0.77f, h * 0.53f);
            DRAW_PATH.lineTo(w * 0.58f, h * 0.53f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(glassCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);
        }

        private static void drawPlane(Canvas c, float w, float h, int bodyCol, int glassCol, int gleamCol) {
            // Swept wing & sleek fuselage
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.12f, h * 0.55f);
            DRAW_PATH.lineTo(w * 0.18f, h * 0.30f); // Vertical tail fin
            DRAW_PATH.lineTo(w * 0.27f, h * 0.48f);
            DRAW_PATH.lineTo(w * 0.66f, h * 0.46f);
            DRAW_PATH.lineTo(w * 0.89f, h * 0.54f); // Nose cone
            DRAW_PATH.lineTo(w * 0.74f, h * 0.61f);
            DRAW_PATH.lineTo(w * 0.14f, h * 0.61f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Swept delta wing accent
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.42f, h * 0.56f);
            DRAW_PATH.lineTo(w * 0.58f, h * 0.56f);
            DRAW_PATH.lineTo(w * 0.46f, h * 0.74f);
            DRAW_PATH.lineTo(w * 0.35f, h * 0.74f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(gleamCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Canopy
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.56f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.67f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.74f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.56f, h * 0.52f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(glassCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);
        }

        private static void drawBoat(Canvas c, float w, float h, int bodyCol, int glassCol, int gleamCol) {
            // Hull
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.14f, h * 0.53f);
            DRAW_PATH.lineTo(w * 0.88f, h * 0.50f);
            DRAW_PATH.lineTo(w * 0.75f, h * 0.70f);
            DRAW_PATH.lineTo(w * 0.18f, h * 0.70f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Cabin
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.28f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.38f, h * 0.34f);
            DRAW_PATH.lineTo(w * 0.56f, h * 0.34f);
            DRAW_PATH.lineTo(w * 0.66f, h * 0.51f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(glassCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Waterline highlight
            DRAW_STROKE.setColor(gleamCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.5f, h * 0.06f));
            c.drawLine(w * 0.15f, h * 0.77f, w * 0.82f, h * 0.77f, DRAW_STROKE);
        }

        private static void drawWheel(Canvas c, float cx, float cy, float r, int tireCol, int rimCol) {
            DRAW_FILL.setColor(tireCol);
            c.drawCircle(cx, cy, r, DRAW_FILL);
            DRAW_FILL.setColor(rimCol);
            c.drawCircle(cx, cy, r * 0.46f, DRAW_FILL);
        }
    }

    private static final class SearchIconView extends View {
        private int tintColor;

        SearchIconView(Context ctx, int tintColor) {
            super(ctx);
            this.tintColor = tintColor;
        }

        void setTintColor(int color) {
            if (this.tintColor != color) {
                this.tintColor = color;
                invalidate();
            }
        }

        @Override
        protected void onDraw(Canvas c) {
            float s = Math.min(getWidth(), getHeight());
            if (s <= 2f) return;
            DRAW_STROKE.setColor(tintColor);
            DRAW_STROKE.setStrokeWidth(Math.max(1.6f, s * 0.12f));
            float r = s * 0.30f;
            float cx = s * 0.43f;
            float cy = s * 0.43f;
            c.drawCircle(cx, cy, r, DRAW_STROKE);
            c.drawLine(cx + r * 0.72f, cy + r * 0.72f, s * 0.86f, s * 0.86f, DRAW_STROKE);
        }
    }

    private static final class ActionIconView extends View {
        static final int ICON_MANAGE  = 0;
        static final int ICON_REFRESH = 1;
        static final int ICON_INFO    = 2;

        private final int kind;
        private final int tint;

        ActionIconView(Context ctx, int kind, int tint) {
            super(ctx);
            this.kind = kind;
            this.tint = tint;
        }

        @Override
        protected void onDraw(Canvas c) {
            float s = Math.min(getWidth(), getHeight());
            if (s <= 2f) return;
            float sw = Math.max(1.5f, s * 0.125f);
            DRAW_STROKE.setColor(tint);
            DRAW_STROKE.setStrokeWidth(sw);

            if (kind == ICON_MANAGE) {
                // 3 crisp list/slider lines
                c.drawLine(s * 0.16f, s * 0.28f, s * 0.84f, s * 0.28f, DRAW_STROKE);
                c.drawLine(s * 0.16f, s * 0.52f, s * 0.84f, s * 0.52f, DRAW_STROKE);
                c.drawLine(s * 0.16f, s * 0.76f, s * 0.62f, s * 0.76f, DRAW_STROKE);
            } else if (kind == ICON_REFRESH) {
                DRAW_RECT.set(s * 0.18f, s * 0.18f, s * 0.82f, s * 0.82f);
                c.drawArc(DRAW_RECT, -50f, 290f, false, DRAW_STROKE);
                // Small arrowhead at top-right
                c.drawLine(s * 0.65f, s * 0.24f, s * 0.83f, s * 0.28f, DRAW_STROKE);
                c.drawLine(s * 0.79f, s * 0.12f, s * 0.83f, s * 0.28f, DRAW_STROKE);
            } else {
                // Circular info badge "i"
                c.drawCircle(s * 0.5f, s * 0.5f, s * 0.40f, DRAW_STROKE);
                DRAW_FILL.setColor(tint);
                c.drawCircle(s * 0.5f, s * 0.33f, Math.max(1.1f, s * 0.065f), DRAW_FILL);
                c.drawLine(s * 0.5f, s * 0.48f, s * 0.5f, s * 0.70f, DRAW_STROKE);
            }
        }
    }

    // -------------------------------------------------------------------------
    // Manage Car List Submenu (Modernized Styling + 100% Preserved Features)
    // -------------------------------------------------------------------------

    private static void buildManage(final c.v host, LinearLayout parent, Context ctx, g.a theme,
                                    final List<CarAddOnScanner.AddOnCar> detected,
                                    final ArrayList<String[]> saved,
                                    final Set<String> unloadedCodes) {
        Palette pal = new Palette(ctx, theme);
        int gap = a.i.r(ctx, 7.0f);
        int btnH = a.i.r(ctx, 36.0f);
        int accentFgSolid = a.i.L(pal.accent, pal.accent, 4.5d);

        // Top action row: Back to Add-On Vehicles + Auto Scan
        LinearLayout topRow = new LinearLayout(ctx);
        topRow.setOrientation(LinearLayout.HORIZONTAL);

        TextView backBtn = makePillButton(ctx, pal,
                D4TLocale.tr("BACK TO MY ADD ON CARS"),
                pal.accentSoftBg, pal.cardPressBg, pal.accentBorder, pal.accentFg);
        backBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                host.j(SUBMENU_ADDONS);
            }
        });
        LinearLayout.LayoutParams backLp = new LinearLayout.LayoutParams(0, btnH, 1.0f);
        backLp.rightMargin = gap;
        topRow.addView(backBtn, backLp);

        TextView scanBtn = makePillButton(ctx, pal,
                D4TLocale.tr("AUTO SCAN"),
                pal.cardBg, pal.cardPressBg, pal.border, pal.textPrimary);
        scanBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                triggerForceScan(host, SUBMENU_MANAGE);
            }
        });
        topRow.addView(scanBtn, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, btnH));

        LinearLayout.LayoutParams topLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        topLp.bottomMargin = a.i.r(ctx, 10.0f);
        parent.addView(topRow, topLp);

        // Section 1: Manual ADD CUSTOM CAR TO LIST form
        addSectionHeader(parent, ctx, pal, D4TLocale.tr("ADD CUSTOM CAR TO LIST"), gap);

        final EditText titleInput = styleInput(ctx, pal, "Title (e.g. Lada Vesta)");
        if (sDraftTitle != null && !sDraftTitle.isEmpty()) {
            titleInput.setText(sDraftTitle);
            titleInput.setSelection(sDraftTitle.length());
        }
        sManageTitleEt = new WeakReference<>(titleInput);
        titleInput.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { AddOnCarPanel.focusInput(host, titleInput); }
        });
        LinearLayout.LayoutParams titleLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        titleLp.bottomMargin = gap;
        parent.addView(titleInput, titleLp);

        LinearLayout codeRow = new LinearLayout(ctx);
        codeRow.setOrientation(LinearLayout.HORIZONTAL);

        final EditText codeInput = styleInput(ctx, pal, "Model code (e.g. vesta)");
        if (sDraftCode != null && !sDraftCode.isEmpty()) {
            codeInput.setText(sDraftCode);
            codeInput.setSelection(sDraftCode.length());
        }
        sManageCodeEt = new WeakReference<>(codeInput);
        codeInput.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) { AddOnCarPanel.focusInput(host, codeInput); }
        });
        codeRow.addView(codeInput, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

        TextView addBtn = makePillButton(ctx, pal,
                D4TLocale.tr("ADD"),
                pal.accent, blendColor(pal.accent, 0xFF000000, 0.15f), pal.accent, accentFgSolid);
        addBtn.setMinWidth(a.i.r(ctx, 64.0f));
        addBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                addCarManual(host, titleInput, codeInput);
            }
        });
        LinearLayout.LayoutParams addLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.MATCH_PARENT);
        addLp.leftMargin = gap;
        codeRow.addView(addBtn, addLp);

        LinearLayout.LayoutParams codeRowLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        codeRowLp.bottomMargin = a.i.r(ctx, 12.0f);
        parent.addView(codeRow, codeRowLp);

        // Section 2: Auto-Detected Add-On Cars (+ SAVE ALL / per-car +)
        Set<String> savedCodes = new HashSet<>(saved.size() * 2 + 4);
        for (String[] e : saved) {
            if (e != null && e.length >= 2 && e[1] != null) {
                savedCodes.add(e[1].trim().toLowerCase(Locale.ROOT));
            }
        }

        LinearLayout detHdrRow = new LinearLayout(ctx);
        detHdrRow.setOrientation(LinearLayout.HORIZONTAL);
        detHdrRow.setGravity(Gravity.CENTER_VERTICAL);

        TextView detHdr = new TextView(ctx);
        detHdr.setText(D4TLocale.tr("AUTO-DETECTED ADD-ON CARS") + " (" + detected.size() + ")");
        detHdr.setTextColor(pal.textMuted);
        detHdr.setTextSize(11.0f);
        detHdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
        detHdrRow.addView(detHdr, new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

        if (!detected.isEmpty()) {
            TextView saveAllBtn = makePillButton(ctx, pal,
                    D4TLocale.tr("+ SAVE ALL"),
                    pal.accentSoftBg, pal.cardPressBg, pal.accentBorder, pal.accentFg);
            saveAllBtn.setMinimumHeight(a.i.r(ctx, 28.0f));
            saveAllBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    saveAllDetectedCars(host, detected);
                }
            });
            LinearLayout.LayoutParams saLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            saLp.leftMargin = gap;
            detHdrRow.addView(saveAllBtn, saLp);
        }

        LinearLayout.LayoutParams detHdrLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        detHdrLp.bottomMargin = gap;
        parent.addView(detHdrRow, detHdrLp);

        if (!CarAddOnScanner.hasScannedOnce() && CarAddOnScanner.isScanning()) {
            addCenteredMessage(parent, ctx, pal, D4TLocale.tr("Scanning add-on cars..."));
        } else if (detected.isEmpty()) {
            TextView emptyDet = new TextView(ctx);
            emptyDet.setText(D4TLocale.tr("No add-on cars detected automatically. Install vehicle mods or add manually below."));
            emptyDet.setTextColor(pal.textMuted);
            emptyDet.setTextSize(12.0f);
            LinearLayout.LayoutParams edLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            edLp.bottomMargin = a.i.r(ctx, 10.0f);
            parent.addView(emptyDet, edLp);
        } else {
            for (int i = 0; i < detected.size(); i++) {
                final CarAddOnScanner.AddOnCar car = detected.get(i);
                final boolean alreadySaved = savedCodes.contains(car.modelCode.toLowerCase(Locale.ROOT));

                LinearLayout row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);

                TextView label = makeManageRowLabel(ctx, pal, car.displayName + " (" + car.modelCode + ")");
                label.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        host.o();
                        spawnDetectedCar(host, car, unloadedCodes);
                    }
                });
                row.addView(label, new LinearLayout.LayoutParams(
                        0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

                TextView saveOneBtn = alreadySaved
                        ? makePillButton(ctx, pal, "\u2713", pal.cardBg, pal.cardPressBg, pal.border, pal.accent)
                        : makePillButton(ctx, pal, "+", pal.accentSoftBg, pal.cardPressBg, pal.accentBorder, pal.accentFg);
                saveOneBtn.setMinWidth(a.i.r(ctx, 42.0f));
                saveOneBtn.setOnClickListener(new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        host.o();
                        if (alreadySaved) {
                            host.w(D4TLocale.tr("Already in saved list") + ": " + car.displayName);
                        } else {
                            saveSingleDetectedCar(host, car);
                        }
                    }
                });
                LinearLayout.LayoutParams soLp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.MATCH_PARENT);
                soLp.leftMargin = gap;
                row.addView(saveOneBtn, soLp);

                LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                        LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
                rowLp.bottomMargin = gap;
                parent.addView(row, rowLp);
            }
            parent.addView(new View(ctx), new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, a.i.r(ctx, 4.0f)));
        }

        // Section 3: SAVED CARS (N) with delete buttons (translated base label BEFORE formatting!)
        addSectionHeader(parent, ctx, pal,
                D4TLocale.pick("SAVED CARS", "MOBIL TERSIMPAN") + " (" + saved.size() + ")", gap);

        if (saved.isEmpty()) {
            TextView empty = new TextView(ctx);
            empty.setText(D4TLocale.tr("No saved cars yet."));
            empty.setTextColor(pal.textMuted);
            empty.setTextSize(12.5f);
            parent.addView(empty);
            return;
        }

        for (int i = 0; i < saved.size(); i++) {
            final int idx = i;
            String[] entry = saved.get(i);
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);

            TextView label = makeManageRowLabel(ctx, pal, entry[0] + " (" + entry[1] + ")");
            row.addView(label, new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            TextView delBtn = makePillButton(ctx, pal, "\u2715",
                    0x28DC2626, 0x55DC2626, 0xAAEF4444, pal.light ? 0xFFB91C1C : 0xFFFCA5A5);
            delBtn.setMinWidth(a.i.r(ctx, 42.0f));
            delBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    deleteSavedCar(host, idx);
                }
            });
            LinearLayout.LayoutParams delLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.MATCH_PARENT);
            delLp.leftMargin = gap;
            row.addView(delBtn, delLp);

            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            rowLp.bottomMargin = gap;
            parent.addView(row, rowLp);
        }
    }

    private static EditText styleInput(Context ctx, Palette pal, String hintEn) {
        EditText et = new EditText(ctx);
        et.setSingleLine(true);
        et.setInputType(InputType.TYPE_CLASS_TEXT | InputType.TYPE_TEXT_FLAG_NO_SUGGESTIONS);
        et.setImeOptions(EditorInfo.IME_ACTION_DONE | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        et.setHint(D4TLocale.tr(hintEn));
        et.setTextColor(pal.textPrimary);
        et.setHintTextColor(pal.textMuted);
        et.setTextSize(13.0f);
        et.setMinimumHeight(a.i.r(ctx, 38.0f));
        int ph = a.i.r(ctx, 10.0f);
        int pv = a.i.r(ctx, 6.0f);
        et.setPadding(ph, pv, ph, pv);
        et.setBackground(makeCardSelector(
                pal.searchBg, pal.searchBg, pal.border, pal.accentBorder,
                pal.pillRadiusPx, pal.strokePx));
        return et;
    }

    private static TextView makeManageRowLabel(Context ctx, Palette pal, String text) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(pal.textPrimary);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP);
        tv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
        tv.setSingleLine(false);
        tv.setMaxLines(4);
        tv.setGravity(Gravity.CENTER_VERTICAL);
        tv.setMinHeight(a.i.r(ctx, 42.0f));
        int ph = a.i.r(ctx, 10.0f);
        int pv = a.i.r(ctx, 8.0f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setBackground(makeCardSelector(
                pal.cardBg, pal.cardPressBg, pal.border, pal.accentBorder,
                pal.pillRadiusPx, pal.strokePx));
        return tv;
    }

    private static TextView makePillButton(Context ctx, Palette pal, String text,
                                           int bg, int pressBg, int border, int fg) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(fg);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CONTROL_DP);
        tv.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
        tv.setSingleLine(true);
        tv.setEllipsize(TextUtils.TruncateAt.END);
        tv.setGravity(Gravity.CENTER);
        int ph = a.i.r(ctx, 10.0f);
        int pv = a.i.r(ctx, 6.0f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setBackground(makeCardSelector(bg, pressBg, border, pal.accent, pal.pillRadiusPx, pal.strokePx));
        return tv;
    }

    private static void triggerForceScan(final c.v host, final String targetSub) {
        resetLiveFilter();
        host.w(D4TLocale.tr("Scanning add-on cars..."));
        CarAddOnScanner.scanAsync(host.a, true, new CarAddOnScanner.ScanCallback() {
            @Override public void onScanComplete(List<CarAddOnScanner.AddOnCar> cars) {
                if (host.u && targetSub.equals(host.h)) {
                    if (SUBMENU_ADDONS.equals(targetSub)) {
                        refreshAddOnsLiveOrRebuild(host);
                    } else {
                        show(host);
                    }
                }
                host.w(D4TLocale.tr("Add-on cars found") + ": " + cars.size());
            }
        });
    }

    private static void addSectionHeader(LinearLayout parent, Context ctx, Palette pal, String text, int bottomMargin) {
        TextView hdr = new TextView(ctx);
        hdr.setText(text);
        hdr.setTextColor(pal.textMuted);
        hdr.setTextSize(11.0f);
        hdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = bottomMargin;
        parent.addView(hdr, lp);
    }

    private static void addCenteredMessage(LinearLayout parent, Context ctx, Palette pal, String text) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(pal.textMuted);
        tv.setTextSize(12.5f);
        tv.setGravity(Gravity.CENTER);
        int vp = a.i.r(ctx, 12.0f);
        tv.setPadding(0, vp, 0, vp);
        parent.addView(tv);
    }

    // -------------------------------------------------------------------------
    // Persistence helpers (delegates to AddOnCarPanel's "addon_cars_v1")
    // -------------------------------------------------------------------------

    private static ArrayList<String[]> loadSafe(f.a store) {
        ArrayList<String[]> list = AddOnCarPanel.load(store);
        return list != null ? list : new ArrayList<String[]>();
    }

    private static void addCarManual(c.v host, EditText titleEt, EditText codeEt) {
        if (host == null || titleEt == null || codeEt == null) return;
        String title = AddOnCarPanel.sanitize(titleEt.getText().toString());
        String code = AddOnCarPanel.sanitize(codeEt.getText().toString());
        if (title.isEmpty() || code.isEmpty()) {
            host.w(D4TLocale.tr("Enter Title and Model Code"));
            return;
        }
        ArrayList<String[]> list = loadSafe(host.c);
        list.add(new String[] { title, code });
        AddOnCarPanel.save(host.c, list);
        clearDraftInputs();
        a.i.w(host.a, codeEt);
        host.w(D4TLocale.tr("Added") + ": " + title);
        show(host);
    }

    private static void saveSingleDetectedCar(c.v host, CarAddOnScanner.AddOnCar car) {
        if (host == null || car == null) return;
        ArrayList<String[]> list = loadSafe(host.c);
        String target = car.modelCode.trim().toLowerCase(Locale.ROOT);
        for (String[] e : list) {
            if (e != null && e.length >= 2 && e[1] != null
                    && target.equals(e[1].trim().toLowerCase(Locale.ROOT))) {
                host.w(D4TLocale.tr("Already in saved list") + ": " + car.displayName);
                return;
            }
        }
        String cleanTitle = AddOnCarPanel.sanitize(car.displayName);
        String cleanCode = AddOnCarPanel.sanitize(car.modelCode);
        if (cleanTitle.isEmpty()) cleanTitle = cleanCode;
        list.add(new String[] { cleanTitle, cleanCode });
        AddOnCarPanel.save(host.c, list);
        host.w(D4TLocale.tr("Added") + ": " + cleanTitle);
        show(host);
    }

    private static void saveAllDetectedCars(c.v host, List<CarAddOnScanner.AddOnCar> detected) {
        if (host == null || detected == null || detected.isEmpty()) return;
        ArrayList<String[]> list = loadSafe(host.c);
        Set<String> existing = new HashSet<>(list.size() * 2 + 4);
        for (String[] e : list) {
            if (e != null && e.length >= 2 && e[1] != null) {
                existing.add(e[1].trim().toLowerCase(Locale.ROOT));
            }
        }
        int added = 0;
        for (CarAddOnScanner.AddOnCar car : detected) {
            String key = car.modelCode.trim().toLowerCase(Locale.ROOT);
            if (!existing.add(key)) continue;
            String cleanTitle = AddOnCarPanel.sanitize(car.displayName);
            String cleanCode = AddOnCarPanel.sanitize(car.modelCode);
            if (cleanTitle.isEmpty()) cleanTitle = cleanCode;
            list.add(new String[] { cleanTitle, cleanCode });
            added++;
        }
        if (added == 0) {
            host.w(D4TLocale.tr("All detected cars already saved"));
            return;
        }
        AddOnCarPanel.save(host.c, list);
        host.w(D4TLocale.tr("Saved detected cars") + ": " + added);
        show(host);
    }

    private static void deleteSavedCar(c.v host, int index) {
        if (host == null) return;
        ArrayList<String[]> list = loadSafe(host.c);
        if (index >= 0 && index < list.size()) {
            String[] removed = list.remove(index);
            AddOnCarPanel.save(host.c, list);
            host.w(D4TLocale.tr("Removed") + ": " + removed[0]);
            show(host);
        }
    }
}
