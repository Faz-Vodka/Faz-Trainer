package com.d4trainer.plus;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewGroup;
import android.view.WindowManager;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.d4trainer.overlay.TrainerOverlayService;
import java.lang.reflect.Field;

/**
 * Ergonomic, multitouch frosted-glass Touch Control HUD with direct 1:1 screen-swipe look:
 *   MODE_FREECAM  (1): Full-screen swipe-to-look + Move stick + Up/Down + TP HERE
 *   MODE_NOCLIP   (2): Full-screen swipe-to-look + Move stick + Up/Down
 *   MODE_VEHFLY   (3): Full-screen swipe-to-steer + Fly stick + Up/Down + FLIP
 *   MODE_SPOONER  (4): Built-in Spooner FreeCam + Center Crosshair + Full-screen swipe-to-look/rotate
 *                      + CAM/OBJ mode switch + right-thumb GRAB/LOCK/CLONE/DROP/DEL + FAR/NEAR or ROLL
 *   MODE_GRAVGUN  (5): Ergonomic right-thumb GRAB, THROW, holdable PULL/PUSH (open left/center aiming)
 *   MODE_FORGEGUN (6): Ergonomic right-thumb PICK, SNAP, FREEZE, DEL, holdable NEAR/FAR + 1:1 ROTATE swipe pad
 *
 * Zero idle CPU/Binder usage; auto-hides cleanly whenever the Trainer menu is open.
 */
public final class TouchControlHud {
    public static final int MODE_NONE     = 0;
    public static final int MODE_FREECAM  = 1;
    public static final int MODE_NOCLIP   = 2;
    public static final int MODE_VEHFLY   = 3;
    public static final int MODE_SPOONER  = 4;
    public static final int MODE_GRAVGUN  = 5;
    public static final int MODE_FORGEGUN = 6;

    private static final float[] SPEED_PRESETS = { 0.5f, 1.0f, 2.0f, 4.0f };
    private static final String[] SPEED_LABELS = { "0.5x", "1x", "2x", "4x" };

    private static TouchControlHud sInstance;
    private static Field sToggleViewField;
    private static boolean sToggleFieldResolved = false;

    private final c.v host;
    private final Context ctx;
    private final WindowManager wm;
    private final int mode;
    private final Runnable onExitCallback;
    private final Handler handler = new Handler(Looper.getMainLooper());
    private final int[] tmpLoc = new int[2];

    private View lookPad;
    private View reticleView;
    private View hintView;
    private View topBar;
    private View leftView;
    private View rightView;
    private boolean attached = false;
    private boolean hiddenForMenu = false;
    private boolean hiddenForApp = false;
    private boolean windowsHidden = false;

    private volatile float mx = 0f, my = 0f, mz = 0f, lx = 0f, ly = 0f;
    private volatile int speedIdx = 1; // 1.0x default
    private volatile float speed = 1.0f;
    private volatile boolean streaming = false;
    private boolean spoonerObjMode = false;
    private int lastTouchAbortSeq = 0;

    private TextView speedChip;
    private TextView camObjChip;
    private VirtualStick moveStick;
    private CrosshairView crosshair;
    private TextView spnPrecBtnA;
    private TextView spnPrecBtnB;
    private TextView spnGrabBtn;

    private final Runnable streamTick = new Runnable() {
        @Override
        public void run() {
            if (!attached || hiddenForMenu || hiddenForApp) {
                streaming = false;
                return;
            }
            boolean active = (Math.abs(mx) > 0.01f || Math.abs(my) > 0.01f || Math.abs(mz) > 0.01f
                    || Math.abs(lx) > 0.01f || Math.abs(ly) > 0.01f);
            D4ExtClient.sendTouch(mode, mx, my, mz, lx, ly, speed, 0);
            if (active) {
                handler.postDelayed(this, 25L);
            } else {
                streaming = false;
            }
        }
    };

    private final Runnable hideHintTask = new Runnable() {
        @Override
        public void run() {
            hideSwipeHint();
        }
    };

    // Lightweight 400ms watcher ONLY while FreeCam/NoClip/Spooner HUD is active (0% CPU when closed)
    private final Runnable deathWatchTask = new Runnable() {
        @Override
        public void run() {
            if (!attached || hiddenForApp) return;
            Context c = (host != null && host.a != null) ? host.a : ctx;
            int seq = NitroSpeedoHud.readTouchAbortSeq(c);
            if (seq != lastTouchAbortSeq) {
                lastTouchAbortSeq = seq;
                exitActiveMode();
                return;
            }
            handler.postDelayed(this, 400L);
        }
    };

    private TouchControlHud(c.v host, int mode, Runnable onExit) {
        this.host = host;
        this.ctx = host.a.getOverlayContext();
        this.wm = host.b;
        this.mode = mode;
        this.onExitCallback = onExit;
    }

    public static void show(c.v host, int mode, Runnable onExit) {
        if (host == null || host.a == null || host.b == null) return;
        D4TLocale.syncFromDisk(host.a);
        dismiss();
        sInstance = new TouchControlHud(host, mode, onExit);
        sInstance.hiddenForApp = host.a.appHidden;
        sInstance.attach();
        boolean menuActive = (host.u && !host.v) || VehicleDoorsOverlay.isShowing();
        if (menuActive) {
            sInstance.setHiddenForMenu(true);
        } else if (sInstance.hiddenForApp) {
            sInstance.syncWindowVisibility();
        }
    }

    public static void dismiss() {
        TouchControlHud inst = sInstance;
        sInstance = null;
        if (inst != null) inst.detach();
    }

    public static boolean isShowing() {
        TouchControlHud inst = sInstance;
        return inst != null && inst.attached;
    }

    public static int getActiveMode() {
        TouchControlHud inst = sInstance;
        return (inst != null && inst.attached) ? inst.mode : MODE_NONE;
    }

    public static void exitActiveMode() {
        TouchControlHud inst = sInstance;
        if (inst != null) {
            Runnable cb = inst.onExitCallback;
            if (cb != null) {
                try { cb.run(); } catch (Throwable ignored) {}
            }
            dismiss();
        }
    }

    public static void onMenuOpenChanged(final boolean menuOpen) {
        final TouchControlHud inst = sInstance;
        if (inst == null || !inst.attached) return;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            inst.setHiddenForMenu(menuOpen);
        } else {
            inst.handler.post(new Runnable() {
                @Override public void run() {
                    if (sInstance == inst && inst.attached) {
                        inst.setHiddenForMenu(menuOpen);
                    }
                }
            });
        }
    }

    public static void onAppHiddenChanged(final boolean hidden) {
        final TouchControlHud inst = sInstance;
        if (inst == null || !inst.attached) return;
        if (Looper.myLooper() == Looper.getMainLooper()) {
            inst.setHiddenForApp(hidden);
        } else {
            inst.handler.post(new Runnable() {
                @Override public void run() {
                    if (sInstance == inst && inst.attached) {
                        inst.setHiddenForApp(hidden);
                    }
                }
            });
        }
    }

    private void setHiddenForMenu(boolean hide) {
        if (!attached || hiddenForMenu == hide) return;
        hiddenForMenu = hide;
        syncWindowVisibility();
    }

    private void setHiddenForApp(boolean hide) {
        if (!attached || hiddenForApp == hide) return;
        hiddenForApp = hide;
        syncWindowVisibility();
        if (mode == MODE_FREECAM || mode == MODE_NOCLIP || mode == MODE_SPOONER || mode == MODE_VEHFLY) {
            handler.removeCallbacks(deathWatchTask);
            if (!hide) {
                handler.postDelayed(deathWatchTask, 400L);
            }
        }
    }

    private void syncWindowVisibility() {
        if (!attached) return;
        boolean hide = hiddenForMenu || hiddenForApp;
        if (windowsHidden == hide) return;
        windowsHidden = hide;
        int vis = hide ? View.GONE : View.VISIBLE;
        if (hide) {
            mx = 0f; my = 0f; mz = 0f; lx = 0f; ly = 0f;
            streaming = false;
            handler.removeCallbacks(streamTick);
            if (moveStick != null) moveStick.resetThumb();
            D4ExtClient.sendTouch(mode, 0f, 0f, 0f, 0f, 0f, speed, 0);
        }
        setVisSafe(lookPad, vis);
        setVisSafe(reticleView, vis);
        setVisSafe(topBar, vis);
        setVisSafe(leftView, vis);
        setVisSafe(rightView, vis);
        setVisSafe(hintView, vis);
    }

    private static void setVisSafe(View v, int vis) {
        if (v != null && v.getVisibility() != vis) {
            v.setVisibility(vis);
        }
    }

    private void hideSwipeHint() {
        handler.removeCallbacks(hideHintTask);
        if (hintView != null) {
            removeSafe(hintView);
            hintView = null;
        }
    }

    private void nudgeStream() {
        if (!attached || hiddenForMenu || hiddenForApp) return;
        if (!streaming) {
            streaming = true;
            handler.removeCallbacks(streamTick);
            handler.post(streamTick);
        }
    }

    private void fireAction(int bit) {
        if (!attached) return;
        D4ExtClient.sendTouch(mode, mx, my, mz, lx, ly, speed, bit);
    }

    private void toggleTrainerMenu() {
        if (host == null || host.a == null) return;
        try {
            if (host.u) {
                if (host.v) {
                    host.t(false);
                    GamepadManager.syncMenuState(host);
                } else {
                    GamepadManager.setMenuOpenDirect(false);
                    host.g();
                }
            } else {
                TrainerOverlayService.k(host.a);
                GamepadManager.syncMenuState(host);
            }
        } catch (Throwable ignored) {}
    }

    private boolean isTapOnFloatingOrb(float rawX, float rawY) {
        if (host == null || host.a == null) return false;
        try {
            if (!sToggleFieldResolved) {
                sToggleFieldResolved = true;
                Field f = TrainerOverlayService.class.getDeclaredField("toggleView");
                f.setAccessible(true);
                sToggleViewField = f;
            }
            if (sToggleViewField == null) return false;
            Object obj = sToggleViewField.get(host.a);
            if (!(obj instanceof View)) return false;
            View orb = (View) obj;
            if (orb.getVisibility() != View.VISIBLE || orb.getWidth() <= 0 || orb.getHeight() <= 0) {
                return false;
            }
            orb.getLocationOnScreen(tmpLoc);
            int pad = LauncherUiTheme.dp(ctx, 14f);
            return rawX >= tmpLoc[0] - pad && rawX <= tmpLoc[0] + orb.getWidth() + pad
                    && rawY >= tmpLoc[1] - pad && rawY <= tmpLoc[1] + orb.getHeight() + pad;
        } catch (Throwable ignored) {
            return false;
        }
    }

    private void attach() {
        if (attached || wm == null) return;
        attached = true;

        int type = Build.VERSION.SDK_INT >= 26
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
        int flags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                | WindowManager.LayoutParams.FLAG_SPLIT_TOUCH
                | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN;

        // 1. Lowest HUD layer: Full-screen transparent Swipe-to-Look canvas for Modes 1..4
        if (mode >= MODE_FREECAM && mode <= MODE_SPOONER) {
            lookPad = new SwipeLookPad(ctx);
            WindowManager.LayoutParams padLp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.MATCH_PARENT, WindowManager.LayoutParams.MATCH_PARENT,
                    type, flags, PixelFormat.TRANSLUCENT);
            applyCutout(padLp);
            try { wm.addView(lookPad, padLp); } catch (Throwable ignored) {}
        }

        // 2. Center aiming crosshair reticle for Object Spooner (non-touchable)
        if (mode == MODE_SPOONER) {
            crosshair = new CrosshairView(ctx);
            reticleView = crosshair;
            int rsz = LauncherUiTheme.dp(ctx, 30f);
            WindowManager.LayoutParams retLp = new WindowManager.LayoutParams(
                    rsz, rsz, type,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                            | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                            | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                    PixelFormat.TRANSLUCENT);
            retLp.gravity = Gravity.CENTER;
            applyCutout(retLp);
            try { wm.addView(reticleView, retLp); } catch (Throwable ignored) {}
        }

        // 3. Compact top pill bar (never overflows, includes 1-tap MENU, Speed cycle, CAM/OBJ, Exit)
        topBar = buildTopBar();
        WindowManager.LayoutParams topLp = new WindowManager.LayoutParams(
                WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.WRAP_CONTENT,
                type, flags, PixelFormat.TRANSLUCENT);
        topLp.gravity = Gravity.TOP | Gravity.CENTER_HORIZONTAL;
        topLp.y = LauncherUiTheme.dp(ctx, 10f);
        applyCutout(topLp);
        try { wm.addView(topBar, topLp); } catch (Throwable ignored) {}

        // 4. Left thumb zone (spacious Move/Fly stick + generous Up/Down hold pills for Modes 1..4)
        if (mode >= MODE_FREECAM && mode <= MODE_SPOONER) {
            leftView = buildLeftControls();
            WindowManager.LayoutParams leftLp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.WRAP_CONTENT,
                    type, flags, PixelFormat.TRANSLUCENT);
            leftLp.gravity = Gravity.BOTTOM | Gravity.START;
            leftLp.x = LauncherUiTheme.dp(ctx, 20f);
            leftLp.y = LauncherUiTheme.dp(ctx, 18f);
            applyCutout(leftLp);
            try { wm.addView(leftView, leftLp); } catch (Throwable ignored) {}

            // Subtle auto-fading swipe hint pill at bottom center
            hintView = buildSwipeHint();
            WindowManager.LayoutParams hintLp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.WRAP_CONTENT,
                    type,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                            | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                            | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                    PixelFormat.TRANSLUCENT);
            hintLp.gravity = Gravity.BOTTOM | Gravity.CENTER_HORIZONTAL;
            hintLp.y = LauncherUiTheme.dp(ctx, 18f);
            applyCutout(hintLp);
            try { wm.addView(hintView, hintLp); } catch (Throwable ignored) {}
            handler.postDelayed(hideHintTask, 2800L);
        }

        // 5. Ergonomic right thumb cluster (mode-specific actions right under right thumb)
        rightView = buildRightControlsForMode();
        if (rightView != null) {
            WindowManager.LayoutParams rightLp = new WindowManager.LayoutParams(
                    WindowManager.LayoutParams.WRAP_CONTENT, WindowManager.LayoutParams.WRAP_CONTENT,
                    type, flags, PixelFormat.TRANSLUCENT);
            rightLp.gravity = Gravity.BOTTOM | Gravity.END;
            rightLp.x = LauncherUiTheme.dp(ctx, 20f);
            rightLp.y = LauncherUiTheme.dp(ctx, 18f);
            applyCutout(rightLp);
            try { wm.addView(rightView, rightLp); } catch (Throwable ignored) {}
        }

        // Auto-exit FreeCam / NoClip / Spooner / Vehicle Fly Touch HUD cleanly if player dies, gets arrested, or starts cutscene
        if (mode == MODE_FREECAM || mode == MODE_NOCLIP || mode == MODE_SPOONER || mode == MODE_VEHFLY) {
            Context c = (host != null && host.a != null) ? host.a : ctx;
            lastTouchAbortSeq = NitroSpeedoHud.readTouchAbortSeq(c);
            handler.removeCallbacks(deathWatchTask);
            if (!hiddenForApp) {
                handler.postDelayed(deathWatchTask, 400L);
            }
        }
    }

    private static void applyCutout(WindowManager.LayoutParams lp) {
        if (Build.VERSION.SDK_INT >= 28) {
            lp.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }
    }

    private void detach() {
        attached = false;
        streaming = false;
        hiddenForMenu = false;
        hiddenForApp = false;
        windowsHidden = false;
        handler.removeCallbacksAndMessages(null);
        D4ExtClient.sendTouch(MODE_NONE, 0f, 0f, 0f, 0f, 0f, 1f, 0);
        removeSafe(rightView);
        removeSafe(leftView);
        removeSafe(topBar);
        removeSafe(hintView);
        removeSafe(reticleView);
        removeSafe(lookPad);
        rightView = null;
        leftView = null;
        topBar = null;
        hintView = null;
        reticleView = null;
        lookPad = null;
        moveStick = null;
        crosshair = null;
    }

    private void removeSafe(View v) {
        if (v != null && wm != null) {
            try { wm.removeViewImmediate(v); } catch (Throwable ignored) {}
        }
    }

    private View buildSwipeHint() {
        TextView tv = new TextView(ctx);
        tv.setText(D4TLocale.tr("Swipe screen to look"));
        tv.setTextColor(0xD8EAF2FF);
        tv.setTextSize(11.5f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.NORMAL));
        int ph = LauncherUiTheme.dp(ctx, 14f);
        int pv = LauncherUiTheme.dp(ctx, 6f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setBackground(LauncherUiTheme.cardDrawable(ctx, 0xA80B0F18, 0x33FFFFFF, 16f));
        return tv;
    }

    private View buildTopBar() {
        LinearLayout bar = new LinearLayout(ctx);
        bar.setOrientation(LinearLayout.HORIZONTAL);
        bar.setGravity(Gravity.CENTER_VERTICAL);
        int ph = LauncherUiTheme.dp(ctx, 10f);
        int pv = LauncherUiTheme.dp(ctx, 6f);
        bar.setPadding(ph, pv, ph, pv);
        bar.setBackground(LauncherUiTheme.cardDrawable(ctx, 0xE80A0E16, 0x30FFFFFF, 26f));
        if (!LauncherLowMem.isLowMemoryEnabled(ctx)) {
            bar.setElevation(LauncherUiTheme.dpF(ctx, 8f));
        }

        String title;
        int tagColor = 0xFF66B2FF;
        switch (mode) {
            case MODE_FREECAM:  title = D4TLocale.tr("FREECAM"); break;
            case MODE_NOCLIP:   title = D4TLocale.tr("NO-CLIP"); break;
            case MODE_VEHFLY:   title = D4TLocale.tr("VEH FLY"); break;
            case MODE_SPOONER:  title = D4TLocale.tr("SPOONER"); tagColor = 0xFF38E2C7; break;
            case MODE_FORGEGUN: title = D4TLocale.tr("FORGE GUN"); tagColor = 0xFF38E2C7; break;
            default:            title = D4TLocale.tr("GRAVITY GUN"); tagColor = 0xFFFFB24D; break;
        }
        TextView tag = new TextView(ctx);
        tag.setText(title);
        tag.setTextColor(tagColor);
        tag.setTextSize(12f);
        tag.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tag.setPadding(LauncherUiTheme.dp(ctx, 6f), 0, LauncherUiTheme.dp(ctx, 6f), 0);
        bar.addView(tag);

        // Single-tap Speed Cycle pill for Modes 1..4 (0.5x -> 1x -> 2x -> 4x)
        if (mode >= MODE_FREECAM && mode <= MODE_SPOONER) {
            speedChip = makeTopPill(SPEED_LABELS[speedIdx], 0xFFF2F6FC, 0xCC161E2C, 0x40FFFFFF, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    speedIdx = (speedIdx + 1) % SPEED_PRESETS.length;
                    speed = SPEED_PRESETS[speedIdx];
                    if (speedChip != null) speedChip.setText(SPEED_LABELS[speedIdx]);
                    D4ExtClient.sendTouch(mode, mx, my, mz, lx, ly, speed, 0);
                }
            });
            bar.addView(speedChip);
        }

        // 1-tap CAM / OBJ toggle chip in Spooner Mode
        if (mode == MODE_SPOONER) {
            camObjChip = makeTopPill(D4TLocale.tr("CAM"), 0xFF66B2FF, 0x3366B2FF, 0x9966B2FF, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    spoonerObjMode = !spoonerObjMode;
                    D4ExtClient.execAsync("ext_spooner_submode:" + (spoonerObjMode ? "1" : "0"), false, null);
                    refreshSpoonerSubmodeUi();
                }
            });
            bar.addView(camObjChip);
        }

        // Quick 1-tap MENU pill so the Trainer menu is always effortlessly reachable
        bar.addView(makeTopPill(D4TLocale.tr("MENU"), 0xFFEAF1FB, 0xCC161E2C, 0x40FFFFFF, new View.OnClickListener() {
            @Override public void onClick(View v) {
                toggleTrainerMenu();
            }
        }));

        // Clean Exit pill
        bar.addView(makeTopPill("\u2715", LauncherUiTheme.ACCENT_RED, 0x30FF4D4D, 0x99FF4D4D, new View.OnClickListener() {
            @Override public void onClick(View v) {
                if (onExitCallback != null) onExitCallback.run();
                dismiss();
            }
        }));

        return bar;
    }

    private void refreshSpoonerSubmodeUi() {
        if (camObjChip != null) {
            if (spoonerObjMode) {
                camObjChip.setText(D4TLocale.tr("OBJ"));
                camObjChip.setTextColor(0xFF38E2C7);
                camObjChip.setBackground(LauncherUiTheme.cardDrawable(ctx, 0x3338E2C7, 0x9938E2C7, 18f));
            } else {
                camObjChip.setText(D4TLocale.tr("CAM"));
                camObjChip.setTextColor(0xFF66B2FF);
                camObjChip.setBackground(LauncherUiTheme.cardDrawable(ctx, 0x3366B2FF, 0x9966B2FF, 18f));
            }
        }
        if (moveStick != null) {
            moveStick.setLabel(spoonerObjMode ? D4TLocale.tr("MOVE") : D4TLocale.tr("FLY"));
        }
        if (crosshair != null) {
            crosshair.setAccentColor(spoonerObjMode ? 0xCC38E2C7 : 0xDD66B2FF);
        }
        if (spnPrecBtnA != null) {
            spnPrecBtnA.setText(spoonerObjMode ? "\u21BA" : D4TLocale.tr("NEAR"));
        }
        if (spnPrecBtnB != null) {
            spnPrecBtnB.setText(spoonerObjMode ? "\u21BB" : D4TLocale.tr("FAR"));
        }
        if (spnGrabBtn != null) {
            spnGrabBtn.setText(spoonerObjMode ? D4TLocale.tr("SELECT") : D4TLocale.tr("GRAB / CARRY"));
        }
    }

    private View buildLeftControls() {
        LinearLayout box = new LinearLayout(ctx);
        box.setOrientation(LinearLayout.HORIZONTAL);
        box.setGravity(Gravity.CENTER_VERTICAL);

        String lbl = (mode == MODE_VEHFLY || mode == MODE_SPOONER || mode == MODE_FREECAM)
                ? D4TLocale.tr("FLY") : D4TLocale.tr("MOVE");
        moveStick = new VirtualStick(ctx, lbl, 0xE066B2FF, new StickListener() {
            @Override
            public void onMove(float x, float y) {
                mx = x;
                my = -y;
                nudgeStream();
            }
        });
        int sz = LauncherUiTheme.dp(ctx, 132f);
        box.addView(moveStick, new LinearLayout.LayoutParams(sz, sz));

        LinearLayout alt = new LinearLayout(ctx);
        alt.setOrientation(LinearLayout.VERTICAL);
        alt.setPadding(LauncherUiTheme.dp(ctx, 10f), 0, 0, 0);

        TextView upBtn = makeHoldZBtn("\u25B2", 1.0f);
        LinearLayout.LayoutParams ulp = new LinearLayout.LayoutParams(
                LauncherUiTheme.dp(ctx, 54f), LauncherUiTheme.dp(ctx, 52f));
        ulp.bottomMargin = LauncherUiTheme.dp(ctx, 10f);
        alt.addView(upBtn, ulp);

        TextView dnBtn = makeHoldZBtn("\u25BC", -1.0f);
        alt.addView(dnBtn, new LinearLayout.LayoutParams(
                LauncherUiTheme.dp(ctx, 54f), LauncherUiTheme.dp(ctx, 52f)));

        box.addView(alt);
        return box;
    }

    private View buildRightControlsForMode() {
        if (mode == MODE_FREECAM) {
            return makeHeroPill(D4TLocale.tr("TP HERE"), 0xFF66B2FF, 118, 52, new View.OnClickListener() {
                @Override public void onClick(View v) { fireAction(1); }
            });
        }
        if (mode == MODE_VEHFLY) {
            return makeHeroPill(D4TLocale.tr("FLIP"), 0xFF66B2FF, 100, 52, new View.OnClickListener() {
                @Override public void onClick(View v) {
                    fireAction(1);
                }
            });
        }
        if (mode == MODE_SPOONER) {
            return buildSpoonerRightCluster();
        }
        if (mode == MODE_GRAVGUN) {
            return buildGravGunRightCluster();
        }
        if (mode == MODE_FORGEGUN) {
            return buildForgeRightCluster();
        }
        return null; // MODE_NOCLIP leaves full right side unobstructed for swipe steering!
    }

    private View buildSpoonerRightCluster() {
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.END);
        int gap = LauncherUiTheme.dp(ctx, 6f);
        int rowW = LauncherUiTheme.dp(ctx, 206f);

        // Row 1: CLONE | DROP | DEL
        LinearLayout r1 = new LinearLayout(ctx);
        r1.setOrientation(LinearLayout.HORIZONTAL);
        r1.addView(makeGridBtn(D4TLocale.tr("CLONE"), 0xFFF0F4FA, 0xCC121824, 0x3CFFFFFF, 40, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(2); }
        }), weightLp(0, gap));
        r1.addView(makeGridBtn(D4TLocale.tr("DROP"), 0xFFF0F4FA, 0xCC121824, 0x3CFFFFFF, 40, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(32); }
        }), weightLp(0, gap));
        r1.addView(makeGridBtn(D4TLocale.tr("DEL"), LauncherUiTheme.ACCENT_RED, 0x2EFF4D4D, 0x88FF4D4D, 40, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(64); }
        }), weightLp(0, 0));
        LinearLayout.LayoutParams r1lp = new LinearLayout.LayoutParams(rowW, ViewGroup.LayoutParams.WRAP_CONTENT);
        r1lp.bottomMargin = gap;
        col.addView(r1, r1lp);

        // Row 2: [NEAR / Roll-L] | [FAR / Roll-R] | LOCK (holdable!)
        LinearLayout r2 = new LinearLayout(ctx);
        r2.setOrientation(LinearLayout.HORIZONTAL);
        spnPrecBtnA = makeDynamicHoldActionBtn(D4TLocale.tr("NEAR"), 0xFFEAF1FB, 42, new BitSupplier() {
            @Override public int getBit() { return spoonerObjMode ? 8 : 512; }
        });
        spnPrecBtnB = makeDynamicHoldActionBtn(D4TLocale.tr("FAR"), 0xFFEAF1FB, 42, new BitSupplier() {
            @Override public int getBit() { return spoonerObjMode ? 16 : 256; }
        });
        TextView lockBtn = makeGridBtn(D4TLocale.tr("LOCK"), 0xFF38E2C7, 0x2638E2C7, 0x8038E2C7, 42, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(4); }
        });
        r2.addView(spnPrecBtnA, weightLp(0, gap));
        r2.addView(spnPrecBtnB, weightLp(0, gap));
        r2.addView(lockBtn, weightLp(0, 0));
        LinearLayout.LayoutParams r2lp = new LinearLayout.LayoutParams(rowW, ViewGroup.LayoutParams.WRAP_CONTENT);
        r2lp.bottomMargin = gap;
        col.addView(r2, r2lp);

        // Row 3: Primary Hero GRAB / CARRY button
        spnGrabBtn = makeHeroPill(D4TLocale.tr("GRAB / CARRY"), 0xFF66B2FF, 206, 50, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(1); }
        });
        col.addView(spnGrabBtn);
        return col;
    }

    private View buildGravGunRightCluster() {
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.END);
        int gap = LauncherUiTheme.dp(ctx, 8f);
        int rowW = LauncherUiTheme.dp(ctx, 198f);

        // Row 1: Holdable PULL | PUSH
        LinearLayout r1 = new LinearLayout(ctx);
        r1.setOrientation(LinearLayout.HORIZONTAL);
        r1.addView(makeDynamicHoldActionBtn(D4TLocale.tr("PULL"), 0xFFF2F6FC, 46, new BitSupplier() {
            @Override public int getBit() { return 32; }
        }), weightLp(0, gap));
        r1.addView(makeDynamicHoldActionBtn(D4TLocale.tr("PUSH"), 0xFFF2F6FC, 46, new BitSupplier() {
            @Override public int getBit() { return 64; }
        }), weightLp(0, 0));
        LinearLayout.LayoutParams r1lp = new LinearLayout.LayoutParams(rowW, ViewGroup.LayoutParams.WRAP_CONTENT);
        r1lp.bottomMargin = gap;
        col.addView(r1, r1lp);

        // Row 2: THROW | GRAB
        LinearLayout r2 = new LinearLayout(ctx);
        r2.setOrientation(LinearLayout.HORIZONTAL);
        r2.addView(makeGridBtn(D4TLocale.tr("THROW"), 0xFFFF6B57, 0x30FF6B57, 0x99FF6B57, 52, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(2); }
        }), weightLp(0, gap));
        r2.addView(makeGridBtn(D4TLocale.tr("GRAB"), 0xFFFFB24D, 0x30FFB24D, 0x99FFB24D, 52, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(1); }
        }), weightLp(0, 0));
        col.addView(r2, new LinearLayout.LayoutParams(rowW, ViewGroup.LayoutParams.WRAP_CONTENT));
        return col;
    }

    private View buildForgeRightCluster() {
        LinearLayout col = new LinearLayout(ctx);
        col.setOrientation(LinearLayout.VERTICAL);
        col.setGravity(Gravity.END);
        int gap = LauncherUiTheme.dp(ctx, 6f);
        int rowW = LauncherUiTheme.dp(ctx, 210f);

        // Row 1: SNAP | FREEZE | DEL
        LinearLayout r1 = new LinearLayout(ctx);
        r1.setOrientation(LinearLayout.HORIZONTAL);
        r1.addView(makeGridBtn(D4TLocale.tr("SNAP"), 0xFFF0F4FA, 0xCC121824, 0x3CFFFFFF, 40, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(2); }
        }), weightLp(0, gap));
        r1.addView(makeGridBtn(D4TLocale.tr("FREEZE"), 0xFF38E2C7, 0x2638E2C7, 0x8038E2C7, 40, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(4); }
        }), weightLp(0, gap));
        r1.addView(makeGridBtn(D4TLocale.tr("DEL"), LauncherUiTheme.ACCENT_RED, 0x2EFF4D4D, 0x88FF4D4D, 40, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(16); }
        }), weightLp(0, 0));
        LinearLayout.LayoutParams r1lp = new LinearLayout.LayoutParams(rowW, ViewGroup.LayoutParams.WRAP_CONTENT);
        r1lp.bottomMargin = gap;
        col.addView(r1, r1lp);

        // Row 2: [FAR/NEAR column] + [1:1 Swipe ROTATE pad]
        LinearLayout r2 = new LinearLayout(ctx);
        r2.setOrientation(LinearLayout.HORIZONTAL);
        r2.setGravity(Gravity.CENTER_VERTICAL);

        LinearLayout distCol = new LinearLayout(ctx);
        distCol.setOrientation(LinearLayout.VERTICAL);
        TextView farBtn = makeHoldZBtn(D4TLocale.tr("FAR"), 1.0f);
        LinearLayout.LayoutParams flp = new LinearLayout.LayoutParams(
                LauncherUiTheme.dp(ctx, 68f), LauncherUiTheme.dp(ctx, 42f));
        flp.bottomMargin = gap;
        distCol.addView(farBtn, flp);
        TextView nearBtn = makeHoldZBtn(D4TLocale.tr("NEAR"), -1.0f);
        distCol.addView(nearBtn, new LinearLayout.LayoutParams(
                LauncherUiTheme.dp(ctx, 68f), LauncherUiTheme.dp(ctx, 42f)));
        LinearLayout.LayoutParams dlp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        dlp.rightMargin = gap;
        r2.addView(distCol, dlp);

        RotateSwipePad rotPad = new RotateSwipePad(ctx, D4TLocale.tr("ROTATE"), 0xFF38E2C7);
        r2.addView(rotPad, new LinearLayout.LayoutParams(
                LauncherUiTheme.dp(ctx, 136f), LauncherUiTheme.dp(ctx, 90f)));

        LinearLayout.LayoutParams r2lp = new LinearLayout.LayoutParams(rowW, ViewGroup.LayoutParams.WRAP_CONTENT);
        r2lp.bottomMargin = gap;
        col.addView(r2, r2lp);

        // Row 3: Primary Hero PICK / DROP
        col.addView(makeHeroPill(D4TLocale.tr("PICK / DROP"), 0xFF38E2C7, 210, 48, new View.OnClickListener() {
            @Override public void onClick(View v) { fireAction(1); }
        }));
        return col;
    }

    private LinearLayout.LayoutParams weightLp(int leftMargin, int rightMargin) {
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f);
        lp.leftMargin = leftMargin;
        lp.rightMargin = rightMargin;
        return lp;
    }

    private TextView makeTopPill(String text, int textColor, int fill, int stroke, View.OnClickListener click) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(textColor);
        tv.setTextSize(12f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        int ph = LauncherUiTheme.dp(ctx, 13f);
        int pv = LauncherUiTheme.dp(ctx, 8f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setMinimumHeight(LauncherUiTheme.dp(ctx, 36f));
        tv.setBackground(LauncherUiTheme.cardDrawable(ctx, fill, stroke, 18f));
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = LauncherUiTheme.dp(ctx, 6f);
        tv.setLayoutParams(lp);
        tv.setClickable(true);
        tv.setOnClickListener(click);
        return tv;
    }

    private TextView makeGridBtn(String text, int textColor, int fill, int stroke, int heightDp, View.OnClickListener click) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(textColor);
        tv.setTextSize(11.5f);
        tv.setSingleLine(true);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        tv.setMinimumHeight(LauncherUiTheme.dp(ctx, heightDp));
        tv.setPadding(LauncherUiTheme.dp(ctx, 4f), 0, LauncherUiTheme.dp(ctx, 4f), 0);
        tv.setBackground(LauncherUiTheme.cardDrawable(ctx, fill, stroke, 16f));
        tv.setClickable(true);
        tv.setOnClickListener(click);
        return tv;
    }

    private TextView makeHeroPill(String text, int accentColor, int widthDp, int heightDp, View.OnClickListener click) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextColor(accentColor);
        tv.setTextSize(13f);
        tv.setSingleLine(true);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        int fill = (accentColor & 0x00FFFFFF) | 0x36000000;
        int stroke = (accentColor & 0x00FFFFFF) | 0xAA000000;
        tv.setBackground(LauncherUiTheme.cardDrawable(ctx, fill, stroke, 22f));
        tv.setLayoutParams(new LinearLayout.LayoutParams(
                LauncherUiTheme.dp(ctx, widthDp), LauncherUiTheme.dp(ctx, heightDp)));
        tv.setClickable(true);
        tv.setOnClickListener(click);
        return tv;
    }

    private TextView makeHoldZBtn(String label, final float zDir) {
        TextView tv = new TextView(ctx);
        tv.setText(label);
        tv.setTextColor(0xFFF2F6FC);
        tv.setTextSize(13f);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        final Drawable normalBg = LauncherUiTheme.cardDrawable(ctx, 0xC4101622, 0x48FFFFFF, 18f);
        final Drawable pressedBg = LauncherUiTheme.cardDrawable(ctx, 0xE21E3554, 0xDD66B2FF, 18f);
        tv.setBackground(normalBg);
        tv.setOnTouchListener(new View.OnTouchListener() {
            private int activeId = MotionEvent.INVALID_POINTER_ID;
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    activeId = ev.getPointerId(0);
                    mz = zDir;
                    v.setBackground(pressedBg);
                    nudgeStream();
                    return true;
                } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL
                        || (a == MotionEvent.ACTION_POINTER_UP && ev.getPointerId(ev.getActionIndex()) == activeId)) {
                    activeId = MotionEvent.INVALID_POINTER_ID;
                    mz = 0f;
                    v.setBackground(normalBg);
                    D4ExtClient.sendTouch(mode, mx, my, 0f, lx, ly, speed, 0);
                    return true;
                }
                return activeId != MotionEvent.INVALID_POINTER_ID;
            }
        });
        return tv;
    }

    private interface BitSupplier {
        int getBit();
    }

    private TextView makeDynamicHoldActionBtn(String label, int textColor, int heightDp, final BitSupplier bitSupplier) {
        TextView tv = new TextView(ctx);
        tv.setText(label);
        tv.setTextColor(textColor);
        tv.setTextSize(11.5f);
        tv.setSingleLine(true);
        tv.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        tv.setGravity(Gravity.CENTER);
        tv.setMinimumHeight(LauncherUiTheme.dp(ctx, heightDp));
        final Drawable normalBg = LauncherUiTheme.cardDrawable(ctx, 0xCC121824, 0x40FFFFFF, 16f);
        final Drawable pressedBg = LauncherUiTheme.cardDrawable(ctx, 0xE21E3554, 0xDD66B2FF, 16f);
        tv.setBackground(normalBg);

        final Runnable repeatTask = new Runnable() {
            @Override public void run() {
                if (!attached || hiddenForMenu || hiddenForApp) return;
                fireAction(bitSupplier.getBit());
                handler.postDelayed(this, 55L);
            }
        };
        tv.setOnTouchListener(new View.OnTouchListener() {
            private int activeId = MotionEvent.INVALID_POINTER_ID;
            @Override
            public boolean onTouch(View v, MotionEvent ev) {
                int a = ev.getActionMasked();
                if (a == MotionEvent.ACTION_DOWN) {
                    TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    activeId = ev.getPointerId(0);
                    v.setBackground(pressedBg);
                    fireAction(bitSupplier.getBit());
                    handler.removeCallbacks(repeatTask);
                    handler.postDelayed(repeatTask, 140L);
                    return true;
                } else if (a == MotionEvent.ACTION_UP || a == MotionEvent.ACTION_CANCEL
                        || (a == MotionEvent.ACTION_POINTER_UP && ev.getPointerId(ev.getActionIndex()) == activeId)) {
                    activeId = MotionEvent.INVALID_POINTER_ID;
                    v.setBackground(normalBg);
                    handler.removeCallbacks(repeatTask);
                    return true;
                }
                return activeId != MotionEvent.INVALID_POINTER_ID;
            }
        });
        return tv;
    }

    /**
     * Full-screen transparent 1:1 Swipe-to-Look pad for FreeCam, No-Clip, Vehicle Fly, and Spooner.
     * Supports multitouch simultaneously with the left stick & right action buttons, and forwards
     * quick taps on the floating D4 orb to open the Trainer menu.
     */
    private final class SwipeLookPad extends View {
        private final float degPerPxYaw;
        private final float degPerPxPitch;
        private final float touchSlopSq;
        private int activePointerId = MotionEvent.INVALID_POINTER_ID;
        private float downX, downY, lastX, lastY;
        private boolean dragged = false;

        SwipeLookPad(Context context) {
            super(context);
            float density = Math.max(1f, context.getResources().getDisplayMetrics().density);
            this.degPerPxYaw = 0.42f / density;
            this.degPerPxPitch = 0.32f / density;
            float slop = ViewConfiguration.get(context).getScaledTouchSlop();
            this.touchSlopSq = slop * slop;
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            if (!attached || hiddenForMenu || hiddenForApp) return false;
            int action = ev.getActionMasked();
            switch (action) {
                case MotionEvent.ACTION_DOWN:
                    TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    activePointerId = ev.getPointerId(0);
                    downX = lastX = ev.getX(0);
                    downY = lastY = ev.getY(0);
                    dragged = false;
                    return true;

                case MotionEvent.ACTION_MOVE: {
                    int idx = ev.findPointerIndex(activePointerId);
                    if (idx < 0) return false;
                    float x = ev.getX(idx);
                    float y = ev.getY(idx);
                    float dx = x - lastX;
                    float dy = y - lastY;
                    if (!dragged) {
                        float tdx = x - downX;
                        float tdy = y - downY;
                        if (tdx * tdx + tdy * tdy > touchSlopSq) {
                            dragged = true;
                            hideSwipeHint();
                        }
                    }
                    if (Math.abs(dx) >= 0.4f || Math.abs(dy) >= 0.4f) {
                        lastX = x;
                        lastY = y;
                        D4ExtClient.sendLookDelta(mode, dx * degPerPxYaw, -dy * degPerPxPitch);
                    }
                    return true;
                }

                case MotionEvent.ACTION_POINTER_UP: {
                    int idx = ev.getActionIndex();
                    if (ev.getPointerId(idx) == activePointerId) {
                        activePointerId = MotionEvent.INVALID_POINTER_ID;
                    }
                    return true;
                }

                case MotionEvent.ACTION_UP: {
                    boolean wasTap = !dragged;
                    float rx = ev.getRawX();
                    float ry = ev.getRawY();
                    activePointerId = MotionEvent.INVALID_POINTER_ID;
                    dragged = false;
                    if (wasTap && isTapOnFloatingOrb(rx, ry)) {
                        toggleTrainerMenu();
                    }
                    return true;
                }

                case MotionEvent.ACTION_CANCEL:
                    activePointerId = MotionEvent.INVALID_POINTER_ID;
                    dragged = false;
                    return true;
            }
            return false;
        }
    }

    /**
     * Frosted-glass 1:1 swipe rotation surface for Forge Gun (replaces cramped miniature stick).
     */
    private final class RotateSwipePad extends View {
        private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint borderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint activeBorderPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint subPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF rect = new RectF();
        private final String label;
        private final float cornerRad;
        private final float degPerPx;
        private int activePointerId = MotionEvent.INVALID_POINTER_ID;
        private float lastX, lastY;
        private boolean pressed = false;

        RotateSwipePad(Context context, String label, int accentColor) {
            super(context);
            this.label = label;
            float density = Math.max(1f, context.getResources().getDisplayMetrics().density);
            this.cornerRad = 18f * density;
            this.degPerPx = 0.55f / density;

            bgPaint.setColor(0x9E0B111C);
            bgPaint.setStyle(Paint.Style.FILL);
            borderPaint.setColor((accentColor & 0x00FFFFFF) | 0x66000000);
            borderPaint.setStyle(Paint.Style.STROKE);
            borderPaint.setStrokeWidth(1.4f * density);
            activeBorderPaint.setColor((accentColor & 0x00FFFFFF) | 0xDD000000);
            activeBorderPaint.setStyle(Paint.Style.STROKE);
            activeBorderPaint.setStrokeWidth(2.2f * density);

            textPaint.setColor(accentColor);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setTextSize(11.5f * density);
            textPaint.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));

            subPaint.setColor(0x88E6F0FA);
            subPaint.setTextAlign(Paint.Align.CENTER);
            subPaint.setTextSize(9.5f * density);
            subPaint.setTypeface(Typeface.create("sans-serif", Typeface.NORMAL));
        }

        @Override
        protected void onDraw(Canvas c) {
            float inset = 2f;
            rect.set(inset, inset, getWidth() - inset, getHeight() - inset);
            c.drawRoundRect(rect, cornerRad, cornerRad, bgPaint);
            c.drawRoundRect(rect, cornerRad, cornerRad, pressed ? activeBorderPaint : borderPaint);
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            c.drawText(label, cx, cy - 2f, textPaint);
            c.drawText("\u2190 \u2195 \u2192", cx, cy + subPaint.getTextSize() + 4f, subPaint);
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            switch (ev.getActionMasked()) {
                case MotionEvent.ACTION_DOWN:
                    TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    activePointerId = ev.getPointerId(0);
                    lastX = ev.getX(0);
                    lastY = ev.getY(0);
                    pressed = true;
                    invalidate();
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    int idx = ev.findPointerIndex(activePointerId);
                    if (idx < 0) return false;
                    float x = ev.getX(idx);
                    float y = ev.getY(idx);
                    float dx = x - lastX;
                    float dy = y - lastY;
                    if (Math.abs(dx) >= 0.4f || Math.abs(dy) >= 0.4f) {
                        lastX = x;
                        lastY = y;
                        D4ExtClient.sendLookDelta(mode, dx * degPerPx, -dy * degPerPx);
                    }
                    return true;
                }
                case MotionEvent.ACTION_POINTER_UP:
                    if (ev.getPointerId(ev.getActionIndex()) != activePointerId) return true;
                    // fall through
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    activePointerId = MotionEvent.INVALID_POINTER_ID;
                    pressed = false;
                    invalidate();
                    return true;
            }
            return false;
        }
    }

    /**
     * Crisp center aiming reticle for Object Spooner FreeCam (zero allocations).
     */
    private static final class CrosshairView extends View {
        private final Paint shadowPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint linePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final float d;

        CrosshairView(Context ctx) {
            super(ctx);
            this.d = Math.max(1f, ctx.getResources().getDisplayMetrics().density);
            shadowPaint.setColor(0x88000000);
            shadowPaint.setStyle(Paint.Style.STROKE);
            shadowPaint.setStrokeWidth(3.0f * d);
            shadowPaint.setStrokeCap(Paint.Cap.ROUND);
            linePaint.setColor(0xDD66B2FF);
            linePaint.setStyle(Paint.Style.STROKE);
            linePaint.setStrokeWidth(1.6f * d);
            linePaint.setStrokeCap(Paint.Cap.ROUND);
        }

        void setAccentColor(int color) {
            linePaint.setColor(color);
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            float gap = 3.5f * d;
            float arm = 9.5f * d;
            drawArms(c, cx, cy, gap, arm, shadowPaint);
            drawArms(c, cx, cy, gap, arm, linePaint);
            c.drawCircle(cx, cy, 1.5f * d, linePaint);
        }

        private static void drawArms(Canvas c, float cx, float cy, float gap, float arm, Paint p) {
            c.drawLine(cx - arm, cy, cx - gap, cy, p);
            c.drawLine(cx + gap, cy, cx + arm, cy, p);
            c.drawLine(cx, cy - arm, cx, cy - gap, p);
            c.drawLine(cx, cy + gap, cx, cy + arm, p);
        }
    }

    private interface StickListener {
        void onMove(float normX, float normY);
    }

    /**
     * Spacious frosted-glass virtual analog thumbstick with strict multitouch pointer tracking,
     * subtle 8% deadzone, active press glow, and zero per-frame allocations.
     */
    private static final class VirtualStick extends View {
        private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint activeRingPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dotPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint knobPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint knobRimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint textPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final StickListener listener;
        private String label;
        private float nx = 0f, ny = 0f;
        private boolean pressed = false;
        private int activePointerId = MotionEvent.INVALID_POINTER_ID;

        VirtualStick(Context ctx, String label, int knobColor, StickListener l) {
            super(ctx);
            this.label = label;
            this.listener = l;
            float d = Math.max(1f, ctx.getResources().getDisplayMetrics().density);
            bgPaint.setColor(0x780A0E16);
            bgPaint.setStyle(Paint.Style.FILL);
            ringPaint.setColor(0x48FFFFFF);
            ringPaint.setStyle(Paint.Style.STROKE);
            ringPaint.setStrokeWidth(1.5f * d);
            activeRingPaint.setColor(0xCC66B2FF);
            activeRingPaint.setStyle(Paint.Style.STROKE);
            activeRingPaint.setStrokeWidth(2.2f * d);
            dotPaint.setColor(0x28FFFFFF);
            dotPaint.setStyle(Paint.Style.FILL);
            knobPaint.setColor(knobColor);
            knobPaint.setStyle(Paint.Style.FILL);
            knobRimPaint.setColor(0x88FFFFFF);
            knobRimPaint.setStyle(Paint.Style.STROKE);
            knobRimPaint.setStrokeWidth(1.4f * d);
            textPaint.setColor(0xAAEAF1FB);
            textPaint.setTextAlign(Paint.Align.CENTER);
            textPaint.setTextSize(10f * d);
            textPaint.setTypeface(Typeface.create("sans-serif-medium", Typeface.BOLD));
        }

        void setLabel(String newLabel) {
            this.label = newLabel;
            invalidate();
        }

        void resetThumb() {
            activePointerId = MotionEvent.INVALID_POINTER_ID;
            pressed = false;
            nx = 0f;
            ny = 0f;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas c) {
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            float rad = Math.min(cx, cy) - activeRingPaint.getStrokeWidth() - 2f;
            c.drawCircle(cx, cy, rad, bgPaint);
            c.drawCircle(cx, cy, rad, pressed ? activeRingPaint : ringPaint);
            c.drawCircle(cx, cy, rad * 0.08f, dotPaint);
            c.drawText(label, cx, cy - rad * 0.52f, textPaint);
            float maxOff = rad * 0.56f;
            float kx = cx + nx * maxOff;
            float ky = cy + ny * maxOff;
            float kr = rad * 0.28f;
            c.drawCircle(kx, ky, kr, knobPaint);
            c.drawCircle(kx, ky, kr, knobRimPaint);
        }

        @Override
        public boolean onTouchEvent(MotionEvent ev) {
            int action = ev.getActionMasked();
            switch (action) {
                case MotionEvent.ACTION_DOWN:
                    TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    activePointerId = ev.getPointerId(0);
                    pressed = true;
                    updateFromPoint(ev.getX(0), ev.getY(0));
                    return true;
                case MotionEvent.ACTION_MOVE: {
                    int idx = ev.findPointerIndex(activePointerId);
                    if (idx < 0) return false;
                    updateFromPoint(ev.getX(idx), ev.getY(idx));
                    return true;
                }
                case MotionEvent.ACTION_POINTER_UP:
                    if (ev.getPointerId(ev.getActionIndex()) != activePointerId) return true;
                    // fall through
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_CANCEL:
                    activePointerId = MotionEvent.INVALID_POINTER_ID;
                    pressed = false;
                    nx = 0f; ny = 0f;
                    listener.onMove(0f, 0f);
                    invalidate();
                    return true;
            }
            return false;
        }

        private void updateFromPoint(float px, float py) {
            float cx = getWidth() * 0.5f;
            float cy = getHeight() * 0.5f;
            float maxOff = Math.max(1f, Math.min(cx, cy) * 0.56f);
            float dx = (px - cx) / maxOff;
            float dy = (py - cy) / maxOff;
            float len = (float) Math.hypot(dx, dy);
            if (len < 0.08f) {
                nx = 0f;
                ny = 0f;
            } else {
                if (len > 1f) { dx /= len; dy /= len; }
                nx = dx;
                ny = dy;
            }
            listener.onMove(nx, ny);
            invalidate();
        }
    }
}
