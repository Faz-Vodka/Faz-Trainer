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
 * Redesigned Hybrid 2-Column Grid panel for "My Add-On Weapons" (wpn_addons) and
 * "Manage Weapon List" (wpn_manage_weapons) — aligned with CarAddOnPanel's Hybrid Grid UI:
 *   - Inline debounced (~80ms) live search bar
 *   - 2-column uniform rounded cards (12dp radius, 1dp hairline borders, g.a theme tokens)
 *   - Lightweight Canvas-drawn weapon class vector icons (zero PNG/bitmap allocation)
 *   - Recycled 12-card view pool + < 1 / N > pagination for zero RAM/layout bloat
 *   - 100% preserved WeaponAddOnScanner detection, addon_weapons_v1 persistence, and giveWeaponChecked callbacks
 */
public final class WeaponAddOnPanel {
    public static final String SUBMENU_ADDONS = "wpn_addons";
    public static final String SUBMENU_MANAGE = "wpn_manage_weapons";
    private static final String PREF_KEY = "addon_weapons_v1";

    private static final int PAGE_SIZE = 12; // 6 rows x 2 columns
    private static final long SEARCH_DEBOUNCE_MS = 80L;

    // Weapon silhouette classes (pure Canvas vector, zero bitmaps)
    private static final int WTYPE_RIFLE     = 0;
    private static final int WTYPE_PISTOL    = 1;
    private static final int WTYPE_SMG       = 2;
    private static final int WTYPE_SHOTGUN   = 3;
    private static final int WTYPE_SNIPER    = 4;
    private static final int WTYPE_HEAVY     = 5;
    private static final int WTYPE_MELEE     = 6;
    private static final int WTYPE_THROWABLE = 7;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static WeakReference<EditText> sManageTitleEt = null;
    private static WeakReference<EditText> sManageCodeEt = null;
    private static String sDraftTitle = "";
    private static String sDraftCode = "";

    private static WeaponGridSession sActiveSession = null;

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

    private WeaponAddOnPanel() {}

    // -------------------------------------------------------------------------
    // Public Interface Contract (100% preserved)
    // -------------------------------------------------------------------------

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

        // Suppress global header search while custom panel (with inline search) is visible
        AddOnCarPanel.setGlobalSearchEnabled(host, false);

        ArrayList<String[]> saved = load(host.c);

        if (SUBMENU_MANAGE.equals(host.h)) {
            sv.removeAllViews();
            LinearLayout content = new LinearLayout(ctx);
            content.setOrientation(LinearLayout.VERTICAL);
            int pad = a.i.r(ctx, 10.0f);
            content.setPadding(pad, pad, pad, pad);

            buildManage(host, content, ctx, theme, saved);
            host.u(true);
            sv.addView(content);
            host.z();
            updateChrome(host,
                    saved.size() + " " + D4TLocale.tr("weapons"),
                    D4TLocale.tr("Add or remove custom add-on weapons."));
        } else {
            detachActiveSession();
            sv.removeAllViews();
            host.u(false);
            sv.scrollTo(0, 0);

            List<WeaponAddOnScanner.AddOnWeapon> detected = WeaponAddOnScanner.getCachedWeapons();

            // Kick off zero-lag background scan or 3s TTL signature check
            WeaponAddOnScanner.scanAsync(host.a, false, new WeaponAddOnScanner.ScanCallback() {
                @Override
                public void onScanComplete(List<WeaponAddOnScanner.AddOnWeapon> weapons) {
                    if (host.u && SUBMENU_ADDONS.equals(host.h)) {
                        refreshAddOnsLiveOrRebuild(host);
                    }
                }
            });

            LinearLayout content = new LinearLayout(ctx);
            content.setOrientation(LinearLayout.VERTICAL);
            int padH = a.i.r(ctx, 10.0f);
            int padV = a.i.r(ctx, 8.0f);
            content.setPadding(padH, padV, padH, padV);

            final WeaponGridSession session = new WeaponGridSession(host, sv, ctx, theme);
            sActiveSession = session;
            session.buildInto(content, detected, saved);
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

    private static void refreshAddOnsLiveOrRebuild(c.v host) {
        WeaponGridSession cur = sActiveSession;
        if (cur != null && cur.isBoundTo(host) && SUBMENU_ADDONS.equals(host.h)) {
            ArrayList<String[]> saved = load(host.c);
            List<WeaponAddOnScanner.AddOnWeapon> detected = WeaponAddOnScanner.getCachedWeapons();
            cur.updateDataInPlace(detected, saved);
            return;
        }
        show(host);
    }

    private static void detachActiveSession() {
        WeaponGridSession cur = sActiveSession;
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
    // Unified Add-On Weapon Entry Model + Recycled 12-Slot 2-Column Grid Session
    // -------------------------------------------------------------------------

    private static final class WeaponEntry {
        final String displayName;
        final String weaponCode;
        final String subtitle;
        final String searchBlob;
        final int weaponType;

        WeaponEntry(String displayName, String weaponCode, String subtitle,
                    String searchBlob, int weaponType) {
            this.displayName = displayName;
            this.weaponCode = weaponCode;
            this.subtitle = subtitle;
            this.searchBlob = searchBlob;
            this.weaponType = weaponType;
        }
    }

    private static final class CardSlot {
        final LinearLayout root;
        final WeaponThumbView thumb;
        final TextView titleTv;
        final TextView subTv;
        WeaponEntry bound;

        CardSlot(LinearLayout root, WeaponThumbView thumb, TextView titleTv, TextView subTv) {
            this.root = root;
            this.thumb = thumb;
            this.titleTv = titleTv;
            this.subTv = subTv;
        }
    }

    private static final class WeaponGridSession {
        final WeakReference<c.v> hostRef;
        final WeakReference<ScrollView> svRef;
        final Context ctx;
        final Palette pal;

        final List<WeaponEntry> allEntries = new ArrayList<>();
        final List<WeaponEntry> filteredEntries = new ArrayList<>();

        final LinearLayout[] gridRows = new LinearLayout[PAGE_SIZE / 2];
        final CardSlot[] slots = new CardSlot[PAGE_SIZE];

        EditText searchEt;
        TextView clearBtn;
        TextView manageLabelTv;
        LinearLayout searchWrap;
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

        WeaponGridSession(c.v host, ScrollView sv, Context ctx, g.a theme) {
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
                       List<WeaponAddOnScanner.AddOnWeapon> detected,
                       ArrayList<String[]> saved) {
            final c.v host = hostRef.get();
            if (host == null) return;

            int gap = a.i.r(ctx, 8.0f);

            buildSearchBar(parent, host, gap);
            buildActionStrip(parent, host, saved.size(), gap);
            buildRecycledGrid(parent, host, gap);
            buildEmptyState(parent, gap);

            View flexSpacer = new View(ctx);
            parent.addView(flexSpacer, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, 0, 1.0f));

            buildPaginationBar(parent, host);

            rebuildEntryList(detected, saved);
            applyFilterAndBind(false);
        }

        void updateDataInPlace(List<WeaponAddOnScanner.AddOnWeapon> detected, ArrayList<String[]> saved) {
            if (disposed) return;
            if (manageLabelTv != null) {
                manageLabelTv.setText(D4TLocale.pick("Manage Weapon List", "Kelola Daftar Senjata")
                        + " (" + saved.size() + ")");
            }
            rebuildEntryList(detected, saved);
            applyFilterAndBind(false);
        }

        private void rebuildEntryList(List<WeaponAddOnScanner.AddOnWeapon> detected, ArrayList<String[]> saved) {
            allEntries.clear();

            LinkedHashMap<String, String[]> savedByCode = new LinkedHashMap<>();
            if (saved != null) {
                for (String[] entry : saved) {
                    if (entry != null && entry.length >= 2 && entry[1] != null) {
                        String key = entry[1].trim().toLowerCase(Locale.ROOT);
                        if (!key.isEmpty() && !savedByCode.containsKey(key)) {
                            savedByCode.put(key, entry);
                        }
                    }
                }
            }

            Set<String> addedCodes = new HashSet<>();

            if (detected != null) {
                for (int i = 0; i < detected.size(); i++) {
                    WeaponAddOnScanner.AddOnWeapon w = detected.get(i);
                    String key = w.weaponCode.trim().toLowerCase(Locale.ROOT);
                    addedCodes.add(key);
                    String[] customSaved = savedByCode.get(key);
                    String title = (customSaved != null && customSaved[0] != null && !customSaved[0].isEmpty())
                            ? customSaved[0] : w.displayName;
                    String sub = formatDetectedSubtitle(w.sourcePack, w.weaponCode);
                    String blob = (title + " " + w.weaponCode + " " + (w.sourcePack != null ? w.sourcePack : ""))
                            .toLowerCase(Locale.ROOT);
                    int wType = classifyWeaponType(w.weaponCode, title);
                    allEntries.add(new WeaponEntry(title, w.weaponCode, sub, blob, wType));
                }
            }

            for (String[] entry : savedByCode.values()) {
                String title = entry[0];
                String code = entry[1];
                String key = code.trim().toLowerCase(Locale.ROOT);
                if (addedCodes.contains(key)) continue;
                addedCodes.add(key);
                String sub = D4TLocale.pick("Saved Add-On", "Add-On Tersimpan") + " \u2022 " + code;
                String blob = (title + " " + code + " saved custom").toLowerCase(Locale.ROOT);
                int wType = classifyWeaponType(code, title);
                allEntries.add(new WeaponEntry(title, code, sub, blob, wType));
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
            searchEt.setHint(D4TLocale.pick("Search Add-On Weapon...", "Cari Add-On Weapon..."));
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
            GradientDrawable gd = new GradientDrawable();
            gd.setColor(pal.searchBg);
            gd.setCornerRadius((float) pal.pillRadiusPx);
            gd.setStroke(pal.strokePx, focused ? pal.accentBorder : pal.border);
            searchWrap.setBackground(gd);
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
            int icSz = a.i.r(ctx, 14.0f);

            LinearLayout managePill = new LinearLayout(ctx);
            managePill.setOrientation(LinearLayout.HORIZONTAL);
            managePill.setGravity(Gravity.CENTER);
            managePill.setPadding(padH, 0, padH, 0);
            managePill.setBackground(makeCardSelector(
                    pal.accentSoftBg, pal.cardPressBg, pal.accentBorder, pal.accent,
                    pal.pillRadiusPx, pal.strokePx));

            ActionIconView manageIcon = new ActionIconView(ctx, ActionIconView.ICON_MANAGE, pal.accent);
            LinearLayout.LayoutParams miLp = new LinearLayout.LayoutParams(icSz, icSz);
            miLp.rightMargin = a.i.r(ctx, 6.0f);
            managePill.addView(manageIcon, miLp);

            manageLabelTv = new TextView(ctx);
            manageLabelTv.setText(D4TLocale.pick("Manage Weapon List", "Kelola Daftar Senjata")
                    + " (" + savedCount + ")");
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
                    host.w(D4TLocale.tr("Scanning add-on weapons..."));
                    WeaponAddOnScanner.scanAsync(host.a, true, new WeaponAddOnScanner.ScanCallback() {
                        @Override public void onScanComplete(List<WeaponAddOnScanner.AddOnWeapon> weapons) {
                            if (host.u && SUBMENU_ADDONS.equals(host.h)) {
                                refreshAddOnsLiveOrRebuild(host);
                            }
                            host.w(D4TLocale.tr("Add-on weapons found") + ": " + weapons.size());
                        }
                    });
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
            int thumbW = a.i.r(ctx, 42.0f);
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

                    WeaponThumbView thumb = new WeaponThumbView(ctx, pal);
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
                            WeaponEntry entry = slot.bound;
                            if (entry == null) return;
                            host.o();
                            dismissSearchFocus(host);
                            WeaponCatalog.giveWeaponChecked(host, entry.weaponCode, entry.displayName);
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

            WeaponThumbView icon = new WeaponThumbView(ctx, pal);
            icon.bind(WTYPE_RIFLE);
            LinearLayout.LayoutParams iLp = new LinearLayout.LayoutParams(
                    a.i.r(ctx, 54.0f), a.i.r(ctx, 38.0f));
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
                    WeaponEntry e = allEntries.get(i);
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
                if (!WeaponAddOnScanner.hasScannedOnce() && WeaponAddOnScanner.isScanning() && currentQuery.isEmpty()) {
                    emptyTitleTv.setText(D4TLocale.tr("Scanning add-on weapons..."));
                    emptySubTv.setText(D4TLocale.pick(
                            "Inspecting active mods & dlcpacks folders.",
                            "Memeriksa folder mods & dlcpacks yang aktif."));
                } else if (!currentQuery.isEmpty()) {
                    emptyTitleTv.setText(D4TLocale.pick(
                            "No matching Add-On Weapons",
                            "Tidak ada Add-On Weapon yang cocok"));
                    emptySubTv.setText("\"" + currentQuery + "\"");
                } else {
                    emptyTitleTv.setText(D4TLocale.pick(
                            "No Add-On Weapons Installed",
                            "Belum Ada Add-On Weapon"));
                    emptySubTv.setText(D4TLocale.tr(
                            "No add-on weapons detected automatically. Install weapon mods or use Manage Weapon List."));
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
                        + D4TLocale.tr("weapons"));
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

        private void bindSlot(CardSlot slot, WeaponEntry entry) {
            slot.bound = entry;
            slot.root.setVisibility(View.VISIBLE);
            slot.root.setClickable(true);
            slot.root.setEnabled(true);
            slot.titleTv.setText(entry.displayName);
            slot.subTv.setText(entry.subtitle);
            slot.thumb.bind(entry.weaponType);
        }

        void syncFooterChrome() {
            c.v host = hostRef.get();
            if (host == null) return;
            String countStr = (totalPages > 1)
                    ? ((currentPage + 1) + " / " + totalPages)
                    : (filteredEntries.size() + " " + D4TLocale.tr("weapons"));
            String descStr = D4TLocale.tr("Tap a weapon to equip it individually.");
            updateChrome(host, countStr, descStr);
        }
    }

    private static String formatDetectedSubtitle(String sourcePack, String weaponCode) {
        if (sourcePack != null) {
            String p = sourcePack.trim();
            String lo = p.toLowerCase(Locale.ROOT);
            if (!p.isEmpty()
                    && !lo.equals("mods")
                    && !lo.equals("update.rpf")
                    && !lo.equals("update2.rpf")) {
                return "Add-On \u2022 " + p;
            }
        }
        return "Weapon Add-On";
    }

    // -------------------------------------------------------------------------
    // Weapon Class Classifier + Pure-Canvas Vector Icons (ZERO Bitmaps)
    // -------------------------------------------------------------------------

    private static int classifyWeaponType(String weaponCode, String displayName) {
        String s = ((weaponCode != null ? weaponCode : "") + " "
                + (displayName != null ? displayName : "")).toLowerCase(Locale.ROOT);

        if (containsAny(s, "rpg", "launcher", "minigun", "railgun", "bazooka", "missile",
                "homing", "flamethrower", "cannon", "javelin", "stinger", "heavy_")) {
            return WTYPE_HEAVY;
        }
        if (containsAny(s, "knife", "sword", "katana", "machete", "dagger", "axe", "hatchet",
                "baseball", "_bat", "baton", "crowbar", "hammer", "wrench", "blade", "lightsaber",
                "knuckle", "club", "melee", "scythe", "spear")) {
            return WTYPE_MELEE;
        }
        if (containsAny(s, "pistol", "revolver", "glock", "g17", "g18", "g19", "deagle",
                "beretta", "m9", "1911", "usp", "p226", "p250", "vp9", "taser", "stungun",
                "flaregun", "handgun", "colt", "magnum", "fn57", "five_seven")) {
            return WTYPE_PISTOL;
        }
        if (containsAny(s, "grenade", "molotov", "sticky", "c4", "proxmine", "landmine",
                "_mine", "flare", "smoke", "flashbang", "snowball", "pipebomb", "bzgas", "throw")) {
            return WTYPE_THROWABLE;
        }
        if (containsAny(s, "m249", "m60", "pkm", "rpk", "lmg", "minimi")) {
            return WTYPE_RIFLE;
        }
        if (containsAny(s, "sniper", "awp", "awm", "barrett", "m82", "m24_", "m24a", "r700",
                "svd", "dmr", "marksman", "kar98", "mosin", "cheytac", "m200", "precision",
                "sr25", "sv98")) {
            return WTYPE_SNIPER;
        }
        if (containsAny(s, "shotgun", "pump", "spas", "remington", "mossberg", "benelli",
                "saiga", "m870", "m1014", "aa12", "musket", "sawnoff", "dbshotgun")) {
            return WTYPE_SHOTGUN;
        }
        if (containsAny(s, "smg", "mp5", "mp7", "mp9", "mp40", "uzi", "vector", "p90",
                "mac10", "tec9", "pdw", "ump", "pp19", "bizon", "thompson", "scorpion")) {
            return WTYPE_SMG;
        }
        return WTYPE_RIFLE;
    }

    private static boolean containsAny(String haystack, String... needles) {
        for (int i = 0; i < needles.length; i++) {
            if (haystack.contains(needles[i])) return true;
        }
        return false;
    }

    private static final class WeaponThumbView extends View {
        private final Palette pal;
        private int wType = WTYPE_RIFLE;

        WeaponThumbView(Context ctx, Palette pal) {
            super(ctx);
            this.pal = pal;
        }

        void bind(int type) {
            if (this.wType != type) {
                this.wType = type;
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

            int bodyCol = blendColor(pal.textPrimary, pal.accent, 0.30f);
            int accentCol = withAlpha(pal.accent, 225);

            switch (wType) {
                case WTYPE_PISTOL:
                    drawPistol(c, w, h, bodyCol, accentCol);
                    break;
                case WTYPE_SMG:
                    drawSmg(c, w, h, bodyCol, accentCol);
                    break;
                case WTYPE_SHOTGUN:
                    drawShotgun(c, w, h, bodyCol, accentCol);
                    break;
                case WTYPE_SNIPER:
                    drawSniper(c, w, h, bodyCol, accentCol);
                    break;
                case WTYPE_HEAVY:
                    drawHeavy(c, w, h, bodyCol, accentCol);
                    break;
                case WTYPE_MELEE:
                    drawMelee(c, w, h, bodyCol, accentCol);
                    break;
                case WTYPE_THROWABLE:
                    drawThrowable(c, w, h, bodyCol, accentCol);
                    break;
                default:
                    drawRifle(c, w, h, bodyCol, accentCol);
                    break;
            }
        }

        private static void drawRifle(Canvas c, float w, float h, int bodyCol, int accentCol) {
            DRAW_PATH.reset();
            // Stock + receiver + handguard + pistol grip
            DRAW_PATH.moveTo(w * 0.11f, h * 0.44f);
            DRAW_PATH.lineTo(w * 0.28f, h * 0.41f);
            DRAW_PATH.lineTo(w * 0.72f, h * 0.41f);
            DRAW_PATH.lineTo(w * 0.72f, h * 0.51f);
            DRAW_PATH.lineTo(w * 0.46f, h * 0.54f);
            DRAW_PATH.lineTo(w * 0.40f, h * 0.72f); // Grip
            DRAW_PATH.lineTo(w * 0.32f, h * 0.71f);
            DRAW_PATH.lineTo(w * 0.36f, h * 0.55f);
            DRAW_PATH.lineTo(w * 0.11f, h * 0.62f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Curved magazine
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.50f, h * 0.53f);
            DRAW_PATH.lineTo(w * 0.58f, h * 0.53f);
            DRAW_PATH.lineTo(w * 0.62f, h * 0.74f);
            DRAW_PATH.lineTo(w * 0.54f, h * 0.75f);
            DRAW_PATH.close();
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Barrel + top rail accent
            DRAW_STROKE.setColor(accentCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.8f, h * 0.075f));
            c.drawLine(w * 0.72f, h * 0.45f, w * 0.89f, h * 0.45f, DRAW_STROKE);
            c.drawLine(w * 0.36f, h * 0.35f, w * 0.52f, h * 0.35f, DRAW_STROKE);
        }

        private static void drawPistol(Canvas c, float w, float h, int bodyCol, int accentCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.24f, h * 0.30f);
            DRAW_PATH.lineTo(w * 0.77f, h * 0.30f);
            DRAW_PATH.lineTo(w * 0.77f, h * 0.48f);
            DRAW_PATH.lineTo(w * 0.46f, h * 0.48f);
            DRAW_PATH.lineTo(w * 0.40f, h * 0.76f);
            DRAW_PATH.lineTo(w * 0.25f, h * 0.74f);
            DRAW_PATH.lineTo(w * 0.31f, h * 0.48f);
            DRAW_PATH.lineTo(w * 0.24f, h * 0.44f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            DRAW_STROKE.setColor(accentCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.6f, h * 0.07f));
            c.drawLine(w * 0.32f, h * 0.36f, w * 0.72f, h * 0.36f, DRAW_STROKE);
        }

        private static void drawSmg(Canvas c, float w, float h, int bodyCol, int accentCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.20f, h * 0.36f);
            DRAW_PATH.lineTo(w * 0.72f, h * 0.36f);
            DRAW_PATH.lineTo(w * 0.72f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.56f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.58f, h * 0.76f); // Long vertical SMG mag
            DRAW_PATH.lineTo(w * 0.50f, h * 0.76f);
            DRAW_PATH.lineTo(w * 0.49f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.36f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.31f, h * 0.72f); // Grip
            DRAW_PATH.lineTo(w * 0.23f, h * 0.70f);
            DRAW_PATH.lineTo(w * 0.26f, h * 0.50f);
            DRAW_PATH.lineTo(w * 0.20f, h * 0.50f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            DRAW_STROKE.setColor(accentCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.8f, h * 0.08f));
            c.drawLine(w * 0.72f, h * 0.43f, w * 0.85f, h * 0.43f, DRAW_STROKE);
        }

        private static void drawShotgun(Canvas c, float w, float h, int bodyCol, int accentCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.10f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.32f, h * 0.42f);
            DRAW_PATH.lineTo(w * 0.88f, h * 0.42f);
            DRAW_PATH.lineTo(w * 0.88f, h * 0.50f);
            DRAW_PATH.lineTo(w * 0.34f, h * 0.52f);
            DRAW_PATH.lineTo(w * 0.11f, h * 0.67f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Pump forend highlight
            DRAW_FILL.setColor(accentCol);
            DRAW_RECT.set(w * 0.54f, h * 0.49f, w * 0.74f, h * 0.58f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);
        }

        private static void drawSniper(Canvas c, float w, float h, int bodyCol, int accentCol) {
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.09f, h * 0.47f);
            DRAW_PATH.lineTo(w * 0.30f, h * 0.44f);
            DRAW_PATH.lineTo(w * 0.62f, h * 0.44f);
            DRAW_PATH.lineTo(w * 0.62f, h * 0.54f);
            DRAW_PATH.lineTo(w * 0.41f, h * 0.55f);
            DRAW_PATH.lineTo(w * 0.35f, h * 0.72f);
            DRAW_PATH.lineTo(w * 0.28f, h * 0.70f);
            DRAW_PATH.lineTo(w * 0.31f, h * 0.56f);
            DRAW_PATH.lineTo(w * 0.09f, h * 0.64f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Long barrel + mounted optic scope
            DRAW_STROKE.setColor(bodyCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.8f, h * 0.075f));
            c.drawLine(w * 0.62f, h * 0.47f, w * 0.91f, h * 0.47f, DRAW_STROKE);

            DRAW_FILL.setColor(accentCol);
            DRAW_RECT.set(w * 0.34f, h * 0.29f, w * 0.58f, h * 0.38f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);
            c.drawRect(w * 0.87f, h * 0.43f, w * 0.92f, h * 0.52f, DRAW_FILL);
        }

        private static void drawHeavy(Canvas c, float w, float h, int bodyCol, int accentCol) {
            // Launcher tube
            DRAW_FILL.setColor(bodyCol);
            DRAW_RECT.set(w * 0.14f, h * 0.36f, w * 0.76f, h * 0.56f);
            c.drawRoundRect(DRAW_RECT, 3f, 3f, DRAW_FILL);

            // Warhead cone
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.76f, h * 0.32f);
            DRAW_PATH.lineTo(w * 0.91f, h * 0.46f);
            DRAW_PATH.lineTo(w * 0.76f, h * 0.60f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(accentCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Grip & sight
            DRAW_STROKE.setColor(bodyCol);
            DRAW_STROKE.setStrokeWidth(Math.max(2.0f, h * 0.09f));
            c.drawLine(w * 0.42f, h * 0.56f, w * 0.38f, h * 0.73f, DRAW_STROKE);
            c.drawLine(w * 0.60f, h * 0.56f, w * 0.62f, h * 0.72f, DRAW_STROKE);
        }

        private static void drawMelee(Canvas c, float w, float h, int bodyCol, int accentCol) {
            // Diagonal blade
            DRAW_PATH.reset();
            DRAW_PATH.moveTo(w * 0.22f, h * 0.74f);
            DRAW_PATH.lineTo(w * 0.74f, h * 0.22f);
            DRAW_PATH.lineTo(w * 0.82f, h * 0.26f);
            DRAW_PATH.lineTo(w * 0.36f, h * 0.74f);
            DRAW_PATH.close();
            DRAW_FILL.setColor(bodyCol);
            c.drawPath(DRAW_PATH, DRAW_FILL);

            // Hilt & crossguard accent
            DRAW_STROKE.setColor(accentCol);
            DRAW_STROKE.setStrokeWidth(Math.max(2.2f, h * 0.095f));
            c.drawLine(w * 0.24f, h * 0.56f, w * 0.42f, h * 0.74f, DRAW_STROKE);
            c.drawLine(w * 0.18f, h * 0.78f, w * 0.32f, h * 0.64f, DRAW_STROKE);
        }

        private static void drawThrowable(Canvas c, float w, float h, int bodyCol, int accentCol) {
            // Tactical grenade body
            DRAW_FILL.setColor(bodyCol);
            DRAW_RECT.set(w * 0.34f, h * 0.36f, w * 0.66f, h * 0.78f);
            c.drawRoundRect(DRAW_RECT, w * 0.14f, w * 0.14f, DRAW_FILL);

            // Top fuse & ring pin
            DRAW_FILL.setColor(accentCol);
            DRAW_RECT.set(w * 0.43f, h * 0.24f, w * 0.57f, h * 0.37f);
            c.drawRoundRect(DRAW_RECT, 2f, 2f, DRAW_FILL);
            DRAW_STROKE.setColor(accentCol);
            DRAW_STROKE.setStrokeWidth(Math.max(1.5f, h * 0.065f));
            c.drawCircle(w * 0.62f, h * 0.28f, h * 0.09f, DRAW_STROKE);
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
                c.drawLine(s * 0.16f, s * 0.28f, s * 0.84f, s * 0.28f, DRAW_STROKE);
                c.drawLine(s * 0.16f, s * 0.52f, s * 0.84f, s * 0.52f, DRAW_STROKE);
                c.drawLine(s * 0.16f, s * 0.76f, s * 0.62f, s * 0.76f, DRAW_STROKE);
            } else if (kind == ICON_REFRESH) {
                DRAW_RECT.set(s * 0.18f, s * 0.18f, s * 0.82f, s * 0.82f);
                c.drawArc(DRAW_RECT, -50f, 290f, false, DRAW_STROKE);
                c.drawLine(s * 0.65f, s * 0.24f, s * 0.83f, s * 0.28f, DRAW_STROKE);
                c.drawLine(s * 0.79f, s * 0.12f, s * 0.83f, s * 0.28f, DRAW_STROKE);
            } else {
                c.drawCircle(s * 0.5f, s * 0.5f, s * 0.40f, DRAW_STROKE);
                DRAW_FILL.setColor(tint);
                c.drawCircle(s * 0.5f, s * 0.33f, Math.max(1.1f, s * 0.065f), DRAW_FILL);
                c.drawLine(s * 0.5f, s * 0.48f, s * 0.5f, s * 0.70f, DRAW_STROKE);
            }
        }
    }

    // -------------------------------------------------------------------------
    // Manage Weapon List Submenu (Modernized Styling + 100% Preserved Features)
    // -------------------------------------------------------------------------

    private static void buildManage(final c.v host, LinearLayout parent, Context ctx, g.a theme,
                                    ArrayList<String[]> saved) {
        Palette pal = new Palette(ctx, theme);
        int gap = a.i.r(ctx, 7.0f);
        int btnH = a.i.r(ctx, 36.0f);
        int accentFgSolid = a.i.L(pal.accent, pal.accent, 4.5d);

        // Back button
        TextView backBtn = makePillButton(ctx, pal,
                D4TLocale.tr("BACK TO MY ADD-ON WEAPONS"),
                pal.accentSoftBg, pal.cardPressBg, pal.accentBorder, pal.accentFg);
        backBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                host.j(SUBMENU_ADDONS);
            }
        });
        LinearLayout.LayoutParams backLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, btnH);
        backLp.bottomMargin = a.i.r(ctx, 10.0f);
        parent.addView(backBtn, backLp);

        // Add Custom Weapon form
        addSectionHeader(parent, ctx, pal, D4TLocale.tr("ADD CUSTOM WEAPON TO LIST"), gap);

        final EditText titleInput = styleInput(ctx, pal, "Title (e.g. M4A1 Tactical)");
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

        final EditText codeInput = styleInput(ctx, pal, "Weapon code (e.g. WEAPON_M4A1)");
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
                addWeapon(host, titleInput, codeInput);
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

        // Saved Weapons list with delete buttons
        addSectionHeader(parent, ctx, pal,
                D4TLocale.tr("SAVED WEAPONS") + " (" + saved.size() + ")", gap);

        if (saved.isEmpty()) {
            TextView empty = new TextView(ctx);
            empty.setText(D4TLocale.tr("No saved weapons yet."));
            empty.setTextColor(pal.textMuted);
            empty.setTextSize(12.5f);
            parent.addView(empty);
            return;
        }

        for (int i = 0; i < saved.size(); i++) {
            final int idx = i;
            final String[] entry = saved.get(i);
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);

            TextView label = makeManageRowLabel(ctx, pal, entry[0] + " (" + entry[1] + ")");
            label.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    WeaponCatalog.giveWeaponChecked(host, entry[1], entry[0]);
                }
            });
            row.addView(label, new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            TextView delBtn = makePillButton(ctx, pal, "\u2715",
                    0x28DC2626, 0x55DC2626, 0xAAEF4444, pal.light ? 0xFFB91C1C : 0xFFFCA5A5);
            delBtn.setMinWidth(a.i.r(ctx, 42.0f));
            delBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    deleteWeapon(host, idx);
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

    private static void addSectionHeader(LinearLayout parent, Context ctx, Palette pal, String text, int bottomMargin) {
        TextView hdr = new TextView(ctx);
        hdr.setText(text);
        hdr.setTextColor(pal.textMuted);
        hdr.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_SECTION_DP);
        hdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = bottomMargin;
        parent.addView(hdr, lp);
    }

    // -------------------------------------------------------------------------
    // Persistence (SharedPreferences "addon_weapons_v1", identical to addon_cars_v1)
    // -------------------------------------------------------------------------

    private static void addWeapon(c.v host, EditText titleEt, EditText codeEt) {
        if (host == null || titleEt == null || codeEt == null) return;
        String title = AddOnCarPanel.sanitize(titleEt.getText().toString());
        String code = AddOnCarPanel.sanitize(codeEt.getText().toString());
        if (title.isEmpty() || code.isEmpty()) {
            host.w(D4TLocale.tr("Enter Title and Weapon Code"));
            return;
        }
        ArrayList<String[]> list = load(host.c);
        list.add(new String[] { title, code });
        save(host.c, list);
        clearDraftInputs();
        a.i.w(host.a, codeEt);
        host.w(D4TLocale.tr("Added") + ": " + title);
        show(host);
    }

    private static void deleteWeapon(c.v host, int index) {
        if (host == null) return;
        ArrayList<String[]> list = load(host.c);
        if (index >= 0 && index < list.size()) {
            String[] removed = list.remove(index);
            save(host.c, list);
            host.w(D4TLocale.tr("Removed") + ": " + removed[0]);
            show(host);
        }
    }

    public static ArrayList<String[]> load(f.a store) {
        ArrayList<String[]> out = new ArrayList<>();
        if (store == null) return out;
        String raw = store.f(PREF_KEY, "");
        if (raw == null || raw.isEmpty()) return out;
        String[] lines = raw.split("\n");
        for (String line : lines) {
            if (line == null) continue;
            int tab = line.indexOf('\t');
            if (tab > 0) {
                String t = line.substring(0, tab).trim();
                String c = line.substring(tab + 1).trim();
                if (!t.isEmpty() && !c.isEmpty()) {
                    out.add(new String[] { t, c });
                }
            }
        }
        return out;
    }

    private static void save(f.a store, ArrayList<String[]> list) {
        if (store == null || store.a == null) return;
        StringBuilder sb = new StringBuilder();
        for (int i = 0; i < list.size(); i++) {
            if (i > 0) sb.append('\n');
            String[] e = list.get(i);
            sb.append(e[0]).append('\t').append(e[1]);
        }
        store.a.edit().putString(PREF_KEY, sb.toString()).apply();
    }
}
