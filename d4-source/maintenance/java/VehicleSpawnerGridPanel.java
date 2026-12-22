package com.d4trainer.plus;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Handler;
import android.os.Looper;
import android.text.Editable;
import android.text.TextWatcher;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.d4trainer.perf.PerfRuntime;
import com.d4trainer.spawner.AddOnCarPanel;
import com.d4trainer.spawner.VehicleCatalog;
import java.util.ArrayList;
import java.util.Locale;

/**
 * D4 Trainer v2.6 — Modern 2-Column Vehicle Categories & Category Spawner Grid Panel.
 *
 * Navigation flow (100% preserving Vehicle Spawner & Category hierarchy):
 *   - veh_spawner    -> Handled by standard Hybrid 2-Column Grid (Build Settings, Input Model,
 *                       Spawn Random Vehicle, My Add On Cars, Vehicle Categories)
 *   - veh_categories -> 2-Column Vehicle Category Grid (Super, Sports, Muscle, SUVs, Motorcycles,
 *                       Helicopters, Planes, Boats, etc.) with inline instant vehicle search
 *   - veh_cat_<N>    -> 2-Column Vehicle Card Grid for the chosen category with scoped search,
 *                       multi-line auto-expanding cards (ZERO ellipsis), Canvas silhouettes,
 *                       and interactive < 1 / N > footer pagination.
 */
public final class VehicleSpawnerGridPanel {
    private static final int PAGE_SIZE = 12; // 6 rows x 2 cols per page -> lightweight view tree
    private static final long SEARCH_DEBOUNCE_MS = 80L;

    private static final class VehicleEntry {
        final String displayName;
        final String displayLower;
        final String modelCode;
        final String codeLower;
        final String categoryName;
        final String catLower;
        final int categoryIdx;
        final int vehClass;

        VehicleEntry(String displayName, String modelCode, String categoryName, int categoryIdx) {
            this.displayName = displayName;
            this.displayLower = displayName.toLowerCase(Locale.ROOT);
            this.modelCode = modelCode;
            this.codeLower = modelCode.toLowerCase(Locale.ROOT);
            this.categoryName = categoryName;
            this.catLower = categoryName.toLowerCase(Locale.ROOT);
            this.categoryIdx = categoryIdx;
            this.vehClass = TrainerVectorIcons.classifyVehicle(categoryName, modelCode);
        }
    }

    private static final class CategoryEntry {
        final int index;
        final String name;
        final int count;
        final int vehClass;

        CategoryEntry(int index, String name, int count) {
            this.index = index;
            this.name = name;
            this.count = count;
            this.vehClass = TrainerVectorIcons.classifyVehicle(name, "");
        }
    }

    // Flat pre-indexed catalog caches (rebuilt ONLY if DualVehicleCatalog array reference changes)
    private static String[] sIndexedSource;
    private static ArrayList<VehicleEntry> sAllVehicles = new ArrayList<>();
    private static ArrayList<CategoryEntry> sCategories = new ArrayList<>();

    // Active panel state (cleared cleanly on hide / menu destroy)
    private static final Handler sHandler = new Handler(Looper.getMainLooper());
    private static Runnable sPendingFilter;
    private static int sSelectedCategory = -1; // -1 = Categories menu (veh_categories), >=0 = veh_cat_<N>
    private static int sCurrentPage = 0;
    private static String sQuery = "";
    private static LinearLayout sGridContainer;
    private static EditText sSearchEdit;
    private static TextView sClearBtn;
    private static ScrollView sScrollView;
    private static boolean sSuppressWatcher = false;
    private static String sLastSubmenu = null;

    private VehicleSpawnerGridPanel() {}

    /**
     * Handles ONLY veh_categories (Category Menu) and veh_cat_* (Vehicles inside a Category).
     * Leaves veh_spawner to TrainerHybridMenuView so Build Settings, Spawn by Model Name,
     * Spawn Random Vehicle, My Add On Cars, and Vehicle Categories remain cleanly structured!
     */
    public static boolean isCustomSubmenu(String submenuId) {
        if (submenuId == null) return false;
        return "veh_categories".equals(submenuId)
                || VehicleCatalog.parseCategoryIndex(submenuId) >= 0;
    }

    public static void onLeave(c.v host) {
        cancelPendingFilter();
        TrainerUiStyle.clearFooterPagination();
        sGridContainer = null;
        resetPool();
        sSearchEdit = null;
        sClearBtn = null;
        sScrollView = null;
        sLastSubmenu = null;
    }

    public static void hide(c.v host) {
        onLeave(host);
        if (host != null && host.B != null) {
            host.B.setVisibility(View.GONE);
        }
        if (host != null && host.o != null) {
            host.o.setVisibility(View.VISIBLE);
        }
    }

    public static void onPeek(c.v host, boolean peek) {
        if (host == null || !isCustomSubmenu(host.h)) return;
        if (host.B != null) {
            host.B.setVisibility(peek ? View.GONE : View.VISIBLE);
        }
        if (peek) {
            cancelPendingFilter();
            hideKeyboard(host);
        }
    }

    private static void cancelPendingFilter() {
        if (sPendingFilter != null) {
            sHandler.removeCallbacks(sPendingFilter);
            sPendingFilter = null;
        }
    }

    private static void ensureCatalogIndexed() {
        String[] rawCats = DualVehicleCatalog.getCategories();
        if (rawCats == sIndexedSource && !sAllVehicles.isEmpty() && !sCategories.isEmpty()) {
            return;
        }
        sIndexedSource = rawCats;
        ArrayList<VehicleEntry> list = new ArrayList<>(850);
        int catCount = DualVehicleCatalog.getCategoryCount();
        ArrayList<CategoryEntry> cats = new ArrayList<>(Math.max(16, catCount));
        for (int ci = 0; ci < catCount; ci++) {
            String catName = DualVehicleCatalog.getCategoryName(ci);
            String[] items = DualVehicleCatalog.getCategoryItems(ci);
            int validInCat = 0;
            if (items != null) {
                for (int j = 0; j < items.length; j++) {
                    String entry = items[j];
                    if (entry == null || entry.isEmpty()) continue;
                    int colon = entry.indexOf(':');
                    String name;
                    String code;
                    if (colon > 0 && colon + 1 < entry.length()) {
                        name = entry.substring(0, colon).trim();
                        code = entry.substring(colon + 1).trim();
                    } else {
                        name = entry.trim();
                        code = entry.trim();
                    }
                    if (!code.isEmpty()) {
                        list.add(new VehicleEntry(name, code, catName, ci));
                        validInCat++;
                    }
                }
            }
            if (catName != null && !catName.isEmpty() && validInCat > 0) {
                cats.add(new CategoryEntry(ci, catName, validInCat));
            }
        }
        sAllVehicles = list;
        sCategories = cats;
    }

    public static void show(final c.v host) {
        if (host == null || !host.u || host.l == null || host.o == null
                || host.p == null || host.t == null) {
            return;
        }
        cancelPendingFilter();
        ensureCatalogIndexed();

        String sub = host.h;
        int parsedCat = VehicleCatalog.parseCategoryIndex(sub);
        boolean submenuChanged = (sub != null && !sub.equals(sLastSubmenu));
        if (parsedCat >= 0) {
            if (submenuChanged || sSelectedCategory != parsedCat) {
                sSelectedCategory = parsedCat;
                sCurrentPage = 0;
                sQuery = "";
            }
        } else {
            if (submenuChanged || sSelectedCategory != -1) {
                sSelectedCategory = -1;
                sCurrentPage = 0;
                sQuery = "";
            }
        }
        sLastSubmenu = sub;

        Context ctx = host.a.getOverlayContext();
        g.a theme = host.t.a;
        int panelW = host.t.d;
        int panelH = TrainerUiStyle.computeCustomPanelHeightPx(host);

        ScrollView sv = host.B;
        if (sv == null) {
            sv = new ScrollView(ctx);
            sv.setFillViewport(true);
            host.B = sv;
            host.l.removeView(host.p);
            host.l.addView(sv, new LinearLayout.LayoutParams(panelW, panelH));
            host.l.addView(host.p);
        } else {
            sv.setFillViewport(true);
            sv.setLayoutParams(new LinearLayout.LayoutParams(panelW, panelH));
        }

        sScrollView = sv;
        host.o.setVisibility(View.GONE);
        sv.setVisibility(host.v ? View.GONE : View.VISIBLE);
        int panelBg = TrainerDesignTokens.withAlpha(
                theme != null && theme.h != 0 ? theme.h : TrainerDesignTokens.PRESETS[0].panelBg,
                TrainerDesignTokens.panelAlpha(theme));
        sv.setBackgroundColor(panelBg);
        sv.removeAllViews();
        sv.setOnScrollChangeListener(null);
        sv.scrollTo(0, 0);

        if (host.n != null) {
            TrainerUiStyle.collapseInlineSearch(host.n);
        }
        host.u(false);

        int pad = a.i.r(ctx, TrainerDesignTokens.PADDING_DP);
        int gap = a.i.r(ctx, TrainerDesignTokens.GRID_GAP_DP);

        LinearLayout root = new LinearLayout(ctx);
        root.setOrientation(LinearLayout.VERTICAL);
        root.setPadding(pad, pad, pad, pad);

        // 1. Sleek Inline Search Bar (searches all vehicles in veh_categories, or scoped inside veh_cat_<N>)
        View searchBar = buildInlineSearchBar(host, ctx, theme, parsedCat);
        LinearLayout.LayoutParams searchLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        searchLp.bottomMargin = gap;
        root.addView(searchBar, searchLp);

        // 2. Clean 2-Column Grid Container (Category Cards on veh_categories, Vehicle Cards on veh_cat_<N> or search)
        resetPool();
        sGridContainer = new LinearLayout(ctx);
        sGridContainer.setOrientation(LinearLayout.VERTICAL);
        root.addView(sGridContainer, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        sv.addView(root, new ViewGroup.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));

        host.z();
        if (host.m != null) host.m.invalidate();
        if (host.n != null) {
            String tab = host.r(host.h);
            host.n.l = tab != null ? tab : "";
            host.n.d();
        }

        renderCurrentPage(host);
    }

    private static View buildInlineSearchBar(final c.v host, final Context ctx, g.a theme, int catIdx) {
        float uiScale = TrainerUiStyle.uiScaleOf(host);
        int barH = a.i.r(ctx, 40f);
        int rad = a.i.r(ctx, 10f);
        int strokeW = Math.max(1, a.i.r(ctx, TrainerDesignTokens.BORDER_WIDTH_DP));
        int textPri = (theme != null && theme.i != 0) ? theme.i : TrainerDesignTokens.PRESETS[0].textPrimary;
        int textMuted = (theme != null && theme.j != 0) ? theme.j : TrainerDesignTokens.PRESETS[0].textMuted;

        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);
        box.setMinimumHeight(barH);
        int padH = a.i.r(ctx, 10f);
        box.setPadding(padH, 0, a.i.r(ctx, 4f), 0);

        GradientDrawable gd = new GradientDrawable();
        gd.setColor(TrainerDesignTokens.resolveControlSurface(theme));
        gd.setCornerRadius(rad);
        gd.setStroke(strokeW, TrainerDesignTokens.resolveCardBorder(theme, false));
        box.setBackground(gd);

        VectorMiniView searchIco = new VectorMiniView(ctx, TrainerVectorIcons.ICON_SEARCH, textMuted);
        int icoSz = a.i.r(ctx, 18f);
        LinearLayout.LayoutParams icoLp = new LinearLayout.LayoutParams(icoSz, icoSz);
        icoLp.rightMargin = a.i.r(ctx, 8f);
        box.addView(searchIco, icoLp);

        boolean isId = D4TLocale.isLocalized();
        String hint;
        if (catIdx >= 0) {
            String rawCat = DualVehicleCatalog.getCategoryName(catIdx);
            String catLabel = (rawCat != null && !rawCat.isEmpty())
                    ? (isId ? D4TLocale.trExact(rawCat) : rawCat) : "";
            hint = D4TLocale.pick("Search in ", "Cari di ") + catLabel + "...";
        } else {
            hint = D4TLocale.pick("Search all vehicles...", "Cari semua kendaraan...");
        }

        final EditText et = new EditText(ctx);
        sSearchEdit = et;
        et.setSingleLine(true);
        et.setBackground(null);
        et.setTextColor(textPri);
        et.setHintTextColor(textMuted);
        et.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_INPUT_DP * uiScale);
        et.setTypeface(PerfRuntime.getTypeface("sans-serif", Typeface.NORMAL));
        et.setHint(hint);
        et.setImeOptions(EditorInfo.IME_ACTION_SEARCH | EditorInfo.IME_FLAG_NO_EXTRACT_UI);
        et.setPadding(0, a.i.r(ctx, 6f), 0, a.i.r(ctx, 6f));
        if (sQuery != null && !sQuery.isEmpty()) {
            sSuppressWatcher = true;
            et.setText(sQuery);
            et.setSelection(sQuery.length());
            sSuppressWatcher = false;
        }

        et.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                host.u(hasFocus);
            }
        });
        et.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.u(true);
                et.requestFocus();
                try {
                    InputMethodManager imm = (InputMethodManager)
                            ctx.getSystemService(Context.INPUT_METHOD_SERVICE);
                    if (imm != null) imm.showSoftInput(et, InputMethodManager.SHOW_IMPLICIT);
                } catch (RuntimeException ignored) {}
            }
        });
        et.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            @Override
            public boolean onEditorAction(TextView v, int actionId, KeyEvent ev) {
                hideKeyboard(host);
                return true;
            }
        });

        final TextView clearBtn = new TextView(ctx);
        sClearBtn = clearBtn;
        clearBtn.setText("\u2715");
        clearBtn.setTextColor(textMuted);
        clearBtn.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_INPUT_DP * uiScale);
        clearBtn.setGravity(Gravity.CENTER);
        clearBtn.setVisibility((sQuery != null && !sQuery.isEmpty()) ? View.VISIBLE : View.GONE);
        clearBtn.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                host.o();
                sQuery = "";
                sCurrentPage = 0;
                sSuppressWatcher = true;
                et.setText("");
                sSuppressWatcher = false;
                clearBtn.setVisibility(View.GONE);
                hideKeyboard(host);
                renderCurrentPage(host);
            }
        });

        et.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int start, int count, int after) {}
            @Override public void onTextChanged(CharSequence s, int start, int before, int count) {}
            @Override
            public void afterTextChanged(Editable s) {
                if (sSuppressWatcher) return;
                final String q = (s != null) ? s.toString().trim() : "";
                clearBtn.setVisibility(q.isEmpty() ? View.GONE : View.VISIBLE);
                cancelPendingFilter();
                sPendingFilter = new Runnable() {
                    @Override
                    public void run() {
                        sPendingFilter = null;
                        sQuery = q;
                        sCurrentPage = 0;
                        renderCurrentPage(host);
                    }
                };
                sHandler.postDelayed(sPendingFilter, SEARCH_DEBOUNCE_MS);
            }
        });

        box.addView(et, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));
        int clrSz = a.i.r(ctx, 34f);
        box.addView(clearBtn, new LinearLayout.LayoutParams(clrSz, barH));

        return box;
    }

    private static void renderCurrentPage(final c.v host) {
        if (host == null || !host.u || sGridContainer == null || host.t == null) return;
        String qLower = (sQuery != null) ? sQuery.toLowerCase(Locale.ROOT) : "";
        boolean hasQ = !qLower.isEmpty();

        // When on veh_categories with empty search query, render the dedicated Vehicle Categories menu!
        if (sSelectedCategory < 0 && !hasQ) {
            renderCategoriesGrid(host);
            return;
        }
        renderVehicleGrid(host, qLower, hasQ);
    }

    // ---- Cached category grid rows (rebuilt only when theme/scale/lang/width/host/categories change) ----
    private static ArrayList<View> sCatRows;
    private static Context sCatCtx;
    private static g.a sCatTheme;
    private static int sCatLanguage = -1;
    private static float sCatScale;
    private static boolean sCatTwoCol;
    private static int sCatCount = -1;
    private static c.v sCatHost;

    private static void renderCategoriesGrid(final c.v host) {
        Context ctx = host.a.getOverlayContext();
        g.a theme = host.t.a;
        boolean isId = D4TLocale.isLocalized();
        float uiScale = TrainerUiStyle.uiScaleOf(host);
        int gap = a.i.r(ctx, TrainerDesignTokens.GRID_GAP_DP);
        boolean twoCol = host.t.d >= a.i.r(ctx, 256f);
        int total = sCategories.size();

        boolean catStale = sCatRows == null || sCatCtx != ctx || sCatTheme != theme
                || sCatLanguage != D4TLocale.languageIndex() || sCatScale != uiScale || sCatTwoCol != twoCol
                || sCatCount != total || sCatHost != host;
        if (catStale) {
            ArrayList<View> built = new ArrayList<>(twoCol ? ((total + 1) / 2) : total);
            if (twoCol && total > 1) {
                for (int i = 0; i < total; i += 2) {
                    if (i + 1 < total) {
                        LinearLayout row = new LinearLayout(ctx);
                        row.setOrientation(LinearLayout.HORIZONTAL);
                        row.setBaselineAligned(false);

                        View leftCard = buildCategoryCard(host, ctx, theme, sCategories.get(i), isId, uiScale);
                        LinearLayout.LayoutParams llp = new LinearLayout.LayoutParams(
                                0, ViewGroup.LayoutParams.MATCH_PARENT, 1.0f);
                        llp.rightMargin = gap;
                        row.addView(leftCard, llp);

                        View rightCard = buildCategoryCard(host, ctx, theme, sCategories.get(i + 1), isId, uiScale);
                        row.addView(rightCard, new LinearLayout.LayoutParams(
                                0, ViewGroup.LayoutParams.MATCH_PARENT, 1.0f));

                        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                        if (i + 2 < total) rlp.bottomMargin = gap;
                        row.setLayoutParams(rlp);
                        built.add(row);
                    } else {
                        // Adaptive odd trailing category card: Full Width (ZERO empty right-hand gap!)
                        View fullCard = buildCategoryCard(host, ctx, theme, sCategories.get(i), isId, uiScale);
                        fullCard.setLayoutParams(new LinearLayout.LayoutParams(
                                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                        built.add(fullCard);
                    }
                }
            } else {
                for (int i = 0; i < total; i++) {
                    View card = buildCategoryCard(host, ctx, theme, sCategories.get(i), isId, uiScale);
                    LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                    if (i + 1 < total) rlp.bottomMargin = gap;
                    card.setLayoutParams(rlp);
                    built.add(card);
                }
            }
            sCatRows = built;
            sCatCtx = ctx;
            sCatTheme = theme;
            sCatLanguage = D4TLocale.languageIndex();
            sCatScale = uiScale;
            sCatTwoCol = twoCol;
            sCatCount = total;
            sCatHost = host;
            sGridMode = GRID_MODE_NONE;
        }

        if (sGridMode != GRID_MODE_CATS) {
            sGridContainer.removeAllViews();
            for (int i = 0; i < sCatRows.size(); i++) {
                View v = sCatRows.get(i);
                if (v.getParent() instanceof ViewGroup) {
                    ((ViewGroup) v.getParent()).removeView(v);
                }
                sGridContainer.addView(v);
            }
            sGridMode = GRID_MODE_CATS;
        }

        if (sScrollView != null) {
            sScrollView.scrollTo(0, 0);
        }

        TrainerUiStyle.clearFooterPagination();
        if (host.p != null) {
            host.p.g = total + (D4TLocale.pick(" classes", " kategori"));
            host.p.h = D4TLocale.pick("Select a vehicle category.", "Pilih kategori kendaraan.");
            host.p.b();
            host.p.invalidate();
        }
    }

    private static View buildCategoryCard(
            final c.v host, Context ctx, g.a theme, final CategoryEntry cat, boolean isId, float uiScale) {
        int cardMinH = a.i.r(ctx, 64f);
        int cardPadH = a.i.r(ctx, 9f);
        int cardPadV = a.i.r(ctx, 9f);
        int cardR = a.i.r(ctx, TrainerDesignTokens.CARD_RADIUS_DP);
        int strokeW = Math.max(1, a.i.r(ctx, TrainerDesignTokens.BORDER_WIDTH_DP));
        int accent = (theme != null && theme.n != 0) ? theme.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int textPri = (theme != null && theme.i != 0) ? theme.i : TrainerDesignTokens.PRESETS[0].textPrimary;
        int textMuted = (theme != null && theme.j != 0) ? theme.j : TrainerDesignTokens.PRESETS[0].textMuted;

        LinearLayout card = new LinearLayout(ctx);
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setMinimumHeight(cardMinH);
        card.setPadding(cardPadH, cardPadV, cardPadH, cardPadV);

        GradientDrawable gd = new GradientDrawable();
        gd.setColor(TrainerDesignTokens.resolveCardSurface(theme));
        gd.setCornerRadius(cardR);
        gd.setStroke(strokeW, TrainerDesignTokens.resolveCardBorder(theme, false));
        card.setBackground(gd);

        VehicleThumbView thumb = new VehicleThumbView(ctx, cat.vehClass, accent, textMuted, theme);
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                a.i.r(ctx, 44f), a.i.r(ctx, 34f));
        tlp.rightMargin = a.i.r(ctx, 8f);
        card.addView(thumb, tlp);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.setGravity(Gravity.CENTER_VERTICAL);

        TextView nameTv = new TextView(ctx);
        nameTv.setText(isId ? D4TLocale.trExact(cat.name) : cat.name);
        nameTv.setTextColor(textPri);
        nameTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP * uiScale);
        nameTv.setTypeface(PerfRuntime.getTypeface("sans-serif", Typeface.BOLD));
        nameTv.setSingleLine(false);
        nameTv.setMaxLines(4);
        nameTv.setIncludeFontPadding(false);
        textCol.addView(nameTv);

        TextView subTv = new TextView(ctx);
        subTv.setText(cat.count + (D4TLocale.pick(" vehicles", " kendaraan")));
        subTv.setTextColor(textMuted);
        subTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_SUB_DP * uiScale);
        subTv.setTypeface(PerfRuntime.getTypeface("sans-serif", Typeface.NORMAL));
        subTv.setSingleLine(false);
        subTv.setMaxLines(3);
        subTv.setIncludeFontPadding(false);
        LinearLayout.LayoutParams slp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        slp.topMargin = a.i.r(ctx, 2.5f);
        textCol.addView(subTv, slp);

        card.addView(textCol, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        VectorMiniView chev = new VectorMiniView(ctx, TrainerVectorIcons.ICON_CHEVRON_RIGHT, textMuted);
        int chevSz = a.i.r(ctx, 13f);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(chevSz, chevSz);
        clp.leftMargin = a.i.r(ctx, 4f);
        card.addView(chev, clp);

        card.setClickable(true);
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                host.o();
                hideKeyboard(host);
                host.j("veh_cat_" + cat.index);
            }
        });
        return card;
    }

    // ---- Cached filtered list: rebuilt ONLY when category / query / catalog changes (NOT on page flips) ----
    private static ArrayList<VehicleEntry> sFiltered = new ArrayList<>();
    private static ArrayList<VehicleEntry> sFilterSrc;
    private static int sFilterCat = Integer.MIN_VALUE;
    private static String sFilterQ = null;

    private static ArrayList<VehicleEntry> getFiltered(String qLower, boolean hasQ) {
        if (sFilterSrc == sAllVehicles && sFilterCat == sSelectedCategory
                && sFilterQ != null && sFilterQ.equals(qLower)) {
            return sFiltered;
        }
        ArrayList<VehicleEntry> filtered = new ArrayList<>(hasQ ? 64 : 128);
        for (int i = 0; i < sAllVehicles.size(); i++) {
            VehicleEntry v = sAllVehicles.get(i);
            if (sSelectedCategory >= 0 && v.categoryIdx != sSelectedCategory) continue;
            if (hasQ) {
                if (!v.displayLower.contains(qLower)
                        && !v.codeLower.contains(qLower)
                        && !v.catLower.contains(qLower)) {
                    continue;
                }
            }
            filtered.add(v);
        }
        sFiltered = filtered;
        sFilterSrc = sAllVehicles;
        sFilterCat = sSelectedCategory;
        sFilterQ = qLower;
        return filtered;
    }

    // ---- Recycled 12-slot vehicle card pool (rebuilt only when theme / scale / language / width changes) ----
    private static final class VCard {
        LinearLayout card;
        VehicleThumbView thumb;
        TextView nameTv;
        TextView catTv;
        VehicleEntry entry;
    }

    private static final int GRID_MODE_NONE = 0, GRID_MODE_CATS = 1, GRID_MODE_VEHICLES = 2, GRID_MODE_EMPTY = 3;
    private static int sGridMode = GRID_MODE_NONE;
    private static VCard[] sPoolCards;
    private static LinearLayout[] sPoolRows;
    private static int sPoolPerRow = 2;
    private static Context sPoolCtx;
    private static g.a sPoolTheme;
    private static int sPoolLanguage = -1;
    private static float sPoolScale;
    private static TextView sEmptyTv;

    private static void resetPool() {
        sPoolCards = null;
        sPoolRows = null;
        sPoolCtx = null;
        sPoolTheme = null;
        sEmptyTv = null;
        sCatRows = null;
        sCatCtx = null;
        sCatTheme = null;
        sCatHost = null;
        sCatCount = -1;
        sGridMode = GRID_MODE_NONE;
    }

    private static void renderVehicleGrid(final c.v host, String qLower, boolean hasQ) {
        Context ctx = host.a.getOverlayContext();
        g.a theme = host.t.a;
        boolean isId = D4TLocale.isLocalized();
        float uiScale = TrainerUiStyle.uiScaleOf(host);

        ArrayList<VehicleEntry> filtered = getFiltered(qLower, hasQ);

        int total = filtered.size();
        int totalPages = Math.max(1, (total + PAGE_SIZE - 1) / PAGE_SIZE);
        if (sCurrentPage >= totalPages) sCurrentPage = totalPages - 1;
        if (sCurrentPage < 0) sCurrentPage = 0;

        int gap = a.i.r(ctx, TrainerDesignTokens.GRID_GAP_DP);
        int textMuted = (theme != null && theme.j != 0) ? theme.j : TrainerDesignTokens.PRESETS[0].textMuted;
        boolean twoColW = host.t.d >= a.i.r(ctx, 256f);

        if (total == 0) {
            if (sGridMode != GRID_MODE_EMPTY || sEmptyTv == null) {
                sGridContainer.removeAllViews();
                TextView empty = new TextView(ctx);
                empty.setTextColor(textMuted);
                empty.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP * uiScale);
                empty.setGravity(Gravity.CENTER);
                int vp = a.i.r(ctx, 28f);
                empty.setPadding(a.i.r(ctx, 12f), vp, a.i.r(ctx, 12f), vp);
                sGridContainer.addView(empty, new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                sEmptyTv = empty;
                sGridMode = GRID_MODE_EMPTY;
            }
            sEmptyTv.setText(D4TLocale.pick("No matching vehicles found. Try another search term.", "Kendaraan tidak ditemukan. Coba kata kunci lain."));
        } else {
            int perRow = twoColW ? 2 : 1;
            boolean poolStale = sPoolCards == null || sPoolCtx != ctx || sPoolTheme != theme
                    || sPoolLanguage != D4TLocale.languageIndex() || sPoolScale != uiScale || sPoolPerRow != perRow;
            if (poolStale) {
                buildPool(host, ctx, theme, isId, uiScale, perRow);
                sGridMode = GRID_MODE_NONE;
            }
            if (sGridMode != GRID_MODE_VEHICLES) {
                sGridContainer.removeAllViews();
                for (int r = 0; r < sPoolRows.length; r++) {
                    sGridContainer.addView(sPoolRows[r], new LinearLayout.LayoutParams(
                            ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
                }
                sGridMode = GRID_MODE_VEHICLES;
            }

            int start = sCurrentPage * PAGE_SIZE;
            int end = Math.min(total, start + PAGE_SIZE);
            int pageCount = end - start;
            int rowsUsed = (pageCount + perRow - 1) / perRow;

            for (int r = 0; r < sPoolRows.length; r++) {
                LinearLayout row = sPoolRows[r];
                if (r >= rowsUsed) {
                    row.setVisibility(View.GONE);
                    continue;
                }
                row.setVisibility(View.VISIBLE);
                LinearLayout.LayoutParams rlp = (LinearLayout.LayoutParams) row.getLayoutParams();
                int wantBottom = (r + 1 < rowsUsed) ? gap : 0;
                if (rlp.bottomMargin != wantBottom) {
                    rlp.bottomMargin = wantBottom;
                    row.setLayoutParams(rlp);
                }
                for (int s = 0; s < perRow; s++) {
                    int ei = start + r * perRow + s;
                    VCard vc = sPoolCards[r * perRow + s];
                    if (ei < end) {
                        bindVehicleCard(vc, filtered.get(ei), isId);
                        vc.card.setVisibility(View.VISIBLE);
                    } else {
                        // Adaptive odd trailing card: hide (GONE) the unused slot so the lone card spans FULL width!
                        vc.card.setVisibility(View.GONE);
                    }
                    if (s == 0 && perRow == 2) {
                        // Left-card gap only when its right neighbour is visible
                        LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) vc.card.getLayoutParams();
                        int wantRight = (start + r * perRow + 1 < end) ? gap : 0;
                        if (llp.rightMargin != wantRight) {
                            llp.rightMargin = wantRight;
                            vc.card.setLayoutParams(llp);
                        }
                    }
                }
            }
        }

        if (sScrollView != null) {
            sScrollView.scrollTo(0, 0);
        }

        // Update Footer with contextual hint + interactive < 1 / N > pagination!
        if (host.p != null) {
            host.p.g = (sCurrentPage + 1) + " / " + totalPages;
            host.p.h = D4TLocale.pick("Tap a vehicle to spawn.", "Pilih kendaraan untuk di-spawn.");
            final int curPageSnap = sCurrentPage;
            final int totPagesSnap = totalPages;
            TrainerUiStyle.setFooterPagination(host.p, curPageSnap + 1, totPagesSnap,
                    new Runnable() {
                        @Override public void run() {
                            if (curPageSnap > 0) {
                                host.o();
                                sCurrentPage = curPageSnap - 1;
                                renderCurrentPage(host);
                            }
                        }
                    },
                    new Runnable() {
                        @Override public void run() {
                            if (curPageSnap + 1 < totPagesSnap) {
                                host.o();
                                sCurrentPage = curPageSnap + 1;
                                renderCurrentPage(host);
                            }
                        }
                    });
            host.p.b();
            host.p.invalidate();
        }
    }

    private static void buildPool(c.v host, Context ctx, g.a theme, boolean isId, float uiScale, int perRow) {
        int rows = (PAGE_SIZE + perRow - 1) / perRow;
        sPoolRows = new LinearLayout[rows];
        sPoolCards = new VCard[PAGE_SIZE];
        sPoolPerRow = perRow;
        sPoolCtx = ctx;
        sPoolTheme = theme;
        sPoolLanguage = D4TLocale.languageIndex();
        sPoolScale = uiScale;
        for (int r = 0; r < rows; r++) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setBaselineAligned(false);
            for (int s = 0; s < perRow; s++) {
                VCard vc = buildVehicleCard(host, ctx, theme, isId, uiScale);
                sPoolCards[r * perRow + s] = vc;
                row.addView(vc.card, new LinearLayout.LayoutParams(
                        0, ViewGroup.LayoutParams.MATCH_PARENT, 1.0f));
            }
            sPoolRows[r] = row;
        }
    }

    private static void bindVehicleCard(VCard vc, VehicleEntry v, boolean isId) {
        if (vc.entry == v) return;
        vc.entry = v;
        vc.thumb.setVehClass(v.vehClass);
        vc.nameTv.setText(v.displayName);
        vc.catTv.setText(isId ? D4TLocale.trExact(v.categoryName) : v.categoryName);
    }

    private static VCard buildVehicleCard(
            final c.v host, Context ctx, g.a theme, boolean isId, float uiScale) {
        int cardMinH = a.i.r(ctx, 64f);
        int cardPadH = a.i.r(ctx, 9f);
        int cardPadV = a.i.r(ctx, 9f);
        int cardR = a.i.r(ctx, TrainerDesignTokens.CARD_RADIUS_DP);
        int strokeW = Math.max(1, a.i.r(ctx, TrainerDesignTokens.BORDER_WIDTH_DP));
        int accent = (theme != null && theme.n != 0) ? theme.n : TrainerDesignTokens.PRESETS[0].accentPrimary;
        int textPri = (theme != null && theme.i != 0) ? theme.i : TrainerDesignTokens.PRESETS[0].textPrimary;
        int textMuted = (theme != null && theme.j != 0) ? theme.j : TrainerDesignTokens.PRESETS[0].textMuted;

        final VCard vc = new VCard();
        LinearLayout card = new LinearLayout(ctx);
        vc.card = card;
        card.setOrientation(LinearLayout.HORIZONTAL);
        card.setGravity(Gravity.CENTER_VERTICAL);
        card.setMinimumHeight(cardMinH);
        card.setPadding(cardPadH, cardPadV, cardPadH, cardPadV);

        GradientDrawable gd = new GradientDrawable();
        gd.setColor(TrainerDesignTokens.resolveCardSurface(theme));
        gd.setCornerRadius(cardR);
        gd.setStroke(strokeW, TrainerDesignTokens.resolveCardBorder(theme, false));
        card.setBackground(gd);

        VehicleThumbView thumb = new VehicleThumbView(ctx, 0, accent, textMuted, theme);
        vc.thumb = thumb;
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                a.i.r(ctx, 48f), a.i.r(ctx, 34f));
        tlp.rightMargin = a.i.r(ctx, 8f);
        card.addView(thumb, tlp);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.setGravity(Gravity.CENTER_VERTICAL);

        TextView nameTv = new TextView(ctx);
        vc.nameTv = nameTv;
        nameTv.setTextColor(textPri);
        nameTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP * uiScale);
        nameTv.setTypeface(PerfRuntime.getTypeface("sans-serif", Typeface.BOLD));
        nameTv.setSingleLine(false);
        nameTv.setMaxLines(4);
        nameTv.setIncludeFontPadding(false);
        textCol.addView(nameTv);

        TextView catTv = new TextView(ctx);
        vc.catTv = catTv;
        catTv.setTextColor(textMuted);
        catTv.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_SUB_DP * uiScale);
        catTv.setTypeface(PerfRuntime.getTypeface("sans-serif", Typeface.NORMAL));
        catTv.setSingleLine(false);
        catTv.setMaxLines(3);
        catTv.setIncludeFontPadding(false);
        LinearLayout.LayoutParams clp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        clp.topMargin = a.i.r(ctx, 2.5f);
        textCol.addView(catTv, clp);

        card.addView(textCol, new LinearLayout.LayoutParams(
                0, ViewGroup.LayoutParams.WRAP_CONTENT, 1.0f));

        card.setClickable(true);
        card.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View view) {
                VehicleEntry v = vc.entry;
                if (v == null) return;
                host.o();
                hideKeyboard(host);
                AddOnCarPanel.spawn(host, v.modelCode);
            }
        });
        return vc;
    }

    private static void hideKeyboard(c.v host) {
        if (sSearchEdit != null) {
            try {
                InputMethodManager imm = (InputMethodManager)
                        sSearchEdit.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
                if (imm != null) {
                    imm.hideSoftInputFromWindow(sSearchEdit.getWindowToken(), 0);
                }
            } catch (RuntimeException ignored) {}
            sSearchEdit.clearFocus();
        }
        if (host != null) {
            host.u(false);
        }
    }

    private static final class VectorMiniView extends View {
        private final int iconId;
        private final int color;

        VectorMiniView(Context ctx, int iconId, int color) {
            super(ctx);
            this.iconId = iconId;
            this.color = color;
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            float dp = getResources().getDisplayMetrics().density;
            TrainerVectorIcons.drawIcon(canvas, iconId, w * 0.5f, h * 0.5f, Math.min(w, h) * 0.86f, color, dp);
        }
    }

    private static final class VehicleThumbView extends View {
        private static final Paint THUMB_BG = new Paint(Paint.ANTI_ALIAS_FLAG);
        private static final RectF THUMB_RF = new RectF();
        private int vehClass;
        private final int accent;
        private final int muted;
        private final int bgCol;

        VehicleThumbView(Context ctx, int vehClass, int accent, int muted, g.a theme) {
            super(ctx);
            this.vehClass = vehClass;
            this.accent = accent;
            this.muted = muted;
            this.bgCol = TrainerDesignTokens.resolveControlSurface(theme);
        }

        void setVehClass(int c) {
            if (c != vehClass) { vehClass = c; invalidate(); }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth(), h = getHeight();
            if (w <= 0 || h <= 0) return;
            float dp = getResources().getDisplayMetrics().density;
            float rad = dp * 8f;
            THUMB_RF.set(0f, 0f, w, h);
            THUMB_BG.setColor(bgCol);
            canvas.drawRoundRect(THUMB_RF, rad, rad, THUMB_BG);
            TrainerVectorIcons.drawVehicleSilhouette(
                    canvas, vehClass, w * 0.5f, h * 0.52f, w * 0.90f, h * 0.86f, accent, muted, dp);
        }
    }
}
