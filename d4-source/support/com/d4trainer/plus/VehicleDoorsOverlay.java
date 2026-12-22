package com.d4trainer.plus;

import android.content.Context;
import android.graphics.PixelFormat;
import android.graphics.Typeface;
import android.graphics.drawable.GradientDrawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Floating minimalist Vehicle Doors & Parts controller (Requirement #5).
 * Matches the reference dark translucent pill-grid UI:
 *   Header: VEHICLE DOORS
 *   Full-width pill: OPEN ALL DOORS / CLOSE ALL DOORS
 *   2-column grid:
 *     FRONT LEFT  | FRONT RIGHT
 *     REAR LEFT   | REAR RIGHT
 *     HOOD        | TRUNK
 * Plus a switchable PARTS tab for Front/Rear Bumpers, Detach Mode, Windows, Windscreen,
 * Convertible Roof, Door Locks, Engine, Hazards, Repair All, and live Vehicle Extras 1-12.
 */
public final class VehicleDoorsOverlay {
    private static VehicleDoorsOverlay sInstance;

    private final Context ctx;
    private final WindowManager wm;
    private View rootView;
    private WindowManager.LayoutParams wmParams;
    private final Handler mainHandler = new Handler(Looper.getMainLooper());
    private boolean showing = false;
    private boolean hiddenForApp = false;
    private boolean detachMode = false;
    private boolean partsTab = false;

    private TextView tabDoorsBtn;
    private TextView tabPartsBtn;
    private LinearLayout doorsPanel;
    private LinearLayout partsPanel;
    private TextView openAllBtn;
    private final TextView[] doorBtns = new TextView[6];
    private TextView detachModeBtn;
    private TextView lockBtn;
    private TextView frontBumperBtn;
    private TextView rearBumperBtn;
    private TextView engineBtn;
    private LinearLayout extrasWrap;

    private int openMask = 0;
    private int brokenMask = 0;
    private int lockedState = 0;
    private int frontBumperBroken = 0;
    private int rearBumperBroken = 0;
    private int engineOn = 1;
    private int extrasOnMask = 0;
    private int extrasExistMask = 0;
    private boolean hazardsOn = false;

    private VehicleDoorsOverlay(Context overlayCtx, WindowManager wm) {
        this.ctx = overlayCtx;
        this.wm = wm;
    }

    public static void show(c.v host) {
        if (host == null || host.a == null || host.b == null) return;
        D4TLocale.syncFromDisk(host.a);
        // Close main menu cleanly so user sees the car while toggling doors/parts!
        try {
            if (host.u) host.g();
        } catch (Throwable ignored) {}
        dismiss();
        Context octx = host.a.getOverlayContext();
        sInstance = new VehicleDoorsOverlay(octx, host.b);
        sInstance.hiddenForApp = host.a.appHidden;
        sInstance.attach();
    }

    public static void onAppHiddenChanged(final boolean hidden) {
        final VehicleDoorsOverlay inst = sInstance;
        if (inst == null || !inst.showing) return;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            inst.setHiddenForApp(hidden);
        } else {
            inst.mainHandler.post(new Runnable() {
                @Override public void run() {
                    if (sInstance == inst && inst.showing) {
                        inst.setHiddenForApp(hidden);
                    }
                }
            });
        }
    }

    private void setHiddenForApp(boolean hidden) {
        if (hiddenForApp == hidden) return;
        hiddenForApp = hidden;
        if (rootView != null) {
            rootView.setVisibility(hidden ? View.GONE : View.VISIBLE);
        }
    }

    public static void dismiss() {
        VehicleDoorsOverlay inst = sInstance;
        sInstance = null;
        if (inst != null) inst.detach();
    }

    public static boolean isShowing() {
        VehicleDoorsOverlay inst = sInstance;
        return inst != null && inst.showing;
    }

    public static View getActiveGamepadRoot() {
        VehicleDoorsOverlay inst = sInstance;
        if (inst == null || !inst.showing) return null;
        return inst.partsTab ? inst.partsPanel : inst.doorsPanel;
    }

    public static void toggleTabFromGamepad() {
        VehicleDoorsOverlay inst = sInstance;
        if (inst == null || !inst.showing) return;
        inst.partsTab = !inst.partsTab;
        inst.updateTabUi();
        if (inst.partsTab) inst.pollStateAsync();
    }

    private void attach() {
        if (showing || wm == null) return;
        rootView = buildRoot();
        int type = Build.VERSION.SDK_INT >= 26
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        int flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN;
        wmParams = new WindowManager.LayoutParams(
                LauncherUiTheme.dp(ctx, 356f),
                WindowManager.LayoutParams.WRAP_CONTENT,
                type, flags, PixelFormat.TRANSLUCENT);
        wmParams.gravity = Gravity.TOP | Gravity.START;
        wmParams.x = LauncherUiTheme.dp(ctx, 22f);
        wmParams.y = LauncherUiTheme.dp(ctx, 22f);
        if (Build.VERSION.SDK_INT >= 28) {
            wmParams.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }
        try {
            if (hiddenForApp) {
                rootView.setVisibility(View.GONE);
            }
            wm.addView(rootView, wmParams);
            showing = true;
            GamepadManager.syncMenuState(null);
            pollStateAsync();
        } catch (Throwable ignored) {
            showing = false;
        }
    }

    private void detach() {
        if (!showing || rootView == null || wm == null) return;
        try {
            wm.removeViewImmediate(rootView);
        } catch (Throwable ignored) {}
        rootView = null;
        showing = false;
        GamepadManager.syncMenuState(null);
    }

    private View buildRoot() {
        int pad = LauncherUiTheme.dp(ctx, 14f);
        int gap = LauncherUiTheme.dp(ctx, 8f);

        LinearLayout container = new LinearLayout(ctx) {
            @Override
            public boolean dispatchTouchEvent(MotionEvent ev) {
                if (ev != null) {
                    int act = ev.getActionMasked();
                    if (act == MotionEvent.ACTION_DOWN || act == MotionEvent.ACTION_POINTER_DOWN) {
                        TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    }
                }
                return super.dispatchTouchEvent(ev);
            }
        };
        container.setOrientation(LinearLayout.VERTICAL);
        container.setPadding(pad, LauncherUiTheme.dp(ctx, 12f), pad, pad);
        container.setBackground(LauncherUiTheme.cardDrawable(ctx, 0xE60A0E16, 0x26FFFFFF, 18f));
        if (!LauncherLowMem.isLowMemoryEnabled(ctx)) {
            container.setElevation(LauncherUiTheme.dpF(ctx, 14f));
        }

        // Draggable minimalist header matching reference image ("VEHICLE DOORS")
        LinearLayout header = new LinearLayout(ctx);
        header.setOrientation(LinearLayout.HORIZONTAL);
        header.setGravity(Gravity.CENTER_VERTICAL);
        header.setPadding(LauncherUiTheme.dp(ctx, 4f), 0, 0, LauncherUiTheme.dp(ctx, 10f));

        TextView title = new TextView(ctx);
        title.setText(D4TLocale.tr("VEHICLE DOORS"));
        title.setTextColor(0xF2FFFFFF);
        title.setTextSize(14f);
        title.setLetterSpacing(0.08f);
        title.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        header.addView(title, new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f));

        tabDoorsBtn = makeSmallTab(D4TLocale.tr("DOORS"), true, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                partsTab = false;
                updateTabUi();
            }
        });
        LinearLayout.LayoutParams tlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        tlp.rightMargin = LauncherUiTheme.dp(ctx, 6f);
        header.addView(tabDoorsBtn, tlp);

        tabPartsBtn = makeSmallTab(D4TLocale.tr("PARTS"), false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                partsTab = true;
                updateTabUi();
                pollStateAsync();
            }
        });
        header.addView(tabPartsBtn, tlp);

        TextView closeBtn = makeSmallTab("\u2715", false, new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                dismiss();
            }
        });
        header.addView(closeBtn);

        attachDragListener(header);
        container.addView(header);

        // --- TAB 1: DOORS (exact layout of reference screenshot) ---
        doorsPanel = new LinearLayout(ctx);
        doorsPanel.setOrientation(LinearLayout.VERTICAL);

        openAllBtn = makeDoorPill(D4TLocale.tr("OPEN ALL DOORS"), new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                boolean anyClosed = (openMask & 0x3F) != 0x3F;
                sendDoorCmd(anyClosed ? "ext_veh_doors_open_all" : "ext_veh_doors_close_all");
            }
        });
        LinearLayout.LayoutParams fullLp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, LauncherUiTheme.dp(ctx, 48f));
        fullLp.bottomMargin = gap;
        doorsPanel.addView(openAllBtn, fullLp);

        String[] labels = {
            D4TLocale.tr("FRONT LEFT"),  D4TLocale.tr("FRONT RIGHT"),
            D4TLocale.tr("REAR LEFT"),   D4TLocale.tr("REAR RIGHT"),
            D4TLocale.tr("HOOD"),        D4TLocale.tr("TRUNK")
        };
        for (int r = 0; r < 3; r++) {
            LinearLayout row = new LinearLayout(ctx);
            row.setOrientation(LinearLayout.HORIZONTAL);
            LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
            rlp.bottomMargin = gap;
            for (int c = 0; c < 2; c++) {
                final int idx = r * 2 + c;
                TextView btn = makeDoorPill(labels[idx], new View.OnClickListener() {
                    @Override
                    public void onClick(View v) {
                        if (detachMode) {
                            sendDoorCmd("ext_veh_door_break:" + idx);
                        } else {
                            sendDoorCmd("ext_veh_door_toggle:" + idx);
                        }
                    }
                });
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(ctx, 48f), 1f);
                if (c == 0) blp.rightMargin = gap;
                row.addView(btn, blp);
                doorBtns[idx] = btn;
            }
            doorsPanel.addView(row, rlp);
        }

        // Bottom quick strip inside DOORS: Detach Mode + Quick Repair
        LinearLayout quickRow = new LinearLayout(ctx);
        quickRow.setOrientation(LinearLayout.HORIZONTAL);
        detachModeBtn = makeCompactPill(D4TLocale.tr("DETACH MODE: OFF"), new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                detachMode = !detachMode;
                refreshButtonStates();
            }
        });
        LinearLayout.LayoutParams qlp = new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(ctx, 42f), 1.4f);
        qlp.rightMargin = gap;
        quickRow.addView(detachModeBtn, qlp);

        TextView fixBtn = makeCompactPill(D4TLocale.tr("REPAIR ALL"), new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                sendDoorCmd("ext_veh_fix_all");
            }
        });
        quickRow.addView(fixBtn, new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(ctx, 42f), 1f));
        doorsPanel.addView(quickRow);
        container.addView(doorsPanel);

        // --- TAB 2: PARTS, BUMPERS, WINDOWS, ROOF, EXTRAS ---
        partsPanel = new LinearLayout(ctx);
        partsPanel.setOrientation(LinearLayout.VERTICAL);
        partsPanel.setVisibility(View.GONE);

        ScrollView partsScroll = new ScrollView(ctx);
        LinearLayout inner = new LinearLayout(ctx);
        inner.setOrientation(LinearLayout.VERTICAL);

        frontBumperBtn = makeCompactPill(D4TLocale.tr("FRONT BUMPER"), new View.OnClickListener() {
            @Override public void onClick(View v) { sendDoorCmd("ext_veh_bumper_break:0"); }
        });
        rearBumperBtn = makeCompactPill(D4TLocale.tr("REAR BUMPER"), new View.OnClickListener() {
            @Override public void onClick(View v) { sendDoorCmd("ext_veh_bumper_break:1"); }
        });
        inner.addView(makeTwoColRow(frontBumperBtn, rearBumperBtn, gap));

        inner.addView(makeTwoColRow(
                makeCompactPill(D4TLocale.tr("WINDOWS DOWN"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendSimpleCmd("ext_veh_windows_down"); }
                }),
                makeCompactPill(D4TLocale.tr("WINDOWS UP"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendSimpleCmd("ext_veh_windows_up"); }
                }), gap));

        inner.addView(makeTwoColRow(
                makeCompactPill(D4TLocale.tr("SMASH WINDOWS"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendSimpleCmd("ext_veh_windows_smash"); }
                }),
                makeCompactPill(D4TLocale.tr("FIX WINDOWS"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendSimpleCmd("ext_veh_windows_fix"); }
                }), gap));

        inner.addView(makeTwoColRow(
                makeCompactPill(D4TLocale.tr("POP WINDSCREEN"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendSimpleCmd("ext_veh_windscreen_pop"); }
                }),
                makeCompactPill(D4TLocale.tr("CONVERTIBLE ROOF"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendDoorCmd("ext_veh_roof_toggle"); }
                }), gap));

        lockBtn = makeCompactPill(D4TLocale.tr("LOCK DOORS"), new View.OnClickListener() {
            @Override public void onClick(View v) { sendDoorCmd("ext_veh_doors_lock"); }
        });
        engineBtn = makeCompactPill(D4TLocale.tr("ENGINE TOGGLE"), new View.OnClickListener() {
            @Override public void onClick(View v) { sendDoorCmd("ext_veh_engine_toggle"); }
        });
        inner.addView(makeTwoColRow(lockBtn, engineBtn, gap));

        inner.addView(makeTwoColRow(
                makeCompactPill(D4TLocale.tr("HAZARD LIGHTS"), new View.OnClickListener() {
                    @Override public void onClick(View v) {
                        hazardsOn = !hazardsOn;
                        sendSimpleCmd("ext_veh_indicators:" + (hazardsOn ? 3 : 0));
                    }
                }),
                makeCompactPill(D4TLocale.tr("REPAIR ALL"), new View.OnClickListener() {
                    @Override public void onClick(View v) { sendDoorCmd("ext_veh_fix_all"); }
                }), gap));

        extrasWrap = new LinearLayout(ctx);
        extrasWrap.setOrientation(LinearLayout.VERTICAL);
        inner.addView(extrasWrap);

        partsScroll.addView(inner);
        partsPanel.addView(partsScroll, new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, LauncherUiTheme.dp(ctx, 240f)));
        container.addView(partsPanel);

        refreshButtonStates();
        return container;
    }

    private LinearLayout makeTwoColRow(View left, View right, int gap) {
        LinearLayout row = new LinearLayout(ctx);
        row.setOrientation(LinearLayout.HORIZONTAL);
        LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        rlp.bottomMargin = gap;
        row.setLayoutParams(rlp);
        LinearLayout.LayoutParams lpL = new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(ctx, 42f), 1f);
        lpL.rightMargin = gap;
        row.addView(left, lpL);
        row.addView(right, new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(ctx, 42f), 1f));
        return row;
    }

    private TextView makeDoorPill(String text, View.OnClickListener click) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(0xFFF5F7FA);
        tv.setTextSize(14f);
        tv.setLetterSpacing(0.05f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setClickable(true);
        tv.setBackground(pillStyle(0xA812161E, 0x77FFFFFF));
        tv.setOnClickListener(click);
        return tv;
    }

    private TextView makeCompactPill(String text, View.OnClickListener click) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(0xFFF0F4FA);
        tv.setTextSize(12.5f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        tv.setClickable(true);
        tv.setBackground(pillStyle(0xA8151A24, 0x58FFFFFF));
        tv.setOnClickListener(click);
        return tv;
    }

    private TextView makeSmallTab(String text, boolean active, View.OnClickListener click) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(12.5f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        int ph = LauncherUiTheme.dp(ctx, 12f);
        int pv = LauncherUiTheme.dp(ctx, 7f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setTextColor(active ? LauncherUiTheme.ACCENT : LauncherUiTheme.TEXT_SECONDARY);
        tv.setBackground(pillStyle(active ? 0xCC1E2C42 : 0x66151922, active ? LauncherUiTheme.STROKE_ACTIVE : 0x33FFFFFF));
        tv.setClickable(true);
        tv.setOnClickListener(click);
        return tv;
    }

    private GradientDrawable pillStyle(int fill, int stroke) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(fill);
        gd.setCornerRadius(LauncherUiTheme.dp(ctx, 22f));
        gd.setStroke(LauncherUiTheme.dp(ctx, 1.2f), stroke);
        return gd;
    }

    private void updateTabUi() {
        doorsPanel.setVisibility(partsTab ? View.GONE : View.VISIBLE);
        partsPanel.setVisibility(partsTab ? View.VISIBLE : View.GONE);
        tabDoorsBtn.setTextColor(!partsTab ? LauncherUiTheme.ACCENT : LauncherUiTheme.TEXT_SECONDARY);
        tabDoorsBtn.setBackground(pillStyle(!partsTab ? 0xCC1E2C42 : 0x66151922, !partsTab ? LauncherUiTheme.STROKE_ACTIVE : 0x33FFFFFF));
        tabPartsBtn.setTextColor(partsTab ? LauncherUiTheme.ACCENT : LauncherUiTheme.TEXT_SECONDARY);
        tabPartsBtn.setBackground(pillStyle(partsTab ? 0xCC1E2C42 : 0x66151922, partsTab ? LauncherUiTheme.STROKE_ACTIVE : 0x33FFFFFF));
    }

    private void sendSimpleCmd(final String cmd) {
        D4ExtClient.execAsync(cmd, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(String res) {
                if ("NO_VEH".equals(res)) {
                    Toast.makeText(ctx, D4TLocale.tr("Enter a vehicle first"), Toast.LENGTH_SHORT).show();
                } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || (res != null && res.startsWith("ERR:"))) {
                    Toast.makeText(ctx, D4TLocale.tr("Waiting for Story Mode"), Toast.LENGTH_SHORT).show();
                }
            }
        });
    }

    private void sendDoorCmd(final String cmd) {
        D4ExtClient.execAsync(cmd, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(String res) {
                if ("NO_VEH".equals(res)) {
                    Toast.makeText(ctx, D4TLocale.tr("Enter a vehicle first"), Toast.LENGTH_SHORT).show();
                    return;
                }
                if ("NONE".equals(res)) {
                    Toast.makeText(ctx, D4TLocale.tr("Not supported on this vehicle"), Toast.LENGTH_SHORT).show();
                    return;
                }
                parseAndApplyState(res);
            }
        });
    }

    private void pollStateAsync() {
        sendDoorCmd("ext_veh_door_state");
    }

    private void parseAndApplyState(String csv) {
        if (csv == null || !csv.contains(",")) return;
        String[] p = csv.split(",");
        if (p.length < 10) return;
        try {
            int inVeh = Integer.parseInt(p[0].trim());
            if (inVeh == 0) {
                openMask = 0; brokenMask = 0; extrasExistMask = 0;
            } else {
                openMask = Integer.parseInt(p[1].trim());
                brokenMask = Integer.parseInt(p[2].trim());
                lockedState = Integer.parseInt(p[3].trim());
                frontBumperBroken = Integer.parseInt(p[5].trim());
                rearBumperBroken = Integer.parseInt(p[6].trim());
                engineOn = Integer.parseInt(p[7].trim());
                extrasOnMask = Integer.parseInt(p[8].trim());
                extrasExistMask = Integer.parseInt(p[9].trim());
            }
            refreshButtonStates();
        } catch (Throwable ignored) {}
    }

    private void refreshButtonStates() {
        if (!showing) return;
        boolean allOpen = (openMask & 0x3F) == 0x3F;
        if (openAllBtn != null) {
            openAllBtn.setText(allOpen ? D4TLocale.tr("CLOSE ALL DOORS") : D4TLocale.tr("OPEN ALL DOORS"));
            openAllBtn.setBackground(pillStyle(allOpen ? 0xCC1E3048 : 0x9912161E, allOpen ? LauncherUiTheme.STROKE_ACTIVE : 0x66FFFFFF));
        }
        for (int i = 0; i < 6; i++) {
            TextView b = doorBtns[i];
            if (b == null) continue;
            boolean isBroken = (brokenMask & (1 << i)) != 0;
            boolean isOpen = (openMask & (1 << i)) != 0;
            if (isBroken) {
                b.setBackground(pillStyle(0xAA3A181C, LauncherUiTheme.STROKE_DANGER));
                b.setTextColor(LauncherUiTheme.ACCENT_RED);
            } else if (detachMode) {
                b.setBackground(pillStyle(0xAA2B1B1E, 0x99FF8866));
                b.setTextColor(0xFFFFD6CC);
            } else if (isOpen) {
                b.setBackground(pillStyle(0xCC1C314A, LauncherUiTheme.STROKE_ACTIVE));
                b.setTextColor(0xFFFFFFFF);
            } else {
                b.setBackground(pillStyle(0x9912161E, 0x66FFFFFF));
                b.setTextColor(0xFFF5F7FA);
            }
        }
        if (detachModeBtn != null) {
            detachModeBtn.setText(detachMode ? D4TLocale.tr("DETACH MODE: ON") : D4TLocale.tr("DETACH MODE: OFF"));
            detachModeBtn.setBackground(pillStyle(detachMode ? 0xCC441A20 : 0x99151A24, detachMode ? LauncherUiTheme.STROKE_DANGER : 0x44FFFFFF));
            detachModeBtn.setTextColor(detachMode ? LauncherUiTheme.ACCENT_RED : 0xFFE6EBF2);
        }
        if (lockBtn != null) {
            lockBtn.setText(lockedState != 0 ? D4TLocale.tr("UNLOCK DOORS") : D4TLocale.tr("LOCK DOORS"));
            lockBtn.setBackground(pillStyle(lockedState != 0 ? 0xCC2C2618 : 0x99151A24, lockedState != 0 ? LauncherUiTheme.ACCENT_AMBER : 0x44FFFFFF));
        }
        if (engineBtn != null) {
            boolean engActive = engineOn != 0;
            engineBtn.setText(engActive ? D4TLocale.tr("ENGINE: ON") : D4TLocale.tr("ENGINE: OFF"));
            engineBtn.setBackground(pillStyle(engActive ? 0xCC1C314A : 0x99151A24, engActive ? LauncherUiTheme.STROKE_ACTIVE : 0x44FFFFFF));
            engineBtn.setTextColor(engActive ? 0xFFFFFFFF : 0xFFBCC6D6);
        }
        if (frontBumperBtn != null) {
            frontBumperBtn.setBackground(pillStyle(frontBumperBroken != 0 ? 0xAA3A181C : 0x99151A24, frontBumperBroken != 0 ? LauncherUiTheme.STROKE_DANGER : 0x44FFFFFF));
        }
        if (rearBumperBtn != null) {
            rearBumperBtn.setBackground(pillStyle(rearBumperBroken != 0 ? 0xAA3A181C : 0x99151A24, rearBumperBroken != 0 ? LauncherUiTheme.STROKE_DANGER : 0x44FFFFFF));
        }
        rebuildExtrasStrip();
    }

    private void rebuildExtrasStrip() {
        if (extrasWrap == null) return;
        extrasWrap.removeAllViews();
        if (extrasExistMask == 0) return;

        TextView lbl = new TextView(ctx);
        lbl.setText(D4TLocale.tr("VEHICLE EXTRAS"));
        lbl.setTextColor(LauncherUiTheme.TEXT_SECONDARY);
        lbl.setTextSize(10.5f);
        lbl.setPadding(LauncherUiTheme.dp(ctx, 4f), LauncherUiTheme.dp(ctx, 4f), 0, LauncherUiTheme.dp(ctx, 4f));
        extrasWrap.addView(lbl);

        int gap = LauncherUiTheme.dp(ctx, 6f);
        LinearLayout row = null;
        int col = 0;
        for (int e = 1; e <= 12; e++) {
            if ((extrasExistMask & (1 << (e - 1))) == 0) continue;
            if (col % 4 == 0) {
                row = new LinearLayout(ctx);
                row.setOrientation(LinearLayout.HORIZONTAL);
                LinearLayout.LayoutParams rlp = new LinearLayout.LayoutParams(
                        ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT);
                rlp.bottomMargin = gap;
                extrasWrap.addView(row, rlp);
            }
            final int extraId = e;
            boolean on = (extrasOnMask & (1 << (e - 1))) != 0;
            TextView pill = makeCompactPill("E" + e, new View.OnClickListener() {
                @Override public void onClick(View v) { sendDoorCmd("ext_veh_extra_toggle:" + extraId); }
            });
            pill.setBackground(pillStyle(on ? 0xCC1C314A : 0x99151A24, on ? LauncherUiTheme.STROKE_ACTIVE : 0x33FFFFFF));
            LinearLayout.LayoutParams plp = new LinearLayout.LayoutParams(0, LauncherUiTheme.dp(ctx, 34f), 1f);
            if (col % 4 < 3) plp.rightMargin = gap;
            row.addView(pill, plp);
            col++;
        }
    }

    private void attachDragListener(View handle) {
        handle.setOnTouchListener(new View.OnTouchListener() {
            private int startX, startY;
            private float downX, downY;
            private int minX, minY, maxX, maxY;
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                if (wmParams == null || wm == null || rootView == null) return false;
                switch (ev.getActionMasked()) {
                    case MotionEvent.ACTION_DOWN: {
                        TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                        startX = wmParams.x; startY = wmParams.y;
                        downX = ev.getRawX(); downY = ev.getRawY();
                        Context c = rootView.getContext();
                        d.h safe = a.i.u(c, wm);
                        int vw = rootView.getWidth();
                        int vh = rootView.getHeight();
                        if (vw <= 0) vw = a.i.r(c, 220f);
                        if (vh <= 0) vh = a.i.r(c, 220f);
                        if (safe != null) {
                            minX = safe.a;
                            minY = safe.b;
                            maxX = Math.max(minX, safe.c - vw);
                            maxY = Math.max(minY, safe.d - vh);
                        } else {
                            int[] wh = a.i.t(c, wm);
                            int pad = a.i.r(c, 4f);
                            minX = pad;
                            minY = pad;
                            maxX = Math.max(minX, wh[0] - vw - pad);
                            maxY = Math.max(minY, wh[1] - vh - pad);
                        }
                        return true;
                    }
                    case MotionEvent.ACTION_MOVE: {
                        int nx = startX + Math.round(ev.getRawX() - downX);
                        int ny = startY + Math.round(ev.getRawY() - downY);
                        wmParams.x = Math.max(minX, Math.min(nx, maxX));
                        wmParams.y = Math.max(minY, Math.min(ny, maxY));
                        try { wm.updateViewLayout(rootView, wmParams); } catch (Throwable ignored) {}
                        return true;
                    }
                }
                return false;
            }
        });
    }
}
