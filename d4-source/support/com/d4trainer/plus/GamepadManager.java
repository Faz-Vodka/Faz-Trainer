package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.os.Binder;
import android.os.Handler;
import android.os.Looper;
import android.os.Message;
import android.os.Parcel;
import android.os.RemoteException;
import android.view.InputDevice;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.ScrollView;
import android.widget.SeekBar;
import android.widget.TextView;
import com.d4trainer.overlay.TrainerOverlayService;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;

/**
 * Event-driven Gamepad Support & "Gamepad Trigger Set" manager in :trainer process.
 * Receives ultra-low-latency oneway Binder callbacks from libd4ext.so's native AInputQueue
 * hook in :game (0% idle CPU, works with Xbox/PlayStation/Switch/Backbone/GameSir/HID pads).
 */
public final class GamepadManager {
    // Button bitmasks (must match libd4ext.cpp identically)
    public static final int GP_A          = 1 << 0;
    public static final int GP_B          = 1 << 1;
    public static final int GP_X          = 1 << 2;
    public static final int GP_Y          = 1 << 3;
    public static final int GP_LB         = 1 << 4;
    public static final int GP_RB         = 1 << 5;
    public static final int GP_LT         = 1 << 6;
    public static final int GP_RT         = 1 << 7;
    public static final int GP_L3         = 1 << 8;
    public static final int GP_R3         = 1 << 9;
    public static final int GP_START      = 1 << 10;
    public static final int GP_SELECT     = 1 << 11;
    public static final int GP_DPAD_UP    = 1 << 12;
    public static final int GP_DPAD_DOWN  = 1 << 13;
    public static final int GP_DPAD_LEFT  = 1 << 14;
    public static final int GP_DPAD_RIGHT = 1 << 15;

    // Event codes (must match libd4ext.cpp identically)
    private static final int EV_TOGGLE_MENU   = 1;
    private static final int EV_NAV_UP        = 2;
    private static final int EV_NAV_DOWN      = 3;
    private static final int EV_NAV_LEFT      = 4;
    private static final int EV_NAV_RIGHT     = 5;
    private static final int EV_NAV_SELECT    = 6;
    private static final int EV_NAV_BACK      = 7;
    private static final int EV_NAV_TAB_PREV  = 8;
    private static final int EV_NAV_TAB_NEXT  = 9;
    private static final int EV_NAV_PAGE_UP   = 10;
    private static final int EV_NAV_PAGE_DOWN = 11;
    private static final int EV_NAV_FAV       = 12;
    private static final int EV_NAV_PEEK      = 13;
    private static final int EV_EXIT_MODE     = 14;
    private static final int EV_TRIGGER_SLOT  = 100;

    public static final int SLOT_COUNT = 8;

    // SharedPreferences keys inside d4t_settings_v1 (host.c.a)
    private static final String PREF_ENABLED      = "gp_enabled";
    private static final String PREF_OPEN_COMBO   = "gp_open_combo";
    private static final String PREF_BLOCK_GAME   = "gp_block_game";
    private static final String PREF_STICK_NAV    = "gp_stick_nav";
    private static final String PREF_ANALOG_MODES = "gp_analog_modes";
    private static final String PREF_SLOT_IN      = "gp_slot_in_";
    private static final String PREF_SLOT_FN      = "gp_slot_fn_";
    private static final String PREF_SLOTS_MIG_V  = "gp_slots_mig_v";
    private static final int    SLOTS_MIG_TARGET  = 1;
    private static final int    GP_DPAD_ANY       = GP_DPAD_UP | GP_DPAD_DOWN | GP_DPAD_LEFT | GP_DPAD_RIGHT;

    // Menu Open / Close trigger presets
    public static final String[] OPEN_COMBO_LABELS = {
        "RB + D-Pad Right",
        "LB + RB",
        "LB + D-Pad Left",
        "LB + D-Pad Right",
        "RB + D-Pad Left",
        "L3 + R3",
        "LT + RT",
        "LB + X",
        "RB + X",
        "LB + Y",
        "RB + Y",
        "Select + D-Pad Up",
        "Select + D-Pad Down",
        "Select + A",
        "Select + B",
        "LB + Select",
        "RB + Select",
        "Disabled"
    };

    public static final int[] OPEN_COMBO_MASKS = {
        GP_RB | GP_DPAD_RIGHT,
        GP_LB | GP_RB,
        GP_LB | GP_DPAD_LEFT,
        GP_LB | GP_DPAD_RIGHT,
        GP_RB | GP_DPAD_LEFT,
        GP_L3 | GP_R3,
        GP_LT | GP_RT,
        GP_LB | GP_X,
        GP_RB | GP_X,
        GP_LB | GP_Y,
        GP_RB | GP_Y,
        GP_SELECT | GP_DPAD_UP,
        GP_SELECT | GP_DPAD_DOWN,
        GP_SELECT | GP_A,
        GP_SELECT | GP_B,
        GP_LB | GP_SELECT,
        GP_RB | GP_SELECT,
        0
    };

    // Quick Function Trigger input presets (index 0 = Disabled)
    public static final String[] SLOT_COMBO_LABELS = {
        "Disabled",
        "LB + D-Pad Up",
        "LB + D-Pad Down",
        "LB + D-Pad Left",
        "LB + D-Pad Right",
        "RB + D-Pad Up",
        "RB + D-Pad Down",
        "RB + D-Pad Left",
        "RB + D-Pad Right",
        "LB + A",
        "LB + B",
        "LB + X",
        "LB + Y",
        "RB + A",
        "RB + B",
        "RB + X",
        "RB + Y",
        "LT + D-Pad Up",
        "LT + D-Pad Down",
        "RT + D-Pad Up",
        "RT + D-Pad Down",
        "L3 + R3",
        "LT + RT",
        "Select + X",
        "Select + Y"
    };

    public static final int[] SLOT_COMBO_MASKS = {
        0,
        GP_LB | GP_DPAD_UP,
        GP_LB | GP_DPAD_DOWN,
        GP_LB | GP_DPAD_LEFT,
        GP_LB | GP_DPAD_RIGHT,
        GP_RB | GP_DPAD_UP,
        GP_RB | GP_DPAD_DOWN,
        GP_RB | GP_DPAD_LEFT,
        GP_RB | GP_DPAD_RIGHT,
        GP_LB | GP_A,
        GP_LB | GP_B,
        GP_LB | GP_X,
        GP_LB | GP_Y,
        GP_RB | GP_A,
        GP_RB | GP_B,
        GP_RB | GP_X,
        GP_RB | GP_Y,
        GP_LT | GP_DPAD_UP,
        GP_LT | GP_DPAD_DOWN,
        GP_RT | GP_DPAD_UP,
        GP_RT | GP_DPAD_DOWN,
        GP_L3 | GP_R3,
        GP_LT | GP_RT,
        GP_SELECT | GP_X,
        GP_SELECT | GP_Y
    };

    // 33 real, verified Trainer functions bindable to Gamepad Trigger Slots
    public static final String[] TRIGGER_FN_LABELS = {
        "God Mode",
        "Heal & Full Armor",
        "Never Wanted",
        "Super Jump",
        "Super Run",
        "Player Invisibility",
        "No Ragdoll",
        "Repair & Wash Vehicle",
        "Vehicle God Mode",
        "Max Upgrade Vehicle",
        "Flip Upright",
        "Horn Boost",
        "Vehicle Super Jump",
        "Rainbow Vehicle",
        "Visual Doors & Parts Panel",
        "Open All Doors",
        "Close All Doors",
        "Vehicle Fly (Touch Controls)",
        "Teleport to Waypoint",
        "Teleport Forward",
        "Teleport to Closest Vehicle",
        "Give All Weapons",
        "Max Ammo",
        "Explosive Ammo",
        "Infinite Clip",
        "FreeCam (Touch Controls)",
        "No-Clip Air Walk (Touch Controls)",
        "Gravity Gun (Touch HUD)",
        "Forge Gun (Touch HUD)",
        "Instant Nitro Boost",
        "Make Vehicle Saveable (Garage)",
        "Kill Nearby Enemies",
        "Explode Nearby Vehicles",
        "Clear Traffic & Peds",
        "EMP Blackout Mode",
        "Nitro / NOS",
        "Infinite Rocket Boost",
        "Spooner Mode (FreeCam)",
        "Superman Flight Mode",
        "Speedometer",
        "Drive On Water",
        "Slidy Tyres",
        "Drift / Low Grip Mode"
    };

    public static final String[] TRIGGER_FN_IDS = {
        "pl_god",
        "pl_replenish",
        "pl_never_wanted",
        "pl_superjump",
        "pl_superrun",
        "pl_invis",
        "pl_noragdoll",
        "veh_fix_wash",
        "veh_god",
        "ext_lsc_max",
        "ext_veh_flip_act",
        "veh_horn_boost",
        "veh_jump",
        "veh_rainbow",
        "ext_vd_visual",
        "ext_vd_open_all",
        "ext_vd_close_all",
        "ext_veh_fly_t",
        "tp_waypoint",
        "tp_forward",
        "veh_tp_closest",
        "wpn_give_all",
        "wpn_max_ammo",
        "wpn_exp_ammo",
        "wpn_inf_clip",
        "ext_freecam_t",
        "ext_noclip_t",
        "ext_wpn_grav",
        "ext_wpn_forge",
        "ext_veh_nitro",
        "ext_veh_saveable",
        "ext_wld_killen",
        "ext_wld_expveh",
        "ext_wld_clear",
        "ext_wld_emp",
        "ext_nos_toggle",
        "ext_veh_inf_rkt",
        "ext_spn_touch",
        "ext_pl_sman_t",
        "veh_speedo_on",
        "veh_water",
        "veh_slidy",
        "ext_veh_drift"
    };

    // All 8 quick trigger slots default to Disabled (0) so vanilla GTA V controller combos
    // (especially L1/LB + D-Pad Weapon Wheel switching) are never hijacked out of the box.
    // Every slot keeps a curated default function ready to use as soon as the user picks an input.
    private static final int[] DEFAULT_SLOT_IN = { 0, 0, 0, 0, 0, 0, 0, 0 };
    private static final int[] DEFAULT_SLOT_FN = { 7, 1, 0, 18, 14, 25, 26, 28 };

    private static final int MSG_GP_EVENT = 1;
    private static final Handler MAIN = new Handler(Looper.getMainLooper()) {
        @Override
        public void handleMessage(Message msg) {
            if (msg != null && msg.what == MSG_GP_EVENT) {
                handleEventOnMain(msg.arg1, msg.arg2);
            }
        }
    };
    private static volatile c.v sHost;
    private static volatile boolean sLastPushedMenuOpen = false;
    private static volatile boolean sMenuStateInitialized = false;
    private static volatile boolean sSlotsMigrated = false;

    // Lock-free cached hot-path preferences (-1 = uninitialized; 0 allocs & 0 SharedPreferences locks on 120Hz events)
    private static volatile int sCachedEnabled = -1;
    private static volatile int sCachedOpenComboIdx = -1;
    private static volatile int sCachedStickNav = -1;

    // Lightweight 2D Spatial Gamepad Navigator for custom panels (VehicleDoorsOverlay,
    // Add-On Cars/Weapons, Bodyguard Panel, Color Studio & modal sheets — 0 idle CPU)
    private static final ArrayList<View> sNavViews = new ArrayList<>(32);
    private static final int[] sTmpLocA = new int[2];
    private static final int[] sTmpLocB = new int[2];
    private static final Rect sTmpRect = new Rect();
    private static WeakReference<View> sFocusedViewRef;
    private static WeakReference<View> sLastPanelRootRef;
    private static Drawable sSavedPrevFg;
    private static GradientDrawable sFocusRing;
    private static int sFocusFallbackIdx = 0;

    // Focusable overlay window (:trainer) gamepad state (used ONLY while host.k has Android input focus)
    private static int sOverlayKeyBits = 0;
    private static int sOverlayHatBits = 0;
    private static int sOverlayTrigBits = 0;
    private static int sOverlayPrevBits = 0;
    private static int sOverlayStickDir = 0;
    private static int sOverlayRepeatDir = 0;
    private static boolean sOverlayOpenFired = false;
    private static final Runnable sOverlayRepeatTask = new Runnable() {
        @Override
        public void run() {
            int dir = sOverlayRepeatDir;
            c.v h = sHost;
            if (dir == 0 || h == null || !h.u || h.v) {
                sOverlayRepeatDir = 0;
                return;
            }
            handleEventOnMain(dir, 1);
            MAIN.postDelayed(this, 85L);
        }
    };

    // Singleton Binder exposed to :game process for oneway gamepad events (uses pooled Message -> 0 allocs)
    private static final Binder sCallbackBinder = new Binder() {
        @Override
        protected boolean onTransact(int code, Parcel data, Parcel reply, int flags) throws RemoteException {
            if (code == D4ExtBridge.GP_CB_TX_EVENT) {
                data.enforceInterface(D4ExtBridge.GP_CB_IFACE);
                int eventType = data.readInt();
                int arg = data.readInt();
                MAIN.obtainMessage(MSG_GP_EVENT, eventType, arg).sendToTarget();
                return true;
            }
            return super.onTransact(code, data, reply, flags);
        }
    };

    private GamepadManager() {}

    private static SharedPreferences prefs(c.v host) {
        return (host != null && host.c != null) ? host.c.a : null;
    }

    /**
     * One-time migration clearing legacy default LB (L1) + D-Pad trigger slots that were
     * persisted by older builds (e.g. after pressing Reset Defaults), which conflicted with
     * GTA V's native L1 + D-Pad Weapon Wheel weapon switching. Zero overhead after first check.
     */
    private static void ensureSlotsMigrated(SharedPreferences p) {
        if (sSlotsMigrated || p == null) return;
        sSlotsMigrated = true;
        if (p.getInt(PREF_SLOTS_MIG_V, 0) >= SLOTS_MIG_TARGET) return;
        SharedPreferences.Editor ed = p.edit();
        boolean allLegacySix =
                p.getInt(PREF_SLOT_IN + 0, -1) == 1 &&
                p.getInt(PREF_SLOT_IN + 1, -1) == 2 &&
                p.getInt(PREF_SLOT_IN + 2, -1) == 3 &&
                p.getInt(PREF_SLOT_IN + 3, -1) == 4 &&
                p.getInt(PREF_SLOT_IN + 4, -1) == 5 &&
                p.getInt(PREF_SLOT_IN + 5, -1) == 6;
        if (allLegacySix) {
            for (int i = 0; i < 6; i++) {
                ed.putInt(PREF_SLOT_IN + i, 0);
            }
        } else {
            for (int i = 0; i < 4; i++) {
                if (p.contains(PREF_SLOT_IN + i) && p.getInt(PREF_SLOT_IN + i, 0) == (i + 1)) {
                    ed.putInt(PREF_SLOT_IN + i, 0);
                }
            }
        }
        ed.putInt(PREF_SLOTS_MIG_V, SLOTS_MIG_TARGET);
        ed.apply();
    }

    public static boolean isEnabled(c.v host) {
        int cached = sCachedEnabled;
        if (cached >= 0) return cached != 0;
        SharedPreferences p = prefs(host);
        if (p == null) return true;
        boolean v = p.getBoolean(PREF_ENABLED, true);
        sCachedEnabled = v ? 1 : 0;
        return v;
    }

    public static void setEnabled(c.v host, boolean v) {
        sCachedEnabled = v ? 1 : 0;
        SharedPreferences p = prefs(host);
        if (p != null) p.edit().putBoolean(PREF_ENABLED, v).apply();
        pushConfig(host);
    }

    public static int getOpenComboIndex(c.v host) {
        int cached = sCachedOpenComboIdx;
        if (cached >= 0) return cached;
        SharedPreferences p = prefs(host);
        if (p == null) return 0;
        int idx = clamp(p.getInt(PREF_OPEN_COMBO, 0), 0, OPEN_COMBO_MASKS.length - 1);
        sCachedOpenComboIdx = idx;
        return idx;
    }

    public static void setOpenComboIndex(c.v host, int idx) {
        idx = clamp(idx, 0, OPEN_COMBO_MASKS.length - 1);
        sCachedOpenComboIdx = idx;
        SharedPreferences p = prefs(host);
        if (p != null) p.edit().putInt(PREF_OPEN_COMBO, idx).apply();
        pushConfig(host);
    }

    public static boolean isBlockGameInMenu(c.v host) {
        SharedPreferences p = prefs(host);
        return p == null || p.getBoolean(PREF_BLOCK_GAME, true);
    }

    public static void setBlockGameInMenu(c.v host, boolean v) {
        SharedPreferences p = prefs(host);
        if (p != null) p.edit().putBoolean(PREF_BLOCK_GAME, v).apply();
        pushConfig(host);
    }

    public static boolean isStickNavEnabled(c.v host) {
        int cached = sCachedStickNav;
        if (cached >= 0) return cached != 0;
        SharedPreferences p = prefs(host);
        if (p == null) return true;
        boolean v = p.getBoolean(PREF_STICK_NAV, true);
        sCachedStickNav = v ? 1 : 0;
        return v;
    }

    public static void setStickNavEnabled(c.v host, boolean v) {
        sCachedStickNav = v ? 1 : 0;
        SharedPreferences p = prefs(host);
        if (p != null) p.edit().putBoolean(PREF_STICK_NAV, v).apply();
        pushConfig(host);
    }

    public static boolean isAnalogModesEnabled(c.v host) {
        SharedPreferences p = prefs(host);
        return p == null || p.getBoolean(PREF_ANALOG_MODES, true);
    }

    public static void setAnalogModesEnabled(c.v host, boolean v) {
        SharedPreferences p = prefs(host);
        if (p != null) p.edit().putBoolean(PREF_ANALOG_MODES, v).apply();
        pushConfig(host);
    }

    public static int getSlotInputIndex(c.v host, int slot) {
        if (slot < 0 || slot >= SLOT_COUNT) return 0;
        SharedPreferences p = prefs(host);
        ensureSlotsMigrated(p);
        int def = DEFAULT_SLOT_IN[slot];
        int idx = p != null ? p.getInt(PREF_SLOT_IN + slot, def) : def;
        return clamp(idx, 0, SLOT_COMBO_MASKS.length - 1);
    }

    public static void setSlotInputIndex(c.v host, int slot, int idx) {
        if (slot < 0 || slot >= SLOT_COUNT) return;
        idx = clamp(idx, 0, SLOT_COMBO_MASKS.length - 1);
        SharedPreferences p = prefs(host);
        ensureSlotsMigrated(p);
        if (p != null) p.edit().putInt(PREF_SLOT_IN + slot, idx).apply();
        int mask = SLOT_COMBO_MASKS[idx];
        int openMask = OPEN_COMBO_MASKS[getOpenComboIndex(host)];
        if (mask != 0 && mask == openMask && host != null) {
            host.w(D4TLocale.tr("Same input as Open/Close Menu trigger"));
        } else if ((mask & GP_LB) != 0 && (mask & GP_DPAD_ANY) != 0 && host != null) {
            host.w(D4TLocale.tr("Note: LB + D-Pad conflicts with GTA V Weapon Wheel"));
        }
        pushConfig(host);
    }

    public static int getSlotFnIndex(c.v host, int slot) {
        if (slot < 0 || slot >= SLOT_COUNT) return 0;
        SharedPreferences p = prefs(host);
        int def = DEFAULT_SLOT_FN[slot];
        int idx = p != null ? p.getInt(PREF_SLOT_FN + slot, def) : def;
        return clamp(idx, 0, TRIGGER_FN_IDS.length - 1);
    }

    public static void setSlotFnIndex(c.v host, int slot, int idx) {
        if (slot < 0 || slot >= SLOT_COUNT) return;
        idx = clamp(idx, 0, TRIGGER_FN_IDS.length - 1);
        SharedPreferences p = prefs(host);
        if (p != null) p.edit().putInt(PREF_SLOT_FN + slot, idx).apply();
    }

    public static void resetDefaults(c.v host) {
        sCachedEnabled = 1;
        sCachedOpenComboIdx = 0;
        sCachedStickNav = 1;
        SharedPreferences p = prefs(host);
        if (p != null) {
            SharedPreferences.Editor ed = p.edit();
            ed.putBoolean(PREF_ENABLED, true);
            ed.putInt(PREF_OPEN_COMBO, 0);
            ed.putBoolean(PREF_BLOCK_GAME, true);
            ed.putBoolean(PREF_STICK_NAV, true);
            ed.putBoolean(PREF_ANALOG_MODES, true);
            for (int i = 0; i < SLOT_COUNT; i++) {
                ed.putInt(PREF_SLOT_IN + i, DEFAULT_SLOT_IN[i]);
                ed.putInt(PREF_SLOT_FN + i, DEFAULT_SLOT_FN[i]);
            }
            ed.putInt(PREF_SLOTS_MIG_V, SLOTS_MIG_TARGET);
            sSlotsMigrated = true;
            ed.apply();
        }
        // Sync live menu item UI states if registered
        if (host != null && host.e != null) {
            syncToggleItem(host, "ext_gp_enable", true);
            syncOptionItem(host, "ext_gp_open_combo", 0);
            syncToggleItem(host, "ext_gp_block", true);
            syncToggleItem(host, "ext_gp_stick", true);
            syncToggleItem(host, "ext_gp_analog", true);
            for (int i = 0; i < SLOT_COUNT; i++) {
                syncOptionItem(host, "ext_gp_s_in_" + i, DEFAULT_SLOT_IN[i]);
                syncOptionItem(host, "ext_gp_s_fn_" + i, DEFAULT_SLOT_FN[i]);
            }
            if (host.o != null) host.o.invalidate();
        }
        pushConfig(host);
    }

    private static void syncToggleItem(c.v host, String id, boolean val) {
        e.d item = host.e.b.get(id);
        if (item != null) item.b(val, false);
    }

    private static void syncOptionItem(c.v host, String id, int idx) {
        e.d item = host.e.b.get(id);
        if (item != null) item.d(idx, false);
    }

    /**
     * Called from TrainerOverlayService on REGISTER_GAME_SESSION.
     * Registers our Binder callback with :game and pushes persisted Gamepad Trigger Set config.
     */
    public static void onSessionConnected(c.v host) {
        if (host == null) return;
        sHost = host;
        if (GameVersionDetector.refreshFromStateFile(host.a)) {
            D4TMenuRegistrar.onDataVersionChanged(host);
        }
        D4ExtClient.attach(host.d);
        D4ExtClient.registerGamepadCallback(sCallbackBinder);
        pushConfig(host);
        D4TMenuRegistrar.syncSpawnSettingsToNative(host);
        sMenuStateInitialized = false;
        syncMenuState(host);
    }

    public static void onSessionEnded() {
        onOverlayDetached();
        clearPanelFocus();
        sMenuStateInitialized = false;
        sLastPushedMenuOpen = false;
    }

    public static void onTrainerDestroy() {
        onSessionEnded();
        MAIN.removeMessages(MSG_GP_EVENT);
        sCachedEnabled = -1;
        sCachedOpenComboIdx = -1;
        sCachedStickNav = -1;
        sHost = null;
        sLastPanelRootRef = null;
    }

    public static void onOverlayDetached() {
        sOverlayRepeatDir = 0;
        MAIN.removeCallbacks(sOverlayRepeatTask);
        sOverlayKeyBits = 0;
        sOverlayHatBits = 0;
        sOverlayTrigBits = 0;
        sOverlayPrevBits = 0;
        sOverlayStickDir = 0;
        sOverlayOpenFired = false;
    }

    private static void setOverlayRepeatDir(int dir) {
        if (sOverlayRepeatDir == dir) return;
        sOverlayRepeatDir = dir;
        MAIN.removeCallbacks(sOverlayRepeatTask);
        if (dir != 0) {
            MAIN.postDelayed(sOverlayRepeatTask, 310L);
        }
    }

    private static int keyCodeToBit(int kc) {
        switch (kc) {
            case KeyEvent.KEYCODE_BUTTON_A:      return GP_A;
            case KeyEvent.KEYCODE_BUTTON_B:      return GP_B;
            case KeyEvent.KEYCODE_BUTTON_X:      return GP_X;
            case KeyEvent.KEYCODE_BUTTON_Y:      return GP_Y;
            case KeyEvent.KEYCODE_BUTTON_L1:     return GP_LB;
            case KeyEvent.KEYCODE_BUTTON_R1:     return GP_RB;
            case KeyEvent.KEYCODE_BUTTON_L2:     return GP_LT;
            case KeyEvent.KEYCODE_BUTTON_R2:     return GP_RT;
            case KeyEvent.KEYCODE_BUTTON_THUMBL: return GP_L3;
            case KeyEvent.KEYCODE_BUTTON_THUMBR: return GP_R3;
            case KeyEvent.KEYCODE_BUTTON_START:  return GP_START;
            case KeyEvent.KEYCODE_BUTTON_SELECT: return GP_SELECT;
            case KeyEvent.KEYCODE_DPAD_UP:       return GP_DPAD_UP;
            case KeyEvent.KEYCODE_DPAD_DOWN:     return GP_DPAD_DOWN;
            case KeyEvent.KEYCODE_DPAD_LEFT:     return GP_DPAD_LEFT;
            case KeyEvent.KEYCODE_DPAD_RIGHT:    return GP_DPAD_RIGHT;
            default: return 0;
        }
    }

    private static boolean isGamepadKeyEvent(KeyEvent ev, int kc) {
        if (kc >= KeyEvent.KEYCODE_BUTTON_A && kc <= KeyEvent.KEYCODE_BUTTON_MODE) return true;
        int src = ev.getSource();
        if ((src & InputDevice.SOURCE_GAMEPAD) == InputDevice.SOURCE_GAMEPAD) return true;
        if ((src & InputDevice.SOURCE_JOYSTICK) == InputDevice.SOURCE_JOYSTICK) return true;
        if ((src & InputDevice.SOURCE_DPAD) == InputDevice.SOURCE_DPAD) return true;
        return false;
    }

    private static void processOverlayGamepadBits(c.v host, int cur, boolean isRepeat) {
        int prev = sOverlayPrevBits;
        int rising = cur & ~prev;
        sOverlayPrevBits = cur;

        int openMask = OPEN_COMBO_MASKS[getOpenComboIndex(host)];
        if (openMask != 0 && (cur & openMask) == openMask) {
            if (!sOverlayOpenFired) {
                sOverlayOpenFired = true;
                setOverlayRepeatDir(0);
                handleEventOnMain(EV_TOGGLE_MENU, 0);
            }
            return;
        } else {
            sOverlayOpenFired = false;
        }

        int heldDir = 0;
        if ((cur & GP_DPAD_UP) != 0)         heldDir = EV_NAV_UP;
        else if ((cur & GP_DPAD_DOWN) != 0)  heldDir = EV_NAV_DOWN;
        else if ((cur & GP_DPAD_LEFT) != 0)  heldDir = EV_NAV_LEFT;
        else if ((cur & GP_DPAD_RIGHT) != 0) heldDir = EV_NAV_RIGHT;
        else if (sOverlayStickDir != 0)      heldDir = sOverlayStickDir;
        setOverlayRepeatDir(heldDir);

        if (!isRepeat && rising != 0) {
            if ((rising & GP_DPAD_UP) != 0)    handleEventOnMain(EV_NAV_UP, 0);
            if ((rising & GP_DPAD_DOWN) != 0)  handleEventOnMain(EV_NAV_DOWN, 0);
            if ((rising & GP_DPAD_LEFT) != 0)  handleEventOnMain(EV_NAV_LEFT, 0);
            if ((rising & GP_DPAD_RIGHT) != 0) handleEventOnMain(EV_NAV_RIGHT, 0);
            if ((rising & GP_A) != 0)          handleEventOnMain(EV_NAV_SELECT, 0);
            if ((rising & GP_B) != 0)          handleEventOnMain(EV_NAV_BACK, 0);
            if ((rising & GP_X) != 0)          handleEventOnMain(EV_NAV_FAV, 0);
            if ((rising & GP_Y) != 0)          handleEventOnMain(EV_NAV_PEEK, 0);
            if ((rising & GP_LB) != 0)         handleEventOnMain(EV_NAV_TAB_PREV, 0);
            if ((rising & GP_RB) != 0)         handleEventOnMain(EV_NAV_TAB_NEXT, 0);
            if ((rising & GP_LT) != 0)         handleEventOnMain(EV_NAV_PAGE_UP, 0);
            if ((rising & GP_RT) != 0)         handleEventOnMain(EV_NAV_PAGE_DOWN, 0);
        }
    }

    /**
     * Handles hardware gamepad KeyEvents when :trainer overlay window holds focus
     * (Numeric/Text Input modals, Manage Car/Weapon List, Bodyguard inputs, Global Search).
     */
    public static boolean onOverlayKeyEvent(c.v host, KeyEvent ev) {
        if (host == null || ev == null || !host.u || !isEnabled(host)) return false;
        sHost = host;
        int kc = ev.getKeyCode();
        int bit = keyCodeToBit(kc);
        if (bit == 0) {
            if (kc == KeyEvent.KEYCODE_DPAD_CENTER && isGamepadKeyEvent(ev, kc)) {
                bit = GP_A;
            } else {
                return false;
            }
        } else if (!isGamepadKeyEvent(ev, kc)) {
            return false;
        }
        int act = ev.getAction();
        boolean isDown = (act == KeyEvent.ACTION_DOWN);
        if (isDown) {
            sOverlayKeyBits |= bit;
        } else if (act == KeyEvent.ACTION_UP) {
            sOverlayKeyBits &= ~bit;
        } else {
            return false;
        }
        int combined = sOverlayKeyBits | sOverlayHatBits | sOverlayTrigBits;
        processOverlayGamepadBits(host, combined, isDown && ev.getRepeatCount() > 0);
        return true;
    }

    /**
     * Handles hardware joystick/hat/trigger MotionEvents when :trainer overlay window holds focus.
     */
    public static boolean onOverlayMotionEvent(c.v host, MotionEvent ev) {
        if (host == null || ev == null || !host.u || !isEnabled(host)) return false;
        if ((ev.getSource() & InputDevice.SOURCE_CLASS_JOYSTICK) == 0) return false;
        sHost = host;

        int hat = 0;
        float hatX = ev.getAxisValue(MotionEvent.AXIS_HAT_X);
        float hatY = ev.getAxisValue(MotionEvent.AXIS_HAT_Y);
        if (hatX < -0.5f) hat |= GP_DPAD_LEFT;
        else if (hatX > 0.5f) hat |= GP_DPAD_RIGHT;
        if (hatY < -0.5f) hat |= GP_DPAD_UP;
        else if (hatY > 0.5f) hat |= GP_DPAD_DOWN;
        sOverlayHatBits = hat;

        int trig = 0;
        float lt = Math.max(ev.getAxisValue(MotionEvent.AXIS_LTRIGGER), ev.getAxisValue(MotionEvent.AXIS_BRAKE));
        float rt = Math.max(ev.getAxisValue(MotionEvent.AXIS_RTRIGGER), ev.getAxisValue(MotionEvent.AXIS_GAS));
        if (lt > 0.45f) trig |= GP_LT;
        if (rt > 0.45f) trig |= GP_RT;
        sOverlayTrigBits = trig;

        if (isStickNavEnabled(host)) {
            float lx = ev.getAxisValue(MotionEvent.AXIS_X);
            float ly = ev.getAxisValue(MotionEvent.AXIS_Y);
            float ax = Math.abs(lx);
            float ay = Math.abs(ly);
            int newDir = sOverlayStickDir;
            if (ax < 0.30f && ay < 0.30f) {
                newDir = 0;
            } else if (ay >= ax && ay > 0.58f) {
                newDir = (ly < 0.0f) ? EV_NAV_UP : EV_NAV_DOWN;
            } else if (ax > ay && ax > 0.58f) {
                newDir = (lx < 0.0f) ? EV_NAV_LEFT : EV_NAV_RIGHT;
            }
            if (newDir != sOverlayStickDir) {
                sOverlayStickDir = newDir;
                if (newDir != 0) {
                    handleEventOnMain(newDir, 0);
                }
            }
        } else {
            sOverlayStickDir = 0;
        }

        int combined = sOverlayKeyBits | sOverlayHatBits | sOverlayTrigBits;
        processOverlayGamepadBits(host, combined, false);
        return true;
    }

    public static void pushConfig(c.v host) {
        if (host == null) host = sHost;
        if (host == null) return;
        int[] cfg = new int[5 + SLOT_COUNT];
        cfg[0] = isEnabled(host) ? 1 : 0;
        cfg[1] = OPEN_COMBO_MASKS[getOpenComboIndex(host)];
        cfg[2] = isBlockGameInMenu(host) ? 1 : 0;
        cfg[3] = isStickNavEnabled(host) ? 1 : 0;
        cfg[4] = isAnalogModesEnabled(host) ? 1 : 0;
        for (int i = 0; i < SLOT_COUNT; i++) {
            cfg[5 + i] = SLOT_COMBO_MASKS[getSlotInputIndex(host, i)];
        }
        D4ExtClient.pushGamepadConfig(cfg);
    }

    /**
     * Keeps native libd4ext.so synchronized with whether the Trainer overlay is currently
     * actively open and focused for gamepad navigation (open && !peekMode).
     */
    public static void syncMenuState(c.v host) {
        if (host != null) sHost = host;
        c.v h = (host != null) ? host : sHost;
        boolean active = (h != null && h.u && !h.v) || VehicleDoorsOverlay.isShowing();
        if (!active) clearPanelFocus();
        setMenuOpenDirect(active);
    }

    public static void setMenuOpenDirect(boolean open) {
        TouchControlHud.onMenuOpenChanged(open);
        if (sMenuStateInitialized && sLastPushedMenuOpen == open) return;
        sMenuStateInitialized = true;
        sLastPushedMenuOpen = open;
        D4ExtClient.pushMenuState(open);
    }

    private static void handleEventOnMain(int type, int arg) {
        c.v host = sHost;
        if (host == null) return;
        if (!isEnabled(host)) return;

        try {
            if (type == EV_TOGGLE_MENU) {
                handleToggleMenu(host);
                return;
            }
            if (type == EV_EXIT_MODE) {
                if (TouchControlHud.isShowing()) {
                    TouchControlHud.exitActiveMode();
                    host.w(D4TLocale.tr("Controller mode exited"));
                }
                return;
            }
            if (type == EV_TRIGGER_SLOT) {
                executeTriggerSlot(host, arg);
                return;
            }

            // Priority 1: Floating Visual Doors & Parts Panel (full 2D D-Pad/L-Stick/A/B/LB/RB support)
            if (VehicleDoorsOverlay.isShowing()) {
                handleDoorsOverlayGamepad(type);
                return;
            }

            // Priority 2: Modal sheet overlay inside Trainer (Color Studio, Hex/Text input, Theme I/O)
            if (host.u && !host.v && host.r != null && host.r.getVisibility() == View.VISIBLE) {
                handleViewTreeGamepad(host, host.r, type, true);
                return;
            }

            // Priority 3: Custom ScrollView panels (My Add-On Cars, Manage Car List,
            // My Add-On Weapons, Manage Weapon List, Bodyguard Squad Panel)
            if (host.u && !host.v && host.B != null && host.B.getVisibility() == View.VISIBLE) {
                if (type == EV_NAV_TAB_PREV) {
                    clearPanelFocus();
                    cycleCategoryTab(host, -1);
                    return;
                }
                if (type == EV_NAV_TAB_NEXT) {
                    clearPanelFocus();
                    cycleCategoryTab(host, 1);
                    return;
                }
                if (type == EV_NAV_PEEK) {
                    clearPanelFocus();
                    host.t(!host.v);
                    syncMenuState(host);
                    return;
                }
                handleViewTreeGamepad(host, host.B, type, false);
                return;
            }

            // Priority 4: Standard Trainer Menu List (c.o)
            clearPanelFocus();
            switch (type) {
                case EV_NAV_UP:
                    if (isMenuNavActive(host)) {
                        if (arg == 0) host.o();
                        host.o.n(-1);
                    }
                    break;
                case EV_NAV_DOWN:
                    if (isMenuNavActive(host)) {
                        if (arg == 0) host.o();
                        host.o.n(1);
                    }
                    break;
                case EV_NAV_PAGE_UP:
                    if (isMenuNavActive(host)) {
                        host.o();
                        host.o.n(-5);
                    }
                    break;
                case EV_NAV_PAGE_DOWN:
                    if (isMenuNavActive(host)) {
                        host.o();
                        host.o.n(5);
                    }
                    break;
                case EV_NAV_LEFT:
                    if (isMenuNavActive(host)) {
                        e.h cur = host.o.k();
                        if (cur != null) host.c(-1, cur);
                    }
                    break;
                case EV_NAV_RIGHT:
                    if (isMenuNavActive(host)) {
                        e.h cur = host.o.k();
                        if (cur != null) host.c(1, cur);
                    }
                    break;
                case EV_NAV_SELECT:
                    if (isMenuNavActive(host)) {
                        e.h cur = host.o.k();
                        if (cur != null) c.v.a(host, cur);
                    }
                    break;
                case EV_NAV_BACK:
                    if (isMenuNavActive(host)) {
                        if (host.n != null && host.n.c != null && host.n.c.hasFocus()
                                && (host.i == null || host.i.isEmpty())) {
                            host.n.b();
                        } else {
                            c.v.b(host);
                        }
                    }
                    break;
                case EV_NAV_TAB_PREV:
                    if (isMenuNavActive(host)) {
                        cycleCategoryTab(host, -1);
                    }
                    break;
                case EV_NAV_TAB_NEXT:
                    if (isMenuNavActive(host)) {
                        cycleCategoryTab(host, 1);
                    }
                    break;
                case EV_NAV_FAV:
                    if (isMenuNavActive(host)) {
                        toggleCurrentFavorite(host);
                    }
                    break;
                case EV_NAV_PEEK:
                    if (host.u) {
                        host.t(!host.v);
                        syncMenuState(host);
                    }
                    break;
                default:
                    break;
            }
        } catch (Throwable ignored) {}
    }

    private static void handleDoorsOverlayGamepad(int type) {
        if (type == EV_NAV_BACK) {
            clearPanelFocus();
            VehicleDoorsOverlay.dismiss();
            return;
        }
        if (type == EV_NAV_TAB_PREV || type == EV_NAV_TAB_NEXT) {
            clearPanelFocus();
            sFocusFallbackIdx = 0;
            VehicleDoorsOverlay.toggleTabFromGamepad();
            View root = VehicleDoorsOverlay.getActiveGamepadRoot();
            if (root != null) {
                collectFocusableViews(root, sNavViews);
                if (!sNavViews.isEmpty()) setPanelFocus(sNavViews.get(0), 0);
            }
            return;
        }
        View root = VehicleDoorsOverlay.getActiveGamepadRoot();
        if (root != null) {
            handleViewTreeGamepad(sHost, root, type, false);
        }
    }

    private static void handleViewTreeGamepad(c.v host, View root, int type, boolean isModalSheet) {
        if (root == null) return;
        if (type == EV_NAV_BACK) {
            clearPanelFocus();
            if (isModalSheet) {
                dismissModalSheet(host, root);
            } else {
                // If an EditText currently has keyboard focus in a non-modal panel (Manage Car/Weapon/Bodyguard),
                // first release keyboard/input focus cleanly; if none focused, navigate back immediately.
                View focused = (root != null) ? root.findFocus() : null;
                if (focused instanceof EditText) {
                    hideImeForView(focused);
                    focused.clearFocus();
                    if (host != null && host.w && !isModalSheet) {
                        // Keep Manage panels focusable so gamepad stays active, just dismiss IME
                    }
                    return;
                }
                if (host != null) {
                    c.v.b(host);
                }
            }
            return;
        }

        View prevRoot = (sLastPanelRootRef != null) ? sLastPanelRootRef.get() : null;
        if (prevRoot != root) {
            clearPanelFocus();
            sLastPanelRootRef = new WeakReference<>(root);
            sFocusFallbackIdx = 0;
        }

        collectFocusableViews(root, sNavViews);
        int count = sNavViews.size();
        if (count == 0) return;

        View cur = (sFocusedViewRef != null) ? sFocusedViewRef.get() : null;
        int idx = (cur != null) ? sNavViews.indexOf(cur) : -1;
        if (idx < 0) {
            View focused = root.findFocus();
            int fIdx = (focused != null) ? sNavViews.indexOf(focused) : -1;
            if (fIdx >= 0) {
                cur = focused;
                idx = fIdx;
            } else {
                idx = clamp(sFocusFallbackIdx, 0, count - 1);
                cur = sNavViews.get(idx);
                setPanelFocus(cur, idx);
                if (type != EV_NAV_SELECT) return;
            }
        }

        if (type == EV_NAV_SELECT) {
            if (host != null) host.o();
            if (cur instanceof EditText) {
                if (host != null && !host.w) host.u(true);
                EditText et = (EditText) cur;
                et.requestFocus();
                try {
                    if (et.getText() != null) et.setSelection(et.getText().length());
                } catch (Throwable ignored) {}
                et.performClick();
                showImeForView(et);
            } else {
                cur.performClick();
            }
            return;
        }

        // Adjust SeekBar smoothly with Left/Right (Color Studio R/G/B/A sliders)
        if ((type == EV_NAV_LEFT || type == EV_NAV_RIGHT) && cur instanceof SeekBar) {
            SeekBar sb = (SeekBar) cur;
            int max = Math.max(1, sb.getMax());
            int step = Math.max(1, max / 25);
            int next = sb.getProgress() + (type == EV_NAV_RIGHT ? step : -step);
            sb.setProgress(clamp(next, 0, max));
            return;
        }

        int nextIdx = idx;
        switch (type) {
            case EV_NAV_LEFT:
                nextIdx = (idx - 1 + count) % count;
                break;
            case EV_NAV_RIGHT:
                nextIdx = (idx + 1) % count;
                break;
            case EV_NAV_UP:
                nextIdx = findVerticalNeighbor(sNavViews, idx, -1);
                break;
            case EV_NAV_DOWN:
                nextIdx = findVerticalNeighbor(sNavViews, idx, 1);
                break;
            case EV_NAV_PAGE_UP:
                nextIdx = Math.max(0, idx - 5);
                break;
            case EV_NAV_PAGE_DOWN:
                nextIdx = Math.min(count - 1, idx + 5);
                break;
            default:
                return;
        }

        if (host != null) host.o();
        if (cur instanceof EditText && cur.hasFocus()) {
            hideImeForView(cur);
            cur.clearFocus();
        }
        View nextView = sNavViews.get(nextIdx);
        setPanelFocus(nextView, nextIdx);
        scrollAncestorToView(nextView);
    }

    private static void showImeForView(View v) {
        if (v == null) return;
        try {
            InputMethodManager imm = (InputMethodManager) v.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) imm.showSoftInput(v, InputMethodManager.SHOW_IMPLICIT);
        } catch (Throwable ignored) {}
    }

    private static void hideImeForView(View v) {
        if (v == null) return;
        try {
            InputMethodManager imm = (InputMethodManager) v.getContext().getSystemService(Context.INPUT_METHOD_SERVICE);
            if (imm != null) imm.hideSoftInputFromWindow(v.getWindowToken(), 0);
        } catch (Throwable ignored) {}
    }

    private static void dismissModalSheet(c.v host, View sheetRoot) {
        // Prefer clicking explicit Cancel / Close button so modal listeners clean up properly
        collectFocusableViews(sheetRoot, sNavViews);
        for (int i = sNavViews.size() - 1; i >= 0; i--) {
            View v = sNavViews.get(i);
            if (v instanceof TextView) {
                CharSequence cs = ((TextView) v).getText();
                if (cs != null) {
                    String t = cs.toString().trim().toUpperCase(java.util.Locale.US);
                    if ("CANCEL".equals(t) || "CLOSE".equals(t) || "BATAL".equals(t)
                            || "TUTUP".equals(t) || "\u2715".equals(t)) {
                        v.performClick();
                        return;
                    }
                }
            }
        }
        // Safe fallback: always invoke host.i() (TrainerUiStyle.dismissModalDialog) so WRAP_CONTENT,
        // menu anchor translation, IME hide, and Classic Navigation Pad are properly restored.
        if (host != null) {
            host.i();
        }
    }

    private static void collectFocusableViews(View root, ArrayList<View> out) {
        out.clear();
        if (root == null || root.getVisibility() != View.VISIBLE) return;
        collectRecursive(root, out, root);
    }

    private static void collectRecursive(View v, ArrayList<View> out, View root) {
        if (v == null || v.getVisibility() != View.VISIBLE) return;
        if (v instanceof SeekBar || v instanceof EditText) {
            if (v.isEnabled()) out.add(v);
            return;
        }
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            boolean ownClick = v != root && v.isClickable() && v.isEnabled()
                    && !(v instanceof ScrollView) && v.hasOnClickListeners();
            if (ownClick) {
                out.add(v);
                if (!hasInteractiveChild(vg)) {
                    return;
                }
            }
            int n = vg.getChildCount();
            for (int i = 0; i < n; i++) {
                collectRecursive(vg.getChildAt(i), out, root);
            }
            return;
        }
        if (v.isClickable() && v.isEnabled()) {
            out.add(v);
        }
    }

    private static boolean hasInteractiveChild(ViewGroup vg) {
        int n = vg.getChildCount();
        for (int i = 0; i < n; i++) {
            View c = vg.getChildAt(i);
            if (c == null || c.getVisibility() != View.VISIBLE) continue;
            if ((c.isClickable() && c.isEnabled()) || c instanceof SeekBar || c instanceof EditText) {
                return true;
            }
            if (c instanceof ViewGroup && hasInteractiveChild((ViewGroup) c)) {
                return true;
            }
        }
        return false;
    }

    private static int findVerticalNeighbor(ArrayList<View> list, int curIdx, int dir) {
        int n = list.size();
        if (n <= 1) return 0;
        View cur = list.get(curIdx);
        cur.getLocationOnScreen(sTmpLocA);
        float curCx = sTmpLocA[0] + cur.getWidth() * 0.5f;
        float curCy = sTmpLocA[1] + cur.getHeight() * 0.5f;

        int bestIdx = -1;
        float bestRowDist = Float.MAX_VALUE;
        float bestColDist = Float.MAX_VALUE;

        for (int i = 0; i < n; i++) {
            if (i == curIdx) continue;
            View cand = list.get(i);
            cand.getLocationOnScreen(sTmpLocB);
            float cy = sTmpLocB[1] + cand.getHeight() * 0.5f;
            float dy = (dir > 0) ? (cy - curCy) : (curCy - cy);
            if (dy <= 6f) continue;
            float dx = Math.abs((sTmpLocB[0] + cand.getWidth() * 0.5f) - curCx);
            // Prefer the immediately adjacent row (within 18px vertical band), then closest horizontal column
            if (dy < bestRowDist - 18f || (Math.abs(dy - bestRowDist) <= 18f && dx < bestColDist)) {
                bestRowDist = dy;
                bestColDist = dx;
                bestIdx = i;
            }
        }
        if (bestIdx >= 0) return bestIdx;
        return (curIdx + dir + n) % n;
    }

    private static void setPanelFocus(View v, int idx) {
        clearPanelFocus();
        sFocusFallbackIdx = idx;
        if (v == null) return;
        sFocusedViewRef = new WeakReference<>(v);
        try {
            sSavedPrevFg = v.getForeground();
            if (sFocusRing == null) {
                sFocusRing = new GradientDrawable();
                sFocusRing.setColor(0x1878C4FF);
                sFocusRing.setCornerRadius(LauncherUiTheme.dpF(v.getContext(), 10f));
                sFocusRing.setStroke(Math.max(2, LauncherUiTheme.dp(v.getContext(), 2.2f)), 0xFF78C4FF);
            }
            v.setForeground(sFocusRing);
            v.invalidate();
        } catch (Throwable ignored) {}
    }

    private static void clearPanelFocus() {
        View prev = (sFocusedViewRef != null) ? sFocusedViewRef.get() : null;
        sFocusedViewRef = null;
        if (prev != null) {
            try {
                if (prev.getForeground() == sFocusRing) {
                    prev.setForeground(sSavedPrevFg);
                    prev.invalidate();
                }
            } catch (Throwable ignored) {}
        }
        sSavedPrevFg = null;
    }

    private static void scrollAncestorToView(View target) {
        if (target == null) return;
        ViewParent p = target.getParent();
        while (p != null) {
            if (p instanceof ScrollView) {
                ScrollView sv = (ScrollView) p;
                try {
                    sTmpRect.set(0, 0, target.getWidth(), target.getHeight());
                    sv.offsetDescendantRectToMyCoords(target, sTmpRect);
                    int pad = LauncherUiTheme.dp(target.getContext(), 20f);
                    int viewTop = sv.getScrollY();
                    int viewBot = viewTop + sv.getHeight();
                    if (sTmpRect.top - pad < viewTop) {
                        sv.smoothScrollTo(0, Math.max(0, sTmpRect.top - pad));
                    } else if (sTmpRect.bottom + pad > viewBot) {
                        sv.smoothScrollTo(0, Math.max(0, sTmpRect.bottom + pad - sv.getHeight()));
                    }
                } catch (Throwable ignored) {}
                return;
            }
            p = p.getParent();
        }
    }

    private static boolean isMenuNavActive(c.v host) {
        return host != null && host.u && !host.v && host.o != null;
    }

    private static void handleToggleMenu(c.v host) {
        if (VehicleDoorsOverlay.isShowing()) {
            VehicleDoorsOverlay.dismiss();
            return;
        }
        if (host.u) {
            if (host.v) {
                host.t(false);
                syncMenuState(host);
            } else {
                setMenuOpenDirect(false);
                host.g();
            }
        } else if (host.a != null) {
            TrainerOverlayService.k(host.a);
            syncMenuState(host);
        }
    }

    @SuppressWarnings("unchecked")
    private static void cycleCategoryTab(c.v host, int delta) {
        if (host.n == null || host.n.h == null || host.n.h.isEmpty()) return;
        ArrayList<?> tabs = host.n.h;
        int n = tabs.size();
        String curTab = host.r(host.h);
        int idx = 0;
        for (int i = 0; i < n; i++) {
            Object obj = tabs.get(i);
            if (obj instanceof c.B && curTab != null && curTab.equals(((c.B) obj).a)) {
                idx = i;
                break;
            }
        }
        int nextIdx = (idx + delta + n) % n;
        Object target = tabs.get(nextIdx);
        if (target instanceof c.B && ((c.B) target).a != null) {
            host.o();
            host.j(((c.B) target).a);
        }
    }

    @SuppressWarnings("unchecked")
    private static void toggleCurrentFavorite(c.v host) {
        if (host.o == null || host.c == null || host.c.a == null) return;
        e.h row = host.o.k();
        if (row == null || !row.b || row.a == null || !c.o.m(row.a)) return;
        String id = row.a.a;
        if (id == null || id.isEmpty()) return;

        host.o();
        String csv = host.c.f("favourites_csv", "");
        List<?> existing = f.a.k(csv);
        ArrayList<String> list = new ArrayList<>();
        if (existing != null) {
            for (Object o : existing) {
                if (o instanceof String) list.add((String) o);
            }
        }
        boolean added;
        if (list.remove(id)) {
            added = false;
        } else {
            list.add(0, id);
            while (list.size() > 50) list.remove(list.size() - 1);
            added = true;
        }
        host.c.a.edit().putString("favourites_csv", f.a.j(list)).apply();
        if (host.o.G != null) {
            host.o.G.clear();
            host.o.G.addAll(list);
        }
        host.o.invalidate();
        host.w(D4TLocale.tr(added ? "Pinned to Favourites" : "Removed from Favourites"));
    }

    private static void executeTriggerSlot(c.v host, int slot) {
        if (slot < 0 || slot >= SLOT_COUNT || host.e == null || host.e.b == null) return;
        int fnIdx = getSlotFnIndex(host, slot);
        String itemId = TRIGGER_FN_IDS[fnIdx];
        String label = TRIGGER_FN_LABELS[fnIdx];

        e.d item = host.e.b.get(itemId);
        if (item == null) {
            host.w(D4TLocale.tr("Feature unavailable"));
            return;
        }
        boolean wasToggle = (item.f == 2);
        boolean isClassA = (item.g == e.j.a);
        c.v.a(host, new e.h(item, true, false, "", 0));

        // Built-in Class B items & Class A actions already toast inside c.v.a / execAction;
        // Class A toggles (D4T/Ext toggles) emit silent commands, so show crisp confirmation toast!
        if (isClassA && wasToggle) {
            String state = item.r ? D4TLocale.tr("ON") : D4TLocale.tr("OFF");
            host.w(D4TLocale.tr(label) + ": " + state);
        }
    }

    private static int clamp(int v, int lo, int hi) {
        if (v < lo) return lo;
        if (v > hi) return hi;
        return v;
    }
}
