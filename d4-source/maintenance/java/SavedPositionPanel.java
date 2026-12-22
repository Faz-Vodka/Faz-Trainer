package com.d4trainer.plus;

import android.content.Context;
import android.graphics.Typeface;
import android.text.InputFilter;
import android.text.SpannableString;
import android.text.Spanned;
import android.text.TextUtils;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.KeyEvent;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import com.d4trainer.perf.PerfRuntime;
import com.d4trainer.spawner.AddOnCarPanel;

import java.util.ArrayList;
import java.util.Locale;

/**
 * Lightweight, zero-idle-overhead custom panel for Teleport -> "Save Position" (tp_saved_pos).
 * First page displays the prominent "SAVE CURRENT POSITION" button at the top (matching Manage Car
 * List styling) followed by all saved positions. Tapping "Save Current Position" fetches live
 * player/vehicle coordinates asynchronously and opens a themed modal prompt to name & confirm.
 * Tapping any saved position routes through the unified non-blocking Safe Streaming Teleport engine.
 */
public final class SavedPositionPanel {
    public static final String SUBMENU_SAVED_POS = "tp_saved_pos";
    static final String SCENES = "ext_spn_scenes";
    private static final String SCENE_KEY = "d4_spooner_scenes_v1";
    private static final String PREF_KEY = "saved_positions_v1";
    private static final int MAX_SAVED_POSITIONS = 200;
    private static final int MAX_NAME_LENGTH = 48;

    private static ArrayList<SavedPos> sCached = null;
    private static long sFetchingSinceMs = 0L;

    public static final class SavedPos {
        public final String name;
        public final float x;
        public final float y;
        public final float z;
        public final float heading;
        final String placement;
        SavedPos(String name,String placement) {
            this.name=name;
            this.placement=placement;
            x=y=z=heading=0;
        }

        public SavedPos(String name, float x, float y, float z, float heading) {
            this.name = name;
            this.placement=null;
            this.x = x;
            this.y = y;
            this.z = z;
            this.heading = heading;
        }
    }

    private SavedPositionPanel() {}

    public static boolean isCustomSubmenu(String submenuId) {
        return SUBMENU_SAVED_POS.equals(submenuId) || SCENES.equals(submenuId);
    }

    public static void show(final c.v host) {
        if (host == null || !host.u || host.l == null || host.o == null
                || host.p == null || host.t == null) {
            return;
        }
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
            sv.setLayoutParams(new LinearLayout.LayoutParams(panelW, panelH));
        }

        host.o.setVisibility(View.GONE);
        sv.setVisibility(host.v ? View.GONE : View.VISIBLE);
        sv.setBackgroundColor(theme.h);
        sv.removeAllViews();
        sv.setOnScrollChangeListener(null);
        sv.scrollTo(0, 0);

        AddOnCarPanel.setGlobalSearchEnabled(host, true);
        host.u(false);

        LinearLayout content = new LinearLayout(ctx);
        content.setOrientation(LinearLayout.VERTICAL);
        int pad = a.i.r(ctx, 10.0f);
        content.setPadding(pad, pad, pad, pad);

        final boolean scene=SCENES.equals(host.h);
        ArrayList<SavedPos> saved = scene ? loadScenes(host.c) : load(host.c);
        buildContent(host, content, ctx, theme, saved);

        sv.addView(content);
        host.z();

        if (host.n != null) {
            String tab = host.r(host.h);
            host.n.l = tab != null ? tab : "";
            host.n.d();
        }
        host.p.g = saved.size() + " " + D4TLocale.tr(scene?"SAVED SCENES":"positions");
        host.p.h = D4TLocale.tr(scene?"Tap a scene to load it.":"Tap a saved position to teleport.");
        host.p.b();
        host.p.invalidate();
    }

    private static void buildContent(final c.v host, LinearLayout parent, Context ctx, g.a theme,
                                     ArrayList<SavedPos> saved) {
        final boolean scene=SCENES.equals(host.h);
        int accentBg = theme.n;
        int accentFg = a.i.L(accentBg, accentBg, 4.5d);
        int radius = theme.w;
        int gap = a.i.r(ctx, 6.0f);

        // Top prominent accent button matching "MANAGE CAR LIST" in Add-On Vehicles
        TextView saveBtn = a.i.C(ctx, D4TLocale.tr(scene?"SAVE CURRENT SCENE":"SAVE CURRENT POSITION"), accentBg, accentFg, radius);
        saveBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                if (scene) capture(host); else promptSaveCurrentPosition(host);
            }
        });
        LinearLayout.LayoutParams saveLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        saveLp.bottomMargin = a.i.r(ctx, 10.0f);
        parent.addView(saveBtn, saveLp);

        // Section Header: SAVED POSITIONS (N)
        float uiScale = TrainerUiStyle.uiScaleOf(host);
        TextView hdr = new TextView(ctx);
        hdr.setText(D4TLocale.tr(scene?"SAVED SCENES":"SAVED POSITIONS") + " (" + saved.size() + ")");
        hdr.setTextColor(theme.v);
        hdr.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_SECTION_DP * uiScale);
        hdr.setTypeface(PerfRuntime.getTypeface("sans-serif-medium", 0));
        LinearLayout.LayoutParams hdrLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        hdrLp.bottomMargin = gap;
        parent.addView(hdr, hdrLp);

        if (saved.isEmpty()) {
            TextView empty = new TextView(ctx);
            empty.setText(D4TLocale.tr(scene?"Save a scene to get started.":"No saved positions yet. Tap Save Current Position above to save one."));
            empty.setTextColor(theme.v);
            empty.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP * uiScale);
            empty.setGravity(Gravity.CENTER);
            int vp = a.i.r(ctx, 16.0f);
            empty.setPadding(0, vp, 0, vp);
            parent.addView(empty, new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));
            return;
        }

        int delW = a.i.r(ctx, 44.0f);
        int rowMinH = a.i.r(ctx, 52.0f);
        int cardPadH = a.i.r(ctx, 10.0f);
        int cardPadV = a.i.r(ctx, 8.0f);
        float lineGap = a.i.r(ctx, 2.5f);
        for (int i = 0; i < saved.size(); i++) {
            final int idx = i;
            final SavedPos pos = saved.get(i);

            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            row.setBaselineAligned(false);
            row.setGravity(Gravity.CENTER_VERTICAL);

            // Pass "" to makeCardBtn so custom user names are never altered by D4TLocale.tr()
            TextView cardBtn = AddOnCarPanel.makeCardBtn(ctx, theme, "", false);
            cardBtn.setSingleLine(false);
            cardBtn.setMaxLines(5);
            cardBtn.setEllipsize(null);
            cardBtn.setTextSize(TypedValue.COMPLEX_UNIT_DIP, TrainerDesignTokens.FONT_CARD_TITLE_DP * uiScale);
            cardBtn.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
            cardBtn.setIncludeFontPadding(false);
            cardBtn.setLineSpacing(lineGap, 1.0f);
            cardBtn.setMinHeight(rowMinH);
            cardBtn.setPadding(cardPadH, cardPadV, cardPadH, cardPadV);
            cardBtn.setText(formatPositionLabel(pos, theme.v));
            cardBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    if (scene) restore(host,pos); else teleportToSaved(host,pos);
                }
            });
            row.addView(cardBtn, new LinearLayout.LayoutParams(
                    0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f));

            TextView delBtn = a.i.C(ctx, "X", 0xFFDC2626, 0xFFFFFFFF, radius);
            delBtn.setMinWidth(delW);
            delBtn.setMinHeight(rowMinH);
            delBtn.setPadding(0, 0, 0, 0);
            delBtn.setGravity(Gravity.CENTER);
            delBtn.setIncludeFontPadding(false);
            delBtn.setOnClickListener(new View.OnClickListener() {
                @Override public void onClick(View v) {
                    host.o();
                    showDeleteConfirmDialog(host, idx, pos);
                }
            });
            LinearLayout.LayoutParams delLp = new LinearLayout.LayoutParams(
                    delW, LinearLayout.LayoutParams.MATCH_PARENT);
            delLp.leftMargin = gap;
            row.addView(delBtn, delLp);

            LinearLayout.LayoutParams rowLp = new LinearLayout.LayoutParams(
                    LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
            rowLp.bottomMargin = gap;
            parent.addView(row, rowLp);
        }
    }

    private static CharSequence formatPositionLabel(SavedPos pos, int subColor) {
        String coords = pos.placement!=null ? countLabel(pos.placement) : String.format(Locale.US, "X: %.1f  Y: %.1f  Z: %.1f", pos.x, pos.y, pos.z);
        String full = pos.name + "\n" + coords;
        SpannableString ss = new SpannableString(full);
        int start = pos.name.length() + 1;
        int end = full.length();
        ss.setSpan(new RelativeSizeSpan(TrainerDesignTokens.FONT_CARD_SUB_DP / TrainerDesignTokens.FONT_CARD_TITLE_DP),
                start, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        ss.setSpan(new ForegroundColorSpan(subColor), start, end, Spanned.SPAN_EXCLUSIVE_EXCLUSIVE);
        return ss;
    }

    private static void teleportToSaved(final c.v host, final SavedPos pos) {
        if (host == null || pos == null) return;
        if (!D4ExtClient.isConnected()) {
            host.w(D4TLocale.tr("Waiting for Story Mode"));
            return;
        }
        String cmd = String.format(Locale.US, "ext_tp_xyz:%.2f:%.2f:%.2f:%.1f",
                pos.x, pos.y, pos.z, pos.heading);
        D4ExtClient.execAsync(cmd, true, new D4ExtClient.ReplyCallback() {
            @Override public void onReply(String res) {
                if ("OK".equals(res)) {
                    host.w(D4TLocale.tr("Teleported to") + ": " + pos.name);
                } else {
                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                }
            }
        });
    }

    private static void promptSaveCurrentPosition(final c.v host) {
        if (host == null || host.a == null || host.t == null) return;
        if (!D4ExtClient.isConnected()) {
            host.w(D4TLocale.tr("Waiting for Story Mode"));
            return;
        }
        long now = android.os.SystemClock.uptimeMillis();
        if (sFetchingSinceMs != 0L && (now - sFetchingSinceMs) < 2500L) return;
        sFetchingSinceMs = now;

        D4ExtClient.execAsync("ext_tp_get_pos", true, new D4ExtClient.ReplyCallback() {
            @Override public void onReply(String res) {
                sFetchingSinceMs = 0L;
                if (!host.u) return;
                SavedPos captured = parseLiveReply(res);
                if (captured == null) {
                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                    return;
                }
                showNameInputDialog(host, captured.x, captured.y, captured.z, captured.heading,null);
            }
        });
    }

    private static void showNameInputDialog(final c.v host, final float x, final float y,
                                            final float z, final float heading, final String sceneData) {
        if (host == null || host.a == null || host.t == null) return;
        final Context ctx = host.a.getOverlayContext();
        final g.a theme = host.t.a != null ? host.t.a : g.a.g();
        final int radius = theme.w;
        final int accentBg = theme.n;
        final int accentFg = a.i.L(accentBg, accentBg, 4.5d);

        LinearLayout dialog = a.i.h(ctx, theme);
        if (dialog == null) return;

        Typeface boldTf = PerfRuntime.getTypeface("sans-serif", 1);
        Typeface regTf = PerfRuntime.getTypeface("sans-serif", 0);

        TextView titleTv = new TextView(ctx);
        titleTv.setText(D4TLocale.tr(sceneData==null?"Save Current Position":"Save scene"));
        titleTv.setTextColor(theme.i);
        titleTv.setTextSize(17.0f);
        titleTv.setTypeface(boldTf);
        dialog.addView(titleTv);

        TextView subTv = new TextView(ctx);
        subTv.setText(sceneData!=null?countLabel(sceneData):String.format(Locale.US, "X: %.1f  Y: %.1f  Z: %.1f", x, y, z));
        subTv.setTextColor(theme.v);
        subTv.setTextSize(13.0f);
        subTv.setTypeface(regTf);
        subTv.setPadding(0, a.i.r(ctx, 4.0f), 0, a.i.r(ctx, 12.0f));
        dialog.addView(subTv);

        final EditText nameInput = AddOnCarPanel.makeInput(ctx, theme, sceneData==null?"Position name (e.g. Secret Base)":D4TLocale.tr("Scene name"));
        nameInput.setFilters(new InputFilter[] { new InputFilter.LengthFilter(MAX_NAME_LENGTH) });
        LinearLayout.LayoutParams inputLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        inputLp.bottomMargin = a.i.r(ctx, 14.0f);
        dialog.addView(nameInput, inputLp);

        final Runnable doConfirm = new Runnable() {
            @Override public void run() {
                String raw = nameInput.getText() != null ? nameInput.getText().toString() : "";
                String clean = sanitizeName(raw);
                if (clean.isEmpty()) {
                    host.w(D4TLocale.tr(sceneData==null?"Enter a position name":"Enter a name"));
                    return;
                }
                if (sceneData!=null) {
                    ArrayList<SavedPos> entries=loadScenes(host.c);
                    if (entries.size()>=50) { host.w(D4TLocale.tr("Limit reached")); return; }
                    entries.add(0,new SavedPos(clean,sceneData));
                    saveScenes(host.c,entries);
                } else addSavedPosition(host.c, new SavedPos(clean, x, y, z, heading));
                a.i.w(host.a, nameInput);
                host.i();
                host.w(D4TLocale.tr("Saved") + ": " + clean);
                if (host.u && isCustomSubmenu(host.h)) {
                    show(host);
                }
            }
        };

        nameInput.setOnEditorActionListener(new TextView.OnEditorActionListener() {
            @Override public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                if (actionId == EditorInfo.IME_ACTION_DONE
                        || actionId == EditorInfo.IME_ACTION_GO
                        || (event != null && event.getKeyCode() == KeyEvent.KEYCODE_ENTER
                            && event.getAction() == KeyEvent.ACTION_DOWN)) {
                    host.o();
                    doConfirm.run();
                    return true;
                }
                return false;
            }
        });

        LinearLayout btnRow = new LinearLayout(ctx);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setGravity(Gravity.END);

        int cancelBg = theme.i() ? 0xFFE2E8F0 : 0xFF232B3B;
        TextView cancelBtn = a.i.C(ctx, D4TLocale.tr("Cancel"), cancelBg, theme.i, radius);
        cancelBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                a.i.w(host.a, nameInput);
                host.i();
            }
        });
        LinearLayout.LayoutParams cancelLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cancelLp.rightMargin = a.i.r(ctx, 8.0f);
        btnRow.addView(cancelBtn, cancelLp);

        TextView confirmBtn = a.i.C(ctx, D4TLocale.tr("Confirm"), accentBg, accentFg, radius);
        confirmBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                doConfirm.run();
            }
        });
        btnRow.addView(confirmBtn, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        dialog.addView(btnRow, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        TrainerUiStyle.showModalDialog(host, dialog, true);
        nameInput.post(new Runnable() {
            @Override public void run() {
                try {
                    nameInput.requestFocus();
                    InputMethodManager imm = (InputMethodManager)
                            ctx.getSystemService(Context.INPUT_METHOD_SERVICE);
                    if (imm != null) {
                        imm.showSoftInput(nameInput, InputMethodManager.SHOW_IMPLICIT);
                    }
                } catch (Throwable ignored) {}
            }
        });
    }

    private static void showDeleteConfirmDialog(final c.v host, final int index, final SavedPos pos) {
        if (host == null || host.a == null || host.t == null || pos == null) return;
        Context ctx = host.a.getOverlayContext();
        g.a theme = host.t.a != null ? host.t.a : g.a.g();
        int radius = theme.w;

        LinearLayout dialog = a.i.h(ctx, theme);
        if (dialog == null) return;

        TextView titleTv = new TextView(ctx);
        titleTv.setText(D4TLocale.tr(pos.placement==null?"Delete Position":"Delete scene?"));
        titleTv.setTextColor(theme.i);
        titleTv.setTextSize(17.0f);
        titleTv.setTypeface(PerfRuntime.getTypeface("sans-serif", 1));
        dialog.addView(titleTv);

        TextView msgTv = new TextView(ctx);
        msgTv.setText(D4TLocale.tr(pos.placement==null?"Remove saved position":"Delete") + " \"" + pos.name + "\"?");
        msgTv.setTextColor(theme.v);
        msgTv.setTextSize(14.0f);
        msgTv.setTypeface(PerfRuntime.getTypeface("sans-serif", 0));
        msgTv.setPadding(0, a.i.r(ctx, 6.0f), 0, a.i.r(ctx, 14.0f));
        dialog.addView(msgTv);

        LinearLayout btnRow = new LinearLayout(ctx);
        btnRow.setOrientation(LinearLayout.HORIZONTAL);
        btnRow.setGravity(Gravity.END);

        int cancelBg = theme.i() ? 0xFFE2E8F0 : 0xFF232B3B;
        TextView cancelBtn = a.i.C(ctx, D4TLocale.tr("Cancel"), cancelBg, theme.i, radius);
        cancelBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                host.i();
            }
        });
        LinearLayout.LayoutParams cancelLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        cancelLp.rightMargin = a.i.r(ctx, 8.0f);
        btnRow.addView(cancelBtn, cancelLp);

        TextView delBtn = a.i.C(ctx, D4TLocale.tr("Confirm"), 0xFFDC2626, 0xFFFFFFFF, radius);
        delBtn.setOnClickListener(new View.OnClickListener() {
            @Override public void onClick(View v) {
                host.o();
                host.i();
                if (pos.placement==null) deleteSavedPosition(host,index);
                else {
                    ArrayList<SavedPos> entries=loadScenes(host.c);
                    if (index<entries.size() && entries.get(index).name.equals(pos.name)
                            && entries.get(index).placement.equals(pos.placement)) {
                        entries.remove(index);
                        saveScenes(host.c,entries);
                        if (host.u && SCENES.equals(host.h)) show(host);
                    }
                }
            }
        });
        btnRow.addView(delBtn, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        dialog.addView(btnRow, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        TrainerUiStyle.showModalDialog(host, dialog, false);
    }

    // -------------------------------------------------------------------------
    // Parsing & Lightweight SharedPreferences Persistence (in-memory cached)
    // -------------------------------------------------------------------------

    static SavedPos parseLiveReply(String res) {
        if (res == null || !res.startsWith("OK:")) return null;
        String[] parts = res.split(":");
        if (parts.length < 4) return null;
        try {
            float x = Float.parseFloat(parts[1]);
            float y = Float.parseFloat(parts[2]);
            float z = Float.parseFloat(parts[3]);
            float h = parts.length >= 5 ? Float.parseFloat(parts[4]) : 0.0f;
            if (!Float.isFinite(x) || !Float.isFinite(y) || !Float.isFinite(z)) return null;
            if (!Float.isFinite(h)) h = 0.0f;
            return new SavedPos("", x, y, z, h);
        } catch (NumberFormatException ignored) {
            return null;
        }
    }

    static String sanitizeName(String raw) {
        if (raw == null) return "";
        StringBuilder sb = new StringBuilder(Math.min(raw.length(), MAX_NAME_LENGTH));
        for (int i = 0; i < raw.length() && sb.length() < MAX_NAME_LENGTH; i++) {
            char ch = raw.charAt(i);
            if (ch == '\t' || ch == '\n' || ch == '\r' || ch < 0x20) {
                sb.append(' ');
            } else {
                sb.append(ch);
            }
        }
        return sb.toString().trim();
    }

    public static ArrayList<SavedPos> load(f.a store) {
        if (sCached != null) {
            return sCached;
        }
        ArrayList<SavedPos> out = new ArrayList<>();
        if (store != null) {
            String raw = store.f(PREF_KEY, "");
            if (raw != null && !raw.isEmpty()) {
                parseSerialized(raw, out);
            }
        }
        sCached = out;
        return out;
    }

    static void parseSerialized(String raw, ArrayList<SavedPos> out) {
        if (raw == null || raw.isEmpty() || out == null) return;
        String[] lines = raw.split("\n");
        for (int i = 0; i < lines.length && out.size() < MAX_SAVED_POSITIONS; i++) {
            String line = lines[i];
            if (line == null || line.isEmpty()) continue;
            String[] cols = line.split("\t");
            if (cols.length < 4) continue;
            String name = sanitizeName(cols[0]);
            if (name.isEmpty()) continue;
            try {
                float x = Float.parseFloat(cols[1]);
                float y = Float.parseFloat(cols[2]);
                float z = Float.parseFloat(cols[3]);
                float h = cols.length >= 5 ? Float.parseFloat(cols[4]) : -1.0f;
                if (!Float.isFinite(x) || !Float.isFinite(y) || !Float.isFinite(z)) continue;
                if (!Float.isFinite(h)) h = -1.0f;
                out.add(new SavedPos(name, x, y, z, h));
            } catch (NumberFormatException ignored) {}
        }
    }

    static String serialize(ArrayList<SavedPos> list) {
        if (list == null || list.isEmpty()) return "";
        StringBuilder sb = new StringBuilder(list.size() * 44);
        int limit = Math.min(list.size(), MAX_SAVED_POSITIONS);
        for (int i = 0; i < limit; i++) {
            SavedPos p = list.get(i);
            if (p == null) continue;
            if (sb.length() > 0) sb.append('\n');
            sb.append(sanitizeName(p.name)).append('\t')
              .append(String.format(Locale.US, "%.2f", p.x)).append('\t')
              .append(String.format(Locale.US, "%.2f", p.y)).append('\t')
              .append(String.format(Locale.US, "%.2f", p.z)).append('\t')
              .append(String.format(Locale.US, "%.1f", p.heading));
        }
        return sb.toString();
    }

    private static void save(f.a store, ArrayList<SavedPos> list) {
        sCached = list;
        if (store == null || store.a == null) return;
        store.a.edit().putString(PREF_KEY, serialize(list)).apply();
    }

    private static void addSavedPosition(f.a store, SavedPos pos) {
        ArrayList<SavedPos> list = load(store);
        list.add(0, pos);
        while (list.size() > MAX_SAVED_POSITIONS) {
            list.remove(list.size() - 1);
        }
        save(store, list);
    }

    private static void deleteSavedPosition(c.v host, int index) {
        if (host == null) return;
        ArrayList<SavedPos> list = load(host.c);
        if (index >= 0 && index < list.size()) {
            SavedPos removed = list.remove(index);
            save(host.c, list);
            host.w(D4TLocale.tr("Removed") + ": " + removed.name);
            if (host.u && isCustomSubmenu(host.h)) {
                show(host);
            }
        }
    }

    private static String countLabel(String s) {
        int n=1;
        for(int i=0;i<s.length();i++) if(s.charAt(i)==';') n++;
        return n+" "+D4TLocale.tr("Objects");
    }

    static boolean validScene(String data) {
        if (data==null || data.length()>8192 || data.isEmpty()) return false;
        String[] rows=data.split(";",-1);
        if(rows.length>64) return false;
        try {
            for(String row:rows) {
                String[] cells=row.split(",",-1);
                if(cells.length!=8 || cells[0].length()!=1 || cells[1].length()>10) return false;
                int kind=Integer.parseInt(cells[0]);
                long model=Long.parseLong(cells[1]);
                if(kind<1 || kind>3 || model<1 || model>4294967295L) return false;
                for(int j=2;j<8;j++) {
                    float v=Float.parseFloat(cells[j]);
                    if(!Float.isFinite(v) || Math.abs(v)>(j<5?20000f:360f)) return false;
                }
            }
            return true;
        } catch(NumberFormatException bad) {return false;}
    }

    static ArrayList<SavedPos> parseScenes(String text) {
        ArrayList<SavedPos> list=new ArrayList<>();
        if(text==null || text.length()>420000) return list;
        for(String row:text.split("\n")) {
            int tab=row.indexOf('\t');
            if(tab<1 || tab>MAX_NAME_LENGTH) continue;
            String data=row.substring(tab+1);
            if(validScene(data)) list.add(new SavedPos(row.substring(0,tab),data));
            if(list.size()==50) break;
        }
        return list;
    }

    private static ArrayList<SavedPos> loadScenes(f.a store) {
        return parseScenes(store.a.getString(SCENE_KEY,""));
    }
    static String serializeScenes(ArrayList<SavedPos> entries) {
        StringBuilder data=new StringBuilder();
        for(SavedPos p:entries) data.append(sanitizeName(p.name)).append('\t').append(p.placement).append('\n');
        return data.toString();
    }
    private static void saveScenes(f.a store,ArrayList<SavedPos> entries) {
        store.a.edit().putString(SCENE_KEY,serializeScenes(entries)).apply();
    }

    private static void capture(c.v host) {
        if(!D4ExtClient.isConnected()) {host.w(D4TLocale.tr("Waiting for Story Mode"));return;}
        long now=android.os.SystemClock.uptimeMillis();
        if(sFetchingSinceMs!=0 && now-sFetchingSinceMs<2500) return;
        sFetchingSinceMs=now;
        D4ExtClient.execAsync("ext_scene_capture",true,reply->{
            sFetchingSinceMs=0;
            if(!host.u || !SCENES.equals(host.h)) return;
            String data=reply!=null && reply.startsWith("SCENE:")?reply.substring(6):null;
            if(validScene(data)) showNameInputDialog(host,0,0,0,0,data);
            else host.w(D4TLocale.tr("EMPTY".equals(reply)?"No Spooner objects to save":
                "LIMIT".equals(reply)?"Limit reached":"Could not save scene"));
        });
    }

    private static void restore(c.v host,SavedPos scene) {
        if(!D4ExtClient.isConnected()) {host.w(D4TLocale.tr("Waiting for Story Mode"));return;}
        D4ExtClient.execAsync("ext_scene_load:"+scene.placement,true,reply->{
            if(!host.u || !SCENES.equals(host.h)) return;
            if(!"WAIT".equals(reply)) {
                host.w(D4TLocale.tr("BUSY".equals(reply)?"Wait for the previous operation to finish.":
                    "LIMIT".equals(reply)?"Limit reached":"Could not load scene"));
                return;
            }
            host.w(D4TLocale.tr("Loading scene"));
            checkLoad(host,120);
        });
    }
    private static void checkLoad(c.v host,int left) {
        if(host.B==null || left<=0) return;
        host.B.postDelayed(()->{
            if(!host.u || !SCENES.equals(host.h) || !D4ExtClient.isConnected()) return;
            D4ExtClient.execAsync("ext_scene_state",true,reply->{
                if(!host.u || !SCENES.equals(host.h)) return;
                if("WAIT".equals(reply)) checkLoad(host,left-1);
                else host.w(D4TLocale.tr("OK".equals(reply)?"Scene loaded":"Could not load scene"));
            });
        },500);
    }
}
