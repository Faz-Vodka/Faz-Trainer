package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PixelFormat;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.view.Display;
import android.view.DisplayCutout;
import android.view.Gravity;
import android.view.MotionEvent;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowManager;
import android.view.WindowMetrics;
import com.thegwchr.fuzzy.CustomRatio;
import java.io.File;
import java.io.RandomAccessFile;
import java.nio.ByteOrder;
import java.nio.MappedByteBuffer;
import java.nio.channels.FileChannel;

/**
 * Lightweight, zero-per-frame-allocation HUD controller for:
 *   1. Konsep A "Pure Telemetry" Speedometer (100% transparent, tabular 3-digit speed +
 *      custom unit/number colors, vertical divider + gear with redline flash, 16-segment
 *      RPM bar, optional embedded "NOS" bar when Nitrous shares the corner, and
 *      MAX / 0-100 / ENG single-line footer)
 *   2. Interactive Icon-Only Nitro Button ("N2O Bottle" pure vector + live circular charge ring,
 *      follows NOS Color, Hold/Touch Toggle, Gamepad button, Custom Ratio adaptive placement,
 *      true multitouch via FLAG_SPLIT_TOUCH)
 *   3. Minimalist Transparent Standalone NOS Bar ("NOS" label on left + thin track + %,
 *      shown only when Nitrous is ON and Speedometer is OFF or placed in a different corner)
 *
 * Features:
 *   - Lock-free 96-byte shared-memory bridge (d4t_nitro_hud.shm) with libd4ext.so (:game)
 *   - Safe-area aware (DisplayCutout notch/punch-hole), clears minimap & native driving controls
 *   - Smart embedded NOS bar inside Speedometer when sharing a corner (1 fewer WM Surface)
 *   - Zero CPU / zero timers when both Speedometer & Nitrous are OFF or app is backgrounded
 *   - Full persistence & safe legacy preference migration (no crash on old Digital/Analogue prefs)
 */
public final class NitroSpeedoHud {
    // Corner indices (matching UI option lists)
    public static final int POS_TOP_RIGHT    = 0;
    public static final int POS_TOP_LEFT     = 1;
    public static final int POS_BOTTOM_LEFT  = 2;
    public static final int POS_BOTTOM_RIGHT = 3;

    // Control modes
    public static final int CTRL_HOLD  = 0;
    public static final int CTRL_TOUCH = 1;

    // SharedPreferences keys (in host.c.a)
    private static final String PREF_SPEEDO_ON       = "speedo_enabled";
    private static final String PREF_SPEEDO_UNIT     = "speedo_unit";
    private static final String PREF_SPEEDO_POS      = "speedo_pos";
    private static final String PREF_SPEEDO_NUM_COL  = "speedo_num_color";
    private static final String PREF_SPEEDO_UNIT_COL = "speedo_unit_color";
    private static final String PREF_LEGACY_MODE     = "speedo_mode";
    private static final String PREF_NOS_ON       = "nos_enabled";
    private static final String PREF_NOS_LEVEL    = "nos_level";
    private static final String PREF_NOS_COLOR    = "nos_color";
    private static final String PREF_NOS_CTRL     = "nos_ctrl";
    private static final String PREF_NOS_GP_BTN   = "nos_gp_btn";
    private static final String PREF_NOS_POS      = "nos_pos";

    // Shared-memory protocol constants (must match D4NitroHudShm in libd4ext_dual.cpp)
    private static final String SHM_FILE          = "d4t_nitro_hud.shm";
    private static final int SHM_SIZE             = 96;
    private static final int SHM_MAGIC            = 0x44344E48; // 'D4NH'
    private static final int OFF_MAGIC            = 0x00;
    private static final int OFF_FLAGS            = 0x08;
    private static final int OFF_SPEED_KMH        = 0x0C;
    private static final int OFF_SPEED_MPH        = 0x10;
    private static final int OFF_CHARGE           = 0x14;
    private static final int OFF_INTENSITY        = 0x18;
    private static final int OFF_SEQ              = 0x1C;
    private static final int OFF_WANT_TELEM       = 0x20;
    private static final int OFF_NITRO_PRESSED    = 0x24;
    private static final int OFF_NITRO_CONFIG     = 0x28;
    private static final int OFF_TOGGLE_SEQ       = 0x2C;
    private static final int OFF_TOGGLE_ON        = 0x30;
    private static final int OFF_NITRO_GP_MASK    = 0x34;
    private static final int OFF_TOUCH_ABORT_SEQ  = 0x38;
    private static final int OFF_CFG_SEQ          = 0x3C;
    private static final int OFF_VEH_RPM          = 0x40;
    private static final int OFF_VEH_GEAR         = 0x44;
    private static final int OFF_VEH_ENG_PCT      = 0x48;
    private static final int OFF_VEH_HANDLE       = 0x4C;

    // Wall-clock tolerances: immune to 250ms-1500ms high-speed streaming hitches mid-stunt!
    private static final long STALE_TIMEOUT_MS    = 2500L;
    private static final long RESYNC_INTERVAL_MS  = 2000L;

    // Telemetry flag bits
    private static final int FLAG_IN_VEH       = 1;
    private static final int FLAG_IS_DRIVER    = 2;
    private static final int FLAG_PAUSED       = 4;
    private static final int FLAG_DEAD         = 8;
    private static final int FLAG_NITRO_ACTIVE = 16;
    private static final int FLAG_FADED        = 32;

    // 9 NOS Colors (exact match with kNitroColorsRgb in libd4ext.cpp)
    public static final String[] NOS_COLOR_LABELS = {
        "Blue", "Cyan", "Purple", "Red", "Orange", "Yellow", "Green", "Pink", "White"
    };
    public static final int[] NOS_COLOR_ARGB = {
        0xFF1E90FF, // 0: Blue (default)
        0xFF00E5FF, // 1: Cyan
        0xFFA855F7, // 2: Purple
        0xFFFF2A2A, // 3: Red
        0xFFFF7A00, // 4: Orange
        0xFFFFD600, // 5: Yellow
        0xFF22E55B, // 6: Green
        0xFFFF3EA5, // 7: Pink
        0xFFF5F8FF  // 8: White
    };
    public static final String[] NOS_LEVEL_LABELS = {
        "1 STREET", "2 RACE", "3 OVERDRIVE", "4 HYPER", "5 EXTREME"
    };
    public static final String[] NOS_CTRL_LABELS = {
        "Hold Toggle", "Touch Toggle"
    };
    public static final String[] NOS_GP_BTN_LABELS = {
        "L3", "R3", "RB", "LB", "A / Cross", "B / Circle", "X / Square", "D-Pad Up", "D-Pad Down", "Disabled"
    };
    public static final int[] NOS_GP_BTN_MASKS = {
        GamepadManager.GP_L3,
        GamepadManager.GP_R3,
        GamepadManager.GP_RB,
        GamepadManager.GP_LB,
        GamepadManager.GP_A,
        GamepadManager.GP_B,
        GamepadManager.GP_X,
        GamepadManager.GP_DPAD_UP,
        GamepadManager.GP_DPAD_DOWN,
        0
    };
    public static final String[] CORNER_LABELS = {
        "Top Right", "Top Left", "Bottom Left", "Bottom Right"
    };
    public static final String[] SPEEDO_UNIT_LABELS = {
        "KM/H", "MPH"
    };
    // 11 custom Speedometer colors (Number default = White #FFFFFF, Unit default = Gold #F0C438; includes Black)
    public static final String[] SPEEDO_NUM_COLOR_LABELS = {
        "White", "Gold", "Cyan", "Blue", "Purple", "Red", "Orange", "Yellow", "Green", "Pink", "Black"
    };
    public static final int[] SPEEDO_NUM_COLOR_ARGB = {
        0xFFFFFFFF, // 0: White (default)
        0xFFF0C438, // 1: Gold
        0xFF00E5FF, // 2: Cyan
        0xFF1E90FF, // 3: Blue
        0xFFA855F7, // 4: Purple
        0xFFFF2A2A, // 5: Red
        0xFFFF7A00, // 6: Orange
        0xFFFFD600, // 7: Yellow
        0xFF22E55B, // 8: Green
        0xFFFF3EA5, // 9: Pink
        0xFF0A0D12  // 10: Black (with adaptive crisp light halo for night visibility)
    };
    public static final String[] SPEEDO_UNIT_COLOR_LABELS = {
        "Gold", "White", "Cyan", "Blue", "Purple", "Red", "Orange", "Yellow", "Green", "Pink", "Black"
    };
    public static final int[] SPEEDO_UNIT_COLOR_ARGB = {
        0xFFF0C438, // 0: Gold (default)
        0xFFFFFFFF, // 1: White
        0xFF00E5FF, // 2: Cyan
        0xFF1E90FF, // 3: Blue
        0xFFA855F7, // 4: Purple
        0xFFFF2A2A, // 5: Red
        0xFFFF7A00, // 6: Orange
        0xFFFFD600, // 7: Yellow
        0xFF22E55B, // 8: Green
        0xFFFF3EA5, // 9: Pink
        0xFF0A0D12  // 10: Black (with adaptive crisp light halo & RPM rim)
    };

    // Reuse common labels. The MAX readout has its own three-character buffer.
    private static final String[] DIGIT_STRINGS = { "0", "1", "2", "3", "4", "5", "6", "7", "8", "9" };
    private static final String[] PCT_STRINGS   = new String[101];
    private static final String[] GEAR_STRINGS  = { "N", "R", "1", "2", "3", "4", "5", "6", "7", "8", "9", "10" };
    static {
        for (int i = 0; i < PCT_STRINGS.length; i++) {
            PCT_STRINGS[i] = i + "%";
        }
    }

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static NitroSpeedoHud sInst;

    // Runtime state
    private c.v host;
    private Context ctx;
    private WindowManager wm;
    private MappedByteBuffer shm;

    private boolean speedoOn = false;
    private boolean unitMph = false;
    private int speedoPos = POS_BOTTOM_RIGHT;
    private int speedoNumColorIdx = 0;  // 0 = White
    private int speedoUnitColorIdx = 0; // 0 = Gold

    private boolean nitroOn = false;
    private int nitroLevel = 0;
    private int nitroColorIdx = 0;
    private int nitroCtrlMode = CTRL_HOLD;
    private int nitroGpBtnIdx = 0; // default L3
    private int nitroPos = POS_BOTTOM_RIGHT;

    private boolean appHidden = false;
    private boolean polling = false;
    private boolean buttonHeld = false;
    private int toggleSeq = 0;
    private int cfgSeq = 0;

    // Cached screen metrics & cutout safe insets (updated on attach / config change / insets)
    private int screenW = 1920;
    private int screenH = 1080;
    private float density = 2.5f;
    private float gameDp = 2.125f;
    private int safeLeft = 0;
    private int safeTop = 0;
    private int safeRight = 0;
    private int safeBottom = 0;

    // Active game viewport (adapts automatically to Custom Ratio Fit/Letterbox vs Fullscreen/Stretch)
    private int vpW = 1920;
    private int vpH = 1080;
    private int vpSafeLeft = 0;
    private int vpSafeTop = 0;
    private int vpSafeRight = 0;
    private int vpSafeBottom = 0;
    private boolean vpFramed = false;

    // Reusable scratch buffers for zero-alloc relayout & single-pass CustomRatio file read
    private final String[] tmpRatioMode = new String[1];
    private final int[] tmpVpOut = new int[8];
    private final int[] tmpBtnXy = new int[2];

    // Overlay views & layout params (allocated lazily ONLY when enabled)
    private SpeedoView speedoView;
    private WindowManager.LayoutParams speedoLp;
    private boolean speedoAdded = false;

    private NitroBarView nitroBarView;
    private WindowManager.LayoutParams nitroBarLp;
    private boolean nitroBarAdded = false;

    private NitroButtonView nitroBtnView;
    private WindowManager.LayoutParams nitroBtnLp;
    private boolean nitroBtnAdded = false;

    // Track last visible states to avoid redundant WM relayouts & stale SHM flash on relaunch
    private boolean lastShowSpeedo = false;
    private boolean lastShowNitro = false;
    private boolean lastEmbedNos = false;
    private int lastSeq = 0;
    private long lastSeqAdvanceMs = 0L;
    private long lastResyncMs = 0L;
    private boolean seenInitialSeq = false;
    private boolean gotFreshFrame = false;

    // Per-vehicle Pure Telemetry session stats (0 allocations, reset on vehicle change)
    private int lastVehHandle = 0;
    private int sessionMaxKmh = 0;
    private int prevSpeedKmh = 0;
    private long sprintStartMs = 0L;
    private int sprintCentiSec = -1; // -1 = "--.-s"

    // Menu item refs for Reset All sync
    private e.d itemSpeedoOn;
    private e.d itemSpeedoUnit;
    private e.d itemSpeedoPos;
    private e.d itemSpeedoNumCol;
    private e.d itemSpeedoUnitCol;
    private e.d itemNitroOn;
    private e.d itemNitroLevel;
    private e.d itemNitroColor;
    private e.d itemNitroCtrl;
    private e.d itemNitroGpBtn;
    private e.d itemNitroPos;

    private NitroSpeedoHud() {}

    private static NitroSpeedoHud inst() {
        if (sInst == null) sInst = new NitroSpeedoHud();
        return sInst;
    }

    // -------------------------------------------------------------------------
    // Public lifecycle & menu integration API
    // -------------------------------------------------------------------------

    public static void attach(c.v host) {
        if (host == null) return;
        NitroSpeedoHud h = inst();
        h.attachInternal(host);
    }

    public static void bindMenuItems(
            e.d speedoOnItem, e.d speedoUnitItem, e.d speedoPosItem,
            e.d speedoNumColItem, e.d speedoUnitColItem,
            e.d nitroOnItem, e.d nitroLevelItem, e.d nitroColorItem,
            e.d nitroCtrlItem, e.d nitroGpBtnItem, e.d nitroPosItem) {
        NitroSpeedoHud h = inst();
        h.itemSpeedoOn = speedoOnItem;
        h.itemSpeedoUnit = speedoUnitItem;
        h.itemSpeedoPos = speedoPosItem;
        h.itemSpeedoNumCol = speedoNumColItem;
        h.itemSpeedoUnitCol = speedoUnitColItem;
        h.itemNitroOn = nitroOnItem;
        h.itemNitroLevel = nitroLevelItem;
        h.itemNitroColor = nitroColorItem;
        h.itemNitroCtrl = nitroCtrlItem;
        h.itemNitroGpBtn = nitroGpBtnItem;
        h.itemNitroPos = nitroPosItem;
    }

    public static boolean isSpeedoEnabled() { return inst().speedoOn; }
    public static int getSpeedoUnitIndex() { return inst().unitMph ? 1 : 0; }
    public static int getSpeedoPosition() { return inst().speedoPos; }
    public static int getSpeedoNumColorIndex() { return inst().speedoNumColorIdx; }
    public static int getSpeedoUnitColorIndex() { return inst().speedoUnitColorIdx; }
    public static boolean isNitroEnabled() { return inst().nitroOn; }
    public static int getNitroLevel() { return inst().nitroLevel; }
    public static int getNitroColorIndex() { return inst().nitroColorIdx; }
    public static int getNitroControlMode() { return inst().nitroCtrlMode; }
    public static int getNitroGpButtonIndex() { return inst().nitroGpBtnIdx; }
    public static String getNitroGpButtonLabel() {
        int idx = clampInt(inst().nitroGpBtnIdx, 0, NOS_GP_BTN_LABELS.length - 1);
        return NOS_GP_BTN_LABELS[idx];
    }
    public static int getNitroPosition() { return inst().nitroPos; }

    public static void setSpeedoEnabled(boolean on) {
        NitroSpeedoHud h = inst();
        h.speedoOn = on;
        h.savePrefBoolean(PREF_SPEEDO_ON, on);
        h.pushConfigToNative(true);
        h.applyOverlayStateNow();
    }

    public static void setSpeedoUnit(int idx) {
        NitroSpeedoHud h = inst();
        boolean mph = (idx == 1);
        h.unitMph = mph;
        h.savePrefString(PREF_SPEEDO_UNIT, mph ? "MPH" : "KMH");
        if (h.speedoView != null) {
            h.speedoView.setUnitMph(mph);
            MappedByteBuffer b = h.shm;
            if (b != null && b.getInt(OFF_MAGIC) == SHM_MAGIC) {
                int spd = mph ? b.getInt(OFF_SPEED_MPH) : b.getInt(OFF_SPEED_KMH);
                int maxSpd = mph ? Math.round(h.sessionMaxKmh * 0.621371f) : h.sessionMaxKmh;
                h.speedoView.setMaxSpeed(clampInt(maxSpd, 0, 999));
                h.speedoView.setSpeed(clampInt(spd, 0, 999));
            }
            h.relayoutCorners();
        }
    }

    public static void setSpeedoPosition(int pos) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(pos, 0, 3);
        h.saveCustom(false,-1);
        h.speedoPos = clamped;
        h.savePrefInt(PREF_SPEEDO_POS, clamped);
        h.syncEmbeddedNosModeNow();
        h.relayoutCorners();
    }

    public static void setSpeedoNumColor(int idx) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(idx, 0, SPEEDO_NUM_COLOR_ARGB.length - 1);
        h.speedoNumColorIdx = clamped;
        h.savePrefInt(PREF_SPEEDO_NUM_COL, clamped);
        if (h.speedoView != null) {
            h.speedoView.setNumColor(SPEEDO_NUM_COLOR_ARGB[clamped]);
        }
    }

    public static void setSpeedoUnitColor(int idx) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(idx, 0, SPEEDO_UNIT_COLOR_ARGB.length - 1);
        h.speedoUnitColorIdx = clamped;
        h.savePrefInt(PREF_SPEEDO_UNIT_COL, clamped);
        if (h.speedoView != null) {
            h.speedoView.setUnitColor(SPEEDO_UNIT_COLOR_ARGB[clamped]);
        }
    }

    public static void setNitroEnabled(boolean on) {
        NitroSpeedoHud h = inst();
        h.nitroOn = on;
        if (!on) {
            h.clearHeldButton();
        }
        if (h.itemNitroOn != null) {
            h.itemNitroOn.b(on, false);
        }
        h.savePrefBoolean(PREF_NOS_ON, on);
        h.pushConfigToNative(true);
        h.applyOverlayStateNow();
    }

    public static void setNitroLevel(int level) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(level, 0, NOS_LEVEL_LABELS.length - 1);
        h.nitroLevel = clamped;
        h.savePrefInt(PREF_NOS_LEVEL, clamped);
        h.pushConfigToNative(true);
    }

    public static void setNitroColor(int colorIdx) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(colorIdx, 0, NOS_COLOR_ARGB.length - 1);
        h.nitroColorIdx = clamped;
        h.savePrefInt(PREF_NOS_COLOR, clamped);
        int argb = NOS_COLOR_ARGB[clamped];
        if (h.speedoView != null) h.speedoView.setNitroColor(argb);
        if (h.nitroBarView != null) h.nitroBarView.setAccentColor(argb);
        if (h.nitroBtnView != null) h.nitroBtnView.setAccentColor(argb);
        h.pushConfigToNative(true);
    }

    public static void setNitroControlMode(int mode) {
        NitroSpeedoHud h = inst();
        int m = (mode == CTRL_TOUCH) ? CTRL_TOUCH : CTRL_HOLD;
        h.nitroCtrlMode = m;
        h.clearHeldButton();
        h.savePrefInt(PREF_NOS_CTRL, m);
        h.pushConfigToNative(true);
    }

    public static void setNitroGpButtonIndex(int idx) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(idx, 0, NOS_GP_BTN_MASKS.length - 1);
        h.nitroGpBtnIdx = clamped;
        h.savePrefInt(PREF_NOS_GP_BTN, clamped);
        h.pushConfigToNative(true);
    }

    public static void setNitroPosition(int pos) {
        NitroSpeedoHud h = inst();
        int clamped = clampInt(pos, 0, 3);
        h.saveCustom(true,-1);
        h.nitroPos = clamped;
        h.savePrefInt(PREF_NOS_POS, clamped);
        h.syncEmbeddedNosModeNow();
        h.relayoutCorners();
    }

    /**
     * Called when :game session connects / reconnects to :trainer.
     */
    public static void onGameConnected() {
        NitroSpeedoHud h = sInst;
        if (h == null || h.host == null) return;
        if (h.ctx == null && h.host.a != null) {
            h.ctx = h.host.a.getOverlayContext();
        }
        if (h.wm == null) {
            h.wm = h.host.b;
        }
        if (h.host.a != null) {
            h.appHidden = h.host.a.appHidden;
        }
        h.seenInitialSeq = false;
        h.gotFreshFrame = false;
        h.lastSeqAdvanceMs = 0L;
        h.lastResyncMs = 0L;
        h.hideAllRuntime();
        h.clearStaleShmOutputs();
        h.refreshDisplayMetrics();
        if (h.nitroBtnView != null) {
            h.nitroBtnView.updateScale(h.gameDp);
        }
        h.relayoutCorners();
        h.relayoutNitroButton();
        h.pushConfigToNative(true);
        h.syncPolling();
    }

    /**
     * Reads native death/arrest abort sequence from shared memory (reuses single mmap, zero allocs).
     * Used by TouchControlHud ONLY while FreeCam/NoClip/Spooner HUD is actively on screen.
     */
    public static int readTouchAbortSeq(Context fallbackCtx) {
        NitroSpeedoHud h = sInst;
        MappedByteBuffer b = null;
        if (h != null) {
            if (h.ctx == null && fallbackCtx != null) {
                h.ctx = fallbackCtx.getApplicationContext();
            }
            b = h.ensureShm();
        } else if (fallbackCtx != null) {
            NitroSpeedoHud tmp = inst();
            tmp.ctx = fallbackCtx.getApplicationContext();
            b = tmp.ensureShm();
        }
        if (b == null) return 0;
        try {
            if (b.getInt(OFF_MAGIC) != SHM_MAGIC) return 0;
            return b.getInt(OFF_TOUCH_ABORT_SEQ);
        } catch (Throwable ignored) {
            return 0;
        }
    }

    /**
     * Called from TrainerOverlayService.onConfigurationChanged.
     */
    public static void onConfigChanged() {
        NitroSpeedoHud h = sInst;
        if (h == null || h.ctx == null) return;
        if (h.editor!=null) h.closeEditor(true);
        h.refreshDisplayMetrics();
        if (h.nitroBtnView != null) {
            h.nitroBtnView.updateScale(h.gameDp);
        }
        h.relayoutCorners();
        h.relayoutNitroButton();
    }

    /**
     * Called from TrainerOverlayService.updateAppVisibility when app goes background/foreground.
     */
    public static void onAppHiddenChanged(boolean hidden) {
        NitroSpeedoHud h = sInst;
        if (h == null) return;
        if (h.appHidden == hidden) return;
        h.appHidden = hidden;
        if (hidden) {
            h.closeEditor(false);
            h.clearHeldButton();
            h.stopPolling();
            h.setViewVisible(h.speedoView, false);
            h.setViewVisible(h.nitroBarView, false);
            h.setViewVisible(h.nitroBtnView, false);
            h.lastShowSpeedo = false;
            h.lastShowNitro = false;
        } else {
            h.seenInitialSeq = false;
            h.gotFreshFrame = false;
            h.lastSeqAdvanceMs = 0L;
            h.lastResyncMs = 0L;
            h.refreshDisplayMetrics();
            if (h.nitroBtnView != null) {
                h.nitroBtnView.updateScale(h.gameDp);
            }
            h.relayoutCorners();
            h.relayoutNitroButton();
            h.syncPolling();
        }
    }

    /**
     * Called when Custom Aspect Ratio changes so NOS button, Speedometer & Nitro bar re-anchor immediately.
     */
    public static void onCustomRatioChanged() {
        onConfigChanged();
    }

    /**
     * Called when FPS/RAM/Clock HUD position or visibility changes so top corners never collide.
     */
    public static void onFpsHudChanged() {
        NitroSpeedoHud h = sInst;
        if (h == null) return;
        h.relayoutCorners();
    }

    /**
     * Resets Speedometer & Nitrous toggles/settings to defaults (called from Reset All Settings).
     */
    public static void resetDefaults(boolean keepPositions) {
        NitroSpeedoHud h = sInst;
        if (h == null) return;
        h.speedoOn = false;
        h.nitroOn = false;
        h.clearHeldButton();
        h.savePrefBoolean(PREF_SPEEDO_ON, false);
        h.savePrefBoolean(PREF_NOS_ON, false);
        if (!keepPositions) {
            h.saveCustom(false,-1);
            h.saveCustom(true,-1);
            h.unitMph = false;
            h.speedoPos = POS_BOTTOM_RIGHT;
            h.speedoNumColorIdx = 0;
            h.speedoUnitColorIdx = 0;
            h.nitroLevel = 0;
            h.nitroColorIdx = 0;
            h.nitroCtrlMode = CTRL_HOLD;
            h.nitroGpBtnIdx = 0;
            h.nitroPos = POS_BOTTOM_RIGHT;
            h.savePrefString(PREF_SPEEDO_UNIT, "KMH");
            h.savePrefInt(PREF_SPEEDO_POS, POS_BOTTOM_RIGHT);
            h.savePrefInt(PREF_SPEEDO_NUM_COL, 0);
            h.savePrefInt(PREF_SPEEDO_UNIT_COL, 0);
            h.savePrefInt(PREF_NOS_LEVEL, 0);
            h.savePrefInt(PREF_NOS_COLOR, 0);
            h.savePrefInt(PREF_NOS_CTRL, CTRL_HOLD);
            h.savePrefInt(PREF_NOS_GP_BTN, 0);
            h.savePrefInt(PREF_NOS_POS, POS_BOTTOM_RIGHT);
            if (h.speedoView != null) {
                h.speedoView.setNumColor(SPEEDO_NUM_COLOR_ARGB[0]);
                h.speedoView.setUnitColor(SPEEDO_UNIT_COLOR_ARGB[0]);
                h.speedoView.setNitroColor(NOS_COLOR_ARGB[0]);
            }
            if (h.nitroBarView != null) h.nitroBarView.setAccentColor(NOS_COLOR_ARGB[0]);
            if (h.nitroBtnView != null) h.nitroBtnView.setAccentColor(NOS_COLOR_ARGB[0]);
        }
        if (h.itemSpeedoOn != null) h.itemSpeedoOn.b(false, false);
        if (h.itemNitroOn != null) h.itemNitroOn.b(false, false);
        if (!keepPositions) {
            if (h.itemSpeedoUnit != null) h.itemSpeedoUnit.d(0, false);
            if (h.itemSpeedoPos != null) h.itemSpeedoPos.d(POS_BOTTOM_RIGHT, false);
            if (h.itemSpeedoNumCol != null) h.itemSpeedoNumCol.d(0, false);
            if (h.itemSpeedoUnitCol != null) h.itemSpeedoUnitCol.d(0, false);
            if (h.itemNitroLevel != null) h.itemNitroLevel.d(0, false);
            if (h.itemNitroColor != null) h.itemNitroColor.d(0, false);
            if (h.itemNitroCtrl != null) h.itemNitroCtrl.d(CTRL_HOLD, false);
            if (h.itemNitroGpBtn != null) h.itemNitroGpBtn.d(0, false);
            if (h.itemNitroPos != null) h.itemNitroPos.d(POS_BOTTOM_RIGHT, false);
        }
        h.pushConfigToNative(true);
        h.applyOverlayStateNow();
    }

    /**
     * Cleanly detaches runtime HUD views & polling when :game exits back to Launcher
     * while keeping host/ctx/wm/menu item refs intact so Session #2 reconnects seamlessly.
     */
    public static void onSessionDisconnected() {
        NitroSpeedoHud h = sInst;
        if (h == null) return;
        h.detachRuntimeOnly();
    }

    /**
     * Full teardown called ONLY when TrainerOverlayService destroys menuHost.
     */
    public static void dismiss() {
        NitroSpeedoHud h = sInst;
        if (h == null) return;
        h.detachAll();
    }

    // -------------------------------------------------------------------------
    // Internal lifecycle & preference loading
    // -------------------------------------------------------------------------

    private void attachInternal(c.v h) {
        this.host = h;
        this.ctx = (h.a != null) ? h.a.getOverlayContext() : null;
        this.wm = h.b;
        this.appHidden = (h.a != null) && h.a.appHidden;
        this.seenInitialSeq = false;
        this.gotFreshFrame = false;
        this.lastSeqAdvanceMs = 0L;
        this.lastResyncMs = 0L;
        loadPrefs();
        refreshDisplayMetrics();
        clearStaleShmOutputs();
        pushConfigToNative(true);
        applyOverlayStateNow();
    }

    private void clearStaleShmOutputs() {
        buttonHeld = false;
        toggleSeq = 0;
        MappedByteBuffer b = ensureShm();
        if (b == null) return;
        try {
            b.putInt(OFF_FLAGS, 0);
            b.putInt(OFF_SPEED_KMH, 0);
            b.putInt(OFF_SPEED_MPH, 0);
            b.putFloat(OFF_INTENSITY, 0.0f);
            b.putInt(OFF_NITRO_PRESSED, 0);
            b.putInt(OFF_TOGGLE_SEQ, 0);
            b.putInt(OFF_TOGGLE_ON, 0);
            b.putFloat(OFF_VEH_RPM, 0.0f);
            b.putInt(OFF_VEH_GEAR, -1);
            b.putInt(OFF_VEH_ENG_PCT, 100);
            b.putInt(OFF_VEH_HANDLE, 0);
        } catch (Throwable ignored) {}
        resetSessionTelemetry();
    }

    private void resetSessionTelemetry() {
        lastVehHandle = 0;
        sessionMaxKmh = 0;
        prevSpeedKmh = 0;
        sprintStartMs = 0L;
        sprintCentiSec = -1;
    }

    private void syncEmbeddedNosModeNow() {
        boolean embed = lastShowSpeedo && lastShowNitro && sharedCorner();
        lastEmbedNos = embed;
        if (speedoView != null) {
            speedoView.setShowNosBar(embed);
        }
        if (lastShowNitro) {
            if (!embed) {
                ensureNitroViews(true);
            }
            setViewVisible(nitroBarView, !embed);
        }
    }

    private SharedPreferences prefs() {
        return (host != null && host.c != null) ? host.c.a : null;
    }

    private void loadPrefs() {
        SharedPreferences sp = prefs();
        if (sp == null) return;

        try {
            customSpeed=sp.getInt(SPEED_CUSTOM,-1);
            customNos=sp.getInt(NOS_CUSTOM,-1);
        } catch (ClassCastException ignored) { customSpeed=customNos=-1; }

        // Safe one-time migration from legacy Digital/Analogue speedo_mode (never crashes!)
        if (sp.contains(PREF_LEGACY_MODE)) {
            int legacy = 0;
            try { legacy = sp.getInt(PREF_LEGACY_MODE, 0); } catch (Throwable ignored) {}
            SharedPreferences.Editor ed = sp.edit();
            if (!sp.contains(PREF_SPEEDO_ON)) {
                ed.putBoolean(PREF_SPEEDO_ON, legacy == 1 || legacy == 2);
            }
            ed.remove(PREF_LEGACY_MODE).apply();
        }

        try { speedoOn = sp.getBoolean(PREF_SPEEDO_ON, false); } catch (Throwable ignored) { speedoOn = false; }
        try {
            String u = sp.getString(PREF_SPEEDO_UNIT, "KMH");
            unitMph = "MPH".equalsIgnoreCase(u);
        } catch (Throwable ignored) { unitMph = false; }
        try { speedoPos = clampInt(sp.getInt(PREF_SPEEDO_POS, POS_BOTTOM_RIGHT), 0, 3); }
        catch (Throwable ignored) { speedoPos = POS_BOTTOM_RIGHT; }
        try { speedoNumColorIdx = clampInt(sp.getInt(PREF_SPEEDO_NUM_COL, 0), 0, SPEEDO_NUM_COLOR_ARGB.length - 1); }
        catch (Throwable ignored) { speedoNumColorIdx = 0; }
        try { speedoUnitColorIdx = clampInt(sp.getInt(PREF_SPEEDO_UNIT_COL, 0), 0, SPEEDO_UNIT_COLOR_ARGB.length - 1); }
        catch (Throwable ignored) { speedoUnitColorIdx = 0; }

        try { nitroOn = sp.getBoolean(PREF_NOS_ON, false); } catch (Throwable ignored) { nitroOn = false; }
        try { nitroLevel = clampInt(sp.getInt(PREF_NOS_LEVEL, 0), 0, NOS_LEVEL_LABELS.length - 1); } catch (Throwable ignored) { nitroLevel = 0; }
        try { nitroColorIdx = clampInt(sp.getInt(PREF_NOS_COLOR, 0), 0, NOS_COLOR_ARGB.length - 1); }
        catch (Throwable ignored) { nitroColorIdx = 0; }
        try { nitroCtrlMode = (sp.getInt(PREF_NOS_CTRL, CTRL_HOLD) == CTRL_TOUCH) ? CTRL_TOUCH : CTRL_HOLD; }
        catch (Throwable ignored) { nitroCtrlMode = CTRL_HOLD; }
        try { nitroGpBtnIdx = clampInt(sp.getInt(PREF_NOS_GP_BTN, 0), 0, NOS_GP_BTN_MASKS.length - 1); }
        catch (Throwable ignored) { nitroGpBtnIdx = 0; }
        try { nitroPos = clampInt(sp.getInt(PREF_NOS_POS, POS_BOTTOM_RIGHT), 0, 3); }
        catch (Throwable ignored) { nitroPos = POS_BOTTOM_RIGHT; }
    }

    private void savePrefBoolean(String key, boolean v) {
        SharedPreferences sp = prefs();
        if (sp != null) sp.edit().putBoolean(key, v).apply();
    }

    private void savePrefInt(String key, int v) {
        SharedPreferences sp = prefs();
        if (sp != null) sp.edit().putInt(key, v).apply();
    }

    private void savePrefString(String key, String v) {
        SharedPreferences sp = prefs();
        if (sp != null) sp.edit().putString(key, v).apply();
    }

    // -------------------------------------------------------------------------
    // Lock-free Shared Memory Bridge (96 bytes, mapped once)
    // -------------------------------------------------------------------------

    private MappedByteBuffer ensureShm() {
        if (shm != null) return shm;
        Context c = (host != null && host.a != null) ? host.a : ctx;
        if (c == null) return null;
        try {
            File f = new File(c.getFilesDir(), SHM_FILE);
            RandomAccessFile raf = new RandomAccessFile(f, "rw");
            try {
                if (raf.length() < SHM_SIZE) {
                    raf.setLength(SHM_SIZE);
                }
                FileChannel ch = raf.getChannel();
                try {
                    MappedByteBuffer buf = ch.map(FileChannel.MapMode.READ_WRITE, 0L, SHM_SIZE);
                    buf.order(ByteOrder.LITTLE_ENDIAN);
                    shm = buf;
                    return buf;
                } finally {
                    ch.close();
                }
            } finally {
                raf.close();
            }
        } catch (Throwable ignored) {
            return null;
        }
    }

    private void pushConfigToNative(boolean sendBinderCmd) {
        MappedByteBuffer b = ensureShm();
        int seq = ++cfgSeq;
        if (seq <= 0) {
            cfgSeq = 1;
            seq = 1;
        }
        int want = (speedoOn ? 1 : 0) | (nitroOn ? 2 : 0);
        int cfg = (nitroLevel & 7)
                | ((nitroColorIdx & 0xF) << 3)
                | (nitroOn ? (1 << 7) : 0)
                | ((nitroCtrlMode == CTRL_TOUCH) ? (1 << 8) : 0);
        int gpMask = NOS_GP_BTN_MASKS[clampInt(nitroGpBtnIdx, 0, NOS_GP_BTN_MASKS.length - 1)];
        if (b != null) {
            try {
                b.putInt(OFF_WANT_TELEM, want);
                b.putInt(OFF_NITRO_CONFIG, cfg);
                b.putInt(OFF_NITRO_GP_MASK, gpMask);
                if (!nitroOn) {
                    b.putInt(OFF_NITRO_PRESSED, 0);
                }
                b.putInt(OFF_CFG_SEQ, seq);
            } catch (Throwable ignored) {}
        }
        if (sendBinderCmd) {
            String cmd = "ext_hud_sync:"
                    + (speedoOn ? 1 : 0) + ":"
                    + (nitroOn ? 1 : 0) + ":"
                    + nitroLevel + ":"
                    + nitroColorIdx + ":"
                    + nitroCtrlMode + ":"
                    + gpMask + ":"
                    + seq;
            D4ExtClient.execAsync(cmd, false, null);
        }
    }

    private void clearHeldButton() {
        buttonHeld = false;
        MappedByteBuffer b = shm;
        if (b != null) {
            try { b.putInt(OFF_NITRO_PRESSED, 0); } catch (Throwable ignored) {}
        }
        if (nitroBtnView != null) {
            nitroBtnView.setPressedVisual(false);
        }
    }

    private void onNosButtonDown() {
        if (!nitroOn || appHidden) return;
        MappedByteBuffer b = ensureShm();
        if (nitroCtrlMode == CTRL_TOUCH) {
            if (b != null) {
                try {
                    int nextSeq = b.getInt(OFF_TOGGLE_SEQ) + 1;
                    toggleSeq = nextSeq;
                    b.putInt(OFF_TOGGLE_SEQ, nextSeq);
                } catch (Throwable ignored) {}
            } else {
                toggleSeq++;
            }
        } else {
            buttonHeld = true;
            if (b != null) {
                try { b.putInt(OFF_NITRO_PRESSED, 1); } catch (Throwable ignored) {}
            }
        }
        // Wake fast 30Hz polling immediately for instant bar responsiveness
        if (polling) {
            MAIN.removeCallbacks(pollTask);
            MAIN.post(pollTask);
        }
    }

    private void onNosButtonUp() {
        if (nitroCtrlMode == CTRL_HOLD || buttonHeld) {
            buttonHeld = false;
            MappedByteBuffer b = shm;
            if (b != null) {
                try { b.putInt(OFF_NITRO_PRESSED, 0); } catch (Throwable ignored) {}
            }
        }
    }

    // -------------------------------------------------------------------------
    // Adaptive Polling Loop (0% CPU when both OFF or appHidden)
    // -------------------------------------------------------------------------

    private void applyOverlayStateNow() {
        if (!speedoOn) {
            removeSpeedoView();
            lastShowSpeedo = false;
            lastEmbedNos = false;
            if (nitroOn && lastShowNitro) {
                ensureNitroViews(true);
                setViewVisible(nitroBarView, true);
                relayoutCorners();
            }
        }
        if (!nitroOn) {
            removeNitroViews();
            lastShowNitro = false;
            lastEmbedNos = false;
            if (speedoView != null) {
                speedoView.setShowNosBar(false);
                relayoutCorners();
            }
        }
        syncPolling();
        if (polling) {
            MAIN.removeCallbacks(pollTask);
            MAIN.post(pollTask);
        }
    }

    private void syncPolling() {
        boolean need = editor==null && (speedoOn || nitroOn) && !appHidden && ctx != null && wm != null;
        if (!need) {
            stopPolling();
            setViewVisible(speedoView, false);
            setViewVisible(nitroBarView, false);
            setViewVisible(nitroBtnView, false);
            lastShowSpeedo = false;
            lastShowNitro = false;
            return;
        }
        if (!polling) {
            polling = true;
            MAIN.removeCallbacks(pollTask);
            MAIN.post(pollTask);
        }
    }

    private void stopPolling() {
        polling = false;
        MAIN.removeCallbacks(pollTask);
    }

    private final Runnable pollTask = new Runnable() {
        @Override
        public void run() {
            if (!polling || appHidden || (!speedoOn && !nitroOn)) {
                polling = false;
                return;
            }
            long nextDelay = tickOnce();
            if (polling) {
                MAIN.postDelayed(this, nextDelay);
            }
        }
    };

    private long tickOnce() {
        // Guard 1: Never show HUD if :game Binder session is disconnected (e.g. Launcher / relaunch boot)
        boolean sessionLive = (host != null && host.d != null && host.d.g);
        if (!sessionLive) {
            if (seenInitialSeq || gotFreshFrame || lastShowSpeedo || lastShowNitro) {
                seenInitialSeq = false;
                gotFreshFrame = false;
                lastSeqAdvanceMs = 0L;
                lastResyncMs = 0L;
                clearStaleShmOutputs();
                hideAllRuntime();
            }
            return 280L;
        }

        MappedByteBuffer b = ensureShm();
        if (b == null) return 300L;

        int magic = b.getInt(OFF_MAGIC);
        if (magic != SHM_MAGIC) {
            seenInitialSeq = false;
            gotFreshFrame = false;
            lastSeqAdvanceMs = 0L;
            hideAllRuntime();
            return 280L;
        }

        // Guard 2: Require live monotonic seq advance in THIS session so stale SHM data from a
        // previous game launch can NEVER flash NOS button, indicator, or speedometer on startup!
        // Once live, use a 2500ms wall-clock grace window (instead of 10 ticks = 250ms at 40Hz)
        // so high-speed Nitro Extreme stunt jumps / chunk streaming hitches NEVER hide the HUD.
        long nowMs = SystemClock.uptimeMillis();
        int seq = b.getInt(OFF_SEQ);
        if (!seenInitialSeq) {
            lastSeq = seq;
            seenInitialSeq = true;
            gotFreshFrame = false;
            lastSeqAdvanceMs = 0L;
            lastResyncMs = nowMs;
            hideAllRuntime();
            return 120L;
        }
        if (seq != lastSeq) {
            lastSeq = seq;
            lastSeqAdvanceMs = nowMs;
            gotFreshFrame = true;
        } else if (gotFreshFrame) {
            if ((nowMs - lastSeqAdvanceMs) >= STALE_TIMEOUT_MS) {
                gotFreshFrame = false;
                lastResyncMs = nowMs;
            }
        } else if ((nowMs - lastResyncMs) >= RESYNC_INTERVAL_MS) {
            // Self-heal if :game missed initial ext_hud_sync during heavy load or :trainer restart
            lastResyncMs = nowMs;
            pushConfigToNative(true);
        }

        int flags = b.getInt(OFF_FLAGS);
        boolean inVeh       = (flags & FLAG_IN_VEH) != 0;
        boolean isDriver    = (flags & FLAG_IS_DRIVER) != 0;
        boolean paused      = (flags & FLAG_PAUSED) != 0;
        boolean dead        = (flags & FLAG_DEAD) != 0;
        boolean nitroActive = (flags & FLAG_NITRO_ACTIVE) != 0;
        boolean faded       = (flags & FLAG_FADED) != 0;
        boolean toggleOn    = b.getInt(OFF_TOGGLE_ON) != 0;

        boolean gameLive = gotFreshFrame;
        boolean validWorld = gameLive && !paused && !dead && !faded && !appHidden;
        boolean showSpeedo = speedoOn && validWorld && inVeh;
        boolean showNitro  = nitroOn  && validWorld && isDriver;

        if (!showNitro && buttonHeld) {
            clearHeldButton();
        }

        boolean embedNos = showSpeedo && showNitro && sharedCorner();
        boolean showStandaloneBar = showNitro && !embedNos;
        boolean visChanged = (showSpeedo != lastShowSpeedo)
                || (showNitro != lastShowNitro)
                || (embedNos != lastEmbedNos);
        lastShowSpeedo = showSpeedo;
        lastShowNitro = showNitro;
        lastEmbedNos = embedNos;

        float charge = showNitro ? b.getFloat(OFF_CHARGE) : 1.0f;
        float intensity = showNitro ? b.getFloat(OFF_INTENSITY) : 0.0f;

        if (showSpeedo) {
            ensureSpeedoView();
            int spdKmh = clampInt(b.getInt(OFF_SPEED_KMH), 0, 999);
            int spdDisp = unitMph ? clampInt(b.getInt(OFF_SPEED_MPH), 0, 999) : spdKmh;
            float rpm = b.getFloat(OFF_VEH_RPM);
            int gear = b.getInt(OFF_VEH_GEAR);
            int engPct = clampInt(b.getInt(OFF_VEH_ENG_PCT), 0, 100);
            int vehHandle = b.getInt(OFF_VEH_HANDLE);

            // Reset per-vehicle MAX speed & 0-100 sprint timer automatically when entering a new vehicle
            if (vehHandle != 0 && vehHandle != lastVehHandle) {
                lastVehHandle = vehHandle;
                sessionMaxKmh = spdKmh;
                prevSpeedKmh = spdKmh;
                sprintStartMs = 0L;
                sprintCentiSec = -1;
            }
            if (spdKmh > sessionMaxKmh) {
                sessionMaxKmh = spdKmh;
            }
            int sprintTargetKmh = unitMph ? 97 : 100;
            if (spdKmh <= 2) {
                sprintStartMs = 0L;
            } else if (prevSpeedKmh <= 2 && spdKmh > 2) {
                sprintStartMs = nowMs;
                sprintCentiSec = -1;
            } else if (sprintStartMs > 0L && sprintCentiSec < 0 && spdKmh >= sprintTargetKmh) {
                long elapsed = nowMs - sprintStartMs;
                if (elapsed >= 200L && elapsed <= 99990L) {
                    sprintCentiSec = (int) (elapsed / 10L);
                }
            }
            prevSpeedKmh = spdKmh;

            int maxDisp = unitMph ? clampInt(Math.round(sessionMaxKmh * 0.621371f), 0, 999) : clampInt(sessionMaxKmh, 0, 999);
            if (speedoView != null) {
                speedoView.setShowNosBar(embedNos);
                speedoView.updateTelemetry(
                        spdDisp, rpm, gear, maxDisp, sprintCentiSec, engPct,
                        charge, intensity, nitroActive);
                setViewVisible(speedoView, true);
            }
        } else {
            setViewVisible(speedoView, false);
        }

        if (showNitro) {
            ensureNitroViews(showStandaloneBar);
            if (showStandaloneBar) {
                if (nitroBarView != null) {
                    nitroBarView.updateTelemetry(charge, intensity, nitroActive);
                    setViewVisible(nitroBarView, true);
                }
            } else {
                setViewVisible(nitroBarView, false);
            }
            if (nitroBtnView != null) {
                boolean lit = nitroActive || (nitroCtrlMode == CTRL_TOUCH && toggleOn);
                nitroBtnView.setActiveVisual(lit, intensity, charge);
                setViewVisible(nitroBtnView, true);
            }
        } else {
            setViewVisible(nitroBarView, false);
            setViewVisible(nitroBtnView, false);
        }

        if (visChanged) {
            relayoutCorners();
        }

        // Adaptive polling cadence: 33ms (~30Hz) while driving/boosting; 240ms when on foot/paused
        if (showSpeedo || showNitro) {
            return (nitroActive || buttonHeld) ? 25L : 33L;
        }
        return 240L;
    }

    private void hideAllRuntime() {
        if (buttonHeld) clearHeldButton();
        setViewVisible(speedoView, false);
        setViewVisible(nitroBarView, false);
        setViewVisible(nitroBtnView, false);
        lastShowSpeedo = false;
        lastShowNitro = false;
        lastEmbedNos = false;
    }

    // SpeedoView clamps both input paths to 0..999 before formatting.
    static int writeMaxDigits(int speed, char[] out) {
        int pos = 0;
        if (speed >= 100) out[pos++] = (char)('0' + speed / 100);
        if (speed >= 10) out[pos++] = (char)('0' + speed / 10 % 10);
        out[pos++] = (char)('0' + speed % 10);
        return pos;
    }

    // Match the two visible RPM states (lit segments and redline), even on slow ramps.
    static boolean rpmChanged(float before,float after) {
        return Math.round(before * SpeedoView.RPM_SEG_COUNT) != Math.round(after * SpeedoView.RPM_SEG_COUNT)
                || (before >= 0.87f) != (after >= 0.87f);
    }

    static boolean chargeChanged(float before,float after) {
        return before != after && (Math.abs(after - before) > 0.004f
                || Math.round(before * 100f) != Math.round(after * 100f)
                || after == 0f || after == 1f);
    }

    private void setViewVisible(View v, boolean visible) {
        if (v == null) return;
        int target = visible ? View.VISIBLE : View.GONE;
        if (v.getVisibility() != target) {
            v.setVisibility(target);
        }
    }

    // -------------------------------------------------------------------------
    // WindowManager View Creation, Safe Area & 4-Corner Anti-Overlap Layout
    // -------------------------------------------------------------------------

    private int overlayWindowType() {
        return Build.VERSION.SDK_INT >= 26
                ? WindowManager.LayoutParams.TYPE_APPLICATION_OVERLAY
                : WindowManager.LayoutParams.TYPE_PHONE;
    }

    private void ensureSpeedoView() {
        if (speedoAdded || ctx == null || wm == null) return;
        refreshDisplayMetrics();
        int numCol = SPEEDO_NUM_COLOR_ARGB[clampInt(speedoNumColorIdx, 0, SPEEDO_NUM_COLOR_ARGB.length - 1)];
        int unitCol = SPEEDO_UNIT_COLOR_ARGB[clampInt(speedoUnitColorIdx, 0, SPEEDO_UNIT_COLOR_ARGB.length - 1)];
        int nosCol = NOS_COLOR_ARGB[clampInt(nitroColorIdx, 0, NOS_COLOR_ARGB.length - 1)];
        speedoView = new SpeedoView(ctx, unitMph, numCol, unitCol, nosCol, lastEmbedNos);
        speedoView.setVisibility(View.GONE);
        speedoLp = new WindowManager.LayoutParams(
                speedoView.getFixedWidth(),
                speedoView.getFixedHeight(),
                overlayWindowType(),
                WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                        | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                        | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                PixelFormat.TRANSLUCENT);
        speedoLp.setTitle("D4T_Speedometer");
        if (Build.VERSION.SDK_INT >= 28) {
            speedoLp.layoutInDisplayCutoutMode =
                    WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
        }
        attachCutoutListener(speedoView);
        computeCornerLayout(speedoLp, speedoPos, speedoView.getFixedWidth(), speedoView.getFixedHeight(), false);
        try {
            wm.addView(speedoView, speedoLp);
            speedoAdded = true;
        } catch (Throwable ignored) {
            speedoView = null;
            speedoLp = null;
            speedoAdded = false;
        }
    }

    private void ensureNitroViews(boolean needBar) {
        if (ctx == null || wm == null) return;
        if ((needBar && !nitroBarAdded) || !nitroBtnAdded) {
            refreshDisplayMetrics();
        }
        int accent = NOS_COLOR_ARGB[clampInt(nitroColorIdx, 0, NOS_COLOR_ARGB.length - 1)];

        if (needBar && !nitroBarAdded) {
            nitroBarView = new NitroBarView(ctx, accent);
            nitroBarView.setVisibility(View.GONE);
            nitroBarLp = new WindowManager.LayoutParams(
                    nitroBarView.getFixedWidth(),
                    nitroBarView.getFixedHeight(),
                    overlayWindowType(),
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                            | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE
                            | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN,
                    PixelFormat.TRANSLUCENT);
            nitroBarLp.setTitle("D4T_NitroBar");
            if (Build.VERSION.SDK_INT >= 28) {
                nitroBarLp.layoutInDisplayCutoutMode =
                        WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
            }
            attachCutoutListener(nitroBarView);
            computeCornerLayout(nitroBarLp, nitroPos, nitroBarView.getFixedWidth(), nitroBarView.getFixedHeight(), true);
            try {
                wm.addView(nitroBarView, nitroBarLp);
                nitroBarAdded = true;
            } catch (Throwable ignored) {
                nitroBarView = null;
                nitroBarLp = null;
                nitroBarAdded = false;
            }
        }

        if (!nitroBtnAdded) {
            nitroBtnView = new NitroButtonView(ctx, gameDp, accent, new NitroButtonListener() {
                @Override public void onDown() { onNosButtonDown(); }
                @Override public void onUp()   { onNosButtonUp(); }
            });
            nitroBtnView.setVisibility(View.GONE);
            int sz = nitroBtnView.getFixedSize();
            // CRITICAL: FLAG_SPLIT_TOUCH (0x00800000) + FLAG_NOT_TOUCH_MODAL + FLAG_NOT_FOCUSABLE
            // enables true simultaneous multitouch with GTA V's native gas pedal & steering controls!
            int btnFlags = WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE
                    | WindowManager.LayoutParams.FLAG_NOT_TOUCH_MODAL
                    | WindowManager.LayoutParams.FLAG_SPLIT_TOUCH
                    | WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN;
            nitroBtnLp = new WindowManager.LayoutParams(
                    sz, sz, overlayWindowType(), btnFlags, PixelFormat.TRANSLUCENT);
            nitroBtnLp.setTitle("D4T_NitroBtn");
            if (Build.VERSION.SDK_INT >= 28) {
                nitroBtnLp.layoutInDisplayCutoutMode =
                        WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
            }
            computeNitroButtonLayout(nitroBtnLp, sz);
            try {
                wm.addView(nitroBtnView, nitroBtnLp);
                nitroBtnAdded = true;
            } catch (Throwable ignored) {
                nitroBtnView = null;
                nitroBtnLp = null;
                nitroBtnAdded = false;
            }
        }
    }

    private void attachCutoutListener(View v) {
        if (v == null || Build.VERSION.SDK_INT < 28) return;
        v.setOnApplyWindowInsetsListener(new View.OnApplyWindowInsetsListener() {
            @Override
            public WindowInsets onApplyWindowInsets(View view, WindowInsets insets) {
                if (insets != null) {
                    DisplayCutout cut = insets.getDisplayCutout();
                    if (cut != null) {
                        int l = cut.getSafeInsetLeft();
                        int t = cut.getSafeInsetTop();
                        int r = cut.getSafeInsetRight();
                        int b = cut.getSafeInsetBottom();
                        if (l != safeLeft || t != safeTop || r != safeRight || b != safeBottom) {
                            safeLeft = l;
                            safeTop = t;
                            safeRight = r;
                            safeBottom = b;
                            updateCustomRatioViewport();
                            if (nitroBtnView != null) {
                                nitroBtnView.updateScale(gameDp);
                            }
                            relayoutCorners();
                            relayoutNitroButton();
                        }
                    }
                }
                return insets;
            }
        });
    }

    private void refreshDisplayMetrics() {
        if (ctx == null) return;
        density = Math.max(1.0f, ctx.getResources().getDisplayMetrics().density);
        int w = ctx.getResources().getDisplayMetrics().widthPixels;
        int h = ctx.getResources().getDisplayMetrics().heightPixels;
        int l = safeLeft, t = safeTop, r = safeRight, b = safeBottom;

        if (wm != null) {
            if (Build.VERSION.SDK_INT >= 30) {
                try {
                    WindowMetrics wmMetrics = wm.getCurrentWindowMetrics();
                    Rect bounds = wmMetrics.getBounds();
                    if (bounds.width() > 0 && bounds.height() > 0) {
                        w = bounds.width();
                        h = bounds.height();
                    }
                    DisplayCutout cut = wmMetrics.getWindowInsets().getDisplayCutout();
                    if (cut != null) {
                        l = cut.getSafeInsetLeft();
                        t = cut.getSafeInsetTop();
                        r = cut.getSafeInsetRight();
                        b = cut.getSafeInsetBottom();
                    } else {
                        l = t = r = b = 0;
                    }
                } catch (Throwable ignored) {}
            } else {
                try {
                    Display disp = wm.getDefaultDisplay();
                    if (disp != null) {
                        Point pt = new Point();
                        disp.getRealSize(pt);
                        if (pt.x > 0 && pt.y > 0) {
                            w = pt.x;
                            h = pt.y;
                        }
                        if (Build.VERSION.SDK_INT >= 29) {
                            DisplayCutout cut = disp.getCutout();
                            if (cut != null) {
                                l = cut.getSafeInsetLeft();
                                t = cut.getSafeInsetTop();
                                r = cut.getSafeInsetRight();
                                b = cut.getSafeInsetBottom();
                            } else {
                                l = t = r = b = 0;
                            }
                        }
                    }
                } catch (Throwable ignored) {}
            }
        }
        screenW = Math.max(320, w);
        screenH = Math.max(240, h);
        safeLeft = Math.max(0, l);
        safeTop = Math.max(0, t);
        safeRight = Math.max(0, r);
        safeBottom = Math.max(0, b);
        updateCustomRatioViewport();
    }

    /**
     * Synchronizes logical game viewport bounds and gameDp with CustomRatio's persisted
     * d4t_custom_ratio.txt (Fit vs Stretch/Auto), matching GTAVNativeActivity's exact framing
     * and DPI scaling so the NOS button and HUD corners never float in black bars or overlap pedals.
     */
    private void updateCustomRatioViewport() {
        float ratio = 0f;
        String mode = CustomRatio.MODE_FIT;
        Context fileCtx = (host != null && host.a != null) ? host.a : ctx;
        if (fileCtx != null) {
            try {
                // Single-pass cross-process read of d4t_custom_ratio.txt (never stale in-memory
                // SharedPreferences from a prior session in :trainer when the user switched back to AUTO).
                ratio = CustomRatio.readRatioAndModeFile(fileCtx, tmpRatioMode);
                mode = tmpRatioMode[0];
            } catch (Throwable ignored) {}
        }
        computeAdaptiveViewportInto(
                screenW, screenH, safeLeft, safeTop, safeRight, safeBottom, density, ratio, mode, tmpVpOut);
        vpW = tmpVpOut[0];
        vpH = tmpVpOut[1];
        vpSafeLeft = tmpVpOut[2];
        vpSafeTop = tmpVpOut[3];
        vpSafeRight = tmpVpOut[4];
        vpSafeBottom = tmpVpOut[5];
        vpFramed = (tmpVpOut[6] != 0);
        gameDp = Float.intBitsToFloat(tmpVpOut[7]);
    }

    /**
     * Pure deterministic adaptive viewport solver (also unit-testable outside Android).
     * Returns int[8]: { vpW, vpH, vpSafeLeft, vpSafeTop, vpSafeRight, vpSafeBottom, framedFlag, floatBits(gameDp) }.
     */
    static int[] computeAdaptiveViewport(
            int screenW, int screenH,
            int safeL, int safeT, int safeR, int safeB,
            float density, float ratio, String mode) {
        int[] out = new int[8];
        computeAdaptiveViewportInto(screenW, screenH, safeL, safeT, safeR, safeB, density, ratio, mode, out);
        return out;
    }

    static void computeAdaptiveViewportInto(
            int screenW, int screenH,
            int safeL, int safeT, int safeR, int safeB,
            float density, float ratio, String mode, int[] out) {
        int sw = Math.max(320, screenW);
        int sh = Math.max(240, screenH);
        float dens = Math.max(1.0f, density);
        boolean stretch = CustomRatio.MODE_STRETCH.equalsIgnoreCase(mode);
        if (!stretch && ratio >= 0.5f && ratio <= 4.5f && sw > sh) {
            int[] win = CustomRatio.computeFittedSize(sw, sh, ratio);
            int offX = Math.max(0, (sw - win[0]) / 2);
            int offY = Math.max(0, (sh - win[1]) / 2);
            if (offX > 1 || offY > 1) {
                int minPhys = Math.min(sw, sh);
                int minWin = Math.min(win[0], win[1]);
                float effDens = dens;
                if (minWin > 0 && minWin < minPhys) {
                    effDens = Math.max(1.0f, dens * ((float) minWin / (float) minPhys));
                }
                float minDimDp = minWin / effDens;
                float gDp = (minDimDp < 500f) ? (effDens * 0.85f) : effDens;
                out[0] = win[0];
                out[1] = win[1];
                out[2] = Math.max(safeL, offX);
                out[3] = Math.max(safeT, offY);
                out[4] = Math.max(safeR, offX);
                out[5] = Math.max(safeB, offY);
                out[6] = 1;
                out[7] = Float.floatToRawIntBits(gDp);
                return;
            }
        }
        float minDimDp = Math.min(sw, sh) / dens;
        float gDp = (minDimDp < 500f) ? (dens * 0.85f) : dens;
        out[0] = sw;
        out[1] = sh;
        out[2] = Math.max(0, safeL);
        out[3] = Math.max(0, safeT);
        out[4] = Math.max(0, safeR);
        out[5] = Math.max(0, safeB);
        out[6] = 0;
        out[7] = Float.floatToRawIntBits(gDp);
    }

    /**
     * Pure deterministic NOS button position solver returning int[2]{ lp.x (from RIGHT), lp.y (from BOTTOM) }
     * for Gravity.BOTTOM | Gravity.RIGHT. Adapts cleanly to Fit pillarbox/letterbox, narrow ratios (4:3, 1:1),
     * Stretch, and native screens with zero pedal/steering/black-bar collisions.
     */
    static int[] computeAdaptiveNitroButtonXY(
            int screenW, int screenH,
            int vpW, int vpH,
            int vpSafeL, int vpSafeT, int vpSafeR, int vpSafeB,
            float density, float gameDp, int sizePx) {
        int[] out = new int[2];
        computeAdaptiveNitroButtonXYInto(
                screenW, screenH, vpW, vpH, vpSafeL, vpSafeT, vpSafeR, vpSafeB, density, gameDp, sizePx, out);
        return out;
    }

    static void computeAdaptiveNitroButtonXYInto(
            int screenW, int screenH,
            int vpW, int vpH,
            int vpSafeL, int vpSafeT, int vpSafeR, int vpSafeB,
            float density, float gameDp, int sizePx, int[] out) {
        int half = sizePx / 2;
        int pad = Math.max(4, Math.round(8f * density));
        // Native GTA V driving controls inside the active game viewport [vpW x vpH]:
        //   gas:   center (right=68,  bottom=66),  r=40 -> [28..108] x [26..106]
        //   brake: center (right=170, bottom=60),  r=36 -> [134..206] x [24..96]
        //   NOS:   r=34 gameDp -> default center (right=258, bottom=62) clears brake by 18 gameDp!
        int cxFromRight = vpSafeR + Math.round(258f * gameDp);
        int cyFromBottom = vpSafeB + Math.round(62f * gameDp);

        // On very narrow Fit frames (e.g., 1:1 square or tiny 4:3 where vpW < 470 gameDp),
        // the bottom row between left steering and right brake is tight; lift NOS slightly above
        // the brake pedal row while staying inside the viewport so it never collides with steering or pedals.
        if (vpW > 0 && vpW < Math.round(470f * gameDp)) {
            cyFromBottom = vpSafeB + Math.round(138f * gameDp);
            int maxNarrowCx = vpSafeR + Math.max(Math.round(170f * gameDp), vpW / 2);
            cxFromRight = Math.min(cxFromRight, maxNarrowCx);
        }

        int minX = vpSafeR + pad;
        int maxX = Math.max(minX, screenW - vpSafeL - sizePx - pad);
        int minY = vpSafeB + pad;
        int maxY = Math.max(minY, screenH - vpSafeT - sizePx - pad);

        out[0] = Math.max(minX, Math.min(maxX, cxFromRight - half));
        out[1] = Math.max(minY, Math.min(maxY, cyFromBottom - half));
    }

    /**
     * Checks if the existing FPS/RAM/Clock pill (c/g.e) is enabled in the given corner.
     */
    private boolean isFpsPillInCorner(int corner) {
        SharedPreferences sp = prefs();
        if (sp == null) return false;
        boolean fpsOn = false;
        String clockMode = "OFF";
        String fpsPosStr = "TOP_RIGHT";
        try { fpsOn = sp.getBoolean("hud_fps_ram", false); } catch (Throwable ignored) {}
        try { clockMode = sp.getString("hud_clock_mode", "OFF"); } catch (Throwable ignored) {}
        if (!fpsOn && ("OFF".equals(clockMode) || clockMode == null)) return false;
        try { fpsPosStr = sp.getString("hud_fps_pos", "TOP_RIGHT"); } catch (Throwable ignored) {}
        int fpsCorner = POS_TOP_RIGHT;
        if ("TOP_LEFT".equals(fpsPosStr)) fpsCorner = POS_TOP_LEFT;
        else if ("BOTTOM_LEFT".equals(fpsPosStr)) fpsCorner = POS_BOTTOM_LEFT;
        else if ("BOTTOM_RIGHT".equals(fpsPosStr)) fpsCorner = POS_BOTTOM_RIGHT;
        return fpsCorner == corner;
    }

    // Match the native driving controls in game units, including Fit viewports.
    // The handbrake extends ~110 units from the right edge. Leave 8 units
    // between it and the speedometer, and keep the lower edge above the pedals.
    static int speedoRightInset(int viewportWidth, int viewWidth, float unit) {
        return Math.min(Math.round(118f * unit), Math.max(0, (viewportWidth - viewWidth) / 2));
    }

    static int speedoBottomInset(int viewportWidth, float unit) {
        // The NOS button moves up to 138 units on narrow screens (radius 34).
        return Math.round((viewportWidth < Math.round(470f * unit) ? 180f : 108f) * unit);
    }

    private void computeCornerLayout(
            WindowManager.LayoutParams lp, int corner, int viewW, int viewH, boolean isNitroBar) {
        if (lp == null) return;
        int pad = Math.round(14f * density);
        int packed = isNitroBar?customNos:customSpeed;
        if(packed>=0) {
            lp.gravity=Gravity.LEFT|Gravity.TOP;
            lp.x=positionPixel(packed,false,vpSafeLeft,screenW-vpSafeRight,viewW);
            lp.y=positionPixel(packed,true,vpSafeTop,screenH-vpSafeBottom,viewH);
            lp.width=viewW;
            lp.height=viewH;
            return;
        }
        int stackGap = Math.round(6f * density);
        // When Speedometer & Nitro share the same corner, the NOS bar is embedded inside SpeedoView
        // so standalone NitroBarView is hidden (zero redundant surface & zero vertical double-stack).
        boolean stacked = lastShowSpeedo && lastShowNitro && !lastEmbedNos && sharedCorner();

        int gravity;
        int x;
        int y;

        switch (corner) {
            case POS_TOP_LEFT:
                gravity = Gravity.TOP | Gravity.LEFT;
                x = vpSafeLeft + pad;
                y = vpSafeTop + pad + (isFpsPillInCorner(POS_TOP_LEFT) ? Math.round(36f * density) : 0);
                if (stacked && isNitroBar && speedoView != null) {
                    y += speedoView.getFixedHeight() + stackGap;
                }
                break;

            case POS_BOTTOM_LEFT:
                gravity = Gravity.BOTTOM | Gravity.LEFT;
                x = vpSafeLeft + pad;
                // Anchor cleanly ABOVE GTA V minimap + health/armor bars (~25.5% of active viewport height)
                y = vpSafeBottom + Math.max(Math.round(vpH * 0.255f), Math.round(112f * gameDp));
                if (stacked && !isNitroBar && nitroBarView != null) {
                    // Speedometer sits cleanly above Nitro bar (same visual order as top corners!)
                    y += nitroBarView.getFixedHeight() + stackGap;
                }
                break;

            case POS_BOTTOM_RIGHT:
                gravity = Gravity.BOTTOM | Gravity.RIGHT;
                if (!isNitroBar) {
                    x = vpSafeRight + speedoRightInset(vpW, viewW, gameDp);
                    y = vpSafeBottom + Math.min(speedoBottomInset(vpW, gameDp), Math.max(0, vpH - viewH));
                    break;
                }
                // Keep the standalone nitro bar where the player placed it.
                int brX = vpSafeRight + Math.round(226f * gameDp);
                int maxBrX = Math.max(vpSafeRight + pad, vpSafeRight + (vpW / 2) - (viewW / 2));
                x = Math.min(brX, maxBrX);
                y = vpSafeBottom + Math.round(108f * gameDp);
                break;

            case POS_TOP_RIGHT:
            default:
                gravity = Gravity.TOP | Gravity.RIGHT;
                x = vpSafeRight + pad;
                y = vpSafeTop + pad + (isFpsPillInCorner(POS_TOP_RIGHT) ? Math.round(36f * density) : 0);
                if (stacked && isNitroBar && speedoView != null) {
                    y += speedoView.getFixedHeight() + stackGap;
                }
                break;
        }

        lp.gravity = gravity;
        lp.x = x;
        lp.y = y;
        lp.width = viewW;
        lp.height = viewH;
    }

    private void computeNitroButtonLayout(WindowManager.LayoutParams lp, int sizePx) {
        if (lp == null) return;
        computeAdaptiveNitroButtonXYInto(
                screenW, screenH, vpW, vpH,
                vpSafeLeft, vpSafeTop, vpSafeRight, vpSafeBottom,
                density, gameDp, sizePx, tmpBtnXy);
        lp.gravity = Gravity.BOTTOM | Gravity.RIGHT;
        lp.x = tmpBtnXy[0];
        lp.y = tmpBtnXy[1];
        lp.width = sizePx;
        lp.height = sizePx;
    }

    private void relayoutCorners() {
        if (wm == null) return;
        if (speedoAdded && speedoView != null && speedoLp != null) {
            computeCornerLayout(speedoLp, speedoPos, speedoView.getFixedWidth(), speedoView.getFixedHeight(), false);
            try { wm.updateViewLayout(speedoView, speedoLp); } catch (Throwable ignored) {}
        }
        if (nitroBarAdded && nitroBarView != null && nitroBarLp != null) {
            computeCornerLayout(nitroBarLp, nitroPos, nitroBarView.getFixedWidth(), nitroBarView.getFixedHeight(), true);
            try { wm.updateViewLayout(nitroBarView, nitroBarLp); } catch (Throwable ignored) {}
        }
    }

    private void relayoutNitroButton() {
        if (wm == null || !nitroBtnAdded || nitroBtnView == null || nitroBtnLp == null) return;
        computeNitroButtonLayout(nitroBtnLp, nitroBtnView.getFixedSize());
        try { wm.updateViewLayout(nitroBtnView, nitroBtnLp); } catch (Throwable ignored) {}
    }

    private void removeSpeedoView() {
        if (speedoAdded && speedoView != null && wm != null) {
            try { wm.removeViewImmediate(speedoView); } catch (Throwable ignored) {}
        }
        speedoAdded = false;
        speedoView = null;
        speedoLp = null;
    }

    private void removeNitroViews() {
        if (nitroBarAdded && nitroBarView != null && wm != null) {
            try { wm.removeViewImmediate(nitroBarView); } catch (Throwable ignored) {}
        }
        nitroBarAdded = false;
        nitroBarView = null;
        nitroBarLp = null;

        if (nitroBtnAdded && nitroBtnView != null && wm != null) {
            try { wm.removeViewImmediate(nitroBtnView); } catch (Throwable ignored) {}
        }
        nitroBtnAdded = false;
        nitroBtnView = null;
        nitroBtnLp = null;
    }

    private void detachRuntimeOnly() {
        closeEditor(false);
        stopPolling();
        clearHeldButton();
        clearStaleShmOutputs();
        removeSpeedoView();
        removeNitroViews();
        lastShowSpeedo = false;
        lastShowNitro = false;
        seenInitialSeq = false;
        gotFreshFrame = false;
        lastSeqAdvanceMs = 0L;
        lastResyncMs = 0L;
    }

    private void detachAll() {
        detachRuntimeOnly();
        host = null;
        ctx = null;
        wm = null;
        itemSpeedoOn = null;
        itemSpeedoUnit = null;
        itemSpeedoPos = null;
        itemSpeedoNumCol = null;
        itemSpeedoUnitCol = null;
        itemNitroOn = null;
        itemNitroLevel = null;
        itemNitroColor = null;
        itemNitroCtrl = null;
        itemNitroGpBtn = null;
        itemNitroPos = null;
    }

    private static int clampInt(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }

    // -------------------------------------------------------------------------
    // 1. Pure Telemetry Speedometer View (Konsep A — 100% transparent,
    //    tabular 3-digit speed + unit + gear, 16-segment RPM bar, optional
    //    integrated NOS bar with left "NOS" label, and MAX / 0-100 / ENG footer;
    //    0 allocations inside onDraw)
    // -------------------------------------------------------------------------

    private static final class SpeedoView extends View {
        private static final int COLOR_SHADOW    = 0xE8000000;
        private static final int COLOR_AMBER     = 0xFFF59E0B;
        private static final int COLOR_RED       = 0xFFFF3B5C;
        private static final int COLOR_OK        = 0xFF22E58B;
        private static final int COLOR_TRACK_BG  = 0x6B000000;
        private static final int COLOR_TRACK_RIM = 0x38FFFFFF;
        private static final int COLOR_SEG_RIM   = 0x29FFFFFF;
        private static final int COLOR_MUTED_LBL = 0x9EFFFFFF;
        private static final int COLOR_DOT       = 0x62FFFFFF;
        private static final int RPM_SEG_COUNT   = 16;

        private final Paint digitPaint    = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint digitDimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint digitShdPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint unitPaint     = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint unitShdPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint gearLblPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint gearValPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint gearShdPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint divPaint      = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint segFillPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint segRimPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint nosLblPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint nosShdPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint nosPctPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barBgPaint    = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barRimPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barFillPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barSheenPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint metaLblPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint metaValPaint  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint dotPaint      = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final RectF segRect   = new RectF();
        private final RectF nosTrackR = new RectF();
        private final RectF nosFillR  = new RectF();

        private final float d;
        private final int fixedW;
        private final int heightWithNos;
        private final int heightNoNos;
        private final float padX;
        private final float innerW;
        private final float digitAdv;
        private final float row1BaseY;
        private final float divTopY;
        private final float divBotY;
        private final float rpmTopY;
        private final float rpmH;
        private final float rpmRad;
        private final float rpmSegW;
        private final float rpmGap;
        private final float nosRowTopY;
        private final float nosRowH;
        private final float nosTrackH;
        private final float nosTrackRad;
        private final float nosTrackLeft;
        private final float nosTrackRight;
        private final float nosTextBaseOff;
        private final float metaBaseYWithNos;
        private final float metaBaseYNoNos;
        private final float shDx;
        private final float shDy;
        private final float maxLblW;
        private final float engLblW;
        // Typeface and size are fixed for the lifetime of this view.
        private final float gearLabelWidth;
        private float gearWidth, maxWidth, sprintLabelWidth, sprintWidth, engineWidth;
        private final char[] maxDigits = new char[3];
        private int maxLength;

        private boolean showNosBar;
        private boolean unitMph;
        private String unitText;
        private String sprintLblText;
        private static final int COLOR_LIGHT_HALO   = 0xD8FFFFFF;
        private static final int COLOR_DARK_SEG_RIM = 0x99FFFFFF;

        private static boolean isDarkInk(int argb) {
            int r = (argb >>> 16) & 0xFF;
            int g = (argb >>> 8) & 0xFF;
            int b = argb & 0xFF;
            return (r * 299 + g * 587 + b * 114) < 48000;
        }

        private int curNumColor;
        private int curUnitColor;
        private int curNitroColor;
        private boolean curNumDark;
        private boolean curUnitDark;

        private int curSpeed = 0;
        private float curRpm = 0f;
        private int curGear = -1; // -1=N, 0=R, 1..10
        private int curMaxSpeed = 0;
        private int curSprintCenti = -1;
        private String curSprintStr = "--.-s";
        private int curEngPct = 100;
        private float curCharge = 1.0f;
        private float curIntensity = 0.0f;
        private boolean curBoosting = false;

        SpeedoView(Context ctx, boolean mph, int numColor, int unitColor, int nitroColor, boolean withNos) {
            super(ctx);
            this.d = Math.max(1.0f, ctx.getResources().getDisplayMetrics().density);
            this.unitMph = mph;
            this.unitText = mph ? "MPH" : "KM/H";
            this.sprintLblText = mph ? "0-60" : "0-100";
            this.curNumColor = numColor;
            this.curUnitColor = unitColor;
            this.curNitroColor = nitroColor;
            this.curNumDark = isDarkInk(numColor);
            this.curUnitDark = isDarkInk(unitColor);
            this.showNosBar = withNos;

            Typeface boldSans = Typeface.create("sans-serif", Typeface.BOLD);
            Typeface condBold = Typeface.create("sans-serif-condensed", Typeface.BOLD);

            shDx = 0.85f * d;
            shDy = 1.35f * d;
            padX = 4.5f * d;
            float totalW = 142f * d;
            fixedW = Math.round(totalW);
            innerW = fixedW - padX * 2f;

            // Row 1: Tabular speed digits + unit + divider + gear
            float digitSz = 33f * d;
            digitPaint.setTypeface(boldSans);
            digitPaint.setTextSize(digitSz);
            digitPaint.setTextAlign(Paint.Align.CENTER);
            digitPaint.setColor(numColor);

            digitDimPaint.set(digitPaint);
            digitDimPaint.setColor((numColor & 0x00FFFFFF) | (curNumDark ? 0x72000000 : 0x42000000));

            digitShdPaint.set(digitPaint);
            digitShdPaint.setColor(curNumDark ? COLOR_LIGHT_HALO : COLOR_SHADOW);

            digitAdv = digitPaint.measureText("8") * 0.96f;

            unitPaint.setTypeface(boldSans);
            unitPaint.setTextSize(8.2f * d);
            unitPaint.setTextAlign(Paint.Align.LEFT);
            unitPaint.setColor(unitColor);
            unitShdPaint.set(unitPaint);
            unitShdPaint.setColor(curUnitDark ? COLOR_LIGHT_HALO : COLOR_SHADOW);

            gearLblPaint.setTypeface(boldSans);
            gearLblPaint.setTextSize(6.8f * d);
            gearLblPaint.setTextAlign(Paint.Align.RIGHT);
            gearLblPaint.setColor(COLOR_MUTED_LBL);

            gearValPaint.setTypeface(boldSans);
            gearValPaint.setTextSize(16.5f * d);
            gearValPaint.setTextAlign(Paint.Align.RIGHT);
            gearValPaint.setColor(0xFFFFFFFF);
            gearShdPaint.set(gearValPaint);
            gearShdPaint.setColor(COLOR_SHADOW);

            divPaint.setStyle(Paint.Style.STROKE);
            divPaint.setStrokeWidth(Math.max(1.2f, 1.4f * d));
            divPaint.setColor(0x4CFFFFFF);

            Paint.FontMetrics dfm = digitPaint.getFontMetrics();
            float topPad = 3.0f * d;
            row1BaseY = topPad + (-dfm.ascent * 0.84f);
            divTopY = row1BaseY - 14.5f * d;
            divBotY = row1BaseY - 0.5f * d;

            // Row 2: 16-segment RPM strip
            rpmTopY = row1BaseY + 4.8f * d;
            rpmH = 3.8f * d;
            rpmRad = Math.max(1.0f, 1.1f * d);
            rpmGap = 1.6f * d;
            rpmSegW = (innerW - rpmGap * (RPM_SEG_COUNT - 1)) / RPM_SEG_COUNT;

            segFillPaint.setStyle(Paint.Style.FILL);
            segRimPaint.setStyle(Paint.Style.STROKE);
            segRimPaint.setStrokeWidth(Math.max(0.75f, 0.6f * d));
            segRimPaint.setColor(COLOR_SEG_RIM);

            // Row 3: Embedded NOS bar (label "NOS" strictly on LEFT + thin track + pct on RIGHT)
            nosLblPaint.setTypeface(boldSans);
            nosLblPaint.setTextSize(7.8f * d);
            nosLblPaint.setTextAlign(Paint.Align.LEFT);
            nosLblPaint.setColor(nitroColor);

            nosShdPaint.set(nosLblPaint);
            nosShdPaint.setColor(COLOR_SHADOW);

            nosPctPaint.setTypeface(condBold);
            nosPctPaint.setTextSize(7.6f * d);
            nosPctPaint.setTextAlign(Paint.Align.RIGHT);
            nosPctPaint.setColor(0xEBFFFFFF);

            barBgPaint.setStyle(Paint.Style.FILL);
            barBgPaint.setColor(COLOR_TRACK_BG);
            barRimPaint.setStyle(Paint.Style.STROKE);
            barRimPaint.setStrokeWidth(Math.max(0.8f, 0.75f * d));
            barRimPaint.setColor(COLOR_TRACK_RIM);
            barFillPaint.setStyle(Paint.Style.FILL);
            barFillPaint.setColor(nitroColor);
            barSheenPaint.setStyle(Paint.Style.FILL);
            barSheenPaint.setColor(0x55FFFFFF);

            nosRowTopY = rpmTopY + rpmH + 4.6f * d;
            nosRowH = 9.5f * d;
            nosTrackH = 4.4f * d;
            nosTrackRad = nosTrackH * 0.5f;
            float nosLblW = nosLblPaint.measureText("NOS");
            float nosPctW = nosPctPaint.measureText("100%");
            nosTrackLeft = padX + nosLblW + 4.8f * d;
            nosTrackRight = fixedW - padX - nosPctW - 4.2f * d;
            Paint.FontMetrics nfm = nosLblPaint.getFontMetrics();
            nosTextBaseOff = -(nfm.ascent + nfm.descent) * 0.5f;

            // Row 4: Single-line telemetry footer (MAX · 0-100 · ENG)
            metaLblPaint.setTypeface(condBold);
            metaLblPaint.setTextSize(6.6f * d);
            metaLblPaint.setTextAlign(Paint.Align.LEFT);
            metaLblPaint.setColor(COLOR_MUTED_LBL);

            metaValPaint.setTypeface(condBold);
            metaValPaint.setTextSize(7.5f * d);
            metaValPaint.setTextAlign(Paint.Align.LEFT);
            metaValPaint.setColor(0xF5FFFFFF);

            dotPaint.setStyle(Paint.Style.FILL);
            dotPaint.setColor(COLOR_DOT);

            maxLblW = metaLblPaint.measureText("MAX ");
            engLblW = metaLblPaint.measureText("ENG ");
            gearLabelWidth = gearLblPaint.measureText("G");
            gearWidth = gearValPaint.measureText(gearLabel(curGear));
            sprintLabelWidth = metaLblPaint.measureText(sprintLblText);
            sprintWidth = metaValPaint.measureText(curSprintStr);
            engineWidth = metaValPaint.measureText(PCT_STRINGS[curEngPct]);
            updateMaxText(curMaxSpeed);

            Paint.FontMetrics mfm = metaValPaint.getFontMetrics();
            float metaAsc = -mfm.ascent * 0.88f;
            float botPad = mfm.descent + shDy + 3.0f * d;

            metaBaseYWithNos = nosRowTopY + nosRowH + 3.6f * d + metaAsc;
            heightWithNos = Math.round(metaBaseYWithNos + botPad);

            metaBaseYNoNos = rpmTopY + rpmH + 5.2f * d + metaAsc;
            heightNoNos = Math.round(metaBaseYNoNos + botPad);
        }

        int getFixedWidth() { return fixedW; }
        int getFixedHeight() { return showNosBar ? heightWithNos : heightNoNos; }

        void setShowNosBar(boolean show) {
            if (showNosBar != show) {
                showNosBar = show;
                requestLayout();
                invalidate();
            }
        }

        void setSpeed(int spd) {
            int c = clampInt(spd, 0, 999);
            if (c != curSpeed) {
                curSpeed = c;
                invalidate();
            }
        }

        private void updateMaxText(int speed) {
            curMaxSpeed = speed;
            maxLength = writeMaxDigits(speed, maxDigits);
            maxWidth = metaValPaint.measureText(maxDigits, 0, maxLength);
        }

        void setMaxSpeed(int maxSpd) {
            int c = clampInt(maxSpd, 0, 999);
            if (c != curMaxSpeed) {
                updateMaxText(c);
                invalidate();
            }
        }

        void setUnitMph(boolean mph) {
            if (unitMph != mph) {
                unitMph = mph;
                unitText = mph ? "MPH" : "KM/H";
                sprintLblText = mph ? "0-60" : "0-100";
                sprintLabelWidth = metaLblPaint.measureText(sprintLblText);
                invalidate();
            }
        }

        void setNumColor(int argb) {
            if (argb != curNumColor) {
                curNumColor = argb;
                curNumDark = isDarkInk(argb);
                digitPaint.setColor(argb);
                digitDimPaint.setColor((argb & 0x00FFFFFF) | (curNumDark ? 0x72000000 : 0x42000000));
                digitShdPaint.setColor(curNumDark ? COLOR_LIGHT_HALO : COLOR_SHADOW);
                invalidate();
            }
        }

        void setUnitColor(int argb) {
            if (argb != curUnitColor) {
                curUnitColor = argb;
                curUnitDark = isDarkInk(argb);
                unitPaint.setColor(argb);
                unitShdPaint.setColor(curUnitDark ? COLOR_LIGHT_HALO : COLOR_SHADOW);
                invalidate();
            }
        }

        void setNitroColor(int argb) {
            if (argb != curNitroColor) {
                curNitroColor = argb;
                nosLblPaint.setColor(argb);
                barFillPaint.setColor(argb);
                invalidate();
            }
        }

        void updateTelemetry(
                int spd, float rpm, int gear, int maxSpd, int sprintCenti, int engPct,
                float charge, float intensity, boolean boosting) {
            int cSpd = clampInt(spd, 0, 999);
            float cRpm = rpm < 0f ? 0f : (rpm > 1f ? 1f : rpm);
            int cGear = gear < -1 ? -1 : (gear > 10 ? 10 : gear);
            int cMax = clampInt(maxSpd, 0, 999);
            int cEng = clampInt(engPct, 0, 100);
            float cChg = charge < 0f ? 0f : (charge > 1f ? 1f : charge);
            float cInt = intensity < 0f ? 0f : (intensity > 1f ? 1f : intensity);

            boolean changed = (cSpd != curSpeed)
                    || rpmChanged(curRpm,cRpm)
                    || (cGear != curGear)
                    || (cMax != curMaxSpeed)
                    || (sprintCenti != curSprintCenti)
                    || (cEng != curEngPct);

            if (showNosBar && !changed) {
                changed = chargeChanged(curCharge,cChg)
                        || (cInt > 0.05f) != (curIntensity > 0.05f)
                        || (Math.abs(cInt - curIntensity) > 0.02f)
                        || (boosting != curBoosting);
            }

            // Keep the last invalidated readings as baseline for gradual NOS changes.
            if (!changed) return;
            if (sprintCenti != curSprintCenti) {
                curSprintCenti = sprintCenti;
                if (sprintCenti < 0) {
                    curSprintStr = "--.-s";
                } else {
                    int sec = sprintCenti / 100;
                    int cs = sprintCenti % 100;
                    curSprintStr = sec + "." + (cs < 10 ? "0" : "") + cs + "s";
                }
                sprintWidth = metaValPaint.measureText(curSprintStr);
            }

            curSpeed = cSpd;
            curRpm = cRpm;
            if (curGear != cGear) {
                curGear = cGear;
                gearWidth = gearValPaint.measureText(gearLabel(cGear));
            }
            if (curMaxSpeed != cMax) updateMaxText(cMax);
            if (curEngPct != cEng) {
                curEngPct = cEng;
                engineWidth = metaValPaint.measureText(PCT_STRINGS[cEng]);
            }
            curCharge = cChg;
            curIntensity = cInt;
            curBoosting = boosting;

            invalidate();
        }

        private static String gearLabel(int g) {
            int idx = g + 1; // -1 -> 0 ("N"), 0 -> 1 ("R"), 1 -> 2 ("1"), ...
            if (idx < 0) idx = 0;
            if (idx >= GEAR_STRINGS.length) idx = GEAR_STRINGS.length - 1;
            return GEAR_STRINGS[idx];
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            setMeasuredDimension(fixedW, getFixedHeight());
        }

        @Override
        protected void onDraw(Canvas canvas) {
            // --- Row 1: Tabular 3-digit Speed + Unit + Gear ---
            int d0 = (curSpeed / 100) % 10;
            int d1 = (curSpeed / 10) % 10;
            int d2 = curSpeed % 10;
            boolean lead0 = (d0 == 0);
            boolean lead1 = (d0 == 0 && d1 == 0);

            float x0 = padX + digitAdv * 0.5f;
            float x1 = x0 + digitAdv;
            float x2 = x1 + digitAdv;

            if (!lead0) canvas.drawText(DIGIT_STRINGS[d0], x0 + shDx, row1BaseY + shDy, digitShdPaint);
            canvas.drawText(DIGIT_STRINGS[d0], x0, row1BaseY, lead0 ? digitDimPaint : digitPaint);

            if (!lead1) canvas.drawText(DIGIT_STRINGS[d1], x1 + shDx, row1BaseY + shDy, digitShdPaint);
            canvas.drawText(DIGIT_STRINGS[d1], x1, row1BaseY, lead1 ? digitDimPaint : digitPaint);

            canvas.drawText(DIGIT_STRINGS[d2], x2 + shDx, row1BaseY + shDy, digitShdPaint);
            canvas.drawText(DIGIT_STRINGS[d2], x2, row1BaseY, digitPaint);

            float unitX = x2 + digitAdv * 0.55f + 2.5f * d;
            canvas.drawText(unitText, unitX + shDx * 0.7f, row1BaseY + shDy * 0.7f, unitShdPaint);
            canvas.drawText(unitText, unitX, row1BaseY, unitPaint);

            boolean redline = (curRpm >= 0.87f);
            String gStr = gearLabel(curGear);
            float gearRightX = fixedW - padX;
            float gearValW = gearWidth;
            float gLblX = gearRightX - gearValW - 2.0f * d;
            float divX = gLblX - gearLabelWidth - 4.5f * d;

            divPaint.setColor(redline ? COLOR_RED : 0x52FFFFFF);
            canvas.drawLine(divX, divTopY, divX, divBotY, divPaint);

            gearLblPaint.setColor(COLOR_SHADOW);
            canvas.drawText("G", gLblX + shDx * 0.6f, row1BaseY + shDy * 0.6f, gearLblPaint);
            gearLblPaint.setColor(COLOR_MUTED_LBL);
            canvas.drawText("G", gLblX, row1BaseY, gearLblPaint);

            gearValPaint.setColor(redline ? COLOR_RED : 0xFFFFFFFF);
            canvas.drawText(gStr, gearRightX + shDx * 0.8f, row1BaseY + shDy * 0.8f, gearShdPaint);
            canvas.drawText(gStr, gearRightX, row1BaseY, gearValPaint);

            // --- Row 2: 16-segment RPM micro-bar ---
            int litSegs = Math.round(curRpm * RPM_SEG_COUNT);
            if (litSegs < 0) litSegs = 0;
            if (litSegs > RPM_SEG_COUNT) litSegs = RPM_SEG_COUNT;
            float sx = padX;
            for (int i = 0; i < RPM_SEG_COUNT; i++) {
                segRect.set(sx, rpmTopY, sx + rpmSegW, rpmTopY + rpmH);
                if (i < litSegs) {
                    if (i >= 13) segFillPaint.setColor(COLOR_RED);
                    else if (i >= 11) segFillPaint.setColor(COLOR_AMBER);
                    else segFillPaint.setColor(curUnitColor);
                    canvas.drawRoundRect(segRect, rpmRad, rpmRad, segFillPaint);
                    if (i < 11 && curUnitDark) {
                        segRimPaint.setColor(COLOR_DARK_SEG_RIM);
                        canvas.drawRoundRect(segRect, rpmRad, rpmRad, segRimPaint);
                        segRimPaint.setColor(COLOR_SEG_RIM);
                    }
                } else {
                    segFillPaint.setColor(COLOR_TRACK_BG);
                    canvas.drawRoundRect(segRect, rpmRad, rpmRad, segFillPaint);
                    canvas.drawRoundRect(segRect, rpmRad, rpmRad, segRimPaint);
                }
                sx += rpmSegW + rpmGap;
            }

            // --- Row 3: Embedded NOS bar ("NOS" strictly on LEFT) when Nitrous ON ---
            if (showNosBar) {
                float rowCy = nosRowTopY + nosRowH * 0.5f;
                float textY = rowCy + nosTextBaseOff;

                canvas.drawText("NOS", padX + shDx * 0.7f, textY + shDy * 0.7f, nosShdPaint);
                canvas.drawText("NOS", padX, textY, nosLblPaint);

                float trTop = rowCy - nosTrackH * 0.5f;
                float trBot = trTop + nosTrackH;
                nosTrackR.set(nosTrackLeft, trTop, nosTrackRight, trBot);
                canvas.drawRoundRect(nosTrackR, nosTrackRad, nosTrackRad, barBgPaint);

                float fillW = (nosTrackRight - nosTrackLeft) * curCharge;
                if (fillW > 1.2f) {
                    nosFillR.set(nosTrackLeft, trTop, nosTrackLeft + fillW, trBot);
                    barFillPaint.setColor(curNitroColor);
                    canvas.drawRoundRect(nosFillR, nosTrackRad, nosTrackRad, barFillPaint);
                    if (curBoosting || curIntensity > 0.05f) {
                        int sheenA = 0x3A + Math.round(curIntensity * 0x62);
                        barSheenPaint.setColor((sheenA << 24) | 0x00FFFFFF);
                        nosFillR.bottom = trTop + nosTrackH * 0.48f;
                        canvas.drawRoundRect(nosFillR, nosTrackRad, nosTrackRad, barSheenPaint);
                    }
                }
                barRimPaint.setColor((curBoosting || curIntensity > 0.05f)
                        ? ((curNitroColor & 0x00FFFFFF) | 0xCC000000) : COLOR_TRACK_RIM);
                canvas.drawRoundRect(nosTrackR, nosTrackRad, nosTrackRad, barRimPaint);

                int pctIdx = clampInt(Math.round(curCharge * 100f), 0, 100);
                String pctStr = PCT_STRINGS[pctIdx];
                nosPctPaint.setColor(COLOR_SHADOW);
                canvas.drawText(pctStr, fixedW - padX + shDx * 0.7f, textY + shDy * 0.7f, nosPctPaint);
                nosPctPaint.setColor(0xEBFFFFFF);
                canvas.drawText(pctStr, fixedW - padX, textY, nosPctPaint);
            }

            // --- Row 4: Crisp Single-Line Footer (MAX · 0-100 · ENG) ---
            float my = showNosBar ? metaBaseYWithNos : metaBaseYNoNos;
            float shX = shDx * 0.65f;
            float shY = shDy * 0.65f;

            // Left: MAX <maxSpeed>
            metaLblPaint.setTextAlign(Paint.Align.LEFT);
            metaValPaint.setTextAlign(Paint.Align.LEFT);

            metaLblPaint.setColor(COLOR_SHADOW);
            canvas.drawText("MAX ", padX + shX, my + shY, metaLblPaint);
            metaLblPaint.setColor(COLOR_MUTED_LBL);
            canvas.drawText("MAX ", padX, my, metaLblPaint);

            metaValPaint.setColor(curUnitDark ? COLOR_LIGHT_HALO : COLOR_SHADOW);
            canvas.drawText(maxDigits, 0, maxLength, padX + maxLblW + shX, my + shY, metaValPaint);
            metaValPaint.setColor(curUnitColor);
            canvas.drawText(maxDigits, 0, maxLength, padX + maxLblW, my, metaValPaint);
            float maxEndX = padX + maxLblW + maxWidth;

            // Center: 0-100 <sprintStr>
            float sLblW = sprintLabelWidth;
            float sValW = sprintWidth;
            float gapSp = 2.2f * d;
            float sStartX = (fixedW * 0.5f) - ((sLblW + gapSp + sValW) * 0.5f) + 2.0f * d;

            metaLblPaint.setColor(COLOR_SHADOW);
            canvas.drawText(sprintLblText, sStartX + shX, my + shY, metaLblPaint);
            metaLblPaint.setColor(COLOR_MUTED_LBL);
            canvas.drawText(sprintLblText, sStartX, my, metaLblPaint);

            metaValPaint.setColor(COLOR_SHADOW);
            canvas.drawText(curSprintStr, sStartX + sLblW + gapSp + shX, my + shY, metaValPaint);
            metaValPaint.setColor(0xF5FFFFFF);
            canvas.drawText(curSprintStr, sStartX + sLblW + gapSp, my, metaValPaint);
            float sEndX = sStartX + sLblW + gapSp + sValW;

            // Right: ENG <pct>%
            String engStr = PCT_STRINGS[curEngPct];
            float engValW = engineWidth;
            float engRightX = fixedW - padX;
            float engLblX = engRightX - engValW - engLblW;

            metaLblPaint.setColor(COLOR_SHADOW);
            canvas.drawText("ENG ", engLblX + shX, my + shY, metaLblPaint);
            metaLblPaint.setColor(COLOR_MUTED_LBL);
            canvas.drawText("ENG ", engLblX, my, metaLblPaint);

            int engCol = curEngPct >= 70 ? COLOR_OK : (curEngPct >= 35 ? COLOR_AMBER : COLOR_RED);
            metaValPaint.setTextAlign(Paint.Align.RIGHT);
            metaValPaint.setColor(COLOR_SHADOW);
            canvas.drawText(engStr, engRightX + shX, my + shY, metaValPaint);
            metaValPaint.setColor(engCol);
            canvas.drawText(engStr, engRightX, my, metaValPaint);
            metaValPaint.setTextAlign(Paint.Align.LEFT);

            // Subtle separator dots between footer items when clear
            float dotCy = my - 2.3f * d;
            float dotR = Math.max(0.8f, 0.85f * d);
            if (sStartX - maxEndX >= 4.0f * d) {
                canvas.drawCircle((maxEndX + sStartX) * 0.5f, dotCy, dotR, dotPaint);
            }
            if (engLblX - sEndX >= 4.0f * d) {
                canvas.drawCircle((sEndX + engLblX) * 0.5f, dotCy, dotR, dotPaint);
            }
        }
    }

    // -------------------------------------------------------------------------
    // 2. Redesigned Minimalist Transparent NOS Bar (completely replaces old
    //    capsule bar; shown standalone when Speedometer is OFF or in another
    //    corner; "NOS" label strictly on LEFT + thin track + percentage RIGHT;
    //    0 allocations inside onDraw)
    // -------------------------------------------------------------------------

    private static final class NitroBarView extends View {
        private static final int COLOR_SHADOW    = 0xE8000000;
        private static final int COLOR_TRACK_BG  = 0x6B000000;
        private static final int COLOR_TRACK_RIM = 0x38FFFFFF;

        private final Paint lblPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint shdPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint pctPaint   = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint trackFill  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint trackRing  = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barFill    = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint barSheen   = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final RectF trackRect = new RectF();
        private final RectF fillRect  = new RectF();

        private final int fixedW;
        private final int fixedH;
        private final float padX;
        private final float trackLeft;
        private final float trackRight;
        private final float trackH;
        private final float trackRad;
        private final float textBaseOff;
        private final float shDx;
        private final float shDy;

        private int accentColor;
        private float charge = 1.0f;
        private float intensity = 0.0f;
        private boolean boosting = false;

        NitroBarView(Context ctx, int initialColor) {
            super(ctx);
            this.accentColor = initialColor;
            float d = Math.max(1.0f, ctx.getResources().getDisplayMetrics().density);
            Typeface boldSans = Typeface.create("sans-serif", Typeface.BOLD);
            Typeface condBold = Typeface.create("sans-serif-condensed", Typeface.BOLD);

            shDx = 0.8f * d;
            shDy = 1.25f * d;
            padX = 4.5f * d;
            fixedW = Math.round(142f * d);
            fixedH = Math.round(18f * d);
            trackH = 4.8f * d;
            trackRad = trackH * 0.5f;

            lblPaint.setTypeface(boldSans);
            lblPaint.setTextSize(8.2f * d);
            lblPaint.setTextAlign(Paint.Align.LEFT);
            lblPaint.setColor(initialColor);

            shdPaint.set(lblPaint);
            shdPaint.setColor(COLOR_SHADOW);

            pctPaint.setTypeface(condBold);
            pctPaint.setTextSize(8.0f * d);
            pctPaint.setTextAlign(Paint.Align.RIGHT);
            pctPaint.setColor(0xEEFFFFFF);

            Paint.FontMetrics fm = lblPaint.getFontMetrics();
            textBaseOff = -(fm.ascent + fm.descent) * 0.5f;

            float lblW = lblPaint.measureText("NOS");
            float pctW = pctPaint.measureText("100%");
            trackLeft = padX + lblW + 5.0f * d;
            trackRight = fixedW - padX - pctW - 4.4f * d;

            trackFill.setStyle(Paint.Style.FILL);
            trackFill.setColor(COLOR_TRACK_BG);

            trackRing.setStyle(Paint.Style.STROKE);
            trackRing.setStrokeWidth(Math.max(0.85f, 0.8f * d));
            trackRing.setColor(COLOR_TRACK_RIM);

            barFill.setStyle(Paint.Style.FILL);
            barFill.setColor(initialColor);

            barSheen.setStyle(Paint.Style.FILL);
            barSheen.setColor(0x52FFFFFF);
        }

        int getFixedWidth() { return fixedW; }
        int getFixedHeight() { return fixedH; }

        void setAccentColor(int argb) {
            if (argb != accentColor) {
                accentColor = argb;
                lblPaint.setColor(argb);
                barFill.setColor(argb);
                invalidate();
            }
        }

        void updateTelemetry(float newCharge, float newIntensity, boolean active) {
            float c = newCharge < 0f ? 0f : (newCharge > 1f ? 1f : newCharge);
            float it = newIntensity < 0f ? 0f : (newIntensity > 1f ? 1f : newIntensity);
            if (chargeChanged(charge,c)
                    || (it > 0.04f) != (intensity > 0.04f)
                    || Math.abs(it - intensity) > 0.015f
                    || active != boosting) {
                charge = c;
                intensity = it;
                boosting = active;
                invalidate();
            }
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            setMeasuredDimension(fixedW, fixedH);
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float cy = fixedH * 0.5f;
            float textY = cy + textBaseOff;

            // 1. "NOS" label strictly on the LEFT
            shdPaint.setTextAlign(Paint.Align.LEFT);
            canvas.drawText("NOS", padX + shDx, textY + shDy, shdPaint);
            canvas.drawText("NOS", padX, textY, lblPaint);

            // 2. Thin transparent track + live fill in selected NOS Color
            float trTop = cy - trackH * 0.5f;
            float trBot = trTop + trackH;
            trackRect.set(trackLeft, trTop, trackRight, trBot);
            canvas.drawRoundRect(trackRect, trackRad, trackRad, trackFill);

            float fillW = (trackRight - trackLeft) * charge;
            if (fillW > 1.2f) {
                fillRect.set(trackLeft, trTop, trackLeft + fillW, trBot);
                barFill.setColor(accentColor);
                canvas.drawRoundRect(fillRect, trackRad, trackRad, barFill);
                if (boosting || intensity > 0.04f) {
                    int sheenA = 0x3A + Math.round(intensity * 0x60);
                    barSheen.setColor((sheenA << 24) | 0x00FFFFFF);
                    fillRect.bottom = trTop + trackH * 0.48f;
                    canvas.drawRoundRect(fillRect, trackRad, trackRad, barSheen);
                }
            }
            trackRing.setColor((boosting || intensity > 0.04f)
                    ? ((accentColor & 0x00FFFFFF) | 0xD0000000) : COLOR_TRACK_RIM);
            canvas.drawRoundRect(trackRect, trackRad, trackRad, trackRing);

            // 3. Live percentage on the RIGHT
            int pctIdx = clampInt(Math.round(charge * 100f), 0, 100);
            String pctStr = PCT_STRINGS[pctIdx];
            pctPaint.setColor(COLOR_SHADOW);
            canvas.drawText(pctStr, fixedW - padX + shDx, textY + shDy, pctPaint);
            pctPaint.setColor(0xEEFFFFFF);
            canvas.drawText(pctStr, fixedW - padX, textY, pctPaint);
        }
    }

    // -------------------------------------------------------------------------
    // 3. Redesigned Interactive Icon-Only Nitro Button (N2O Bottle Vector +
    //    Live Circular Charge Ring, follows NOS Color / Hold & Touch modes /
    //    CustomRatio adaptive placement / multitouch FLAG_SPLIT_TOUCH;
    //    0 allocations inside onDraw)
    // -------------------------------------------------------------------------

    private interface NitroButtonListener {
        void onDown();
        void onUp();
    }

    private static final class NitroButtonView extends View {
        private final NitroButtonListener listener;
        private final Paint bgFill        = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint flashFill     = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint trackRing     = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint chargeArc     = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint iconShadow    = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint iconFill      = new Paint(Paint.ANTI_ALIAS_FLAG);

        private final RectF ringRect      = new RectF();
        private final RectF tmpR          = new RectF();
        private final Path bottlePath     = new Path();

        private int fixedSize;
        private float radius;
        private float shDx;
        private float shDy;

        private int accentColor;
        private boolean touchDown = false;
        private boolean activeLit = false;
        private float boostIntensity = 0f;
        private float charge = 1.0f;
        private int activePointerId = MotionEvent.INVALID_POINTER_ID;

        NitroButtonView(Context ctx, float gameDp, int initialColor, NitroButtonListener listener) {
            super(ctx);
            this.listener = listener;
            this.accentColor = initialColor;

            bgFill.setStyle(Paint.Style.FILL);
            bgFill.setColor(0x52060A12); // Clean 32% dark translucent circle matching GTA V buttons

            flashFill.setStyle(Paint.Style.FILL);

            trackRing.setStyle(Paint.Style.STROKE);
            trackRing.setColor(0x38FFFFFF);

            chargeArc.setStyle(Paint.Style.STROKE);
            chargeArc.setStrokeCap(Paint.Cap.ROUND);

            iconShadow.setStyle(Paint.Style.FILL);
            iconShadow.setColor(0xAA000000);

            iconFill.setStyle(Paint.Style.FILL);
            iconFill.setColor(0xF5FFFFFF);

            updateScale(gameDp);
        }

        void updateScale(float gameDp) {
            radius = Math.max(24f, 34f * gameDp);
            float trackW = Math.max(2.0f, radius * 0.072f);
            float arcW = Math.max(2.4f, radius * 0.088f);
            trackRing.setStrokeWidth(trackW);
            chargeArc.setStrokeWidth(arcW);

            shDx = Math.max(1.0f, radius * 0.032f);
            shDy = Math.max(1.3f, radius * 0.048f);

            float pad = Math.max(4f, 4.5f * gameDp);
            fixedSize = Math.round((radius + pad) * 2f);
            float cx = fixedSize * 0.5f;
            float cy = fixedSize * 0.5f;
            float ringR = radius - arcW * 0.35f;
            ringRect.set(cx - ringR, cy - ringR, cx + ringR, cy + ringR);

            // Build pre-scaled N2O Bottle + lightning cutout vector path ONCE (0 allocs in onDraw!)
            // Coordinates mirror the 24x24 preview SVG centered at (0, 0)
            float u = (radius * 1.12f) / 24.0f;
            bottlePath.reset();
            bottlePath.setFillType(Path.FillType.EVEN_ODD);

            // Valve wheel / cap: x=9.5..14.5, y=2.2..4.3 (centered -12)
            tmpR.set(-2.5f * u, -9.8f * u, 2.5f * u, -7.7f * u);
            bottlePath.addRoundRect(tmpR, 0.9f * u, 0.9f * u, Path.Direction.CW);

            // Valve neck: x=10.7..13.3, y=4.4..6.3
            tmpR.set(-1.3f * u, -7.6f * u, 1.3f * u, -5.6f * u);
            bottlePath.addRect(tmpR, Path.Direction.CW);

            // Cylinder tank body: x=8.0..16.0, y=6.4..20.8 (rounded shoulders & base)
            tmpR.set(-4.0f * u, -5.6f * u, 4.0f * u, 8.8f * u);
            bottlePath.addRoundRect(tmpR, 2.6f * u, 2.6f * u, Path.Direction.CW);

            // Inner lightning bolt cutout (EVEN_ODD punches crisp transparent bolt inside bottle!)
            bottlePath.moveTo( 0.8f * u, -1.5f * u);
            bottlePath.lineTo(-1.8f * u,  2.5f * u);
            bottlePath.lineTo( 0.1f * u,  2.5f * u);
            bottlePath.lineTo(-0.6f * u,  5.7f * u);
            bottlePath.lineTo( 2.1f * u,  1.6f * u);
            bottlePath.lineTo( 0.2f * u,  1.6f * u);
            bottlePath.close();

            requestLayout();
            invalidate();
        }

        int getFixedSize() { return fixedSize; }

        void setAccentColor(int argb) {
            if (argb != accentColor) {
                accentColor = argb;
                invalidate();
            }
        }

        void setPressedVisual(boolean down) {
            if (touchDown != down) {
                touchDown = down;
                invalidate();
            }
        }

        void setActiveVisual(boolean lit, float intensity, float newCharge) {
            float it = intensity < 0f ? 0f : (intensity > 1f ? 1f : intensity);
            float c = newCharge < 0f ? 0f : (newCharge > 1f ? 1f : newCharge);
            if (lit != activeLit
                    || Math.abs(it - boostIntensity) > 0.03f
                    || Math.abs(c - charge) > 0.005f) {
                activeLit = lit;
                boostIntensity = it;
                charge = c;
                invalidate();
            }
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            setMeasuredDimension(fixedSize, fixedSize);
        }

        @Override
        public boolean onTouchEvent(MotionEvent event) {
            if (event == null) return false;
            int action = event.getActionMasked();
            switch (action) {
                case MotionEvent.ACTION_DOWN:
                case MotionEvent.ACTION_POINTER_DOWN: {
                    TrainerUiStyle.notifyAuxiliaryOverlayTouch();
                    if (activePointerId == MotionEvent.INVALID_POINTER_ID) {
                        int idx = event.getActionIndex();
                        activePointerId = event.getPointerId(idx);
                        touchDown = true;
                        invalidate();
                        if (listener != null) listener.onDown();
                    }
                    return true;
                }
                case MotionEvent.ACTION_UP:
                case MotionEvent.ACTION_POINTER_UP: {
                    int idx = event.getActionIndex();
                    if (event.getPointerId(idx) == activePointerId) {
                        activePointerId = MotionEvent.INVALID_POINTER_ID;
                        touchDown = false;
                        invalidate();
                        if (listener != null) listener.onUp();
                    }
                    return true;
                }
                case MotionEvent.ACTION_CANCEL:
                case MotionEvent.ACTION_OUTSIDE: {
                    if (activePointerId != MotionEvent.INVALID_POINTER_ID || touchDown) {
                        activePointerId = MotionEvent.INVALID_POINTER_ID;
                        touchDown = false;
                        invalidate();
                        if (listener != null) listener.onUp();
                    }
                    return true;
                }
                default:
                    return true;
            }
        }

        @Override
        protected void onDraw(Canvas canvas) {
            float cx = fixedSize * 0.5f;
            float cy = fixedSize * 0.5f;
            boolean lit = activeLit || touchDown || boostIntensity > 0.04f;
            boolean empty = (charge <= 0.02f);
            float scale = touchDown ? 0.93f : 1.0f;

            canvas.save();
            if (scale != 1.0f) {
                canvas.scale(scale, scale, cx, cy);
            }

            // 1. Translucent circular backdrop
            canvas.drawCircle(cx, cy, radius, bgFill);

            // 2. Active boost glow tint in user's selected NOS Color + subtle press highlight
            if (activeLit || boostIntensity > 0.04f) {
                int tintA = Math.min(135, 42 + Math.round(boostIntensity * 76f));
                flashFill.setColor((accentColor & 0x00FFFFFF) | (tintA << 24));
                canvas.drawCircle(cx, cy, radius, flashFill);
            }
            if (touchDown) {
                flashFill.setColor(0x38FFFFFF);
                canvas.drawCircle(cx, cy, radius, flashFill);
            }

            // 3. Outer track + live circular charge progress ring (sweeps clockwise from 12 o'clock)
            // Always reflects the user's selected NOS Color (vivid 100% when active, refined 82% when ready)
            canvas.drawOval(ringRect, trackRing);
            if (charge > 0.005f) {
                int arcCol = lit
                        ? (accentColor | 0xFF000000)
                        : ((accentColor & 0x00FFFFFF) | 0xD2000000);
                chargeArc.setColor(arcCol);
                canvas.drawArc(ringRect, -90f, 360f * charge, false, chargeArc);
            }

            // 4. Centered angled N2O Bottle icon (pure vector, zero text)
            canvas.save();
            canvas.translate(cx, cy);
            if (lit && !empty) {
                canvas.scale(1.07f, 1.07f);
            }
            canvas.rotate(28f);

            canvas.save();
            canvas.translate(shDx, shDy);
            canvas.drawPath(bottlePath, iconShadow);
            canvas.restore();

            int icColor;
            if (empty) {
                icColor = 0x7AFFFFFF;
            } else if (lit) {
                icColor = accentColor | 0xFF000000;
            } else {
                icColor = 0xF5FFFFFF;
            }
            iconFill.setColor(icColor);
            canvas.drawPath(bottlePath, iconFill);
            canvas.restore();

            canvas.restore();
        }
    }

    private static final String SPEED_CUSTOM="hud_speed_custom_v1", NOS_CUSTOM="hud_nos_custom_v1";
    private int customSpeed=-1, customNos=-1;
    static boolean isCustom(boolean nos) {
        return sInst!=null && (nos?sInst.customNos:sInst.customSpeed)>=0;
    }
    private HudEditor editor;

    // Position is a fraction of available travel, not of the entire display.
    static int packPosition(float x,float y) {
        return (Math.round(Math.max(0,Math.min(1,x))*10000)<<16)
            | Math.round(Math.max(0,Math.min(1,y))*10000);
    }
    static int positionPixel(int packed,boolean vertical,int start,int end,int size) {
        int fraction=vertical ? (packed&65535) : (packed>>>16);
        return start+Math.round(Math.min(10000,fraction)*0.0001f*Math.max(0,end-start-size));
    }
    private void saveCustom(boolean nos,int value) {
        if (nos) customNos=value; else customSpeed=value;
        savePrefInt(nos?NOS_CUSTOM:SPEED_CUSTOM,value);
    }
    private boolean sharedCorner() {
        return customSpeed<0 && customNos<0 && speedoPos==nitroPos;
    }
    public static void editPosition(boolean nos) {
        NitroSpeedoHud h=sInst;
        if(h==null || h.ctx==null || h.wm==null || h.editor!=null) return;
        h.refreshDisplayMetrics();
        h.clearHeldButton();
        h.stopPolling();
        h.setViewVisible(h.speedoView,false);
        h.setViewVisible(h.nitroBarView,false);
        h.setViewVisible(h.nitroBtnView,false);
        try {
            HudEditor panel=h.new HudEditor(nos);
            h.editor=panel;
            WindowManager.LayoutParams lp=new WindowManager.LayoutParams(-1,-1,h.overlayWindowType(),
                WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN|WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE,
                PixelFormat.TRANSLUCENT);
            lp.gravity=Gravity.TOP|Gravity.LEFT;
            if(Build.VERSION.SDK_INT>=28) lp.layoutInDisplayCutoutMode=WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
            h.wm.addView(panel,lp);
            if(h.host!=null && h.host.l!=null && h.host.l.getVisibility()==View.VISIBLE) {
                panel.menu=h.host.l;
                panel.menu.setVisibility(View.INVISIBLE);
            }
        } catch(RuntimeException unavailable) {
            h.closeEditor(true);
            if(h.host!=null) h.host.w(D4TLocale.tr("Overlay unavailable"));
        }
    }

    private void closeEditor(boolean resume) {
        HudEditor old=editor;
        editor=null;
        if(old!=null && wm!=null) {
            if(old.menu!=null && old.menu.getVisibility()==View.INVISIBLE) old.menu.setVisibility(View.VISIBLE);
            try {wm.removeViewImmediate(old);} catch(RuntimeException ignored) {}
        }
        if(resume && !appHidden) {
            lastShowSpeedo=lastShowNitro=lastEmbedNos=false;
            applyOverlayStateNow();
            relayoutCorners();
        }
    }

    private final class HudEditor extends android.widget.FrameLayout {
        final boolean nos;
        final View preview;
        final android.widget.LinearLayout toolbar;
        final int widthPx,heightPx;
        final int[] origin=new int[2];
        int left,top,maxX,maxY,active=-1;
        float dx,dy,downX,downY;
        View menu;
        int dp(float n) {return Math.round(n*density);}

        HudEditor(boolean bar) {
            super(ctx);
            nos=bar;
            setBackgroundColor(0x66050B14);
            setClickable(true);
            int accent=NOS_COLOR_ARGB[nitroColorIdx];
            if(bar) {
                NitroBarView sample=new NitroBarView(ctx,accent);
                sample.updateTelemetry(.82f,.35f,true);
                preview=sample;
                widthPx=sample.getFixedWidth(); heightPx=sample.getFixedHeight();
            } else {
                SpeedoView sample=new SpeedoView(ctx,unitMph,SPEEDO_NUM_COLOR_ARGB[speedoNumColorIdx],
                        SPEEDO_UNIT_COLOR_ARGB[speedoUnitColorIdx],accent,false);
                sample.setSpeed(128); sample.setMaxSpeed(185);
                preview=sample;
                widthPx=sample.getFixedWidth(); heightPx=sample.getFixedHeight();
            }
            android.graphics.drawable.GradientDrawable frame=new android.graphics.drawable.GradientDrawable();
            frame.setColor(0x90102030);
            frame.setStroke(Math.max(2,dp(1.5f)),0xFF47E6DB);
            frame.setCornerRadius(dp(8));
            preview.setBackground(frame);
            preview.setImportantForAccessibility(View.IMPORTANT_FOR_ACCESSIBILITY_NO);
            addView(preview,new LayoutParams(widthPx,heightPx,Gravity.LEFT|Gravity.TOP));
            toolbar=new android.widget.LinearLayout(ctx);
            toolbar.setOrientation(android.widget.LinearLayout.VERTICAL);
            toolbar.setPadding(dp(8),dp(4),dp(8),dp(6));
            android.graphics.drawable.GradientDrawable bg=new android.graphics.drawable.GradientDrawable();
            bg.setColor(0xF0152335);
            bg.setCornerRadius(dp(14));
            toolbar.setBackground(bg);
            toolbar.setClickable(true);
            android.widget.TextView info=new android.widget.TextView(ctx);
            info.setGravity(Gravity.CENTER);
            info.setTextColor(0xFFE8F6FF);
            info.setTextSize(13);
            info.setMaxLines(2);
            info.setText((bar?"NOS":D4TLocale.tr("Speedometer"))+"  ·  "+D4TLocale.tr("Drag to position. Tap Save to apply."));
            toolbar.addView(info);
            android.widget.LinearLayout buttons=new android.widget.LinearLayout(ctx);
            toolbar.addView(buttons);
            action(buttons,"Cancel",v->closeEditor(true),false);
            action(buttons,"Reset",v->commit(-1),false);
            action(buttons,"Save",v->commit(packPosition((preview.getX()-left)/Math.max(1,maxX-left),
                    (preview.getY()-top)/Math.max(1,maxY-top))),true);
            addView(toolbar,new LayoutParams(-2,-2,Gravity.LEFT|Gravity.TOP));
        }
        void action(android.widget.LinearLayout parent,String label,OnClickListener click,boolean primary) {
            android.widget.TextView btn=new android.widget.TextView(ctx);
            btn.setGravity(Gravity.CENTER);
            btn.setTextColor(primary?0xFF082231:0xFFF1F8FF);
            btn.setTextSize(14);
            btn.setText(D4TLocale.tr(label));
            btn.setPadding(dp(6),0,dp(6),0);
            android.graphics.drawable.GradientDrawable shape=new android.graphics.drawable.GradientDrawable();
            shape.setColor(primary?0xFF47E6DB:0xFF2A4059);
            shape.setCornerRadius(dp(10));
            btn.setBackground(shape);
            btn.setOnClickListener(click);
            android.widget.LinearLayout.LayoutParams lp=new android.widget.LinearLayout.LayoutParams(0,dp(48),1f);
            lp.setMargins(dp(3),dp(3),dp(3),0);
            parent.addView(btn,lp);
        }
        void commit(int packed) {
            if(editor!=this) return;
            saveCustom(nos,packed);
            closeEditor(true);
        }
        @Override protected void onMeasure(int w,int h) {
            super.onMeasure(w,h);
            int span=Math.min(dp(396),getMeasuredWidth()-vpSafeLeft-vpSafeRight-dp(16));
            toolbar.measure(MeasureSpec.makeMeasureSpec(Math.max(1,span),MeasureSpec.EXACTLY),
                MeasureSpec.makeMeasureSpec(getMeasuredHeight(),MeasureSpec.AT_MOST));
        }
        @Override protected void onLayout(boolean changed,int l,int t,int r,int b) {
            super.onLayout(changed,l,t,r,b);
            if(!changed) return;
            getLocationOnScreen(origin);
            left=Math.max(0,vpSafeLeft-origin[0]);
            top=Math.max(0,vpSafeTop-origin[1]);
            maxX=Math.max(left,Math.min(r-l,screenW-vpSafeRight-origin[0])-widthPx);
            maxY=Math.max(top,Math.min(b-t,screenH-vpSafeBottom-origin[1])-heightPx);
            WindowManager.LayoutParams start=new WindowManager.LayoutParams();
            computeCornerLayout(start,nos?nitroPos:speedoPos,widthPx,heightPx,nos);
            int x=(start.gravity&Gravity.HORIZONTAL_GRAVITY_MASK)==Gravity.RIGHT ? screenW-start.x-widthPx : start.x;
            int y=(start.gravity&Gravity.VERTICAL_GRAVITY_MASK)==Gravity.BOTTOM ? screenH-start.y-heightPx : start.y;
            place(x-origin[0],y-origin[1]);
            controls();
        }
        void place(float x,float y) {
            preview.setX(Math.max(left,Math.min(maxX,x)));
            preview.setY(Math.max(top,Math.min(maxY,y)));
        }
        void controls() {
            toolbar.setX(Math.max(left,(getWidth()-toolbar.getMeasuredWidth())*.5f));
            int margin=dp(12);
            toolbar.setY(preview.getY()+heightPx*.5f<getHeight()*.5f ?
                Math.max(top,maxY+heightPx-toolbar.getMeasuredHeight()-margin) : top+margin);
            toolbar.setVisibility(VISIBLE);
        }
        @Override public boolean onTouchEvent(MotionEvent ev) {
            int action=ev.getActionMasked();
            if(action==MotionEvent.ACTION_DOWN) {
                active=ev.getPointerId(0);
                downX=preview.getX(); downY=preview.getY();
                dx=ev.getX()-downX; dy=ev.getY()-downY;

                if(dx<-dp(12) || dx>widthPx+dp(12) || dy<-dp(18) || dy>heightPx+dp(18)) {
                    dx=widthPx*.5f; dy=heightPx*.5f;
                }
                toolbar.setVisibility(INVISIBLE);
            }
            int i=ev.findPointerIndex(active);
            if(action==MotionEvent.ACTION_CANCEL) {
                if(active>=0) place(downX,downY);
                active=-1; controls();
            } else if(i>=0 && (action==MotionEvent.ACTION_MOVE || action==MotionEvent.ACTION_DOWN ||
                    action==MotionEvent.ACTION_UP || (action==MotionEvent.ACTION_POINTER_UP && ev.getActionIndex()==i))) {
                place(ev.getX(i)-dx,ev.getY(i)-dy);
                if(action==MotionEvent.ACTION_UP || action==MotionEvent.ACTION_POINTER_UP) {
                    active=-1; controls();
                }
            }
            return true;
        }
    }

}
