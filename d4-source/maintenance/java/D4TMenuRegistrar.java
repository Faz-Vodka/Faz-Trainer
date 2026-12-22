package com.d4trainer.plus;

import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import java.lang.reflect.Field;
import java.util.AbstractList;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.WeakHashMap;

/**
 * D4 Trainer v2.0 Feature & Menu Registrar:
 *   - Vehicle Doors & Parts submenu + Visual Panel
 *   - D4 Customs (full LSC upgrades, primary/secondary/pearl/RGB paints, wheels, smoke, lights, plates)
 *   - Vehicle Spawn Settings: "Spawn at Player Position" (default OFF, persisted)
 *   - Garage-saveable vehicle prep & ownership sync
 *   - Separate Gravity Gun (MODE_GRAVGUN) & Forge Gun (MODE_FORGEGUN) Touch HUDs
 *   - Complete single-player PC trainer feature parity (zero fake items, zero legacy branding)
 *   - Gamepad Trigger Set + read-only Gamepad Controls Guide submenu (TYPE_INFO rows, no toggle/RUN)
 *
 * Item types:
 *   1 = SUBMENU   2 = TOGGLE (e.c)   3 = ACTION (e.a)
 *   4 = SLIDER    5 = OPTION (e.c)  10 = INFO (read-only)  11 = SECTION HEADER
 */
public final class D4TMenuRegistrar {
    private static final int TYPE_SUBMENU = 1;
    private static final int TYPE_TOGGLE  = 2;
    private static final int TYPE_ACTION  = 3;
    private static final int TYPE_SLIDER  = 4;
    private static final int TYPE_OPTION  = 5;
    private static final int TYPE_TEXT    = 7;
    private static final int TYPE_INFO    = 10;
    private static final int TYPE_HEADER  = 11;

    public static final String PREF_SPAWN_AT_PLAYER = "sp_at_player";

    private static final String[] MOODS = {
        "Normal", "Aiming", "Angry", "Drunk", "Happy", "Injured", "Stressed", "Sulking"
    };
    private static final String[] WALKS = {
        "Default", "Drunk", "Gangster", "Female", "Injured", "Fat",
        "Business", "Hobo", "Swagger", "Alien", "Fire", "Tough Guy"
    };
    private static final String[] TIMECYCLES = {
        "Default", "cinema", "NG_filmic01", "stoned", "underwater",
        "UFO", "REDMIST", "hud_def_desat_Trevor", "Bloom", "MP_corona_switch"
    };
    private static final String[] CLOUDS = {
        "Default", "Altostratus", "Cirrus", "Clear 01", "Cloudy 01",
        "Contrails", "Horizon", "Nimbus", "Puffs", "Rain", "Snowy 01", "Stormy 01", "Wispy"
    };
    private static final String[] VEH_SHOOTERS = {
        "Off", "adder", "zentorno", "rhino", "faggio", "lazer", "insurgent", "bati"
    };
    private static final String[] PED_SHOOTERS = {
        "Off", "a_c_chop", "a_c_cow", "a_c_chimp", "s_m_y_clown_01", "s_m_y_swat_01", "s_m_m_movalien_01"
    };
    private static final String[] BULLET_SWAPS = {
        "Off", "RPG Rocket", "Grenade", "Flare", "Firework", "Snowball", "Railgun", "Molotov"
    };
    private static final String[] BULLET_SWAP_NAMES = {
        "off", "WEAPON_RPG", "WEAPON_GRENADELAUNCHER", "WEAPON_FLAREGUN",
        "WEAPON_FIREWORK", "WEAPON_SNOWBALL", "WEAPON_RAILGUN", "WEAPON_MOLOTOV"
    };
    private static final String[] FX_GUN_MODES = {
        "Off", "Fireworks", "Electric Sparks", "Clown Burst", "Alien Plasma"
    };
    private static final String[] LOOP_PTFX_MODES = {
        "Off", "Clown Burst", "Firework Stars", "Alien Energy", "Electric Sparks", "Water Splash", "Money Rain"
    };
    private static final String[] WEAP_TINTS = {
        "Normal", "Green", "Gold", "Pink", "Army", "LSPD", "Orange", "Platinum"
    };
    private static final String[] XENON_COLORS = {
        "White", "Blue", "Electric Blue", "Mint Green", "Lime Green",
        "Yellow", "Golden Shower", "Orange", "Red", "Pony Pink", "Hot Pink", "Purple", "Blacklight"
    };
    private static final String[] HEADLIGHT_MODES = { "Normal", "Always On", "High Beams", "Off" };
    private static final String[] WINDOW_TINTS = {
        "None", "Pure Black", "Dark Smoke", "Light Smoke", "Stock", "Limo", "Green"
    };
    private static final String[] PAINT_NAMES = {
        "Metallic Black", "Graphite", "Ice White", "Torino Red", "Formula Red",
        "Midnight Blue", "Ultra Blue", "Bright Green", "Race Yellow", "Sunrise Orange",
        "Hot Pink", "Schafter Purple", "Chrome", "Brushed Gold", "Matte Black"
    };
    private static final int[] PAINT_IDS = {
        0, 1, 111, 28, 29, 141, 70, 92, 89, 38, 135, 145, 120, 158, 12
    };
    private static final String[] PAINT_FINISHES = {
        "Normal", "Metallic", "Pearl", "Matte", "Metal", "Chrome"
    };
    private static final String[] RGB_PRESET_NAMES = {
        "Clear Custom RGB", "Ice Cyan", "Toxic Green", "Sunset Gold",
        "Candy Pink", "Midnight Violet", "Crimson Red", "Pure White", "Stealth Black"
    };
    private static final int[][] RGB_PRESETS = {
        {-1, 0, 0}, {0, 220, 255}, {30, 255, 80}, {255, 185, 20},
        {255, 45, 175}, {125, 40, 255}, {235, 18, 35}, {255, 255, 255}, {8, 10, 14}
    };
    private static final String[] TYRE_SMOKE_NAMES = {
        "White", "Red", "Blue", "Yellow", "Orange", "Green", "Purple", "Pink", "Black"
    };
    private static final int[][] TYRE_SMOKE_RGB = {
        {255,255,255}, {244,24,24}, {20,90,255}, {255,230,20},
        {255,125,0}, {20,235,60}, {160,30,255}, {255,60,180}, {20,20,20}
    };
    private static final String[] NEON_NAMES = {
        "Off", "Ice Cyan", "Electric Blue", "Crimson Red", "Neon Green", "Hot Pink", "Gold", "Pure White"
    };
    private static final int[][] NEON_RGB = {
        {0,0,0,0}, {0,220,255,1}, {20,80,255,1}, {255,20,30,1}, {30,255,90,1}, {255,30,180,1}, {255,200,0,1}, {255,255,255,1}
    };
    private static final String[] WHEEL_TYPES = {
        "Sport", "Muscle", "Lowrider", "SUV", "Offroad", "Tuner", "Bike", "High End", "Benny's"
    };
    private static final String[] PLATE_STYLES = {
        "Blue/White 1", "Yellow/Black", "Yellow/Blue", "Blue/White 2", "Blue/White 3", "Yankton"
    };
    private static final String[] PLATE_PRESETS = {
        "D4TRAINR", "LOSANTOS", "OUTLAW", "KING", "SPEED", "GHOST", "DRIFT", "VIP"
    };
    private static final String[] SIGNALS = { "Off", "Left", "Right", "Hazards" };
    private static final String[] CAM_MODES = { "Third Person Near", "Third Person Mid", "Third Person Far", "First Person" };
    private static final String[] ALPHA_LABELS = { "100% Solid", "75%", "50%", "25%", "0% Ghost" };
    private static final int[] ALPHA_VALS = { 255, 191, 127, 63, 0 };
    private static final WeakHashMap<Object, String[]> ORIG_TEXTS = new WeakHashMap<>();

    private static e.d sGravToggleItem;
    private static e.d sForgeToggleItem;
    private static e.d sGuideOpenRow;
    private static e.d sGuideNitroRow;

    private static final class TrackedSlider {
        final e.d item;
        final double defaultVal;
        TrackedSlider(e.d item, double defaultVal) {
            this.item = item;
            this.defaultVal = defaultVal;
        }
    }

    private static final int WARD_SLOT_COUNT = 19;
    private static final int WARD_SLOT_COMP_TEX = 12;
    private static final int WARD_SLOT_PROP_TEX = 18;
    private static final int WARD_MODE_COMP = 0;
    private static final int WARD_MODE_COMP_TEX = 1;
    private static final int WARD_MODE_PROP = 2;
    private static final int WARD_MODE_PROP_TEX = 3;

    private static final e.d[] sWardItems = new e.d[WARD_SLOT_COUNT];
    private static final WardrobeIndexList[] sWardLists = new WardrobeIndexList[WARD_SLOT_COUNT];
    private static final int[] sWardLastIdx = new int[WARD_SLOT_COUNT];
    private static volatile Handler sMainHandler;
    private static e.d sWidthSliderItem;
    private static e.d sLengthSliderItem;

    private static final class WardrobeIndexList extends AbstractList<String> {
        private int count;
        private int cachedIdx = -1;
        private int cachedMax = -1;
        private String cachedStr = "0/0";

        WardrobeIndexList(int initialCount) {
            this.count = Math.max(1, initialCount);
        }

        void setCount(int newCount) {
            int c = Math.max(1, newCount);
            if (this.count != c) {
                this.count = c;
                this.cachedIdx = -1;
            }
        }

        @Override
        public int size() {
            return count;
        }

        @Override
        public String get(int index) {
            int maxIdx = Math.max(0, count - 1);
            int clamped = index < 0 ? 0 : (index > maxIdx ? maxIdx : index);
            if (clamped == cachedIdx && maxIdx == cachedMax && cachedStr != null) {
                return cachedStr;
            }
            String s = clamped + "/" + maxIdx;
            cachedIdx = clamped;
            cachedMax = maxIdx;
            cachedStr = s;
            return s;
        }
    }

    private static void updateWardrobeSlotState(int slotIdx, int cur, int cnt) {
        if (slotIdx < 0 || slotIdx >= WARD_SLOT_COUNT) return;
        WardrobeIndexList list = sWardLists[slotIdx];
        e.d item = sWardItems[slotIdx];
        if (list == null || item == null) return;
        list.setCount(cnt);
        int maxIdx = Math.max(0, list.size() - 1);
        int clamped = cur < 0 ? 0 : (cur > maxIdx ? maxIdx : cur);
        item.t = clamped;
        sWardLastIdx[slotIdx] = clamped;
    }

    private static void applyWardrobeCompanionPayload(String payload, int serial) {
        if (payload == null || payload.isEmpty()) return;
        int start = 0;
        int len = payload.length();
        while (start < len) {
            int comma = payload.indexOf(',', start);
            int end = (comma < 0) ? len : comma;
            int eq = payload.indexOf('=', start);
            int slash = (eq > start && eq < end) ? payload.indexOf('/', eq + 1) : -1;
            if (eq > start && slash > eq + 1 && slash < end) {
                try {
                    int comp = Integer.parseInt(payload.substring(start, eq));
                    int cur = Integer.parseInt(payload.substring(eq + 1, slash));
                    int cnt = Integer.parseInt(payload.substring(slash + 1, end));
                    if (comp >= 0 && comp < 12 && requested[comp] <= serial) {
                        updateWardrobeSlotState(comp, cur, cnt);
                    }
                } catch (Throwable ignored) {}
            }
            if (comma < 0) break;
            start = comma + 1;
        }
    }

    private static int wardrobeGeneration;
    private static Runnable pendingRefresh;
    private static int selectionSerial;
    private static final int[] requested = new int[WARD_SLOT_COUNT];

    private static void cancelRefresh() {
        wardrobeGeneration++;
        if (pendingRefresh != null && sMainHandler != null) sMainHandler.removeCallbacks(pendingRefresh);
        pendingRefresh = null;
    }

    private static void resetWardrobe() {
        cancelRefresh();
        for (int i = 0; i < WARD_SLOT_COUNT; ++i) {
            requested[i] = ++selectionSerial;
            updateWardrobeSlotState(i, 0, 1);
        }
    }

    private static final class WardrobeSlotChange implements e.c {
        private final c.v host;
        private final int slotIdx;
        private final int nativeSlot;
        private final int mode;

        WardrobeSlotChange(c.v host, int slotIdx, int nativeSlot, int mode) {
            this.host = host;
            this.slotIdx = slotIdx;
            this.nativeSlot = nativeSlot;
            this.mode = mode;
        }

        @Override
        public void b(final e.d d) {
            if (d == null || d != sWardItems[slotIdx]) return;
            if (isOnlineBlocked(host) || !D4ExtClient.isConnected()) {
                d.t = sWardLastIdx[slotIdx];
                if (!isOnlineBlocked(host)) { host.w("Waiting for Story Mode"); return; }
                toastOnlineBlocked(host);
                return;
            }
            WardrobeIndexList curList = sWardLists[slotIdx];
            int n = curList != null ? curList.size() : 1;
            int prev = sWardLastIdx[slotIdx];
            int dir = 1;
            if (n > 1 && prev >= 0) {
                int diff = d.t - prev;
                if (diff == -1 || (prev == 0 && d.t == n - 1)) {
                    dir = -1;
                } else if (diff < 0 && !(prev == n - 1 && d.t == 0)) {
                    dir = -1;
                }
            }
            sWardLastIdx[slotIdx] = d.t;
            final String cmd;
            if (mode == WARD_MODE_COMP) {
                cmd = "ext_wardrobe_set_comp:" + nativeSlot + ":" + d.t + ":" + dir;
            } else if (mode == WARD_MODE_COMP_TEX) {
                cmd = "ext_wardrobe_set_comp_tex:" + d.t + ":" + dir;
            } else if (mode == WARD_MODE_PROP) {
                cmd = "ext_wardrobe_set_prop:" + nativeSlot + ":" + d.t + ":" + dir;
            } else {
                cmd = "ext_wardrobe_set_prop_tex:" + d.t;
            }
            final int serial = ++selectionSerial;
            requested[slotIdx] = serial;
            D4ExtClient.sendLatest(this, cmd, new D4ExtClient.ReplyCallback() {
                @Override
                public void onReply(String res) {
                    if (requested[slotIdx] != serial || d != sWardItems[slotIdx]) return;
                    if ("STALE".equals(res)) {
                        host.w("Variation unavailable");
                        syncWardrobeSelectors(host, false, 2);
                    } else if (res == null || "DROPPED".equals(res) || "TIMEOUT".equals(res) || "BUSY".equals(res)) {
                        syncWardrobeSelectors(host, false, 8);
                    } else if (res.startsWith("OK:")) {
                        String[] parts = res.split(":");
                        if (parts.length >= 3) {
                            try {
                                int applied = Integer.parseInt(parts[1]);
                                int cnt = Integer.parseInt(parts[2]);
                                updateWardrobeSlotState(slotIdx, applied, cnt);
                                int uPayloadIdx = -1;
                                if ((mode == WARD_MODE_COMP || mode == WARD_MODE_PROP)
                                        && parts.length >= 5 && !"U".equals(parts[3])) {
                                    int curTex = Integer.parseInt(parts[3]);
                                    int maxTex = Integer.parseInt(parts[4]);
                                    if (mode == WARD_MODE_COMP) {
                                        if (requested[WARD_SLOT_COMP_TEX] <= serial) updateWardrobeSlotState(WARD_SLOT_COMP_TEX, curTex, maxTex);
                                    } else {
                                        if (requested[WARD_SLOT_PROP_TEX] <= serial) updateWardrobeSlotState(WARD_SLOT_PROP_TEX, curTex, maxTex);
                                    }
                                    if (parts.length >= 7 && "U".equals(parts[5])) {
                                        uPayloadIdx = 6;
                                    }
                                } else if (parts.length >= 5 && "U".equals(parts[3])) {
                                    uPayloadIdx = 4;
                                }
                                if (uPayloadIdx >= 0) {
                                    applyWardrobeCompanionPayload(parts[uPayloadIdx], serial);
                                }
                                if (host != null && host.o != null) {
                                    host.o.invalidate();
                                }
                            } catch (Throwable ignored) {}
                        }
                    } else if (res.startsWith("-3|")) {
                        toastOnlineBlocked(host);
                    } else if ("NO_PED".equals(res) || res.startsWith("ERR:")) {
                        syncWardrobeSelectors(host, false, 2);
                        if (host != null) host.w(D4TLocale.tr("Waiting for Story Mode"));
                    }
                }
            });
        }
    }

    private D4TMenuRegistrar() {}

    /**
     * Called when :game exits back to Launcher while TrainerOverlayService & menuHost stay alive.
     * Tears down transient runtime overlays/polling WITHOUT clearing menu item references so
     * Nitrous HUD, Speedometer HUD, Wardrobe selectors & Set Width/Length sliders stay 100% functional on Session #2+.
     */
    private static volatile boolean sVehFilterRunning = false;

    private static e.d topDown;
    private static volatile int cameraEpoch;

    public static void onCameraCommand(e.d item) {
        if (item == topDown) cameraEpoch++;
    }

    public static boolean onNativeStatus(c.v host, int event, int model) {
        if (event == 101) {
            syncTopDown(host);
        } else if (event == 102) {
            if (D4ExtClient.isConnected())
                host.w(D4TLocale.tr("Vehicle initialization failed") + " (0x" + Integer.toHexString(model) + ")");
        } else return false;
        return true;
    }

    private static void syncTopDown(final c.v host) {
        if (topDown == null || !topDown.r || !D4ExtClient.isConnected()) return;
        final int epoch = ++cameraEpoch;
        D4ExtClient.sendLatest(D4TMenuRegistrar.class, "ext_topdown_state", res -> {
            if (epoch != cameraEpoch || topDown == null || !"0".equals(res)) return;
            topDown.b(false, false);
            if (host.o != null) host.o.invalidate();
        });
    }

    public static void onSessionEnded() {
        resetWardrobe();
        cameraEpoch++;
        if (topDown != null) topDown.b(false, false);
        VehicleDoorsOverlay.dismiss();
        TouchControlHud.dismiss();
        NitroSpeedoHud.onSessionDisconnected();
        GamepadManager.onSessionEnded();
        DualVehicleCatalog.resetLiveFilter();
        CarAddOnPanel.resetLiveFilter();
        AnimAddOnPanel.resetLiveFilter();
        sVehFilterRunning = false;
    }

    private static int collectSpawnFlags(c.v host) {
        boolean autoSit = true;
        boolean delOld = true;
        boolean invinc = false;
        boolean preUp = false;
        boolean persist = false;
        if (host != null && host.e != null && host.e.b != null) {
            e.d iSit = host.e.b.get("sp_set_auto_sit");
            if (iSit != null) autoSit = iSit.r;
            e.d iDel = host.e.b.get("sp_set_del_old");
            if (iDel != null) delOld = iDel.r;
            e.d iInv = host.e.b.get("sp_set_invinc");
            if (iInv != null) invinc = iInv.r;
            e.d iPre = host.e.b.get("sp_set_pre_up");
            if (iPre != null) preUp = iPre.r;
            e.d iPer = host.e.b.get("sp_set_persist");
            if (iPer != null) persist = iPer.r;
        }
        return (autoSit ? 1 : 0) | (delOld ? 2 : 0) | (invinc ? 4 : 0)
                | (preUp ? 8 : 0) | (persist ? 16 : 0);
    }

    private static void triggerVehicleCatalogLiveFilter(final c.v host) {
        if (host == null || !D4ExtClient.isConnected()
                || DualVehicleCatalog.isLiveFiltered() || sVehFilterRunning) {
            return;
        }
        final String csv = DualVehicleCatalog.collectActiveCodesCsv();
        if (csv == null || csv.isEmpty()) return;
        sVehFilterRunning = true;
        D4ExtClient.execAsync("ext_veh_filter_models:" + csv, true, new D4ExtClient.ReplyCallback() {
            @Override public void onReply(String res) {
                sVehFilterRunning = false;
                if (res != null && res.startsWith("OK:")) {
                    boolean changed = DualVehicleCatalog.applyLiveValidMask(res.substring(3));
                    if (changed && host.u && host.h != null
                            && VehicleSpawnerGridPanel.isCustomSubmenu(host.h)) {
                        VehicleSpawnerGridPanel.show(host);
                    }
                }
            }
        });
    }

    /**
     * Full cleanup called ONLY when TrainerOverlayService destroys menuHost (teardownAndStop / onDestroy).
     */
    public static void onTrainerDestroy() {
        resetWardrobe();
        cameraEpoch++;
        if (topDown != null && topDown.r && D4ExtClient.isConnected()) {
            D4ExtClient.sendLatest(topDown, "ext_topdown:0", null);
        }
        topDown = null;
        VehicleDoorsOverlay.dismiss();
        TouchControlHud.dismiss();
        NitroSpeedoHud.dismiss();
        GamepadManager.onTrainerDestroy();
        CarAddOnScanner.clearPendingCallbacks();
        WeaponAddOnScanner.clearPendingCallbacks();
        AnimAddOnScanner.clearPendingCallbacks();
        PedModScanner.clearPendingCallbacks();
        for (int i = 0; i < WARD_SLOT_COUNT; i++) {
            sWardItems[i] = null;
            sWardLists[i] = null;
            sWardLastIdx[i] = 0;
        }
        sWidthSliderItem = null;
        sLengthSliderItem = null;
        sGravToggleItem = null;
        sForgeToggleItem = null;
        sGuideOpenRow = null;
        sGuideNitroRow = null;
    }

    private static void syncSizeSliders(c.v host) {
        if (host == null) return;
        if (sWidthSliderItem != null) {
            sWidthSliderItem.e((double) TrainerUiStyle.getEffectiveWidthPct(host), false);
        }
        if (sLengthSliderItem != null) {
            sLengthSliderItem.e((double) TrainerUiStyle.getEffectiveLengthPct(host), false);
        }
    }

    public static void onSubmenuOpening(c.v host, String submenuId) {
        if (host == null || submenuId == null) return;
        if ("misc_ops".equals(submenuId)) syncTopDown(host);
        if (host.a != null) {
            int previousLanguage = D4TLocale.languageIndex();
            D4TLocale.syncFromDisk(host.a);
            if (previousLanguage != D4TLocale.languageIndex()) {
                applyLanguageLive(host);
            }
        }
        if (PedModScanner.SUBMENU_ID.equals(submenuId)) {
            PedModScanner.populateSubmenuAsync(host, false);
        } else if (submenuId.startsWith(PedCatalog.CAT_PREFIX)) {
            PedCatalog.onSubmenuOpening(host, submenuId);
        } else if (submenuId.startsWith(WeaponCatalog.CAT_PREFIX)) {
            WeaponCatalog.onSubmenuOpening(host, submenuId);
        } else if ("player_wardrobe".equals(submenuId)) {
            syncWardrobeSelectors(host, false, 10);
        } else if ("settings_size".equals(submenuId)) {
            syncSizeSliders(host);
        } else if (submenuId.startsWith("veh_")) {
            triggerVehicleCatalogLiveFilter(host);
        }
    }

    public static boolean isSpawnAtPlayerPos(c.v host) {
        SharedPreferences p = (host != null && host.c != null) ? host.c.a : null;
        return p == null || p.getBoolean(PREF_SPAWN_AT_PLAYER, true);
    }

    public static void syncSpawnSettingsToNative(c.v host) {
        if (host == null || isOnlineBlocked(host)) return;
        boolean atPlayer = isSpawnAtPlayerPos(host);
        D4ExtClient.execAsync("ext_sp_at_player:" + (atPlayer ? 1 : 0), false, null);
        int flags = collectSpawnFlags(host);
        D4ExtClient.execAsync("ext_sp_flags_sync:" + flags, false, null);
        boolean persist = (flags & 16) != 0;
        D4ExtClient.execAsync("ext_sp_persist_sync:" + (persist ? 1 : 0), false, null);
        syncSpoonerSettingsToNative(host);
        triggerVehicleCatalogLiveFilter(host);
    }

    public static void syncSpoonerSettingsToNative(c.v host) {
        if (host == null || isOnlineBlocked(host)) return;
        boolean dyn = false;
        boolean frz = true;
        boolean inv = false;
        boolean still = true;
        if (host.e != null && host.e.b != null) {
            e.d iDyn = host.e.b.get("spn_set_dyn");
            if (iDyn != null) dyn = iDyn.r;
            e.d iFrz = host.e.b.get("spn_set_freeze");
            if (iFrz != null) frz = iFrz.r;
            e.d iInv = host.e.b.get("spn_set_invinc");
            if (iInv != null) inv = iInv.r;
            e.d iStl = host.e.b.get("spn_set_still");
            if (iStl != null) still = iStl.r;
        } else if (host.c != null && host.c.a != null) {
            dyn   = host.c.a.getBoolean("spooner_dynamic", false);
            frz   = host.c.a.getBoolean("spooner_freeze_on_move", true);
            inv   = host.c.a.getBoolean("spooner_invincible", false);
            still = host.c.a.getBoolean("spooner_still_peds", true);
        }
        D4ExtClient.execAsync("ext_spn_settings:" + (dyn ? 1 : 0) + ":" + (frz ? 1 : 0)
                + ":" + (inv ? 1 : 0) + ":" + (still ? 1 : 0), false, null);
    }

    public static void updateGuideOpenComboLabel(c.v host) {
        if (sGuideOpenRow == null || host == null) return;
        try {
            String lbl = GamepadManager.OPEN_COMBO_LABELS[GamepadManager.getOpenComboIndex(host)];
            Field fw = e.d.class.getDeclaredField("w");
            fw.setAccessible(true);
            fw.set(sGuideOpenRow, lbl);
            if (host.o != null) host.o.invalidate();
        } catch (Throwable ignored) {}
    }

    public static void updateGuideNitroBtnLabel(c.v host) {
        if (sGuideNitroRow == null || host == null) return;
        try {
            String lbl = D4TLocale.tr(NitroSpeedoHud.getNitroGpButtonLabel());
            Field fw = e.d.class.getDeclaredField("w");
            fw.setAccessible(true);
            fw.set(sGuideNitroRow, lbl);
            if (host.o != null) host.o.invalidate();
        } catch (Throwable ignored) {}
    }

    public static void registerAll(final c.v host) {
        if (host == null || host.e == null || host.f == null) return;
        try {
            registerAllInner(host);
        } catch (Throwable t) {
            android.util.Log.e("D4MenuRegistrar", "registerAll error", t);
        }
    }

    private static void registerAllInner(final c.v host) {
        D4ExtClient.attach(host.d);
        topDown = host.e.b.get("misc_topdown");
        D4TLocale.init(host.a);
        GameVersionDetector.getDetectedVersion(host.a);
        DualVehicleCatalog.syncVersion(GameVersionDetector.is173(host.a));
        DualVehicleCatalog.setLiveValidator(new DualVehicleCatalog.ModelValidator() {
            @Override public boolean isVehicleValidLive(String code) {
                return D4ExtClient.isConnected()
                        && "1".equals(D4ExtClient.exec("ext_veh_is_valid:" + code, true));
            }
        });
        DualVehicleCatalog.setHashSpawner(new DualVehicleCatalog.HashSpawner() {
            @Override public boolean trySpawnHash(final c.v h, final String code) {
                if (!D4ExtClient.isConnected() || h.d == null) return false;
                if (h.d.b && !h.d.c) {
                    h.w(D4TLocale.fingerprintError(h.d.d));
                    return true;
                }
                int flags = collectSpawnFlags(h);
                D4ExtClient.sendLatest(this, "ext_veh_spawn_hash:" + code + ":" + flags,
                        new D4ExtClient.ReplyCallback() {
                            @Override public void onReply(String res) {
                                if ("OK".equals(res)) {
                                    h.w(D4TLocale.tr("Spawning vehicle") + ": " + code);
                                } else if ("BUSY".equals(res)) {
                                    h.w("Vehicle spawn busy");
                                } else if ("NO_SEAT".equals(res)) {
                                    h.w("No driver seat available");
                                } else if ("TIMEOUT".equals(res) || "DROPPED".equals(res) || "NO_PED".equals(res)) {
                                    h.w("Vehicle spawn unavailable");
                                } else if ("GEN9_STUB".equals(res)) {
                                    h.w(D4TLocale.tr("Model unsupported on mobile (crash prevented)") + ": " + code);
                                } else {
                                    h.w(D4TLocale.tr("Invalid vehicle model name") + ": " + code);
                                }
                            }
                        });
                return true;
            }
        });

        final List<e.d> trackedToggles = new ArrayList<>();
        final List<e.d> trackedOptions = new ArrayList<>();
        final List<TrackedSlider> trackedSliders = new ArrayList<>();

        // 1. ZERO-FAKE AUDIT: Strip all Class C / disabled / dev-mouse / broken PC-only / duplicate stubs!
        stripNonFunctionalItems(host.e);

        // 1.5. Attach Nitrous & Minimalist Speedometer HUD controller (loads persisted prefs & migrates legacy speedo_mode)
        NitroSpeedoHud.attach(host);

        // 2. VEHICLE SPAWN SETTINGS — "Spawn at Player Position" (Default ON) & "Spawn Persistent" (Default OFF, live-synced!)
        final e.d spAtPlayerItem;
        if (host.e.f("veh_spawn_settings") != null) {
            boolean initAtPlayer = isSpawnAtPlayerPos(host);
            spAtPlayerItem = addToggle(host, "ext_sp_at_player", "veh_spawn_settings",
                    "Spawn at Player Position",
                    "Spawns vehicles directly at the player's current position instead of 5m ahead (ON by default).",
                    "spawn player position here exact location",
                    initAtPlayer,
                    new e.c() {
                        @Override public void b(e.d d) {
                            if (host.c != null && host.c.a != null) {
                                host.c.a.edit().putBoolean(PREF_SPAWN_AT_PLAYER, d.r).apply();
                            }
                            runWithFeedback(host, "ext_sp_at_player:" + (d.r ? 1 : 0), null);
                        }
                    });
        } else {
            spAtPlayerItem = null;
        }
        final e.d spPersistItem = host.e.b.get("sp_set_persist");
        if (spPersistItem != null) {
            final e.c origPersistCb = spPersistItem.z;
            host.f.d("sp_set_persist", new e.c() {
                @Override public void b(e.d d) {
                    if (origPersistCb != null) {
                        origPersistCb.b(d);
                    } else if (host.c != null && host.c.a != null) {
                        host.c.a.edit().putBoolean("spawn_persistent", d.r).apply();
                    }
                    D4ExtClient.execAsync("ext_sp_persist_sync:" + (d.r ? 1 : 0), false, null);
                }
            });
        }
        final String[][] spnSyncKeys = {
            {"spn_set_dyn",    "spooner_dynamic"},
            {"spn_set_freeze", "spooner_freeze_on_move"},
            {"spn_set_invinc", "spooner_invincible"},
            {"spn_set_still",  "spooner_still_peds"}
        };
        for (final String[] pair : spnSyncKeys) {
            final e.d spnItem = host.e.b.get(pair[0]);
            if (spnItem != null) {
                final e.c origSpnCb = spnItem.z;
                host.f.d(pair[0], new e.c() {
                    @Override public void b(e.d d) {
                        if (origSpnCb != null) {
                            origSpnCb.b(d);
                        } else if (host.c != null && host.c.a != null) {
                            host.c.a.edit().putBoolean(pair[1], d.r).apply();
                        }
                        syncSpoonerSettingsToNative(host);
                    }
                });
            }
        }
        syncSpawnSettingsToNative(host);

        // 2.1. AUDITED BASE TRAINER FIXES — cleanly rebind broken/stub base features to verified libd4ext.so handlers
        e.d rbForcefield = rebindBaseOption(host, "pl_forcefield", execOption(host, "ext_pl_forcefield:"));
        if (rbForcefield != null) trackedOptions.add(rbForcefield);
        e.d rbVehJump = rebindBaseOption(host, "veh_jump", execOption(host, "ext_veh_jump:"));
        if (rbVehJump != null) trackedOptions.add(rbVehJump);
        rebindBaseAction(host, "veh_tp_closest",
                execAction(host, "ext_veh_tp_closest", "Teleported into closest vehicle"));
        e.d rbSlidy = rebindBaseToggle(host, "veh_slidy", execToggle(host, "ext_veh_slidy:"));
        if (rbSlidy != null) trackedToggles.add(rbSlidy);
        e.d rbCruise = rebindBaseToggle(host, "veh_cruise", execToggle(host, "ext_veh_cruise:"));
        if (rbCruise != null) trackedToggles.add(rbCruise);
        e.d rbTow = rebindBaseToggle(host, "veh_tow", execToggle(host, "ext_veh_tow:"));
        if (rbTow != null) trackedToggles.add(rbTow);
        e.d rbChildLocks = rebindBaseToggle(host, "veh_childlocks", execToggle(host, "ext_veh_childlocks:"));
        if (rbChildLocks != null) trackedToggles.add(rbChildLocks);
        e.d rbMass = rebindBaseToggle(host, "veh_mass", execToggle(host, "ext_veh_mass:"));
        if (rbMass != null) trackedToggles.add(rbMass);
        e.d rbWater = rebindBaseToggle(host, "veh_water", execToggle(host, "ext_veh_water:"));
        if (rbWater != null) trackedToggles.add(rbWater);
        e.d rbRapidFire = rebindBaseToggle(host, "wpn_rapid_fire", execToggle(host, "ext_wp_rapidfire:"));
        if (rbRapidFire != null) trackedToggles.add(rbRapidFire);
        e.d rbBurn = rebindBaseToggle(host, "pl_burn", execToggle(host, "ext_pl_burn:"));
        if (rbBurn != null) trackedToggles.add(rbBurn);
        e.d rbUnderwater = rebindBaseToggle(host, "pl_underwater", execToggle(host, "ext_pl_underwater:"));
        if (rbUnderwater != null) trackedToggles.add(rbUnderwater);
        e.d rbIgnored = rebindBaseToggle(host, "pl_ignored", execToggle(host, "ext_pl_ignored:"));
        if (rbIgnored != null) trackedToggles.add(rbIgnored);
        trackedToggles.add(addToggle(host, "ext_pl_ignore_ped", "player_ops", "Ignore By Pedestrian Only",
                "Only civilians and ambient pedestrians ignore the player.", "ignore pedestrian civilian npc calm only",
                execToggle(host, "ext_pl_ignore_ped:")));

        // Zero-flicker Wanted System (replaces base libd4trainer handlers that lost SET_MAX_WANTED_LEVEL on script termination / LSIA Airport)
        final e.d[] wantedRefs = new e.d[3]; // [0]=pl_wanted, [1]=pl_freeze_wanted, [2]=pl_never_wanted
        e.d rbWanted = rebindBaseSlider(host, "pl_wanted", new e.c() {
            @Override public void b(e.d d) {
                int lvl = (int) Math.round(d.s);
                if (lvl < 0) lvl = 0;
                if (lvl > 5) lvl = 5;
                if (lvl > 0 && wantedRefs[2] != null && wantedRefs[2].r) {
                    wantedRefs[2].b(false, false);
                    if (host.o != null) host.o.invalidate();
                }
                D4ExtClient.execAsync("ext_pl_wanted:" + lvl, false, null);
            }
        });
        wantedRefs[0] = rbWanted;
        if (rbWanted != null) trackedSliders.add(new TrackedSlider(rbWanted, 0.0));

        e.d rbFreezeWanted = rebindBaseToggle(host, "pl_freeze_wanted", new e.c() {
            @Override public void b(final e.d d) {
                if (d.r && wantedRefs[2] != null && wantedRefs[2].r) {
                    wantedRefs[2].b(false, false);
                    if (host.o != null) host.o.invalidate();
                }
                D4ExtClient.execAsync("ext_pl_freeze_wanted:" + (d.r ? 1 : 0), d.r,
                        d.r ? new D4ExtClient.ReplyCallback() {
                            @Override public void onReply(String res) {
                                if (d.r && res != null && res.startsWith("OK:")) {
                                    try {
                                        int cur = Integer.parseInt(res.substring(3).trim());
                                        if (wantedRefs[0] != null) {
                                            wantedRefs[0].e(cur, false);
                                            if (host.o != null) host.o.invalidate();
                                        }
                                    } catch (Throwable ignored) {}
                                }
                            }
                        } : null);
            }
        });
        wantedRefs[1] = rbFreezeWanted;
        if (rbFreezeWanted != null) trackedToggles.add(rbFreezeWanted);

        e.d rbNeverWanted = rebindBaseToggle(host, "pl_never_wanted", new e.c() {
            @Override public void b(e.d d) {
                if (d.r) {
                    boolean uiChanged = false;
                    if (wantedRefs[1] != null && wantedRefs[1].r) {
                        wantedRefs[1].b(false, false);
                        uiChanged = true;
                    }
                    if (wantedRefs[0] != null && wantedRefs[0].s != 0.0) {
                        wantedRefs[0].e(0.0, false);
                        uiChanged = true;
                    }
                    if (uiChanged && host.o != null) host.o.invalidate();
                }
                D4ExtClient.execAsync("ext_pl_never_wanted:" + (d.r ? 1 : 0), false, null);
            }
        });
        wantedRefs[2] = rbNeverWanted;
        if (rbNeverWanted != null) trackedToggles.add(rbNeverWanted);

        e.d rbRestricted = rebindBaseToggle(host, "misc_restricted", execToggle(host, "ext_misc_restricted:"));
        if (rbRestricted != null) trackedToggles.add(rbRestricted);

        // Unified Non-Blocking Streaming Teleport Engine — replaces base libd4trainer blocking LOAD_SCENE & 21x single-frame loops
        rebindBaseAction(host, "tp_forward", execAction(host, "ext_tp_forward", "Teleported 5m forward"));
        rebindBaseAction(host, "tp_waypoint", new e.a() {
            @Override public void a() {
                D4ExtClient.execAsync("ext_tp_waypoint", true, new D4ExtClient.ReplyCallback() {
                    @Override public void onReply(String res) {
                        if (res == null) return;
                        if (res.startsWith("-3|")) {
                            toastOnlineBlocked(host);
                        } else if ("NO_WAYPOINT".equals(res)) {
                            host.w(D4TLocale.tr("No active waypoint set"));
                        } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                            host.w(D4TLocale.tr("Waiting for Story Mode"));
                        } else {
                            host.w(D4TLocale.tr("Teleported to map waypoint"));
                        }
                    }
                });
            }
        });
        rebindBaseAction(host, "tp_objective", new e.a() {
            @Override public void a() {
                D4ExtClient.execAsync("ext_tp_objective", true, new D4ExtClient.ReplyCallback() {
                    @Override public void onReply(String res) {
                        if (res == null) return;
                        if (res.startsWith("-3|")) {
                            toastOnlineBlocked(host);
                        } else if ("NO_OBJECTIVE".equals(res)) {
                            host.w(D4TLocale.tr("No active mission objective"));
                        } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                            host.w(D4TLocale.tr("Waiting for Story Mode"));
                        } else {
                            host.w(D4TLocale.tr("Teleported to mission objective"));
                        }
                    }
                });
            }
        });
        final e.d rbTpX = rebindBaseSlider(host, "tp_x", new e.c() { @Override public void b(e.d d) {} });
        final e.d rbTpY = rebindBaseSlider(host, "tp_y", new e.c() { @Override public void b(e.d d) {} });
        final e.d rbTpZ = rebindBaseSlider(host, "tp_z", new e.c() { @Override public void b(e.d d) {} });
        if (rbTpX != null) trackedSliders.add(new TrackedSlider(rbTpX, 0.0));
        if (rbTpY != null) trackedSliders.add(new TrackedSlider(rbTpY, 0.0));
        if (rbTpZ != null) trackedSliders.add(new TrackedSlider(rbTpZ, 30.0));
        rebindBaseAction(host, "tp_apply", new e.a() {
            @Override public void a() {
                double x = (rbTpX != null) ? rbTpX.s : 0.0;
                double y = (rbTpY != null) ? rbTpY.s : 0.0;
                double z = (rbTpZ != null) ? rbTpZ.s : 30.0;
                String cmd = String.format(Locale.US, "ext_tp_xyz:%.2f:%.2f:%.2f", x, y, z);
                runWithFeedback(host, cmd, String.format(Locale.US, "Teleported to %.1f, %.1f, %.1f", x, y, z));
            }
        });
        // Built-in & MenuExtender Landmarks routed through non-blocking streaming teleport
        rebindBaseAction(host, "tp_lm_chiliad",        execAction(host, "ext_tp_xyz:450.70:5566.60:806.20",    "Teleported to Mount Chiliad Summit"));
        rebindBaseAction(host, "tp_lm_lsia",           execAction(host, "ext_tp_xyz:-1336.00:-3044.00:13.90", "Teleported to LSIA"));
        rebindBaseAction(host, "tp_lm_zancudo",        execAction(host, "ext_tp_xyz:-2047.40:3132.10:32.80",  "Teleported to Fort Zancudo"));
        rebindBaseAction(host, "tp_lm_michael",        execAction(host, "ext_tp_xyz:-852.40:160.00:65.60",    "Teleported to Michael's House"));
        rebindBaseAction(host, "tp_lm_franklin_hills", execAction(host, "ext_tp_xyz:7.10:536.60:176.00",      "Teleported to Franklin's House"));
        rebindBaseAction(host, "tp_lm_franklin_aunt",  execAction(host, "ext_tp_xyz:-14.30:-1441.20:31.10",   "Teleported to Forum Drive"));
        rebindBaseAction(host, "tp_lm_trevor",         execAction(host, "ext_tp_xyz:1985.50:3812.20:32.20",   "Teleported to Trevor's Trailer"));
        rebindBaseAction(host, "tp_lm_mazebank",       execAction(host, "ext_tp_xyz:-75.00:-818.20:326.20",   "Teleported to Maze Bank Roof"));
        rebindBaseAction(host, "tp_lm_pier",           execAction(host, "ext_tp_xyz:-1850.10:-1231.80:13.00", "Teleported to Del Perro Pier"));
        rebindBaseAction(host, "tp_lm_vinewood",       execAction(host, "ext_tp_xyz:711.40:1198.10:348.50",   "Teleported to Vinewood Sign"));
        rebindBaseAction(host, "tp_lm_observatory",    execAction(host, "ext_tp_xyz:-425.40:1123.60:325.90",  "Teleported to Observatory"));
        rebindBaseAction(host, "tp_lm_sandy",          execAction(host, "ext_tp_xyz:1747.00:3273.70:41.10",   "Teleported to Sandy Airfield"));
        rebindBaseAction(host, "tp_lm_paleto",         execAction(host, "ext_tp_xyz:-275.50:6228.70:31.70",   "Teleported to Paleto Bay"));
        rebindBaseAction(host, "tp_lm_prison",         execAction(host, "ext_tp_xyz:1679.00:2513.70:45.60",   "Teleported to Bolingbroke Penitentiary"));
        rebindBaseAction(host, "tp_lm_altruist",       execAction(host, "ext_tp_xyz:-1170.80:4926.60:224.20", "Teleported to Altruist Camp"));
        rebindBaseAction(host, "tp_lm_stripclub",      execAction(host, "ext_tp_xyz:126.10:-1278.60:29.30",   "Teleported to Vanilla Unicorn"));
        rebindBaseAction(host, "tp_lm_bank",           execAction(host, "ext_tp_xyz:255.80:217.00:101.70",    "Teleported to Pacific Standard Bank"));
        rebindBaseAction(host, "tp_lm_fib",            execAction(host, "ext_tp_xyz:135.70:-749.00:258.20",   "Teleported to FIB Roof"));
        rebindBaseAction(host, "tp_lm_humane",         execAction(host, "ext_tp_xyz:3614.40:3744.80:28.70",   "Teleported to Humane Labs"));
        rebindBaseAction(host, "tp_lm_lsc",            execAction(host, "ext_tp_xyz:-365.40:-131.80:38.70",   "Teleported to Los Santos Customs"));
        rebindBaseAction(host, "tp_lm_lester",         execAction(host, "ext_tp_xyz:1273.90:-1719.30:54.80",  "Teleported to Lester's House"));

        e.d rbTpGun = rebindBaseToggle(host, "wpn_tp_gun", execToggle(host, "ext_wpn_tp_gun:"));
        if (rbTpGun != null) trackedToggles.add(rbTpGun);

        // 2.5. MODEL CHANGER -> "Mods" AT THE VERY TOP + FULL CATEGORIZED PED CATALOG (v1.61.1 & v1.73.0 + GTA Online)
        // + Route all Model Changer presets & Input Model through ext_player_set_model so Wasted/Busted Auto-Restore Guard protects ALL models!
        if (host.e.f("player_model") != null) {
            ensureSubmenu(host.e, PedModScanner.SUBMENU_ID, "Mods", "player_model");
            addSubmenuLinkFront(host, "ext_pl_model_mods_link", "player_model", PedModScanner.SUBMENU_ID,
                    "Mods",
                    "Browse installed character & skin dlc.rpf mods.",
                    "mods dlc rpf skin character addon ped model");
            PedCatalog.registerCategories(host);
            rebindBaseText(host, "pl_model_input", new e.c() {
                @Override public void b(e.d d) {
                    String typed = (d != null && d.u != null) ? d.u.trim() : "";
                    if (d != null) d.u = "";
                    if (!typed.isEmpty()) {
                        applyPlayerModelChecked(host, typed);
                    }
                }
            });
            rebindBaseAction(host, "pl_model_rand", new e.a() {
                @Override public void a() {
                    D4ExtClient.execAsync("ext_wardrobe_random", true, new D4ExtClient.ReplyCallback() {
                        @Override public void onReply(String res) {
                            if (res == null) return;
                            if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                                host.w(D4TLocale.tr("Waiting for Story Mode"));
                            } else {
                                host.w(D4TLocale.tr("Randomized Ped Variation"));
                                syncWardrobeSelectors(host, false, 6);
                            }
                        }
                    });
                }
            });
        }

        // 2.6. WEAPON SELECTOR (INDIVIDUAL BUILT-IN WEAPONS) + MY ADD-ON WEAPONS (AUTO-DETECT + MANAGE LIST)
        WeaponCatalog.registerMenus(host);

        // 3. VEHICLE DOORS & PARTS SUBMENU (at TOP of Vehicle Options)
        ensureSubmenu(host.e, "veh_doors", "Vehicle Doors", "vehicle_ops");
        addSubmenuLinkFront(host, "ext_link_veh_doors", "vehicle_ops", "veh_doors",
                "Vehicle Doors",
                "Control doors, hood, trunk, front/rear bumpers, windows, roof & vehicle parts.",
                "doors hood trunk bumper windows roof parts detach");

        addAction(host, "ext_vd_visual", "veh_doors",
                "Visual Doors & Parts Panel",
                "Open the floating touch pill-grid to toggle doors, hood, trunk & bumpers live.",
                "visual grid doors panel touch", new e.a() {
                    @Override public void a() { VehicleDoorsOverlay.show(host); }
                });

        addSectionHeader(host, "ext_vd_hdr_doors", "veh_doors", "DOORS");
        addAction(host, "ext_vd_open_all", "veh_doors", "Open All Doors",
                "Opens all vehicle doors, hood & trunk.", "open all doors",
                execAction(host, "ext_veh_doors_open_all", "Opened All Doors"));
        addAction(host, "ext_vd_close_all", "veh_doors", "Close All Doors",
                "Closes all open doors, hood & trunk.", "close all doors",
                execAction(host, "ext_veh_doors_close_all", "Closed All Doors"));
        addAction(host, "ext_vd_fl", "veh_doors", "Front Left Door",
                "Opens or closes Front Left door.", "front left door",
                execAction(host, "ext_veh_door_toggle:0", "Toggled Front Left Door"));
        addAction(host, "ext_vd_fr", "veh_doors", "Front Right Door",
                "Opens or closes Front Right door.", "front right door",
                execAction(host, "ext_veh_door_toggle:1", "Toggled Front Right Door"));
        addAction(host, "ext_vd_rl", "veh_doors", "Rear Left Door",
                "Opens or closes Rear Left door.", "rear left door",
                execAction(host, "ext_veh_door_toggle:2", "Toggled Rear Left Door"));
        addAction(host, "ext_vd_rr", "veh_doors", "Rear Right Door",
                "Opens or closes Rear Right door.", "rear right door",
                execAction(host, "ext_veh_door_toggle:3", "Toggled Rear Right Door"));
        addAction(host, "ext_vd_hood", "veh_doors", "Hood",
                "Opens or closes vehicle hood.", "hood bonnet",
                execAction(host, "ext_veh_door_toggle:4", "Toggled Hood"));
        addAction(host, "ext_vd_trunk", "veh_doors", "Trunk",
                "Opens or closes vehicle trunk.", "trunk boot",
                execAction(host, "ext_veh_door_toggle:5", "Toggled Trunk"));
        addAction(host, "ext_vd_lock", "veh_doors", "Lock / Unlock Doors",
                "Toggles vehicle door lock state.", "lock unlock doors",
                execAction(host, "ext_veh_doors_lock", "Toggled Door Locks"));

        addSectionHeader(host, "ext_vd_hdr_parts", "veh_doors", "BUMPERS & BODY PARTS");
        addAction(host, "ext_vd_fbumper", "veh_doors", "Break Front Bumper",
                "Detaches the front bumper from your vehicle.", "front bumper break detach",
                execAction(host, "ext_veh_bumper_break:0", "Front Bumper Detached"));
        addAction(host, "ext_vd_rbumper", "veh_doors", "Break Rear Bumper",
                "Detaches the rear bumper from your vehicle.", "rear bumper break detach",
                execAction(host, "ext_veh_bumper_break:1", "Rear Bumper Detached"));
        addAction(host, "ext_vd_brk_fl", "veh_doors", "Detach Front Left Door",
                "Breaks off the Front Left door.", "detach break front left",
                execAction(host, "ext_veh_door_break:0", "Front Left Door Detached"));
        addAction(host, "ext_vd_brk_fr", "veh_doors", "Detach Front Right Door",
                "Breaks off the Front Right door.", "detach break front right",
                execAction(host, "ext_veh_door_break:1", "Front Right Door Detached"));
        addAction(host, "ext_vd_brk_rl", "veh_doors", "Detach Rear Left Door",
                "Breaks off the Rear Left door.", "detach break rear left",
                execAction(host, "ext_veh_door_break:2", "Rear Left Door Detached"));
        addAction(host, "ext_vd_brk_rr", "veh_doors", "Detach Rear Right Door",
                "Breaks off the Rear Right door.", "detach break rear right",
                execAction(host, "ext_veh_door_break:3", "Rear Right Door Detached"));
        addAction(host, "ext_vd_brk_hood", "veh_doors", "Detach Hood",
                "Breaks off the vehicle hood.", "detach break hood",
                execAction(host, "ext_veh_door_break:4", "Hood Detached"));
        addAction(host, "ext_vd_brk_trunk", "veh_doors", "Detach Trunk",
                "Breaks off the vehicle trunk.", "detach break trunk",
                execAction(host, "ext_veh_door_break:5", "Trunk Detached"));
        addAction(host, "ext_vd_roof", "veh_doors", "Convertible Roof",
                "Raises or lowers convertible roof.", "convertible roof top",
                execAction(host, "ext_veh_roof_toggle", "Toggled Convertible Roof"));
        addAction(host, "ext_vd_engine", "veh_doors", "Toggle Vehicle Engine",
                "Turns the vehicle engine on or off.", "engine toggle",
                execAction(host, "ext_veh_engine_toggle", "Toggled Engine"));
        addAction(host, "ext_vd_repair", "veh_doors", "Repair & Restore All Parts",
                "Repairs all detached doors, bumpers, windows & body damage.", "repair fix all parts",
                execAction(host, "ext_veh_fix_all", "Vehicle Repaired"));

        addSectionHeader(host, "ext_vd_hdr_win", "veh_doors", "WINDOWS & EXTRAS");
        addAction(host, "ext_vd_win_dn", "veh_doors", "Roll Down All Windows",
                "Rolls down all vehicle windows.", "windows down",
                execAction(host, "ext_veh_windows_down", "Windows Rolled Down"));
        addAction(host, "ext_vd_win_up", "veh_doors", "Roll Up All Windows",
                "Rolls up all vehicle windows.", "windows up",
                execAction(host, "ext_veh_windows_up", "Windows Rolled Up"));
        addAction(host, "ext_vd_win_sm", "veh_doors", "Smash All Windows",
                "Smashes all vehicle windows.", "smash windows",
                execAction(host, "ext_veh_windows_smash", "Windows Smashed"));
        addAction(host, "ext_vd_win_fx", "veh_doors", "Fix All Windows",
                "Repairs all broken vehicle windows.", "fix windows",
                execAction(host, "ext_veh_windows_fix", "Windows Fixed"));
        addAction(host, "ext_vd_windscr", "veh_doors", "Pop Out Windscreen",
                "Pops out the front windscreen.", "windscreen pop",
                execAction(host, "ext_veh_windscreen_pop", "Windscreen Popped"));
        for (int ex = 1; ex <= 6; ex++) {
            addAction(host, "ext_vd_ex_" + ex, "veh_doors", "Toggle Extra " + ex,
                    "Toggles vehicle extra component #" + ex + " (if supported by model).",
                    "vehicle extra " + ex,
                    execAction(host, "ext_veh_extra_toggle:" + ex, "Toggled Extra " + ex));
        }

        // 4. D4 CUSTOMS (Complete LSC Tuning, Body Parts, Paints, RGB, Wheels, Lights, Plates)
        String customsParent = host.e.f("veh_customs") != null ? "veh_customs" : "vehicle_ops";
        addSectionHeader(host, "ext_lsc_hdr", customsParent, "D4 CUSTOMS");
        addAction(host, "ext_lsc_max", customsParent, "Max Upgrade Vehicle",
                "Installs max Engine, Brakes, Transmission, Suspension, Armor, Turbo & Xenon.", "max lsc upgrade",
                execAction(host, "ext_lsc_max_upgrade", "Max Upgrades Applied"));
        addAction(host, "ext_lsc_brakes", customsParent, "Cycle Brakes", "Cycles brake upgrade levels.", "brakes", execModCycle(host, "ext_lsc_mod_cycle:12:1", "Brakes"));
        addAction(host, "ext_lsc_trans", customsParent, "Cycle Transmission", "Cycles transmission upgrades.", "transmission gearbox", execModCycle(host, "ext_lsc_mod_cycle:13:1", "Transmission"));
        addAction(host, "ext_lsc_susp", customsParent, "Cycle Suspension", "Cycles suspension height & stiffness.", "suspension lower", execModCycle(host, "ext_lsc_mod_cycle:15:1", "Suspension"));
        addAction(host, "ext_lsc_horn", customsParent, "Cycle Horn", "Cycles custom vehicle horns.", "horn sound", execModCycle(host, "ext_lsc_mod_cycle:14:1", "Horn"));
        addAction(host, "ext_lsc_spoiler", customsParent, "Cycle Spoiler", "Cycles vehicle spoiler mods.", "spoiler", execModCycle(host, "ext_lsc_mod_cycle:0:1", "Spoiler"));
        addAction(host, "ext_lsc_fbumper", customsParent, "Cycle Front Bumper", "Cycles front bumper mods.", "front bumper", execModCycle(host, "ext_lsc_mod_cycle:1:1", "Front Bumper"));
        addAction(host, "ext_lsc_rbumper", customsParent, "Cycle Rear Bumper", "Cycles rear bumper mods.", "rear bumper", execModCycle(host, "ext_lsc_mod_cycle:2:1", "Rear Bumper"));
        addAction(host, "ext_lsc_skirts", customsParent, "Cycle Side Skirts", "Cycles side skirt mods.", "skirts", execModCycle(host, "ext_lsc_mod_cycle:3:1", "Side Skirts"));
        addAction(host, "ext_lsc_exhaust", customsParent, "Cycle Exhaust", "Cycles exhaust mods.", "exhaust", execModCycle(host, "ext_lsc_mod_cycle:4:1", "Exhaust"));
        addAction(host, "ext_lsc_cage", customsParent, "Cycle Roll Cage / Frame", "Cycles chassis & roll cage mods.", "roll cage frame", execModCycle(host, "ext_lsc_mod_cycle:5:1", "Roll Cage"));
        addAction(host, "ext_lsc_grille", customsParent, "Cycle Grille", "Cycles grille mods.", "grille", execModCycle(host, "ext_lsc_mod_cycle:6:1", "Grille"));
        addAction(host, "ext_lsc_hood", customsParent, "Cycle Hood", "Cycles hood mods.", "hood", execModCycle(host, "ext_lsc_mod_cycle:7:1", "Hood"));
        addAction(host, "ext_lsc_fender", customsParent, "Cycle Fender", "Cycles left/right fender mods.", "fender", execModCycle(host, "ext_lsc_mod_cycle:8:1", "Fender"));
        addAction(host, "ext_lsc_roof", customsParent, "Cycle Roof", "Cycles roof mods.", "roof", execModCycle(host, "ext_lsc_mod_cycle:10:1", "Roof"));
        addAction(host, "ext_lsc_rims", customsParent, "Cycle Wheels / Rims", "Cycles rim styles in selected wheel category.", "rims wheels", execModCycle(host, "ext_lsc_mod_cycle:23:1", "Wheels"));
        addAction(host, "ext_lsc_livery", customsParent, "Cycle Livery", "Cycles vehicle liveries.", "livery", execModCycle(host, "ext_lsc_livery_cycle", "Livery"));
        trackedToggles.add(addToggle(host, "ext_lsc_turbo", customsParent, "Turbo Tuning", "Enables turbocharger tuning.", "turbo",
                execToggle(host, "ext_lsc_toggle:18:")));
        trackedToggles.add(addToggle(host, "ext_lsc_xenon", customsParent, "Xenon Headlights", "Enables Xenon headlights.", "xenon",
                execToggle(host, "ext_lsc_toggle:22:")));
        addOption(host, "ext_lsc_xenon_col", customsParent, "Xenon Color", "Sets Xenon headlight color.", "xenon color", XENON_COLORS,
                execOption(host, "ext_lsc_xenon_color:"));
        addOption(host, "ext_lsc_lights", customsParent, "Headlights Mode", "Normal, Always On, High Beams, or Off.", "headlights beam", HEADLIGHT_MODES,
                execOption(host, "ext_lsc_headlights:"));
        addOption(host, "ext_lsc_tint", customsParent, "Window Tint", "Sets vehicle window tint.", "tint window", WINDOW_TINTS,
                execOption(host, "ext_lsc_window_tint:"));

        addSectionHeader(host, "ext_lsc_hdr_paint", customsParent, "PAINT & WHEELS");
        addOption(host, "ext_lsc_paint", customsParent, "Primary Paint", "Sets primary paint color.", "primary paint color", PAINT_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        int pid = PAINT_IDS[Math.max(0, Math.min(PAINT_IDS.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_paint_pri:" + pid, null);
                    }
                });
        addOption(host, "ext_lsc_paint_s", customsParent, "Secondary Paint", "Sets secondary paint color.", "secondary paint color", PAINT_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        int pid = PAINT_IDS[Math.max(0, Math.min(PAINT_IDS.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_paint_sec:" + pid, null);
                    }
                });
        addOption(host, "ext_lsc_pearl", customsParent, "Pearlescent Tint", "Sets metallic pearlescent sheen color.", "pearlescent paint", PAINT_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        int pid = PAINT_IDS[Math.max(0, Math.min(PAINT_IDS.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_pearl:" + pid, null);
                    }
                });
        addOption(host, "ext_lsc_whlcol", customsParent, "Wheel Rim Color", "Sets alloy rim color.", "wheel rim color", PAINT_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        int pid = PAINT_IDS[Math.max(0, Math.min(PAINT_IDS.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_wheel_color:" + pid, null);
                    }
                });
        addOption(host, "ext_lsc_finish", customsParent, "Paint Finish", "Normal, Metallic, Pearl, Matte, Metal, or Chrome.", "paint finish matte chrome", PAINT_FINISHES,
                execOption(host, "ext_lsc_paint_finish:"));
        addOption(host, "ext_lsc_rgb", customsParent, "Custom RGB Paint", "Applies custom RGB paint preset or resets to standard.", "custom rgb paint", RGB_PRESET_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        int[] c = RGB_PRESETS[Math.max(0, Math.min(RGB_PRESETS.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_custom_rgb:" + c[0] + ":" + c[1] + ":" + c[2], null);
                    }
                });
        addOption(host, "ext_lsc_neon", customsParent, "Neon Underglow", "Sets 4-side underglow neons.", "neon underglow", NEON_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        e.d rainbow = host.e.b.get("ext_veh_rb_neon");
                        if (rainbow != null && rainbow.r) rainbow.b(false, false);
                        int[] c = NEON_RGB[Math.max(0, Math.min(NEON_RGB.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_neon:" + c[0] + ":" + c[1] + ":" + c[2] + ":" + c[3], null);
                    }
                });
        addOption(host, "ext_lsc_wheels", customsParent, "Wheel Type", "Sets wheel category.", "wheels rims", WHEEL_TYPES,
                execOption(host, "ext_lsc_wheel_type:"));
        addOption(host, "ext_lsc_smoke", customsParent, "Tyre Smoke Color", "Sets custom burnout tyre smoke color.", "tyre smoke burnout", TYRE_SMOKE_NAMES,
                new e.c() {
                    @Override public void b(e.d d) {
                        int[] c = TYRE_SMOKE_RGB[Math.max(0, Math.min(TYRE_SMOKE_RGB.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_tyre_smoke:" + c[0] + ":" + c[1] + ":" + c[2], null);
                    }
                });
        trackedToggles.add(addToggle(host, "ext_lsc_bp_tyres", customsParent, "Bulletproof Tyres", "Prevents tyres from bursting.", "bulletproof tyres",
                execToggle(host, "ext_lsc_bulletproof:")));
        addOption(host, "ext_lsc_plate", customsParent, "Plate Style", "Sets license plate style.", "plate", PLATE_STYLES,
                execOption(host, "ext_lsc_plate_style:"));
        addOption(host, "ext_lsc_platetxt", customsParent, "Plate Text Preset", "Sets custom license plate text.", "plate text custom", PLATE_PRESETS,
                new e.c() {
                    @Override public void b(e.d d) {
                        String t = PLATE_PRESETS[Math.max(0, Math.min(PLATE_PRESETS.length - 1, d.t))];
                        runWithFeedback(host, "ext_lsc_plate_text:" + t, null);
                    }
                });
        addSlider(host, "ext_lsc_dirt", customsParent, "Vehicle Dirt Level",
                "Sets vehicle mud & dirt level (0 = spotless, 15 = muddy).", "dirt clean wash mud", 0.0, 15.0, 1.0, 0, 0.0, "",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_lsc_dirt:" + d.s, false, null); } });

        // 4.5. NITROUS SUBMENU (placed directly below D4 Customs in Vehicle Options)
        ensureSubmenu(host.e, "veh_nitrous", "Nitrous", "vehicle_ops");
        addSubmenuLink(host, "ext_link_veh_nitrous", "vehicle_ops", "veh_nitrous",
                "Nitrous",
                "Configure on-screen Nitrous boost, power level, flame color, control mode & indicator position.",
                "nitrous nos boost turbo flame color indicator");

        final e.d nosToggleItem = addToggle(host, "ext_nos_toggle", "veh_nitrous",
                "Nitro / NOS",
                "Enable Nitrous system (shows NOS button & indicator automatically while driving).",
                "nitro nos enable toggle boost",
                NitroSpeedoHud.isNitroEnabled(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setNitroEnabled(d.r);
                    }
                });
        final e.d nosLevelItem = addOption(host, "ext_nos_level", "veh_nitrous",
                "Boost Level",
                "Select boost intensity: 1 STREET (+20%), 2 RACE (+40%), 3 OVERDRIVE (+70%), 4 HYPER (+100%), or 5 EXTREME (+150%).",
                "nitro boost level street race overdrive hyper extreme power",
                NitroSpeedoHud.NOS_LEVEL_LABELS, NitroSpeedoHud.getNitroLevel(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setNitroLevel(d.t);
                    }
                });
        final e.d nosColorItem = addOption(host, "ext_nos_color", "veh_nitrous",
                "NOS Color",
                "Changes both exhaust flame particle color and Nitro indicator bar color live.",
                "nitro nos color flame exhaust indicator",
                NitroSpeedoHud.NOS_COLOR_LABELS, NitroSpeedoHud.getNitroColorIndex(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setNitroColor(d.t);
                    }
                });
        final e.d nosCtrlItem = addOption(host, "ext_nos_ctrl", "veh_nitrous",
                "Nitro Controls",
                "Hold Toggle: active while held; Touch Toggle: tap once ON, tap again OFF.",
                "nitro controls hold touch toggle",
                NitroSpeedoHud.NOS_CTRL_LABELS, NitroSpeedoHud.getNitroControlMode(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setNitroControlMode(d.t);
                    }
                });
        final e.d nosGpBtnItem = addOption(host, "ext_nos_gp_btn", "veh_nitrous",
                "Gamepad Nitro Button",
                "Controller button to fire Nitrous while driving (supports Hold & Touch Toggle with RT gas and steering).",
                "nitro gamepad controller button trigger l3 r3 rb lb",
                NitroSpeedoHud.NOS_GP_BTN_LABELS, NitroSpeedoHud.getNitroGpButtonIndex(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setNitroGpButtonIndex(d.t);
                        updateGuideNitroBtnLabel(host);
                    }
                });
        final e.d nosPosItem = addOption(host, "ext_nos_pos", "veh_nitrous",
                "Indicator Position",
                "Select screen corner for the Nitro indicator capsule (safe-area aware).",
                "nitro indicator position corner top bottom left right",
                NitroSpeedoHud.CORNER_LABELS, NitroSpeedoHud.getNitroPosition(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setNitroPosition(d.t);
                    }
                });

        addAction(host,"ext_nos_custom","veh_nitrous","Custom Position",
                "Drag the indicator anywhere on the screen.","nitro position hud",()->NitroSpeedoHud.editPosition(true));
        // Consolidate all other nitro & boost features into the Nitrous submenu
        addSectionHeader(host, "ext_nos_hdr_extra", "veh_nitrous", "EXTRA NITRO & BOOSTS");
        addAction(host, "ext_veh_nitro", "veh_nitrous", "Instant Nitro Boost",
                "Surges current vehicle forward with instant nitrous speed.", "nitro boost turbo speed",
                execAction(host, "ext_veh_nitro_boost", "Nitro Boost!"));
        moveBaseItemToSubmenu(host.e, "veh_horn_boost", "veh_nitrous",
                "Main > Vehicle Options > Nitrous > Race Boost On Horn");
        trackedToggles.add(addToggle(host, "ext_veh_inf_rkt", "veh_nitrous", "Infinite Rocket Boost",
                "Unlimited Nitrous tank & instant rocket boost recharge for Oppressor, Vigilante & Rocket Voltic.",
                "infinite rocket boost nitrous nos oppressor",
                execToggle(host, "ext_veh_inf_rocket:")));

        // 4.6. NEW MINIMALIST SPEEDOMETER SUBMENU (ONLY 3 options: Speedometer ON/OFF, Speed Unit, Position — zero Digital/Analogue!)
        ensureSubmenu(host.e, "veh_speedos", "Speedometers", "vehicle_ops");
        e.l speedoSub = host.e.f("veh_speedos");
        if (speedoSub != null && speedoSub.d != null) {
            for (e.d oldItem : new ArrayList<>(speedoSub.d)) {
                if (oldItem != null && oldItem.a != null) {
                    host.e.b.remove(oldItem.a);
                }
            }
            speedoSub.d.clear();
        }
        final e.d speedoOnItem = addToggle(host, "veh_speedo_on", "veh_speedos",
                "Speedometer",
                "Show minimalist floating speedometer overlay while inside a vehicle.",
                "speedometer speed hud on off toggle",
                NitroSpeedoHud.isSpeedoEnabled(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setSpeedoEnabled(d.r);
                    }
                });
        final e.d speedoUnitItem = addOption(host, "veh_speedo_unit", "veh_speedos",
                "Speed Unit",
                "Choose speedometer unit (KM/H or MPH).",
                "speedo unit kmh mph",
                NitroSpeedoHud.SPEEDO_UNIT_LABELS, NitroSpeedoHud.getSpeedoUnitIndex(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setSpeedoUnit(d.t);
                    }
                });
        final e.d speedoPosItem = addOption(host, "veh_speedo_pos", "veh_speedos",
                "Speedometer Position",
                "Select screen corner for the Speedometer overlay (stacks cleanly with Nitro indicator).",
                "speedometer position corner top bottom left right",
                NitroSpeedoHud.CORNER_LABELS, NitroSpeedoHud.getSpeedoPosition(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setSpeedoPosition(d.t);
                    }
                });
        addAction(host,"veh_speedo_custom","veh_speedos","Custom Position",
                "Drag the indicator anywhere on the screen.","speedometer position hud",()->NitroSpeedoHud.editPosition(false));
        final e.d speedoNumColItem = addOption(host, "veh_speedo_num_col", "veh_speedos",
                "Speed Number Color",
                "Customize the color of the Speedometer digits live.",
                "speedometer number digit color custom warna angka",
                NitroSpeedoHud.SPEEDO_NUM_COLOR_LABELS, NitroSpeedoHud.getSpeedoNumColorIndex(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setSpeedoNumColor(d.t);
                    }
                });
        final e.d speedoUnitColItem = addOption(host, "veh_speedo_unit_col", "veh_speedos",
                "Speed Unit Color",
                "Customize the color of the Speedometer unit label (KM/H or MPH) live.",
                "speedometer unit label color custom warna satuan",
                NitroSpeedoHud.SPEEDO_UNIT_COLOR_LABELS, NitroSpeedoHud.getSpeedoUnitColorIndex(),
                new e.c() {
                    @Override public void b(e.d d) {
                        NitroSpeedoHud.setSpeedoUnitColor(d.t);
                    }
                });

        NitroSpeedoHud.bindMenuItems(
                speedoOnItem, speedoUnitItem, speedoPosItem, speedoNumColItem, speedoUnitColItem,
                nosToggleItem, nosLevelItem, nosColorItem, nosCtrlItem, nosGpBtnItem, nosPosItem);

        // 5. VEHICLE EXTRAS
        // 5. VEHICLE EXTRAS (reordered cleanly into Vehicle Options below)
        addAction(host, "ext_veh_saveable", "vehicle_ops", "Make Vehicle Saveable (Garage)",
                "Marks current vehicle as player-owned & releases mission lock so it saves cleanly in safehouse garages.",
                "garage save vehicle own persist fix",
                execAction(host, "ext_veh_make_saveable", "Vehicle ready to save in garage"));
        trackedToggles.add(addToggle(host, "ext_veh_fly_t", "vehicle_ops", "Vehicle Fly (Touch Controls)",
                "Fly any vehicle with custom on-screen Touch Controls.", "fly vehicle air touch",
                new e.c() {
                    @Override public void b(final e.d item) {
                        if (item.r) {
                            exitOtherTouchHudMode(TouchControlHud.MODE_VEHFLY);
                            runWithFeedback(host, "ext_veh_fly:1", null);
                            if (host.u) host.g();
                            TouchControlHud.show(host, TouchControlHud.MODE_VEHFLY, new Runnable() {
                                @Override public void run() {
                                    item.b(false, false);
                                    D4ExtClient.execAsync("ext_veh_fly:0", false, null);
                                    if (host.o != null) host.o.invalidate();
                                }
                            });
                        } else {
                            runWithFeedback(host, "ext_veh_fly:0", null);
                            dismissTouchHudIfMode(TouchControlHud.MODE_VEHFLY);
                        }
                    }
                }));
        addAction(host, "ext_veh_stop", "vehicle_ops", "Instant Full Brake",
                "Brings current vehicle to an immediate dead stop.", "stop brake instant",
                execAction(host, "ext_veh_instant_stop", "Vehicle Stopped"));
        trackedToggles.add(addToggle(host, "ext_veh_rb_neon", "vehicle_ops", "Rainbow Neon Underglow",
                "Continuously cycles RGB colors across all 4 underglow neons.", "rainbow neon underglow",
                execToggle(host, "ext_veh_rainbow_neon:")));
        trackedToggles.add(addToggle(host, "ext_veh_drift", "vehicle_ops", "Drift / Low Grip Mode",
                "Reduces tyre grip for smooth drifting.", "drift low grip slide",
                execToggle(host, "ext_veh_reduce_grip:")));
        trackedToggles.add(addToggle(host, "ext_veh_strong", "vehicle_ops", "Heavy Armor & Strong Axles",
                "Prevents wheel bend and adds heavy crash resistance.", "strong axles heavy armor",
                execToggle(host, "ext_veh_strong_axles:")));
        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_veh_torque", "vehicle_ops", "Torque Multiplier",
                "Multiplies vehicle engine torque.", "torque power mult", 1.0, 20.0, 0.5, 1, 1.0, "x",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_veh_torque_mult:" + d.s, false, null); } }), 1.0));
        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_veh_topspeed", "vehicle_ops", "Top Speed Boost",
                "Increases vehicle top speed multiplier.", "top speed boost", 0.0, 200.0, 10.0, 0, 0.0, "%",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_veh_power_mult:" + d.s, false, null); } }), 0.0));
        addAction(host, "ext_veh_seat", "vehicle_ops", "Switch Vehicle Seat",
                "Cycles between driver & passenger seats in your current vehicle.", "switch seat passenger",
                execAction(host, "ext_veh_switch_seat", "Switched Seat"));
        addAction(host, "ext_veh_clone_act", "vehicle_ops", "Clone Vehicle", "Spawns an exact clone of your vehicle nearby.", "clone duplicate",
                execAction(host, "ext_veh_clone", "Vehicle Cloned"));
        addAction(host, "ext_veh_flip_act", "vehicle_ops", "Flip Upright", "Places your vehicle upright on the ground.", "flip upright",
                execAction(host, "ext_veh_flip_upright", "Vehicle Flipped Upright"));
        addAction(host, "ext_veh_alarm", "vehicle_ops", "Trigger Vehicle Alarm", "Triggers the car alarm siren & lights.", "alarm siren",
                execAction(host, "ext_veh_alarm", "Alarm Triggered"));
        trackedToggles.add(addToggle(host, "ext_veh_intlight", "vehicle_ops", "Interior Light", "Toggles interior cabin light.", "interior light",
                execToggle(host, "ext_veh_interior_light:")));
        trackedToggles.add(addToggle(host, "ext_veh_siren_t", "vehicle_ops", "Vehicle Siren", "Toggles emergency siren.", "siren",
                execToggle(host, "ext_veh_siren:")));
        trackedOptions.add(addOption(host, "ext_veh_sig", "vehicle_ops", "Turn Signals", "Controls left/right/hazard turn signals.", "turn signal hazard", SIGNALS,
                execOption(host, "ext_veh_indicators:")));
        addAction(host, "ext_veh_burst_t", "vehicle_ops", "Burst All Tyres", "Bursts all tyres on current vehicle.", "burst tyre",
                execAction(host, "ext_veh_tyre_burst", "All Tyres Burst"));
        addAction(host, "ext_veh_fix_t", "vehicle_ops", "Fix All Tyres", "Repairs all tyres on current vehicle.", "fix tyre",
                execAction(host, "ext_veh_tyre_fix", "All Tyres Fixed"));

        // 6. PLAYER EXTRAS + PROOFS + SPEECH + SCENARIOS + PTFX
        trackedToggles.add(addToggle(host, "ext_freecam_t", "player_ops", "FreeCam (Touch Controls)",
                "Detach camera and explore freely: swipe screen to look + touch Move/Altitude/TP controls.", "freecam camera fly touch swipe",
                new e.c() {
                    @Override public void b(final e.d item) {
                        if (item.r) {
                            exitOtherTouchHudMode(TouchControlHud.MODE_FREECAM);
                            runWithFeedback(host, "ext_freecam:1", null);
                            if (host.u) host.g();
                            TouchControlHud.show(host, TouchControlHud.MODE_FREECAM, new Runnable() {
                                @Override public void run() {
                                    item.b(false, false);
                                    D4ExtClient.execAsync("ext_freecam:0", false, null);
                                    if (host.o != null) host.o.invalidate();
                                }
                            });
                        } else {
                            runWithFeedback(host, "ext_freecam:0", null);
                            dismissTouchHudIfMode(TouchControlHud.MODE_FREECAM);
                        }
                        if (host.o != null) host.o.invalidate();
                    }
                }));
        trackedToggles.add(addToggle(host, "ext_noclip_t", "player_ops", "No-Clip Air Walk (Touch Controls)",
                "Pass through walls and fly using custom Touch Controls.", "noclip air walk fly touch",
                new e.c() {
                    @Override public void b(final e.d item) {
                        if (item.r) {
                            exitOtherTouchHudMode(TouchControlHud.MODE_NOCLIP);
                            runWithFeedback(host, "ext_noclip:1", null);
                            if (host.u) host.g();
                            TouchControlHud.show(host, TouchControlHud.MODE_NOCLIP, new Runnable() {
                                @Override public void run() {
                                    item.b(false, false);
                                    D4ExtClient.execAsync("ext_noclip:0", false, null);
                                    if (host.o != null) host.o.invalidate();
                                }
                            });
                        } else {
                            runWithFeedback(host, "ext_noclip:0", null);
                            dismissTouchHudIfMode(TouchControlHud.MODE_NOCLIP);
                        }
                    }
                }));

        // Submenu: Damage Proofs
        ensureSubmenu(host.e, "pl_proofs", "Damage Proofs", "player_ops");
        addSubmenuLink(host, "ext_pl_proofs_link", "player_ops", "pl_proofs",
                "Damage Proofs", "Toggle individual Bullet, Fire, Explosion, Collision, Melee & Drown immunities.", "proofs bullet fire explosion melee drown");
        trackedToggles.add(addToggle(host, "ext_prf_bullet", "pl_proofs", "Bulletproof", "Immune to gunfire damage.", "bullet proof", execToggle(host, "ext_pl_proof:0:")));
        trackedToggles.add(addToggle(host, "ext_prf_fire", "pl_proofs", "Fireproof", "Immune to fire & flames.", "fire proof", execToggle(host, "ext_pl_proof:1:")));
        trackedToggles.add(addToggle(host, "ext_prf_exp", "pl_proofs", "Explosion-Proof", "Immune to explosions & RPGs.", "explosion proof", execToggle(host, "ext_pl_proof:2:")));
        trackedToggles.add(addToggle(host, "ext_prf_coll", "pl_proofs", "Collision-Proof", "Immune to vehicle crashes & falls.", "collision crash proof", execToggle(host, "ext_pl_proof:3:")));
        trackedToggles.add(addToggle(host, "ext_prf_melee", "pl_proofs", "Melee-Proof", "Immune to punches & melee attacks.", "melee proof", execToggle(host, "ext_pl_proof:4:")));
        trackedToggles.add(addToggle(host, "ext_prf_drown", "pl_proofs", "Drown-Proof", "Immune to drowning underwater.", "drown water proof", execToggle(host, "ext_pl_proof:5:")));
        trackedToggles.add(addToggle(host, "ext_prf_head", "pl_proofs", "Headshot Proof", "Disables critical headshot damage.", "headshot critical proof", execToggle(host, "ext_pl_no_headshot:")));

        // Submenu: Speech Player
        ensureSubmenu(host.e, "pl_speech", "Speech Player", "player_ops");
        addSubmenuLink(host, "ext_pl_speech_link", "player_ops", "pl_speech",
                "Speech Player", "Play protagonist ambient voice lines on command.", "speech voice dialogue talk");
        addAction(host, "ext_sp_hi", "pl_speech", "Say Hello", "Plays friendly greeting.", "hi hello", execAction(host, "ext_pl_speech:GENERIC_HI", null));
        addAction(host, "ext_sp_bye", "pl_speech", "Say Goodbye", "Plays goodbye line.", "bye", execAction(host, "ext_pl_speech:GENERIC_BYE", null));
        addAction(host, "ext_sp_thx", "pl_speech", "Say Thanks", "Plays thank you line.", "thanks", execAction(host, "ext_pl_speech:GENERIC_THANKS", null));
        addAction(host, "ext_sp_ins", "pl_speech", "Insult", "Plays aggressive insult.", "insult taunt", execAction(host, "ext_pl_speech:GENERIC_INSULT_HIGH", null));
        addAction(host, "ext_sp_cur", "pl_speech", "Curse / Swear", "Plays angry curse line.", "curse swear", execAction(host, "ext_pl_speech:GENERIC_CURSE_HIGH", null));
        addAction(host, "ext_sp_war", "pl_speech", "Battle Cry", "Plays combat war cry.", "war battle cry", execAction(host, "ext_pl_speech:GENERIC_WAR_CRY", null));
        addAction(host, "ext_sp_chr", "pl_speech", "Cheer", "Plays celebration cheer.", "cheer happy", execAction(host, "ext_pl_speech:GENERIC_CHEER", null));
        addAction(host, "ext_sp_shk", "pl_speech", "Shocked", "Plays shocked reaction.", "shocked", execAction(host, "ext_pl_speech:GENERIC_SHOCKED_HIGH", null));

        // Animation Add-On (at VERY TOP of Animations submenu) + Playback Style + 61 Built-in In-Game Animations!
        String animParent = host.e.f("player_anims") != null ? "player_anims" : "player_ops";
        ensureSubmenu(host.e, AnimAddOnPanel.SUBMENU_ADDONS, "Animation Add-On", animParent);
        ensureSubmenu(host.e, AnimAddOnPanel.SUBMENU_MANAGE, "Manage Animation List", AnimAddOnPanel.SUBMENU_ADDONS);
        addSubmenuLinkFront(host, "ext_anim_addons_link", animParent, AnimAddOnPanel.SUBMENU_ADDONS,
                "Animation Add-On", "Auto-detect & play custom add-on animation packs (.ycd).",
                "animation addon mod custom emote dance ycd");
        rebindBaseAction(host, "pl_anim_stop", new e.a() {
            @Override public void a() { AnimAddOnPanel.stopAnim(host); }
        });
        e.d animModeOpt = addOption(host, "ext_pl_anim_mode", animParent, "Animation Style",
                "Controls playback mode for clip animations (Full Body Loop / Upper Body Walk / Play Once).",
                "animation style loop upper body once playback",
                AnimAddOnPanel.PLAYBACK_MODE_LABELS,
                new e.c() {
                    @Override public void b(e.d d) {
                        AnimAddOnPanel.setPlaybackMode(host.c, d.t);
                    }
                });
        if (animModeOpt != null) {
            animModeOpt.t = AnimAddOnPanel.getPlaybackMode(host.c);
        }

        // Section 1: Dance & Party
        addSectionHeader(host, "ext_pl_anim_hdr_dance", animParent, "DANCE & PARTY");
        addClipAnim(host, "ext_pl_anim_club1", animParent, "Club Dance 1", "Groovy nightclub dance loop.", "dance club party", "misschinese2_crystalmazemcs1_cs", "dance_loop_tao");
        addClipAnim(host, "ext_pl_anim_club2", animParent, "Club Dance 2", "Upbeat party dance loop.", "dance club groove", "special_ped@mountain_dancer@monologue_3@monologue_3a", "mnt_dnc_buttwag");
        addClipAnim(host, "ext_pl_anim_silly", animParent, "Silly Dance", "Playful clown dance steps.", "dance funny silly", "move_clown@p_m_two_idles@", "fidget_short_dance");
        addClipAnim(host, "ext_pl_anim_dj", animParent, "DJ Mix", "DJ turntable mixing hands.", "dj music club mix", "anim@mp_player_intupperdj", "idle_a");
        addClipAnim(host, "ext_pl_anim_airg", animParent, "Air Guitar", "Rock out on invisible guitar.", "air guitar rock music", "anim@mp_player_intupperair_guitar", "idle_a");
        addClipAnim(host, "ext_pl_anim_airs", animParent, "Air Synth", "Play invisible keyboard synth.", "air synth keyboard music", "anim@mp_player_intupperair_synth", "idle_a");
        addAction(host, "ext_pl_anim_cheer", animParent, "Cheering", "Claps and cheers enthusiastically.", "cheer clap happy party", execAction(host, "ext_pl_scenario:WORLD_HUMAN_CHEERING", null));
        addAction(host, "ext_pl_anim_clapw", animParent, "Clap & Watch", "Watches show while clapping.", "clap watch cheer crowd", execAction(host, "ext_pl_scenario:WORLD_HUMAN_STRIP_WATCH_STAND", null));

        // Section 2: Emotes & Gestures
        addSectionHeader(host, "ext_pl_anim_hdr_emote", animParent, "EMOTES & GESTURES");
        addClipAnim(host, "ext_pl_anim_salute", animParent, "Salute", "Military salute gesture.", "salute respect military emote", "anim@mp_player_intuppersalute", "idle_a");
        addClipAnim(host, "ext_pl_anim_wave", animParent, "Wave Hello", "Friendly waving greeting.", "wave hi hello greeting emote", "friends@frj@ig_1", "wave_a");
        addClipAnim(host, "ext_pl_anim_thumb", animParent, "Thumbs Up", "Gives an approving thumbs up.", "thumbs up ok like emote", "anim@mp_player_intupperthumbs_up", "idle_a");
        addClipAnim(host, "ext_pl_anim_peace", animParent, "Peace Sign", "Flashes two-finger peace sign.", "peace victory sign emote", "anim@mp_player_intupperpeace", "idle_a");
        addClipAnim(host, "ext_pl_anim_palm", animParent, "Facepalm", "Slaps forehead in disbelief.", "facepalm fail sigh emote", "anim@mp_player_intupperface_palm", "idle_a");
        addClipAnim(host, "ext_pl_anim_sclap", animParent, "Slow Clap", "Sarcastic slow applause.", "slow clap sarcastic emote", "anim@mp_player_intupperslow_clap", "idle_a");
        addClipAnim(host, "ext_pl_anim_jazz", animParent, "Jazz Hands", "Energetic jazz hands flourish.", "jazz hands emote", "anim@mp_player_intupperjazz_hands", "idle_a");
        addClipAnim(host, "ext_pl_anim_noway", animParent, "No Way", "Shakes head and waves no.", "no way refuse shake head", "anim@mp_player_intupperno_way", "idle_a");
        addClipAnim(host, "ext_pl_anim_knuck", animParent, "Knuckle Crunch", "Cracks knuckles before a fight.", "knuckle crack fight emote", "anim@mp_player_intupperknuckle_crunch", "idle_a");
        addClipAnim(host, "ext_pl_anim_bird", animParent, "Middle Finger", "Rude middle finger taunt.", "finger bird taunt rude", "anim@mp_player_intupperfinger", "idle_a");
        addClipAnim(host, "ext_pl_anim_chick", animParent, "Chicken Taunt", "Flaps arms to mock opponent.", "chicken taunt mock funny", "anim@mp_player_intupperchicken_taunt", "idle_a");
        addClipAnim(host, "ext_pl_anim_kiss", animParent, "Blow Kiss", "Blows a kiss celebration.", "kiss blow emote love", "anim@mp_player_intcelebrationmale@finger_kiss", "finger_kiss");
        addClipAnim(host, "ext_pl_anim_bro", animParent, "Bro Love", "Friendly fist-pump celebration.", "bro love fist pump celebrate", "anim@mp_player_intcelebrationmale@bro_love", "bro_love");
        addClipAnim(host, "ext_pl_anim_freak", animParent, "Freakout", "Dramatic panic freakout celebration.", "freakout panic crazy emote", "anim@mp_player_intcelebrationmale@freakout", "freakout");

        // Section 3: Fitness & Sports
        addSectionHeader(host, "ext_pl_anim_hdr_fit", animParent, "FITNESS & SPORTS");
        addAction(host, "ext_pl_anim_flex", animParent, "Flex Muscles", "Shows off biceps and muscles.", "flex muscle gym fitness", execAction(host, "ext_pl_scenario:WORLD_HUMAN_MUSCLE_FLEX", null));
        addAction(host, "ext_pl_anim_jog", animParent, "Jog in Place", "Warmup jogging on the spot.", "jog run cardio fitness", execAction(host, "ext_pl_scenario:WORLD_HUMAN_JOG_STANDING", null));
        addClipAnim(host, "ext_pl_anim_stretch", animParent, "Stretching", "Athletic warmup stretches.", "stretch warmup sport fitness", "mini@triathlon", "idle_e");
        addClipAnim(host, "ext_pl_anim_box", animParent, "Shadow Boxing", "Throws quick boxing punches.", "boxing punch fight training", "anim@mp_player_intcelebrationmale@shadow_boxing", "shadow_boxing");
        addClipAnim(host, "ext_pl_anim_karate", animParent, "Karate Chops", "Performs martial arts chops.", "karate kungfu martial arts", "anim@mp_player_intcelebrationmale@karate_chops", "karate_chops");

        // Section 4: Chill & Lifestyle
        addSectionHeader(host, "ext_pl_anim_hdr_chill", animParent, "CHILL & LIFESTYLE");
        addAction(host, "ext_sc_coff", animParent, "Drink Coffee", "Holds and sips coffee.", "coffee drink scenario", execAction(host, "ext_pl_scenario:WORLD_HUMAN_AA_COFFEE", null));
        addAction(host, "ext_pl_anim_beer", animParent, "Drink Beer", "Drinks a bottle of beer.", "beer drink alcohol chill", execAction(host, "ext_pl_scenario:WORLD_HUMAN_DRINKING", null));
        addAction(host, "ext_pl_anim_weed", animParent, "Smoke Joint", "Stands and smokes a joint.", "smoke joint weed chill", execAction(host, "ext_pl_scenario:WORLD_HUMAN_SMOKING_POT", null));
        addAction(host, "ext_pl_anim_phone", animParent, "Text on Phone", "Checks and texts on smartphone.", "phone mobile text chill", execAction(host, "ext_pl_scenario:WORLD_HUMAN_STAND_MOBILE", null));
        addAction(host, "ext_pl_anim_film", animParent, "Record Video", "Films scene with phone camera.", "film video phone camera", execAction(host, "ext_pl_scenario:WORLD_HUMAN_MOBILE_FILM_SHOCKING", null));
        addAction(host, "ext_sc_sun", animParent, "Sunbathe", "Lies down sunbathing.", "sunbathe beach scenario", execAction(host, "ext_pl_scenario:WORLD_HUMAN_SUNBATHE", null));
        addAction(host, "ext_pl_anim_sunb", animParent, "Sunbathe (Back)", "Lies face-up sunbathing.", "sunbathe back beach relax", execAction(host, "ext_pl_scenario:WORLD_HUMAN_SUNBATHE_BACK", null));
        addAction(host, "ext_pl_anim_sitg", animParent, "Sit on Ground", "Sits down casually on ground.", "sit ground picnic relax", execAction(host, "ext_pl_scenario:WORLD_HUMAN_PICNIC", null));
        addClipAnim(host, "ext_pl_anim_sitr", animParent, "Sit Relaxed", "Relaxed seated lounge posture.", "sit relax chair chill", "timetable@ron@ig_5_p3", "ig_5_p3_base");
        addAction(host, "ext_pl_anim_lean", animParent, "Lean Wall", "Leans casually against a surface.", "lean wall chill idle", execAction(host, "ext_pl_scenario:WORLD_HUMAN_LEANING", null));
        addClipAnim(host, "ext_pl_anim_arms", animParent, "Cross Arms", "Stands with arms crossed.", "cross arms fold idle pose", "amb@world_human_hang_out_street@female_arms_crossed@base", "base");
        addAction(host, "ext_pl_anim_hang", animParent, "Street Hangout", "Casual street hangout idle.", "hangout street idle chill", execAction(host, "ext_pl_scenario:WORLD_HUMAN_HANG_OUT_STREET", null));
        addAction(host, "ext_pl_anim_pose", animParent, "Posing Idle", "Stylish standing pose.", "pose fashion idle", execAction(host, "ext_pl_scenario:WORLD_HUMAN_PROSTITUTE_HIGH_CLASS", null));
        addAction(host, "ext_pl_anim_fish", animParent, "Fishing", "Holds a fishing rod by water.", "fishing rod lake chill", execAction(host, "ext_pl_scenario:WORLD_HUMAN_STAND_FISHING", null));
        addAction(host, "ext_pl_anim_slump", animParent, "Sleep / Slumped", "Lies slumped asleep on ground.", "sleep slump nap rest", execAction(host, "ext_pl_scenario:WORLD_HUMAN_BUM_SLUMPED", null));
        addAction(host, "ext_pl_anim_drunk", animParent, "Sit Drunk", "Sits dazed in a drunken stupor.", "drunk stupor sit dizzy", execAction(host, "ext_pl_scenario:WORLD_HUMAN_STUPOR", null));

        // Section 5: Work & Roleplay
        addSectionHeader(host, "ext_pl_anim_hdr_work", animParent, "WORK & ROLEPLAY");
        addAction(host, "ext_pl_anim_cop", animParent, "Cop Idle", "Police officer belt-rest posture.", "cop police officer idle rp", execAction(host, "ext_pl_scenario:WORLD_HUMAN_COP_IDLES", null));
        addAction(host, "ext_pl_anim_torch", animParent, "Flashlight Patrol", "Shines security flashlight around.", "flashlight torch guard patrol", execAction(host, "ext_pl_scenario:WORLD_HUMAN_SECURITY_SHINE_TORCH", null));
        addAction(host, "ext_sc_papa", animParent, "Paparazzi Camera", "Takes photos with camera.", "camera photo scenario", execAction(host, "ext_pl_scenario:WORLD_HUMAN_PAPARAZZI", null));
        addAction(host, "ext_pl_anim_map", animParent, "Check Map", "Opens and inspects tourist map.", "map tourist read paper", execAction(host, "ext_pl_scenario:WORLD_HUMAN_TOURIST_MAP", null));
        addAction(host, "ext_pl_anim_clipb", animParent, "Hold Clipboard", "Takes notes on a clipboard.", "clipboard notes work inspect", execAction(host, "ext_pl_scenario:WORLD_HUMAN_CLIPBOARD", null));
        addAction(host, "ext_sc_weld", animParent, "Welding Torch", "Welds with sparks.", "weld sparks scenario", execAction(host, "ext_pl_scenario:WORLD_HUMAN_WELDING", null));
        addAction(host, "ext_pl_anim_hamm", animParent, "Hammering", "Hammers nails at work.", "hammer construction work", execAction(host, "ext_pl_scenario:WORLD_HUMAN_HAMMERING", null));
        addAction(host, "ext_pl_anim_drill", animParent, "Jackhammer Drill", "Operates road construction drill.", "drill jackhammer construction", execAction(host, "ext_pl_scenario:WORLD_HUMAN_CONST_DRILL", null));
        addAction(host, "ext_pl_anim_leaf", animParent, "Leaf Blower", "Clears leaves with a blower.", "leaf blower gardener work", execAction(host, "ext_pl_scenario:WORLD_HUMAN_GARDENER_LEAF_BLOWER", null));
        addAction(host, "ext_pl_anim_broom", animParent, "Sweep Broom", "Sweeps the floor with broom.", "sweep broom janitor work", execAction(host, "ext_pl_scenario:WORLD_HUMAN_JANITOR", null));
        addAction(host, "ext_pl_anim_wash", animParent, "Clean Window", "Wipes and cleans glass window.", "clean window maid wipe", execAction(host, "ext_pl_scenario:WORLD_HUMAN_MAID_CLEAN", null));
        addAction(host, "ext_pl_anim_mech", animParent, "Car Mechanic", "Lies down repairing underneath.", "mechanic repair under car", execAction(host, "ext_pl_scenario:WORLD_HUMAN_VEHICLE_MECHANIC", null));
        addAction(host, "ext_pl_anim_mkneel", animParent, "Medic Kneel", "Kneels to examine patient.", "medic doctor kneel rp", execAction(host, "ext_pl_scenario:CODE_HUMAN_MEDIC_KNEEL", null));
        addAction(host, "ext_pl_anim_cpr", animParent, "CPR / Tend Medic", "Performs emergency medic aid.", "cpr medic rescue doctor rp", execAction(host, "ext_pl_scenario:CODE_HUMAN_MEDIC_TEND_TO_DEAD", null));

        // Section 6: Action & Dramatic
        addSectionHeader(host, "ext_pl_anim_hdr_act", animParent, "ACTION & DRAMATIC");
        addClipAnim(host, "ext_pl_anim_hup", animParent, "Hands Up", "Raises both hands in surrender.", "hands up surrender arrest rp", "missminuteman_1ig_2", "handsup_base");
        addClipAnim(host, "ext_pl_anim_kneel", animParent, "Surrender Kneel", "Kneels with hands behind head.", "surrender kneel busted arrest", "random@arrests@busted", "idle_a");
        addClipAnim(host, "ext_pl_anim_cower", animParent, "Scared Cower", "Crouches in fear covering head.", "scared cower hostage fear", "amb@code_human_cower@male@base", "base");
        addClipAnim(host, "ext_pl_anim_think", animParent, "Think / Ponder", "Thoughtful chin-resting stance.", "think ponder idea director", "misscarsteal4@aliens", "rehearsal_base_idle_director");
        addClipAnim(host, "ext_pl_anim_fdead", animParent, "Fake Death", "Lies motionless playing dead.", "fake dead pass out body", "misslamar1dead_body", "dead_idle");
        addClipAnim(host, "ext_pl_anim_insp", animParent, "Inspect Ground", "Kneels closely inspecting ground.", "inspect ground search crouch", "amb@medic@standing@kneel@base", "base");

        // Submenu: Particle FX (TriggerFX)
        ensureSubmenu(host.e, "pl_ptfx", "Particle FX (TriggerFX)", "player_ops");
        addSubmenuLink(host, "ext_pl_ptfx_link", "player_ops", "pl_ptfx",
                "Particle FX (TriggerFX)", "Trigger instant or looped visual effects on your character & vehicle.", "particle fx ptfx sparks fireworks clown alien");
        trackedOptions.add(addOption(host, "ext_ptfx_loop", "pl_ptfx", "Looped Particle FX", "Continuously emits selected effect on player or vehicle.", "loop ptfx trail", LOOP_PTFX_MODES,
                execOption(host, "ext_pl_ptfx_loop:")));
        addAction(host, "ext_ptfx_1", "pl_ptfx", "Burst: Clown Smoke", "Triggers purple clown burst.", "clown burst", execAction(host, "ext_pl_ptfx_once:1", null));
        addAction(host, "ext_ptfx_2", "pl_ptfx", "Burst: Firework Star", "Triggers firework starburst.", "firework burst", execAction(host, "ext_pl_ptfx_once:2", null));
        addAction(host, "ext_ptfx_3", "pl_ptfx", "Burst: Alien Disintegrate", "Triggers alien plasma glow.", "alien burst", execAction(host, "ext_pl_ptfx_once:3", null));
        addAction(host, "ext_ptfx_4", "pl_ptfx", "Burst: Electric Sparks", "Triggers electrical arcs.", "electric sparks", execAction(host, "ext_pl_ptfx_once:4", null));
        addAction(host, "ext_ptfx_6", "pl_ptfx", "Burst: Money Rain", "Triggers shower of cash bills.", "money cash rain", execAction(host, "ext_pl_ptfx_once:6", null));

        trackedToggles.add(addToggle(host, "ext_pl_tiny_t", "player_ops", "Tiny Player",
                "Shrinks player ped into mini scale.", "tiny small shrink ped", execToggle(host, "ext_pl_tiny:")));
        trackedToggles.add(addToggle(host, "ext_pl_freeze_t", "player_ops", "Freeze Player Position",
                "Locks player position in place.", "freeze player position", execToggle(host, "ext_pl_freeze:")));
        trackedToggles.add(addToggle(host, "ext_pl_scuba_t", "player_ops", "Scuba & Infinite Breath",
                "Equips scuba breathing & prevents drowning underwater.", "scuba breath oxygen dive", execToggle(host, "ext_pl_scuba:")));
        trackedToggles.add(addToggle(host, "ext_pl_regen_t", "player_ops", "Fast Health Recharge",
                "Rapidly regenerates player health.", "health regen recharge", execToggle(host, "ext_pl_fast_regen:")));
        trackedToggles.add(addToggle(host, "ext_pl_sman_t", "player_ops", "Superman Flight Mode",
                "Fly straight toward where you look on foot.", "superman fly flight air", execToggle(host, "ext_pl_superman:")));
        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_pl_wet", "player_ops", "Wetness Level",
                "Adjusts ped clothing wetness height (0 = dry, 2 = soaked).", "wetness dry water", 0.0, 2.0, 0.2, 1, 0.0, "",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_pl_wetness:" + d.s, false, null); } }), 0.0));
        addAction(host, "ext_pl_chute", "player_ops", "Give Parachute & Reserve",
                "Equips main and reserve parachutes immediately.", "give parachute skydive",
                execAction(host, "ext_pl_give_chute", "Parachute Equipped"));
        addAction(host, "ext_pl_armor", "player_ops", "Refill Health & Armor",
                "Restores 100% health and full body armor.", "armor health refill",
                execAction(host, "ext_pl_full_armor", "Health & Armor Full"));
        trackedOptions.add(addOption(host, "ext_pl_mood", "player_ops", "Player Mood", "Changes facial expression mood.", "mood face expression", MOODS,
                execOption(host, "ext_player_mood:")));
        trackedOptions.add(addOption(host, "ext_pl_walk", "player_ops", "Walking Style", "Changes ped movement/walking clipset.", "walk movement style", WALKS,
                execOption(host, "ext_player_walk:")));
        trackedToggles.add(addToggle(host, "ext_pl_nv", "player_ops", "Night Vision", "Enables green Night Vision.", "night vision",
                execToggle(host, "ext_vision_night:")));
        trackedToggles.add(addToggle(host, "ext_pl_tv", "player_ops", "Thermal Vision", "Enables heat-signature Thermal Vision.", "thermal vision",
                execToggle(host, "ext_vision_thermal:")));
        trackedOptions.add(addOption(host, "ext_pl_tc", "player_ops", "Screen Filter (Timecycle)", "Applies visual screen timecycle filters.", "timecycle filter vision", TIMECYCLES,
                new e.c() {
                    @Override public void b(e.d d) {
                        String tc = d.t == 0 ? "clear" : TIMECYCLES[Math.min(TIMECYCLES.length - 1, d.t)];
                        runWithFeedback(host, "ext_timecycle:" + tc, null);
                    }
                }));
        trackedToggles.add(addToggle(host, "ext_pl_ghost", "player_ops", "Ghost Rider Mode", "Fireproof flames on player & vehicle.", "ghost rider fire",
                execToggle(host, "ext_player_ghost_rider:")));
        trackedToggles.add(addToggle(host, "ext_pl_swim", "player_ops", "Super Swim", "Increases swimming speed.", "super swim fast",
                execToggle(host, "ext_player_super_swim:")));
        addAction(host, "ext_pl_rag", "player_ops", "Ragdoll Now", "Triggers ragdoll fall immediately.", "ragdoll fall",
                execAction(host, "ext_player_ragdoll", "Ragdoll Triggered"));
        addAction(host, "ext_pl_suicide", "player_ops", "Suicide", "Kills player ped immediately.", "suicide kill",
                execAction(host, "ext_player_suicide", "Done"));

        // Complete GTA V Wardrobe inside player_wardrobe (all 12 components + component texture + all 5 props + prop texture + Refresh Run button)
        String wardParent = host.e.f("player_wardrobe") != null ? "player_wardrobe" : "player_ops";
        addAction(host, "ext_w_refresh", wardParent, "Refresh Wardrobe Data",
                "Reloads all available clothing components, props & textures for the current character model.",
                "refresh reload wardrobe data sync ped model",
                new e.a() {
                    @Override public void a() {
                        syncWardrobeSelectors(host, true);
                    }
                });
        addSectionHeader(host, "ext_w_hdr_comp", wardParent, "CLOTHING COMPONENTS");
        addWardrobeSelector(host, 0,  "ext_w_head",     wardParent, "Head / Face",       "Select head / face variation (all Story & Online styles).",     "head face heritage",   0,  WARD_MODE_COMP);
        addWardrobeSelector(host, 1,  "ext_w_mask",     wardParent, "Mask / Beard",      "Select mask / beard variation (all Story & Online styles).",    "mask beard facewear",  1,  WARD_MODE_COMP);
        addWardrobeSelector(host, 2,  "ext_w_hair",     wardParent, "Hair",              "Select hair variation (all Story & Online styles).",            "hair style",           2,  WARD_MODE_COMP);
        addWardrobeSelector(host, 3,  "ext_w_torso",    wardParent, "Torso / Arms",      "Select torso / arms variation (all Story & Online styles).",    "torso arms upper",     3,  WARD_MODE_COMP);
        addWardrobeSelector(host, 4,  "ext_w_legs",     wardParent, "Legs / Pants",      "Select legs / pants variation (all Story & Online styles).",    "legs pants lower",     4,  WARD_MODE_COMP);
        addWardrobeSelector(host, 5,  "ext_w_bag",      wardParent, "Bag / Parachute",   "Select bag / parachute variation (all Story & Online styles).", "bag parachute duffel", 5,  WARD_MODE_COMP);
        addWardrobeSelector(host, 6,  "ext_w_shoes",    wardParent, "Shoes",             "Select shoes variation (all Story & Online styles).",           "shoes feet boots",     6,  WARD_MODE_COMP);
        addWardrobeSelector(host, 7,  "ext_w_acc",      wardParent, "Accessories / Neck","Select scarf, tie, chain or neck accessory variation.",         "accessories scarf tie chain neck", 7, WARD_MODE_COMP);
        addWardrobeSelector(host, 8,  "ext_w_under",    wardParent, "Undershirt / Shirt","Select undershirt / inner shirt variation.",                    "undershirt inner shirt", 8, WARD_MODE_COMP);
        addWardrobeSelector(host, 9,  "ext_w_armor",    wardParent, "Body Armor / Vest", "Select body armor / tactical vest variation.",                  "body armor vest kevlar", 9, WARD_MODE_COMP);
        addWardrobeSelector(host, 10, "ext_w_decal",    wardParent, "Decals / Badges",   "Select clothing decals, crew emblems & badges.",                "decals badges emblems", 10, WARD_MODE_COMP);
        addWardrobeSelector(host, 11, "ext_w_tops",     wardParent, "Tops / Jacket",     "Select tops / jacket variation (all Story & Online styles).",   "tops jacket shirt",    11, WARD_MODE_COMP);
        addWardrobeSelector(host, 12, "ext_w_comp_tex", wardParent, "Component Texture", "Select color / texture variation for the last adjusted clothing component.", "texture color variant style", 0, WARD_MODE_COMP_TEX);

        addSectionHeader(host, "ext_w_hdr_prop", wardParent, "PROPS & ACCESSORIES");
        addWardrobeSelector(host, 13, "ext_w_hat",      wardParent, "Hat / Helmet",          "Select hat / helmet variation (0 = none).",             "hat helmet cap",       0,  WARD_MODE_PROP);
        addWardrobeSelector(host, 14, "ext_w_glasses",  wardParent, "Glasses",               "Select glasses variation (0 = none).",                  "glasses shades",       1,  WARD_MODE_PROP);
        addWardrobeSelector(host, 15, "ext_w_ears",     wardParent, "Ears / Earrings",       "Select earrings / earpiece variation (0 = none).",      "ears earrings earpiece", 2, WARD_MODE_PROP);
        addWardrobeSelector(host, 16, "ext_w_watch",    wardParent, "Watch (Left Wrist)",    "Select left-wrist watch variation (0 = none).",         "watch wrist clock",    6,  WARD_MODE_PROP);
        addWardrobeSelector(host, 17, "ext_w_bracelet", wardParent, "Bracelet (Right Wrist)","Select right-wrist bracelet variation (0 = none).",     "bracelet wrist cuff",  7,  WARD_MODE_PROP);
        addWardrobeSelector(host, 18, "ext_w_prop_tex", wardParent, "Prop Texture",          "Select color / texture variation for the last adjusted prop.", "prop texture color variant", 0, WARD_MODE_PROP_TEX);

        addSectionHeader(host, "ext_w_hdr_act", wardParent, "OUTFIT ACTIONS");
        addAction(host, "ext_w_rand", wardParent, "Randomize Outfit", "Applies safe random clothing variations.", "random clothes",
                new e.a() {
                    @Override public void a() {
                        D4ExtClient.execAsync("ext_wardrobe_random", true, new D4ExtClient.ReplyCallback() {
                            @Override public void onReply(String res) {
                                if (res == null) return;
                                if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                                } else {
                                    host.w(D4TLocale.tr("Outfit Randomized"));
                                    syncWardrobeSelectors(host, false);
                                }
                            }
                        });
                    }
                });
        addAction(host, "ext_w_def", wardParent, "Reset Default Outfit", "Restores default outfit for current model.", "default clothes",
                new e.a() {
                    @Override public void a() {
                        D4ExtClient.execAsync("ext_wardrobe_default", true, new D4ExtClient.ReplyCallback() {
                            @Override public void onReply(String res) {
                                if (res == null) return;
                                if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                                } else {
                                    host.w(D4TLocale.tr("Default Outfit Restored"));
                                    syncWardrobeSelectors(host, false);
                                }
                            }
                        });
                    }
                });
        addAction(host, "ext_w_clrprops", wardParent, "Clear All Props", "Removes all hats, glasses, earrings, watches & bracelets.", "clear remove props hat glasses",
                new e.a() {
                    @Override public void a() {
                        D4ExtClient.execAsync("ext_wardrobe_clear_props", true, new D4ExtClient.ReplyCallback() {
                            @Override public void onReply(String res) {
                                if (res == null) return;
                                if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                                } else {
                                    host.w(D4TLocale.tr("All props cleared"));
                                    syncWardrobeSelectors(host, false);
                                }
                            }
                        });
                    }
                });
        addAction(host, "ext_w_clean", wardParent, "Clean & Dry Player", "Clears blood, dirt & wetness.", "clean ped", execAction(host, "ext_ped_clean", "Player Cleaned"));
        syncWardrobeSelectors(host, false);

        // 7. WEAPON EXTRAS (Separate Gravity Gun & Forge Gun HUDs + Full PC Guns!)
        sGravToggleItem = addToggle(host, "ext_wpn_grav", "weapon_ops", "Gravity Gun (Touch HUD)",
                "Physics telekinesis HUD: Grab, Pull, Push & Throw vehicles, peds & objects.", "gravity gun telekinesis touch",
                new e.c() {
                    @Override public void b(final e.d item) {
                        if (item.r) {
                            exitOtherTouchHudMode(TouchControlHud.MODE_GRAVGUN);
                            if (sForgeToggleItem != null && sForgeToggleItem.r) {
                                sForgeToggleItem.b(false, false);
                            }
                            runWithFeedback(host, "ext_weap_gravity_gun:1", null);
                            if (host.u) host.g();
                            TouchControlHud.show(host, TouchControlHud.MODE_GRAVGUN, new Runnable() {
                                @Override public void run() {
                                    item.b(false, false);
                                    D4ExtClient.execAsync("ext_weap_gravity_gun:0", false, null);
                                    if (host.o != null) host.o.invalidate();
                                }
                            });
                        } else {
                            runWithFeedback(host, "ext_weap_gravity_gun:0", null);
                            dismissTouchHudIfMode(TouchControlHud.MODE_GRAVGUN);
                        }
                    }
                });
        trackedToggles.add(sGravToggleItem);

        sForgeToggleItem = addToggle(host, "ext_wpn_forge", "weapon_ops", "Forge Gun (Touch HUD)",
                "Dedicated precision builder HUD: Pick, Rotate, Near/Far, Freeze in mid-air, Snap to ground & Delete.", "forge gun build place rotate touch",
                new e.c() {
                    @Override public void b(final e.d item) {
                        if (item.r) {
                            exitOtherTouchHudMode(TouchControlHud.MODE_FORGEGUN);
                            if (sGravToggleItem != null && sGravToggleItem.r) {
                                sGravToggleItem.b(false, false);
                            }
                            runWithFeedback(host, "ext_weap_forge_gun:1", null);
                            if (host.u) host.g();
                            TouchControlHud.show(host, TouchControlHud.MODE_FORGEGUN, new Runnable() {
                                @Override public void run() {
                                    item.b(false, false);
                                    D4ExtClient.execAsync("ext_weap_forge_gun:0", false, null);
                                    if (host.o != null) host.o.invalidate();
                                }
                            });
                        } else {
                            runWithFeedback(host, "ext_weap_forge_gun:0", null);
                            dismissTouchHudIfMode(TouchControlHud.MODE_FORGEGUN);
                        }
                    }
                });
        trackedToggles.add(sForgeToggleItem);

        trackedToggles.add(addToggle(host, "ext_wpn_tbot", "weapon_ops", "Triggerbot (Auto-Aim Fire)",
                "Automatically fires a lethal headshot whenever you free-aim at an NPC.", "triggerbot aimbot auto fire",
                execToggle(host, "ext_weap_triggerbot:")));
        trackedOptions.add(addOption(host, "ext_wpn_bswap", "weapon_ops", "Bullet Swap (Projectile Gun)",
                "Fires RPGs, Grenades, Flares, Fireworks, Snowballs, Railguns or Molotovs from any gun.", "bullet gun projectile rpg", BULLET_SWAPS,
                new e.c() {
                    @Override public void b(e.d d) {
                        String w = BULLET_SWAP_NAMES[Math.max(0, Math.min(BULLET_SWAP_NAMES.length - 1, d.t))];
                        runWithFeedback(host, "ext_weap_bullet_swap:" + w, null);
                    }
                }));
        trackedOptions.add(addOption(host, "ext_wpn_vshoot", "weapon_ops", "Vehicle Shooter Gun", "Fires selected vehicle out of your weapon.", "vehicle gun shooter", VEH_SHOOTERS,
                new e.c() {
                    @Override public void b(e.d d) {
                        String m = d.t == 0 ? "off" : VEH_SHOOTERS[Math.min(VEH_SHOOTERS.length - 1, d.t)];
                        runWithFeedback(host, "ext_weap_veh_shooter:" + m, null);
                    }
                }));
        trackedOptions.add(addOption(host, "ext_wpn_pshoot", "weapon_ops", "Ped & Animal Shooter Gun", "Launches selected ped or animal out of your weapon.", "ped animal gun shooter", PED_SHOOTERS,
                new e.c() {
                    @Override public void b(e.d d) {
                        String m = d.t == 0 ? "off" : PED_SHOOTERS[Math.min(PED_SHOOTERS.length - 1, d.t)];
                        runWithFeedback(host, "ext_weap_ped_shooter:" + m, null);
                    }
                }));
        trackedOptions.add(addOption(host, "ext_wpn_fxgun", "weapon_ops", "TriggerFX Impact Gun", "Spawns particle effects wherever your bullets land.", "triggerfx gun impact ptfx", FX_GUN_MODES,
                execOption(host, "ext_weap_fx_gun:")));
        trackedToggles.add(addToggle(host, "ext_wpn_force", "weapon_ops", "Force Launch Gun", "Blasts any vehicle, ped, or object you shoot sky-high.", "force launch gun",
                execToggle(host, "ext_weap_force_gun:")));
        trackedToggles.add(addToggle(host, "ext_wpn_soul", "weapon_ops", "Soul-Switch Gun (SP)", "Shoot any NPC to instantly take over their body & position.", "soul switch gun swap",
                execToggle(host, "ext_weap_soul_switch:")));
        trackedToggles.add(addToggle(host, "ext_wpn_magnet", "weapon_ops", "Magnet Gun", "Pulls nearby vehicles toward your aim point when shooting.", "magnet gun",
                execToggle(host, "ext_weap_magnet_gun:")));
        trackedToggles.add(addToggle(host, "ext_wpn_revive", "weapon_ops", "Ped Revival Gun", "Shoot any dead ped to resurrect them.", "revival gun revive",
                execToggle(host, "ext_weap_revival_gun:")));
        trackedToggles.add(addToggle(host, "ext_wpn_kaboom", "weapon_ops", "Kaboom Impact Gun", "Creates massive fiery blasts on bullet impact.", "kaboom explosion gun",
                execToggle(host, "ext_weap_kaboom_gun:")));
        trackedToggles.add(addToggle(host, "ext_wpn_1hit", "weapon_ops", "One-Hit Kill", "100x player weapon damage.", "one hit kill damage",
                execToggle(host, "ext_weap_one_hit_kill:")));
        trackedToggles.add(addToggle(host, "ext_wpn_autokill", "weapon_ops", "Auto-Kill Nearby Enemies", "Eliminates hostile enemies automatically.", "auto kill enemies",
                execToggle(host, "ext_weap_autokill_enemies:")));
        trackedToggles.add(addToggle(host, "ext_wpn_infres", "weapon_ops", "Infinite Reserve Ammo", "Never run out of reserve ammunition.", "infinite ammo reserve",
                execToggle(host, "ext_weap_inf_ammo:")));
        trackedToggles.add(addToggle(host, "ext_wpn_invis", "weapon_ops", "Invisible Weapon", "Hides your equipped weapon model.", "invisible weapon hide",
                execToggle(host, "ext_weap_invis:")));
        addOption(host, "ext_wpn_tint", "weapon_ops", "Weapon Tint", "Changes tint of current weapon.", "weapon tint color", WEAP_TINTS,
                execOption(host, "ext_weap_tint:"));
        addAction(host, "ext_wpn_att", "weapon_ops", "Attach All Weapon Mods", "Attaches suppressor, scope, flashlight & extended mag.", "weapon attachments",
                execAction(host, "ext_weap_attachments", "Weapon Attachments Applied"));
        addAction(host, "ext_wpn_rem", "weapon_ops", "Remove All Weapons", "Clears all weapons from player.", "remove weapons",
                execAction(host, "ext_weap_remove_all", "All Weapons Removed"));

        ensureSubmenu(host.e,SavedPositionPanel.SCENES,"Manage Saved Files","spooner_ops");
        addSubmenuLink(host,"ext_link_scenes","spooner_ops",SavedPositionPanel.SCENES,
            "Manage Saved Files","Tap a scene to load it.","save scene spooner objects");
        // 8. OBJECT SPOONER (BUILT-IN FREECAM + TOUCH CONTROLS + SPAWNER & ENTITY PROPERTIES)
        String spoonParent = host.e.f("spooner_ops") != null ? "spooner_ops" : "misc_ops";
        addSectionHeader(host, "ext_spn_hdr", spoonParent, "SPOONER TOUCH CONTROLS");
        trackedToggles.add(addToggle(host, "ext_spn_touch", spoonParent, "Spooner Mode (FreeCam)",
                "Menyoo-style Spooner FreeCam with crosshair: swipe screen to look, grab/carry, switch CAM/OBJ, clone, lock & delete.", "spooner mode freecam touch pad",
                new e.c() {
                    @Override public void b(final e.d item) {
                        if (item.r) {
                            exitOtherTouchHudMode(TouchControlHud.MODE_SPOONER);
                            runWithFeedback(host, "ext_spooner_mode:1", null);
                            if (host.u) host.g();
                            TouchControlHud.show(host, TouchControlHud.MODE_SPOONER, new Runnable() {
                                @Override public void run() {
                                    item.b(false, false);
                                    D4ExtClient.execAsync("ext_spooner_mode:0", false, null);
                                    if (host.o != null) host.o.invalidate();
                                }
                            });
                        } else {
                            runWithFeedback(host, "ext_spooner_mode:0", null);
                            dismissTouchHudIfMode(TouchControlHud.MODE_SPOONER);
                        }
                        if (host.o != null) host.o.invalidate();
                    }
                }));
        addAction(host, "ext_spn_sel", spoonParent, "Select Entity In Front", "Selects entity in front of camera.", "select entity",
                execAction(host, "ext_spooner_select_aim", "Entity Selected"));

        // Submenu: Spooner Entity Properties
        ensureSubmenu(host.e, "spn_props", "Selected Entity Properties", spoonParent);
        addSubmenuLink(host, "ext_spn_props_link", spoonParent, "spn_props",
                "Selected Entity Properties", "Invincible, Invisible, Gravity, Collision, Opacity, Attach, Clone & Teleport.", "spooner entity properties alpha attach");
        addAction(host, "ext_spn_p_frz", "spn_props", "Freeze / Unfreeze Entity", "Toggles freeze on selected entity.", "freeze", execAction(host, "ext_spooner_freeze", "Toggled Freeze"));
        addAction(host, "ext_spn_p_inv", "spn_props", "Toggle Entity Invincible", "Makes selected entity indestructible.", "invincible", execAction(host, "ext_spooner_invinc", "Toggled Invincible"));
        addAction(host, "ext_spn_p_vis", "spn_props", "Toggle Entity Invisible", "Hides or shows selected entity.", "invisible", execAction(host, "ext_spooner_invis", "Toggled Visibility"));
        addAction(host, "ext_spn_p_grv", "spn_props", "Toggle Entity Gravity", "Enables or disables gravity on selected entity.", "gravity", execAction(host, "ext_spooner_gravity", "Toggled Gravity"));
        addAction(host, "ext_spn_p_col", "spn_props", "Toggle Entity Collision", "Enables or disables physical collision.", "collision", execAction(host, "ext_spooner_collision", "Toggled Collision"));
        addOption(host, "ext_spn_p_alp", "spn_props", "Entity Opacity / Alpha", "Adjusts transparency of selected entity.", "alpha opacity", ALPHA_LABELS,
                new e.c() {
                    @Override public void b(e.d d) {
                        int a = ALPHA_VALS[Math.max(0, Math.min(ALPHA_VALS.length - 1, d.t))];
                        runWithFeedback(host, "ext_spooner_alpha:" + a, null);
                    }
                });
        addAction(host, "ext_spn_p_att", "spn_props", "Attach / Detach to Player", "Attaches selected entity onto player or vehicle.", "attach detach", execAction(host, "ext_spooner_attach", "Toggled Attachment"));
        addAction(host, "ext_spn_p_tpto", "spn_props", "Teleport Player to Entity", "Warps player to selected entity.", "tp entity", execAction(host, "ext_spooner_tp_to", "Teleported to Entity"));
        addAction(host, "ext_spn_p_brg", "spn_props", "Bring Entity to Player", "Moves selected entity in front of player.", "bring entity", execAction(host, "ext_spooner_bring", "Brought Entity"));
        addAction(host, "ext_spn_p_cln", "spn_props", "Clone Selected Entity", "Creates a duplicate of selected entity.", "clone entity", execAction(host, "ext_spooner_clone", "Cloned Entity"));
        addAction(host, "ext_spn_p_drp", "spn_props", "Drop Entity to Ground", "Snaps selected entity onto ground.", "drop entity", execAction(host, "ext_spooner_drop", "Dropped Entity"));
        addAction(host, "ext_spn_p_del", "spn_props", "Delete Selected Entity", "Deletes currently selected entity.", "delete entity", execAction(host, "ext_spooner_delete", "Entity Deleted"));

        addSectionHeader(host, "ext_spn_hdr_sp", spoonParent, "QUICK SPAWN PROPS & ACTORS");
        addAction(host, "ext_spn_ramp", spoonParent, "Spawn Stunt Ramp", "Spawns & selects a stunt ramp.", "ramp prop", execAction(host, "ext_spooner_spawn:1:prop_mp_ramp_01", "Spawning Stunt Ramp"));
        addAction(host, "ext_spn_tube", spoonParent, "Spawn Stunt Tube", "Spawns & selects a stunt track tube.", "stunt tube prop", execAction(host, "ext_spooner_spawn:1:stt_prop_stunt_tube_s", "Spawning Stunt Tube"));
        addAction(host, "ext_spn_cont", spoonParent, "Spawn Shipping Container", "Spawns & selects a container.", "container prop", execAction(host, "ext_spooner_spawn:1:prop_container_01a", "Spawning Container"));
        addAction(host, "ext_spn_barrel", spoonParent, "Spawn Explosive Barrel", "Spawns & selects an explosive barrel.", "barrel prop", execAction(host, "ext_spooner_spawn:1:prop_barrel_exp_01a", "Spawning Barrel"));
        addAction(host, "ext_spn_ufo", spoonParent, "Spawn Alien UFO", "Spawns & selects a UFO prop.", "ufo alien prop", execAction(host, "ext_spooner_spawn:1:p_spinning_anus_s", "Spawning UFO"));
        addAction(host, "ext_spn_safe", spoonParent, "Spawn Gold Safe", "Spawns & selects a gold vault safe.", "safe gold prop", execAction(host, "ext_spooner_spawn:1:prop_ld_int_safe_01", "Spawning Safe"));
        addAction(host, "ext_spn_tree", spoonParent, "Spawn Christmas Tree", "Spawns & selects a festive tree.", "xmas tree prop", execAction(host, "ext_spooner_spawn:1:prop_xmas_tree_int", "Spawning Tree"));
        addAction(host, "ext_spn_ped_swat", spoonParent, "Spawn SWAT Officer", "Spawns & selects a SWAT ped.", "swat ped", execAction(host, "ext_spooner_spawn:3:s_m_y_swat_01", "Spawning SWAT"));
        addAction(host, "ext_spn_ped_ali", spoonParent, "Spawn Space Alien", "Spawns & selects an alien ped.", "alien ped", execAction(host, "ext_spooner_spawn:3:s_m_m_movalien_01", "Spawning Alien"));
        addAction(host, "ext_spn_ped_chp", spoonParent, "Spawn Chop (Dog)", "Spawns & selects Chop the Rottweiler.", "chop dog animal", execAction(host, "ext_spooner_spawn:3:a_c_chop", "Spawning Chop"));
        addAction(host, "ext_spn_delall", spoonParent, "Delete All Spawned", "Deletes all Spooner-spawned entities.", "delete all spooner",
                execAction(host, "ext_spooner_delete_all", "Cleared Spawned Entities"));

        // 9. TELEPORT CATEGORIES (Safehouses, Shops & Garages, Extra Landmarks, IPLs, Quick Actions)
        addAction(host, "ext_tp_up50", "teleport_ops", "Teleport Up 50m", "Warps straight up 50 meters (rooftops / skydive).", "tp up sky",
                execAction(host, "ext_tp_up:50", "Warped Up 50m"));
        addAction(host, "ext_tp_gnd", "teleport_ops", "Teleport to Ground", "Snaps cleanly down to ground elevation.", "tp ground",
                execAction(host, "ext_tp_ground", "Warped to Ground"));
        addAction(host, "ext_tp_wphere", "teleport_ops", "Set Waypoint to Player", "Places map waypoint at your current location.", "waypoint here",
                execAction(host, "ext_tp_wp_here", "Waypoint Set"));

        ensureSubmenu(host.e, "tp_safehouses", "Safehouses", "teleport_ops");
        addSubmenuLink(host, "ext_link_safe", "teleport_ops", "tp_safehouses",
                "Safehouses", "Michael, Franklin, Trevor & Floyd safehouses.", "safehouse michael franklin trevor house");
        addAction(host, "ext_tp_s_mich", "tp_safehouses", "Michael's Mansion", "Rockford Hills Mansion.", "michael", execAction(host, "ext_tp_xyz:-813.6:179.5:72.2", "Teleported to Michael's House"));
        addAction(host, "ext_tp_s_frk1", "tp_safehouses", "Franklin's House (Vinewood)", "Vinewood Hills Villa.", "franklin vinewood", execAction(host, "ext_tp_xyz:7.1:536.6:176.0", "Teleported to Franklin's Villa"));
        addAction(host, "ext_tp_s_frk2", "tp_safehouses", "Franklin's Aunt's House", "Forum Drive, Strawberry.", "franklin aunt", execAction(host, "ext_tp_xyz:-14.3:-1441.2:31.1", "Teleported to Forum Drive"));
        addAction(host, "ext_tp_s_trev", "tp_safehouses", "Trevor's Trailer", "Sandy Shores Trailer.", "trevor trailer", execAction(host, "ext_tp_xyz:1972.6:3817.0:33.4", "Teleported to Trevor's Trailer"));
        addAction(host, "ext_tp_s_floyd", "tp_safehouses", "Floyd's Apartment", "Vespucci Beach Apartment.", "floyd apartment", execAction(host, "ext_tp_xyz:-1155.4:-1518.5:10.6", "Teleported to Floyd's Apt"));
        addAction(host, "ext_tp_s_club", "tp_safehouses", "Vanilla Unicorn Office", "Strawberry Strip Club.", "strip club", execAction(host, "ext_tp_xyz:127.4:-1299.0:29.2", "Teleported to Strip Club"));

        ensureSubmenu(host.e, "tp_shops", "Shops & Custom Garages", "teleport_ops");
        addSubmenuLink(host, "ext_link_shops", "teleport_ops", "tp_shops",
                "Shops & Custom Garages", "Los Santos Customs, Ammu-Nation & Clothing Stores.", "lsc customs garage shop ammunation clothes");
        addAction(host, "ext_tp_lsc1", "tp_shops", "Los Santos Customs (Burton)", "Central LSC Garage.", "lsc burton", execAction(host, "ext_tp_xyz:-362.5:-132.4:38.7", "Teleported to LSC Burton"));
        addAction(host, "ext_tp_lsc2", "tp_shops", "Los Santos Customs (Airport)", "LSIA LSC Garage.", "lsc airport", execAction(host, "ext_tp_xyz:-1145.0:-1991.5:13.2", "Teleported to LSC Airport"));
        addAction(host, "ext_tp_lsc3", "tp_shops", "Los Santos Customs (La Mesa)", "East LS LSC Garage.", "lsc la mesa", execAction(host, "ext_tp_xyz:725.5:-1088.8:22.2", "Teleported to LSC La Mesa"));
        addAction(host, "ext_tp_lsc4", "tp_shops", "Los Santos Customs (Harmony)", "Route 68 LSC Garage.", "lsc harmony", execAction(host, "ext_tp_xyz:1174.9:2645.2:37.8", "Teleported to LSC Harmony"));
        addAction(host, "ext_tp_lsc5", "tp_shops", "Beeker's Garage (Paleto)", "Paleto Bay Custom Shop.", "beekers paleto", execAction(host, "ext_tp_xyz:114.6:6620.8:31.8", "Teleported to Beeker's Garage"));
        addAction(host, "ext_tp_ammu", "tp_shops", "Ammu-Nation (Downtown)", "Pillbox Hill Weapons Store.", "ammunation weapon store", execAction(host, "ext_tp_xyz:18.6:-1110.8:29.8", "Teleported to Ammu-Nation"));
        addAction(host, "ext_tp_pons", "tp_shops", "Ponsonbys (Rockford Hills)", "Luxury Clothing Store.", "ponsonbys clothes", execAction(host, "ext_tp_xyz:-714.8:-159.4:37.0", "Teleported to Ponsonbys"));
        addAction(host, "ext_tp_sub",  "tp_shops", "Suburban (Hawick)", "Streetwear Clothing Store.", "suburban clothes", execAction(host, "ext_tp_xyz:127.8:-212.2:54.6", "Teleported to Suburban"));
        addAction(host, "ext_tp_binc", "tp_shops", "Binco (Vespucci)", "Beach Clothing Store.", "binco clothes", execAction(host, "ext_tp_xyz:-821.6:-1078.3:11.3", "Teleported to Binco"));

        ensureSubmenu(host.e, "tp_extra_lm", "Landmarks, Sky & Underwater", "teleport_ops");
        addSubmenuLink(host, "ext_link_xlm", "teleport_ops", "tp_extra_lm",
                "Landmarks, Sky & Underwater", "Maze Bank Roof, Vinewood Sign, Pier, High Altitude & Underwater.", "maze bank vinewood sky underwater");
        addAction(host, "ext_tp_maze", "tp_extra_lm", "Maze Bank Tower Roof", "Highest helipad in Los Santos.", "maze bank", execAction(host, "ext_tp_xyz:-75.0:-818.9:326.2", "Teleported to Maze Bank Roof"));
        addAction(host, "ext_tp_vine", "tp_extra_lm", "Vinewood Sign", "Iconic Vinewood Hills sign.", "vinewood", execAction(host, "ext_tp_xyz:726.1:1196.9:326.5", "Teleported to Vinewood Sign"));
        addAction(host, "ext_tp_pier", "tp_extra_lm", "Del Perro Pier", "Fairground & Ferris Wheel.", "pier beach", execAction(host, "ext_tp_xyz:-1850.1:-1231.8:13.0", "Teleported to Del Perro Pier"));
        addAction(host, "ext_tp_obs",  "tp_extra_lm", "Galileo Observatory", "Panoramic city overlook.", "observatory", execAction(host, "ext_tp_xyz:-438.8:1076.1:352.4", "Teleported to Observatory"));
        addAction(host, "ext_tp_cas",  "tp_extra_lm", "Diamond Casino Exterior", "East Vinewood Casino.", "casino", execAction(host, "ext_tp_xyz:924.9:47.0:81.1", "Teleported to Casino"));
        addAction(host, "ext_tp_sand", "tp_extra_lm", "Sandy Shores Airfield", "Blaine County Runway.", "sandy airfield", execAction(host, "ext_tp_xyz:1741.5:3269.2:41.6", "Teleported to Sandy Airfield"));
        addAction(host, "ext_tp_pale", "tp_extra_lm", "Paleto Bay", "Northern coastal town.", "paleto bay", execAction(host, "ext_tp_xyz:-105.0:6472.0:31.6", "Teleported to Paleto Bay"));
        addAction(host, "ext_tp_sky",  "tp_extra_lm", "High Altitude Skydive (2500m)", "Extreme skydiving altitude above Downtown.", "high altitude skydive", execAction(host, "ext_tp_xyz:-75.0:-818.9:2500.0", "Teleported to High Altitude"));
        addAction(host, "ext_tp_ufo",  "tp_extra_lm", "Underwater Sunken UFO", "Northern ocean seabed UFO wreck.", "underwater ufo", execAction(host, "ext_tp_xyz:760.5:7392.9:-125.0", "Teleported to Underwater UFO"));
        addAction(host, "ext_tp_htch", "tp_extra_lm", "Underwater Mystery Hatch", "Eastern seabed glowing hatch.", "underwater hatch", execAction(host, "ext_tp_xyz:4273.9:2975.7:-170.7", "Teleported to Mystery Hatch"));

        ensureSubmenu(host.e, "tp_ipls", "IPL / Interior Teleports", "teleport_ops");
        addSubmenuLink(host, "ext_link_ipls", "teleport_ops", "tp_ipls",
                "IPL / Interior Teleports", "Load North Yankton, Aircraft Carrier, Super Yacht & Interiors.", "ipl yankton carrier yacht interior");
        addAction(host, "ext_ipl_ny", "tp_ipls", "North Yankton", "Loads North Yankton IPL and teleports.", "north yankton", execAction(host, "ext_ipl_load:north_yankton:1", "Teleported to North Yankton"));
        addAction(host, "ext_ipl_car", "tp_ipls", "USS Luxington Carrier", "Loads Aircraft Carrier IPL and teleports.", "carrier aircraft", execAction(host, "ext_ipl_load:carrier:1", "Teleported to Carrier"));
        addAction(host, "ext_ipl_yacht", "tp_ipls", "Super Yacht", "Loads Super Yacht IPL and teleports.", "yacht", execAction(host, "ext_ipl_load:yacht:1", "Teleported to Super Yacht"));
        addAction(host, "ext_ipl_cb", "tp_ipls", "Cluckin' Bell Factory", "Opens Cluckin' Bell interior and teleports.", "cluckin bell", execAction(host, "ext_ipl_load:cluckin_bell:1", "Teleported to Cluckin' Bell"));
        addAction(host, "ext_ipl_jewel", "tp_ipls", "Vangelico Jewelry Store", "Opens Jewelry Store interior and teleports.", "jewelry vangelico", execAction(host, "ext_ipl_load:jewelry:1", "Teleported to Vangelico"));
        addAction(host, "ext_ipl_hosp", "tp_ipls", "Pillbox Hill Hospital", "Opens Hospital interior and teleports.", "hospital pillbox", execAction(host, "ext_ipl_load:hospital:1", "Teleported to Hospital"));
        addAction(host, "ext_ipl_morgue", "tp_ipls", "Coroner Morgue", "Opens Morgue interior and teleports.", "morgue coroner", execAction(host, "ext_ipl_load:morgue:1", "Teleported to Morgue"));
        addAction(host, "ext_ipl_li", "tp_ipls", "Lifeinvader Office", "Opens Lifeinvader interior and teleports.", "lifeinvader", execAction(host, "ext_ipl_load:lifeinvader:1", "Teleported to Lifeinvader"));
        addAction(host, "ext_ipl_ship", "tp_ipls", "Cargo Ship", "Loads Cargo Ship IPL and teleports.", "cargo ship", execAction(host, "ext_ipl_load:cargoship:1", "Teleported to Cargo Ship"));

        ensureSubmenu(host.e, SavedPositionPanel.SUBMENU_SAVED_POS, "Save Position", "teleport_ops");
        addSubmenuLink(host, "ext_link_saved_pos", "teleport_ops", SavedPositionPanel.SUBMENU_SAVED_POS,
                "Save Position", "Save and teleport back to your custom locations.", "save position bookmark custom location coords");

        // 10. WEATHER, TIME & WORLD OPTIONS
        String weatherParent = host.e.f("weather_ops") != null ? "weather_ops" : "misc_ops";
        // Built-in "wth_snow" uses e.j.b (libd4trainer.so route), which calls item.b(val, false)
        // and never triggers item.z. Replace it with an e.j.a toggle of the exact same ID so
        // touch, D-pad, and gamepad all invoke ext_wth_snow in libd4ext.so.
        removeItemById(host.e, "wth_snow");
        e.d snowItem = addToggle(host, "wth_snow", weatherParent, "Snow On Terrain",
                "Covers roads and landscape in snow.", "snow ground winter",
                new e.c() {
                    @Override public void b(e.d d) {
                        runWithFeedback(host, "ext_wth_snow:" + (d.r ? 1 : 0),
                                d.r ? "Snow On Terrain: ON" : "Snow On Terrain: OFF");
                    }
                });
        if (snowItem != null) {
            trackedToggles.add(snowItem);
        }
        trackedOptions.add(addOption(host, "ext_wth_cloud", weatherParent, "Cloud Hat Style", "Changes GTA V sky cloud formation.", "cloud hat sky", CLOUDS,
                new e.c() {
                    @Override public void b(e.d d) {
                        String cl = d.t == 0 ? "clear" : CLOUDS[Math.min(CLOUDS.length - 1, d.t)];
                        runWithFeedback(host, "ext_cloud_hat:" + cl, null);
                    }
                }));

        String timeParent = host.e.f("time_ops") != null ? "time_ops" : "misc_ops";
        trackedToggles.add(addToggle(host, "ext_t_pause", timeParent, "Pause Clock Time",
                "Freezes the in-game sun & time of day.", "pause freeze clock time", execToggle(host, "ext_time_pause:")));
        final e.d syncClockItem = addToggle(host, "ext_t_sync", timeParent, "Sync With System Time",
                "Continuously syncs GTA V time with your device clock.", "sync system clock real time", execToggle(host, "ext_time_sync_sys:"));
        trackedToggles.add(syncClockItem);
        final e.d hourSliderItem = addSlider(host, "ext_t_hour", timeParent, "Hour",
                "Set in-game hour (0-23).", "hour clock time morning noon afternoon night",
                0.0, 23.0, 1.0, 0, 12.0, "",
                new e.c() {
                    @Override public void b(e.d d) {
                        if (syncClockItem != null && syncClockItem.r) syncClockItem.b(false, false);
                        D4ExtClient.execAsync("ext_time_set_hour:" + ((int) Math.round(d.s)), false, null);
                    }
                });
        final e.d minSliderItem = addSlider(host, "ext_t_min", timeParent, "Minute",
                "Set in-game minute (0-59).", "minute clock time",
                0.0, 59.0, 1.0, 0, 0.0, "",
                new e.c() {
                    @Override public void b(e.d d) {
                        if (syncClockItem != null && syncClockItem.r) syncClockItem.b(false, false);
                        D4ExtClient.execAsync("ext_time_set_min:" + ((int) Math.round(d.s)), false, null);
                    }
                });
        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_t_scale", timeParent, "World Speed",
                "Adjusts world simulation speed (0.1x slow-motion to 1.0x normal).", "slow motion world speed time scale",
                0.1, 1.0, 0.1, 1, 1.0, "x",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_time_scale:" + d.s, false, null); } }), 1.0));
        addSectionHeader(host, "ext_t_hdr_pre", timeParent, "PRESETS");
        addAction(host, "ext_t_sunrise", timeParent, "Sunrise (06:00)",
                "Sets in-game time to 06:00 (Sunrise / Morning).", "sunrise morning dawn 06:00 time preset",
                timePresetAction(host, 6, 0, syncClockItem, hourSliderItem, minSliderItem, "Time set to Sunrise (06:00)"));
        addAction(host, "ext_t_noon", timeParent, "Noon (12:00)",
                "Sets in-game time to 12:00 (Noon / Midday).", "noon midday day 12:00 time preset",
                timePresetAction(host, 12, 0, syncClockItem, hourSliderItem, minSliderItem, "Time set to Noon (12:00)"));
        addAction(host, "ext_t_sunset", timeParent, "Sunset (19:00)",
                "Sets in-game time to 19:00 (Sunset / Evening).", "sunset afternoon dusk evening 19:00 time preset",
                timePresetAction(host, 19, 0, syncClockItem, hourSliderItem, minSliderItem, "Time set to Sunset (19:00)"));
        addAction(host, "ext_t_night", timeParent, "Night (23:00)",
                "Sets in-game time to 23:00 (Night / Midnight).", "night midnight dark 23:00 time preset",
                timePresetAction(host, 23, 0, syncClockItem, hourSliderItem, minSliderItem, "Time set to Night (23:00)"));

        ensureSubmenu(host.e, "world_ops", "World Options", "main");
        addSubmenuLink(host, "ext_main_world", "main", "world_ops",
                "World Options", "World actions, traffic/ped density, EMP blackout, riot, fireworks & meteors.", "world emp riot fireworks meteors traffic");
        String worldParent = "world_ops";

        addSectionHeader(host, "ext_wld_hdr_act", worldParent, "WORLD ACTIONS");
        addAction(host, "ext_wld_killen", worldParent, "Kill Nearby Enemies",
                "Instantly eliminates hostile enemies around you.", "kill enemies",
                execAction(host, "ext_world_kill_enemies", "Eliminated Nearby Enemies"));
        addAction(host, "ext_wld_expveh", worldParent, "Explode Nearby Vehicles",
                "Detonates nearby traffic vehicles around you.", "explode vehicles",
                execAction(host, "ext_world_explode_vehs", "Exploded Nearby Vehicles"));
        addAction(host, "ext_wld_clear", worldParent, "Clear Traffic & Peds",
                "Clears nearby vehicles, pedestrians, cops & projectiles.", "clear area traffic peds",
                execAction(host, "ext_world_clear_area", "Area Cleared"));
        addAction(host, "ext_wld_fw_once", worldParent, "Launch Fireworks Burst",
                "Fires an instant colorful burst of fireworks overhead.", "fireworks burst",
                execAction(host, "ext_world_fireworks_burst", "Fireworks Launched"));
        addAction(host, "ext_wld_met_once", worldParent, "Drop Meteor Strike",
                "Calls down an immediate meteor strike nearby.", "meteor strike",
                execAction(host, "ext_world_meteor_strike", "Meteor Strike Triggered"));
        addAction(host, "ext_wld_jmp_once", worldParent, "Bounce Nearby Vehicles",
                "Launches nearby traffic vehicles into the air.", "bounce jump vehicles",
                execAction(host, "ext_world_bounce_vehs", "Bounced Nearby Vehicles"));

        addSectionHeader(host, "ext_wld_hdr_pop", worldParent, "POPULATION DENSITY");
        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_wld_vdens", worldParent, "Traffic Density",
                "Scales ambient vehicle traffic (0.0x empty roads to 2.0x heavy).", "traffic vehicle density",
                0.0, 2.0, 0.2, 1, 1.0, "x",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_world_veh_density:" + d.s, false, null); } }), 1.0));
        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_wld_pdens", worldParent, "Pedestrian Density",
                "Scales ambient pedestrian density (0.0x empty to 2.0x crowded).", "pedestrian npc density",
                0.0, 2.0, 0.2, 1, 1.0, "x",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_world_ped_density:" + d.s, false, null); } }), 1.0));

        addSectionHeader(host, "ext_wld_hdr_mode", worldParent, "CONTINUOUS MODES");
        trackedToggles.add(addToggle(host, "ext_wld_emp", worldParent, "EMP Blackout Mode",
                "Turns off all city artificial lights.", "emp blackout lights",
                execToggle(host, "ext_world_emp:")));
        trackedToggles.add(addToggle(host, "ext_wld_riot", worldParent, "Pedestrian Riot Mode",
                "Makes citizens riot across Los Santos.", "riot massacre peds",
                execToggle(host, "ext_world_riot:")));
        trackedToggles.add(addToggle(host, "ext_wld_fpeds", worldParent, "Freeze Nearby Peds",
                "Freezes nearby NPCs in place (unfreezes when turned off).", "freeze peds",
                execToggle(host, "ext_world_freeze_peds:")));
        trackedToggles.add(addToggle(host, "ext_wld_fw", worldParent, "Continuous Fireworks",
                "Continuously launches fireworks in the sky.", "fireworks loop",
                execToggle(host, "ext_world_fireworks:")));
        trackedToggles.add(addToggle(host, "ext_wld_met", worldParent, "Continuous Meteors",
                "Continuously triggers meteor impacts nearby.", "meteor shower loop",
                execToggle(host, "ext_world_meteors:")));
        trackedToggles.add(addToggle(host, "ext_wld_jump", worldParent, "Jump-Around Mode",
                "Continuously bounces nearby vehicles.", "jump around vehicles",
                execToggle(host, "ext_world_jump_around:")));

        // 11. MISC EXTRAS, CAMERA & CUTSCENE PLAYER
        trackedToggles.add(addToggle(host, "ext_m_radio", "misc_ops", "Mobile Radio",
                "Listen to GTA V radio on foot.", "mobile radio music",
                execToggle(host, "ext_misc_mobile_radio:")));
        addAction(host, "ext_m_skip", "misc_ops", "Skip Radio Track",
                "Skips current radio track.", "skip radio",
                execAction(host, "ext_misc_radio_skip", "Skipped Radio Track"));
        trackedToggles.add(addToggle(host, "ext_m_radar", "misc_ops", "Hide Radar / Minimap",
                "Hides minimap cleanly.", "hide radar minimap",
                execToggle(host, "ext_misc_hide_radar:")));
        trackedToggles.add(addToggle(host, "ext_m_fullhud", "misc_ops", "Hide Full HUD & Radar",
                "Clean cinematic screenshot mode hiding all HUD elements.", "hide full hud cinematic",
                execToggle(host, "ext_misc_hide_hud:")));
        trackedToggles.add(addToggle(host, "ext_m_bigmap", "misc_ops", "Expanded Big Minimap",
                "Enlarges the radar minimap continuously.", "big map radar expand",
                execToggle(host, "ext_misc_bigmap:")));
        addOption(host, "ext_m_cammode", "misc_ops", "Camera View Mode",
                "Switch between Near, Mid, Far & First-Person camera.", "camera view first third person", CAM_MODES,
                execOption(host, "ext_misc_cam_mode:"));
        trackedToggles.add(addToggle(host, "ext_m_cinem", "misc_ops", "Cinematic Camera",
                "Toggles GTA V cinematic camera angle.", "cinematic camera",
                execToggle(host, "ext_misc_cinematic:")));
        trackedToggles.add(addToggle(host, "ext_m_noshake", "misc_ops", "Stop Camera Shake",
                "Disables all explosion, vehicle, weapon & script camera shake.", "stop camera shake no shake",
                execToggle(host, "ext_misc_stop_shake:")));

        ensureSubmenu(host.e, "misc_cutscenes", "Cutscene Player", "misc_ops");
        addSubmenuLink(host, "ext_m_cut_link", "misc_ops", "misc_cutscenes",
                "Cutscene Player", "Play or stop classic Story Mode cutscenes.", "cutscene player story movie");
        addAction(host, "ext_cut_stop", "misc_cutscenes", "Stop Active Cutscene", "Skips current running cutscene immediately.", "stop cutscene",
                execAction(host, "ext_misc_stop_cutscene", "Stopped Cutscene"));
        addAction(host, "ext_cut_pro1", "misc_cutscenes", "Prologue: Bank Vault", "Plays Prologue heist cutscene.", "prologue",
                execAction(host, "ext_misc_play_cutscene:pro_mcs_1", "Loading Cutscene..."));
        addAction(host, "ext_cut_arm1", "misc_cutscenes", "Franklin & Lamar Intro", "Plays Armenian 1 intro cutscene.", "franklin lamar",
                execAction(host, "ext_misc_play_cutscene:arm_1_mcs_2_concat", "Loading Cutscene..."));
        addAction(host, "ext_cut_fam1", "misc_cutscenes", "Michael & Therapist", "Plays Michael intro cutscene.", "michael therapist",
                execAction(host, "ext_misc_play_cutscene:pro_mcs_7_concat", "Loading Cutscene..."));
        addAction(host, "ext_cut_trv1", "misc_cutscenes", "Trevor Intro (Mr. Philips)", "Plays Trevor desert intro.", "trevor intro",
                execAction(host, "ext_misc_play_cutscene:trv_1_mcs_1_p1", "Loading Cutscene..."));

        trackedSliders.add(new TrackedSlider(addSlider(host, "ext_m_fwant", "misc_ops", "Fake Wanted Level",
                "Displays cosmetic wanted stars.", "fake wanted", 0.0, 6.0, 1.0, 0, 0.0, "",
                new e.c() { @Override public void b(e.d d) { D4ExtClient.execAsync("ext_misc_fake_wanted:" + ((int) d.s), false, null); } }), 0.0));

        final Runnable resetExtendedUi = new Runnable() {
            @Override public void run() {
                TouchControlHud.dismiss();
                VehicleDoorsOverlay.dismiss();
                for (e.d t : trackedToggles) {
                    if (t != null) t.b(false, false);
                }
                for (e.d o : trackedOptions) {
                    if (o != null) o.d(0, false);
                }
                for (TrackedSlider ts : trackedSliders) {
                    if (ts != null && ts.item != null) ts.item.e(ts.defaultVal, false);
                }
                if (host.o != null) host.o.invalidate();
            }
        };

        addAction(host, "ext_m_reset", "misc_ops", "Reset All Extra Toggles",
                "Resets all active trainer extra toggles & visual modes.", "reset all toggles", new e.a() {
                    @Override public void a() {
                        if (NitroSpeedoHud.isNitroEnabled()) {
                            NitroSpeedoHud.setNitroEnabled(false);
                        }
                        resetExtendedUi.run();
                        runWithFeedback(host, "ext_misc_reset_all", "All Extra Toggles Reset");
                    }
                });

        // Chain Settings -> Reset All Settings & Toggles (set_reset_all) so it also resets libd4ext, overlays, spawn sync & gamepad defaults
        e.d setResetAllItem = host.e.b.get("set_reset_all");
        if (setResetAllItem != null) {
            final e.a origResetAll = setResetAllItem.y;
            host.f.c("set_reset_all", new e.a() {
                @Override public void a() {
                    String savedAddonCars = null;
                    String savedAddonWeapons = null;
                    String savedPositions = null;
                    if (host.c != null && host.c.a != null) {
                        savedAddonCars = host.c.a.getString("addon_cars_v1", null);
                        savedAddonWeapons = host.c.a.getString("addon_weapons_v1", null);
                        savedPositions = host.c.a.getString("saved_positions_v1", null);
                    }
                    if (origResetAll != null) origResetAll.a();
                    if (host.c != null && host.c.a != null) {
                        SharedPreferences.Editor ed = host.c.a.edit();
                        ed.putBoolean(TrainerUiStyle.MIGRATION_KEY, true);
                        if (savedAddonCars != null && !savedAddonCars.isEmpty()) {
                            ed.putString("addon_cars_v1", savedAddonCars);
                        }
                        if (savedAddonWeapons != null && !savedAddonWeapons.isEmpty()) {
                            ed.putString("addon_weapons_v1", savedAddonWeapons);
                        }
                        if (savedPositions != null && !savedPositions.isEmpty()) {
                            ed.putString("saved_positions_v1", savedPositions);
                        }
                        ed.apply();
                    }
                    host.f.j();
                    host.z = 0;
                    host.A = 0;
                    TrainerUiStyle.resetCustomSize(host);
                    syncSizeSliders(host);
                    resetExtendedUi.run();
                    final List<e.d> activeBaseToggles = new ArrayList<>();
                    if (host.e != null && host.e.b != null) {
                        for (e.d item : host.e.b.values()) {
                            if (item != null && item.f == TYPE_TOGGLE && item.g == e.j.b && item.r) {
                                item.b(false, false);
                                activeBaseToggles.add(item);
                            }
                        }
                    }
                    if (!activeBaseToggles.isEmpty() && host.d != null) {
                        final a.d bridge = host.d;
                        new Thread(new Runnable() {
                            @Override public void run() {
                                for (e.d item : activeBaseToggles) {
                                    try {
                                        bridge.c(item, 1, 0, 0.0f, "", 0);
                                    } catch (Throwable ignored) {}
                                }
                            }
                        }, "d4t-reset-base").start();
                    }
                    if (spAtPlayerItem != null) spAtPlayerItem.b(true, false);
                    if (spPersistItem != null) spPersistItem.b(false, false);
                    GamepadManager.resetDefaults(host);
                    NitroSpeedoHud.resetDefaults(false);
                    updateGuideOpenComboLabel(host);
                    updateGuideNitroBtnLabel(host);
                    syncSpawnSettingsToNative(host);
                    D4ExtClient.execAsync("ext_misc_reset_all", false, null);
                    host.l();
                    if (host.o != null) host.o.invalidate();
                }
            });
        }

        // 12. TRAINER SETTINGS — Set Width & Length, Language, Gamepad Trigger Set, Read-only Gamepad Controls Guide!
        String setParent = host.e.f("settings") != null ? "settings" : "misc_ops";

        ensureSubmenu(host.e, "settings_size", "Set Width & Length", setParent);
        addSubmenuLink(host, "ext_set_size_link", setParent, "settings_size",
                "Set Width & Length",
                "Adjust Trainer menu width and length using arrows or direct numeric input.",
                "width length size resize menu panel dimensions");
        int initW = TrainerUiStyle.getEffectiveWidthPct(host);
        int initL = TrainerUiStyle.getEffectiveLengthPct(host);
        sWidthSliderItem = addSlider(host, "ext_set_width", "settings_size",
                "Menu Width",
                "Use arrows (-/+5%) or tap value to type exact width (20% - 100%).",
                "menu width size resize horizontal",
                TrainerUiStyle.SIZE_MIN_PCT, TrainerUiStyle.SIZE_MAX_PCT, 5.0, 0, initW, "%",
                new e.c() {
                    @Override public void b(e.d d) {
                        TrainerUiStyle.setCustomWidthPct(host, (int) Math.round(d.s));
                    }
                });
        sLengthSliderItem = addSlider(host, "ext_set_length", "settings_size",
                "Menu Length",
                "Use arrows (-/+5%) or tap value to type exact length (20% - 100%).",
                "menu length height size resize vertical",
                TrainerUiStyle.SIZE_MIN_PCT, TrainerUiStyle.SIZE_MAX_PCT, 5.0, 0, initL, "%",
                new e.c() {
                    @Override public void b(e.d d) {
                        TrainerUiStyle.setCustomLengthPct(host, (int) Math.round(d.s));
                    }
                });
        addAction(host, "ext_set_size_reset", "settings_size",
                "Reset Width & Length",
                "Restore automatic menu width and height for the current screen.",
                "reset width length default auto size",
                new e.a() {
                    @Override public void a() {
                        TrainerUiStyle.resetCustomSize(host);
                        syncSizeSliders(host);
                        if (host.o != null) host.o.invalidate();
                        host.w(D4TLocale.tr("Width & length reset to default"));
                    }
                });

        addOption(host, "ext_set_lang", setParent, "Language",
                "Switch Trainer UI language.", "language bahasa",
                D4TLocale.languages(), D4TLocale.languageIndex(),
                new e.c() {
                    @Override public void b(e.d d) {
                        D4TLocale.setLang(host.a, D4TLocale.languageCode(d.t));
                        applyLanguageLive(host);
                    }
                });

        // Gamepad Trigger Set section in Trainer Settings
        addSectionHeader(host, "ext_set_gp_hdr", setParent, "Gamepad Trigger Set");
        addToggle(host, "ext_gp_enable", setParent, "Gamepad Support",
                "Enable controller menu navigation and custom gamepad triggers.",
                "gamepad controller support enable",
                GamepadManager.isEnabled(host),
                new e.c() {
                    @Override public void b(e.d d) { GamepadManager.setEnabled(host, d.r); }
                });
        addOption(host, "ext_gp_open_combo", setParent, "Open / Close Menu Trigger",
                "Gamepad button combo used to open or close the Trainer menu.",
                "gamepad open close menu combo trigger",
                GamepadManager.OPEN_COMBO_LABELS, GamepadManager.getOpenComboIndex(host),
                new e.c() {
                    @Override public void b(e.d d) {
                        GamepadManager.setOpenComboIndex(host, d.t);
                        updateGuideOpenComboLabel(host);
                    }
                });
        ensureSubmenu(host.e, "settings_gp_triggers", "Gamepad Trigger Set", setParent);
        addSubmenuLink(host, "ext_gp_slots_link", setParent, "settings_gp_triggers",
                "Function Trigger Slots (1-8)",
                "Bind up to 8 gamepad combos to trigger Trainer functions instantly during gameplay.",
                "gamepad trigger set slots shortcuts bindings");
        addToggle(host, "ext_gp_block", setParent, "Block Game Input in Menu",
                "Prevents GTA V from reacting to controller buttons & sticks while the menu is open.",
                "gamepad block input menu",
                GamepadManager.isBlockGameInMenu(host),
                new e.c() {
                    @Override public void b(e.d d) { GamepadManager.setBlockGameInMenu(host, d.r); }
                });
        addToggle(host, "ext_gp_stick", setParent, "Left Stick Menu Navigation",
                "Navigate Trainer rows and adjust values with the Left Analog Stick as well as D-Pad.",
                "gamepad left stick navigation",
                GamepadManager.isStickNavEnabled(host),
                new e.c() {
                    @Override public void b(e.d d) { GamepadManager.setStickNavEnabled(host, d.r); }
                });
        addToggle(host, "ext_gp_analog", setParent, "Gamepad FreeCam / Fly / Spooner",
                "Control FreeCam, No-Clip, Vehicle Fly, Spooner, Gravity & Forge Gun directly with gamepad.",
                "gamepad analog freecam fly noclip spooner forge",
                GamepadManager.isAnalogModesEnabled(host),
                new e.c() {
                    @Override public void b(e.d d) { GamepadManager.setAnalogModesEnabled(host, d.r); }
                });

        // Requirement #3: Gamepad Controls Guide as a clean read-only LIST SUBMENU (NO toggle on/off, NO RUN button!)
        ensureSubmenu(host.e, "settings_gp_guide", "Gamepad Controls Guide", setParent);
        addSubmenuLink(host, "ext_gp_guide_link", setParent, "settings_gp_guide",
                "Gamepad Controls Guide",
                "View the full list of controller bindings for menu navigation, FreeCam, Spooner, Gravity & Forge Gun.",
                "gamepad controls map guide list help");

        String openComboNow = GamepadManager.OPEN_COMBO_LABELS[GamepadManager.getOpenComboIndex(host)];
        addSectionHeader(host, "ext_gpg_hdr_menu", "settings_gp_guide", "MENU NAVIGATION");
        sGuideOpenRow = addInfoRow(host, "ext_gpg_open", "settings_gp_guide", "Open / Close Menu", openComboNow,
                "Toggles the Trainer menu overlay from gameplay or closes it.");
        addInfoRow(host, "ext_gpg_move", "settings_gp_guide", "Move Selection", "D-Pad / L-Stick",
                "Navigate rows up and down or adjust option/slider values left and right.");
        addInfoRow(host, "ext_gpg_ok", "settings_gp_guide", "Select / Toggle", "A / Cross",
                "Opens highlighted submenu, toggles switch, or executes action.");
        addInfoRow(host, "ext_gpg_back", "settings_gp_guide", "Back / Close", "B / Circle",
                "Returns to the previous menu or closes the overlay from root.");
        addInfoRow(host, "ext_gpg_tabs", "settings_gp_guide", "Switch Category Tabs", "LB / RB",
                "Jumps directly between quick category tabs.");
        addInfoRow(host, "ext_gpg_page", "settings_gp_guide", "Fast Scroll (5 Rows)", "LT / RT",
                "Pages up or down five rows at a time.");
        addInfoRow(host, "ext_gpg_fav", "settings_gp_guide", "Pin / Unpin Favourite", "X / Square",
                "Pins or removes the selected feature from Favourites.");
        addInfoRow(host, "ext_gpg_peek", "settings_gp_guide", "Peek Through Overlay", "Y / Triangle",
                "Temporarily hides the panel to inspect the game world.");

        addSectionHeader(host, "ext_gpg_hdr_fly", "settings_gp_guide", "FREECAM / NO-CLIP / VEH FLY");
        addInfoRow(host, "ext_gpg_f_move", "settings_gp_guide", "Move / Fly Direction", "Left Stick",
                "Strafe and move forward or backward smoothly.");
        addInfoRow(host, "ext_gpg_f_look", "settings_gp_guide", "Look / Pitch & Yaw", "Right Stick",
                "Rotate camera, heading, or vehicle orientation.");
        addInfoRow(host, "ext_gpg_f_alt", "settings_gp_guide", "Ascend / Descend", "RT / LT",
                "Smooth analog elevation control.");
        addInfoRow(host, "ext_gpg_f_spd", "settings_gp_guide", "Slower / Faster Speed", "LB / RB",
                "Adjusts movement speed multiplier on the fly.");
        addInfoRow(host, "ext_gpg_f_tp", "settings_gp_guide", "TP Here (FreeCam) / Flip (Fly)", "A / Cross",
                "Teleports to FreeCam spot or flips vehicle upright in Vehicle Fly.");
        addInfoRow(host, "ext_gpg_f_exit", "settings_gp_guide", "Exit Active Mode", "B / Circle",
                "Cleanly exits the active flight or camera mode.");

        addSectionHeader(host, "ext_gpg_hdr_nos", "settings_gp_guide", "NITROUS & PANELS");
        sGuideNitroRow = addInfoRow(host, "ext_gpg_nos_fire", "settings_gp_guide", "Fire Nitrous (While Driving)",
                NitroSpeedoHud.getNitroGpButtonLabel(),
                "Triggers Nitrous in Hold or Touch Toggle mode simultaneously with RT gas and steering.");
        addInfoRow(host, "ext_gpg_pnl_nav", "settings_gp_guide", "Doors, Add-On & Color Panels", "D-Pad / A / B",
                "Navigate floating Doors, Add-On Cars/Weapons, Bodyguard, Color Studio & Input dialogs; LB/RB switches tabs.");

        addSectionHeader(host, "ext_gpg_hdr_spn", "settings_gp_guide", "OBJECT SPOONER");
        addInfoRow(host, "ext_gpg_s_cam", "settings_gp_guide", "Switch Cam / Object Mode", "L3",
                "Switches between flying Spooner FreeCam (CAM) and precision entity movement (OBJ).");
        addInfoRow(host, "ext_gpg_s_grab", "settings_gp_guide", "Grab / Select Entity", "A / Cross",
                "Grabs/carries aimed entity in CAM mode or selects entity in OBJ mode.");
        addInfoRow(host, "ext_gpg_s_move", "settings_gp_guide", "Move / Rotate Entity", "L-Stick / R-Stick",
                "Translates entity with Left Stick and rotates with Right Stick.");
        addInfoRow(host, "ext_gpg_s_roll", "settings_gp_guide", "Roll Left / Right", "LB / RB",
                "Tilts selected entity roll axis smoothly.");
        addInfoRow(host, "ext_gpg_s_lvl", "settings_gp_guide", "Level Rotation / Carry Distance", "R3 / R3 + D-Pad",
                "Tap R3 to level pitch & roll upright; hold R3 + D-Pad Up/Down to push further or pull closer.");
        addInfoRow(host, "ext_gpg_s_act", "settings_gp_guide", "Clone / Lock Freeze", "X / Y",
                "X clones the selected entity; Y toggles freeze lock.");
        addInfoRow(host, "ext_gpg_s_drop", "settings_gp_guide", "Drop / Delete Entity", "D-Pad Down / Up",
                "D-Pad Down places entity on ground; D-Pad Up deletes selected entity.");
        addInfoRow(host, "ext_gpg_s_spd", "settings_gp_guide", "Slower / Faster Speed", "D-Pad L / R",
                "Adjusts Spooner movement and rotation speed.");

        addSectionHeader(host, "ext_gpg_hdr_gun", "settings_gp_guide", "GRAVITY GUN & FORGE GUN");
        addInfoRow(host, "ext_gpg_g_grab", "settings_gp_guide", "Grab / Pick / Drop", "A / Cross",
                "Picks up aimed entity or releases held entity.");
        addInfoRow(host, "ext_gpg_g_act", "settings_gp_guide", "Throw (Grav) / Snap (Forge)", "X / Square",
                "Launches entity in Gravity Gun or snaps to ground in Forge Gun.");
        addInfoRow(host, "ext_gpg_g_frz", "settings_gp_guide", "Freeze in Mid-Air (Forge)", "Y / Triangle",
                "Locks held Forge entity frozen in space.");
        addInfoRow(host, "ext_gpg_g_drop", "settings_gp_guide", "Drop Held Entity (Grav)", "RB",
                "Releases held Gravity Gun entity gently without throwing.");
        addInfoRow(host, "ext_gpg_g_del", "settings_gp_guide", "Delete Held Entity (Forge)", "LB (Hold Obj)",
                "Deletes held Forge Gun entity (free LB opens Weapon Wheel).");
        addInfoRow(host, "ext_gpg_g_dist", "settings_gp_guide", "Push Further / Pull Closer", "D-Pad Up / Down",
                "Adjusts hold distance smoothly.");
        addInfoRow(host, "ext_gpg_g_rot", "settings_gp_guide", "Rotate Held Entity (Forge)", "Right Stick",
                "Rotates pitch and yaw while positioning with Forge Gun.");

        // Submenu: 8 configurable Function Trigger Slots
        for (int s = 0; s < GamepadManager.SLOT_COUNT; s++) {
            final int slotIdx = s;
            int num = s + 1;
            addSectionHeader(host, "ext_gp_s_hdr_" + s, "settings_gp_triggers", "TRIGGER SLOT " + num);
            addOption(host, "ext_gp_s_in_" + s, "settings_gp_triggers",
                    "Slot " + num + " Input",
                    "Gamepad input combo that triggers Slot " + num + " during gameplay.",
                    "gamepad slot " + num + " input combo trigger",
                    GamepadManager.SLOT_COMBO_LABELS, GamepadManager.getSlotInputIndex(host, s),
                    new e.c() {
                        @Override public void b(e.d d) {
                            GamepadManager.setSlotInputIndex(host, slotIdx, d.t);
                        }
                    });
            addOption(host, "ext_gp_s_fn_" + s, "settings_gp_triggers",
                    "Slot " + num + " Function",
                    "Trainer function executed when Slot " + num + " input is pressed.",
                    "gamepad slot " + num + " function action trigger",
                    GamepadManager.TRIGGER_FN_LABELS, GamepadManager.getSlotFnIndex(host, s),
                    new e.c() {
                        @Override public void b(e.d d) {
                            GamepadManager.setSlotFnIndex(host, slotIdx, d.t);
                        }
                    });
        }
        addSectionHeader(host, "ext_gp_tools_hdr", "settings_gp_triggers", "TOOLS");
        addAction(host, "ext_gp_reset", "settings_gp_triggers",
                "Reset Gamepad Trigger Defaults",
                "Restores default menu combo and all 8 function trigger slots.",
                "reset gamepad triggers defaults",
                new e.a() {
                    @Override public void a() {
                        GamepadManager.resetDefaults(host);
                        updateGuideOpenComboLabel(host);
                        host.w(D4TLocale.tr("Gamepad triggers reset to defaults"));
                    }
                });

        // 12.4. Main Menu bottom Exit Game action (clean full shutdown without crashlog on reopen)
        addAction(host, "ext_main_exit_game", "main",
                "Exit Game",
                "Close game & trainer cleanly (no crash log)",
                "exit quit close shutdown keluar tutup game",
                new e.a() {
                    @Override public void a() {
                        com.thegwchr.fuzzy.AppExitManager.exitGameFromTrainer(host.a);
                    }
                });

        // 12.5. Sort all menus & features into authentic PC trainer order (also sets category chip order)
        reorderMenusStandardOrder(host.e);

        // 13. Refresh About data version row & translate all trainer menu labels if Indonesian is active
        refreshAboutDataRow(host);
        if (D4TLocale.isLocalized()) {
            localizeAllMenus(host.e);
            syncLiveUiTexts(host);
        }
    }

    private static void reorderMenusStandardOrder(e.i reg) {
        if (reg == null) return;

        // Top-level main menu (also controls quick category tabs bar)
        reorderSubmenu(reg, "main", new String[]{
            "main_player", "main_vehicle", "main_teleport", "main_weapon",
            "main_weather", "main_time", "main_spooner", "main_misc",
            "ext_main_world", "main_settings", "ext_main_exit_game"
        });

        // Model Changer (Mods always at the very top, followed by all 13 categorized ped submenus!)
        reorderSubmenu(reg, "player_model", PedCatalog.getCategoryLinkOrder());

        // Animations submenu: Animation Add-On ALWAYS at the VERY TOP, then Stop & Style, then 6 clean categories!
        reorderSubmenu(reg, "player_anims", new String[]{
            "ext_anim_addons_link", "pl_anim_stop", "ext_pl_anim_mode",
            "ext_pl_anim_hdr_dance",
            "pl_anim_party", "ext_pl_anim_club1", "ext_pl_anim_club2", "ext_pl_anim_silly",
            "ext_pl_anim_dj", "ext_pl_anim_airg", "ext_pl_anim_airs", "pl_anim_guitar",
            "ext_pl_anim_cheer", "ext_pl_anim_clapw",
            "ext_pl_anim_hdr_emote",
            "ext_pl_anim_salute", "ext_pl_anim_wave", "ext_pl_anim_thumb", "ext_pl_anim_peace",
            "ext_pl_anim_palm", "ext_pl_anim_sclap", "ext_pl_anim_jazz", "ext_pl_anim_noway",
            "ext_pl_anim_knuck", "ext_pl_anim_bird", "ext_pl_anim_chick", "ext_pl_anim_kiss",
            "ext_pl_anim_bro", "ext_pl_anim_freak",
            "ext_pl_anim_hdr_fit",
            "pl_anim_pushups", "pl_anim_situps", "pl_anim_yoga", "ext_pl_anim_flex",
            "ext_pl_anim_jog", "ext_pl_anim_stretch", "ext_pl_anim_box", "ext_pl_anim_karate",
            "ext_pl_anim_hdr_chill",
            "pl_anim_smoke", "ext_pl_anim_weed", "ext_sc_coff", "ext_pl_anim_beer",
            "ext_pl_anim_phone", "ext_pl_anim_film", "ext_sc_sun", "ext_pl_anim_sunb",
            "ext_pl_anim_sitg", "ext_pl_anim_sitr", "ext_pl_anim_lean", "ext_pl_anim_arms",
            "ext_pl_anim_hang", "ext_pl_anim_pose", "ext_pl_anim_fish", "ext_pl_anim_slump",
            "ext_pl_anim_drunk",
            "ext_pl_anim_hdr_work",
            "pl_anim_guard", "ext_pl_anim_cop", "ext_pl_anim_torch", "pl_anim_binoc",
            "ext_sc_papa", "ext_pl_anim_map", "ext_pl_anim_clipb", "ext_sc_weld",
            "ext_pl_anim_hamm", "ext_pl_anim_drill", "ext_pl_anim_leaf", "ext_pl_anim_broom",
            "ext_pl_anim_wash", "ext_pl_anim_mech", "ext_pl_anim_mkneel", "ext_pl_anim_cpr",
            "ext_pl_anim_hdr_act",
            "ext_pl_anim_hup", "ext_pl_anim_kneel", "ext_pl_anim_cower", "ext_pl_anim_think",
            "ext_pl_anim_fdead", "ext_pl_anim_insp"
        });

        // Player Options
        reorderSubmenu(reg, "player_ops", new String[]{
            "pl_model", "pl_wardrobe", "pl_anims",
            "ext_pl_mood", "ext_pl_walk", "ext_pl_speech_link", "ext_pl_ptfx_link",
            "pl_bodyguard", "ext_pl_proofs_link",
            "pl_replenish", "ext_pl_armor", "pl_refill_cover", "ext_pl_regen_t",
            "pl_god", "pl_invis", "pl_noragdoll", "pl_seatbelt",
            "pl_special", "pl_autoclean",
            "pl_superrun", "pl_superjump", "ext_pl_swim", "pl_underwater",
            "ext_pl_scuba_t", "pl_forcefield", "pl_ignored", "ext_pl_ignore_ped",
            "pl_wanted", "pl_freeze_wanted", "pl_never_wanted",
            "pl_burn", "ext_pl_ghost", "ext_pl_sman_t", "ext_noclip_t", "ext_freecam_t",
            "pl_movespeed", "pl_sweat", "ext_pl_wet", "pl_noise", "pl_collision",
            "ext_pl_tiny_t", "ext_pl_freeze_t", "ext_pl_chute",
            "ext_pl_nv", "ext_pl_tv", "ext_pl_tc",
            "ext_pl_rag", "ext_pl_suicide", "pl_inject_money"
        });

        // Vehicle Options
        reorderSubmenu(reg, "vehicle_ops", new String[]{
            "veh_tp_closest", "veh_spawner", "veh_customs", "ext_link_veh_nitrous", "veh_weapons",
            "veh_multipliers", "veh_speedos", "veh_neons", "ext_link_veh_doors",
            "veh_pv", "veh_autodrive", "veh_slam", "veh_opacity", "veh_damage",
            "veh_god", "veh_invis", "veh_fix_wash", "veh_autorepair",
            "veh_autoflip", "ext_veh_flip_act", "veh_keep_engine", "veh_kill_engine",
            "veh_rainbow", "ext_veh_rb_neon", "veh_slidy", "ext_veh_drift",
            "veh_cruise", "veh_tow", "ext_veh_stop",
            "veh_supercar", "ext_veh_fly_t", "veh_glue",
            "veh_jump", "veh_hydraulics", "veh_water", "veh_mass",
            "ext_veh_strong", "ext_veh_torque", "ext_veh_topspeed",
            "veh_childlocks", "veh_doorlocks", "ext_veh_seat",
            "ext_veh_clone_act", "ext_veh_saveable",
            "ext_veh_intlight", "ext_veh_siren_t", "ext_veh_sig", "ext_veh_alarm",
            "ext_veh_burst_t", "ext_veh_fix_t",
            "veh_nograv", "veh_freeze", "veh_fire", "veh_delete"
        });

        // Nitrous submenu order (core Nitrous options + Gamepad trigger + consolidated extra nitro/boost features)
        reorderSubmenu(reg, "veh_nitrous", new String[]{
            "ext_nos_toggle", "ext_nos_level", "ext_nos_color", "ext_nos_ctrl", "ext_nos_gp_btn", "ext_nos_pos",
            "ext_nos_hdr_extra", "ext_veh_nitro", "veh_horn_boost", "ext_veh_inf_rkt"
        });

        // Teleport Options
        reorderSubmenu(reg, "teleport_ops", new String[]{
            "tp_forward", "tp_waypoint", "tp_objective",
            "ext_tp_up50", "ext_tp_gnd", "ext_tp_wphere",
            "tp_landmarks", "ext_link_safe", "ext_link_shops",
            "ext_link_xlm", "ext_link_ipls", "ext_link_saved_pos", "tp_custom"
        });

        // Weapon Options
        reorderSubmenu(reg, "weapon_ops", new String[]{
            "ext_wpn_selector_link", "ext_wpn_addons_direct",
            "wpn_give_all", "wpn_max_ammo", "ext_wpn_rem",
            "ext_wpn_att", "ext_wpn_tint",
            "wpn_inf_chutes", "wpn_inf_clip", "ext_wpn_infres",
            "wpn_exp_melee", "wpn_exp_ammo", "wpn_fire_ammo",
            "wpn_dmg", "ext_wpn_1hit", "wpn_bullet_time", "wpn_rapid_fire",
            "ext_wpn_tbot", "ext_wpn_autokill",
            "wpn_tp_gun", "wpn_del_gun", "ext_wpn_grav", "ext_wpn_forge",
            "ext_wpn_magnet", "ext_wpn_force", "ext_wpn_kaboom",
            "ext_wpn_bswap", "ext_wpn_vshoot", "ext_wpn_pshoot", "ext_wpn_fxgun",
            "ext_wpn_revive", "ext_wpn_soul", "ext_wpn_invis"
        });

        // Weather Options
        reorderSubmenu(reg, "weather_ops", new String[]{
            "wth_reset", "wth_preset", "ext_wth_cloud",
            "wth_snow", "wth_wind", "wth_waves", "wth_puddles", "wth_gravity"
        });

        // Time Options (exact PC trainer TimeOptions order)
        reorderSubmenu(reg, "time_ops", new String[]{
            "time_clock_sub", "ext_t_pause", "ext_t_sync",
            "ext_t_hour", "ext_t_min", "ext_t_scale",
            "ext_t_hdr_pre", "ext_t_sunrise", "ext_t_noon", "ext_t_sunset", "ext_t_night"
        });

        // Object Spooner
        reorderSubmenu(reg, "spooner_ops", new String[]{
            "ext_spn_touch", "spn_spawn", "spn_db",
            "ext_spn_sel", "ext_spn_props_link", "ext_link_scenes", "spn_files", "spn_settings",
            "ext_spn_hdr_sp", "ext_spn_ramp", "ext_spn_tube", "ext_spn_cont",
            "ext_spn_barrel", "ext_spn_ufo", "ext_spn_safe", "ext_spn_tree",
            "ext_spn_ped_swat", "ext_spn_ped_ali", "ext_spn_ped_chp", "ext_spn_delall"
        });

        // Misc Options
        reorderSubmenu(reg, "misc_ops", new String[]{
            "misc_topdown", "misc_blackout", "misc_restricted",
            "misc_no_peds", "misc_no_traffic", "misc_clear_area",
            "ext_m_radio", "ext_m_skip",
            "misc_hud", "ext_m_radar", "ext_m_fullhud", "ext_m_bigmap",
            "ext_m_cammode", "ext_m_cinem", "ext_m_noshake",
            "ext_m_cut_link", "ext_m_fwant", "ext_m_reset"
        });

        // Settings
        reorderSubmenu(reg, "settings", new String[]{
            "set_themes", "set_colours", "set_bg_opacity", "set_ui_scale",
            "ext_set_size_link", "set_button", "set_pos", "set_toggle", "set_nav",
            "ext_set_lang", "set_haptics", "set_io",
            "ext_set_gp_hdr", "ext_gp_enable", "ext_gp_open_combo",
            "ext_gp_slots_link", "ext_gp_block", "ext_gp_stick",
            "ext_gp_analog", "ext_gp_guide_link",
            "set_reset_theme", "set_reset_all", "set_about"
        });

        reg.c = null;
    }

    private static void reorderSubmenu(e.i reg, String subId, String[] order) {
        e.l sub = reg.f(subId);
        if (sub == null || sub.d == null || sub.d.size() <= 1) return;
        ArrayList<e.d> oldList = new ArrayList<>(sub.d);
        ArrayList<e.d> sorted = new ArrayList<>(oldList.size());
        boolean[] used = new boolean[oldList.size()];
        for (String wantedId : order) {
            for (int i = 0; i < oldList.size(); i++) {
                if (used[i]) continue;
                e.d item = oldList.get(i);
                if (item != null && wantedId.equals(item.a)) {
                    sorted.add(item);
                    used[i] = true;
                    break;
                }
            }
        }
        for (int i = 0; i < oldList.size(); i++) {
            if (!used[i]) {
                sorted.add(oldList.get(i));
            }
        }
        sub.d.clear();
        sub.d.addAll(sorted);
    }

    private static void runWithFeedback(final c.v host, final String cmd, final String okMsg) {
        if (isOnlineBlocked(host)) {
            toastOnlineBlocked(host);
            return;
        }
        D4ExtClient.execAsync(cmd, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(String res) {
                if (res == null) return;
                if (res.startsWith("-3|")) {
                    toastOnlineBlocked(host);
                } else if ("NO_VEH".equals(res)) {
                    host.w(D4TLocale.tr("Enter a vehicle first"));
                } else if ("NO_NEARBY_VEH".equals(res)) {
                    host.w(D4TLocale.tr("No nearby vehicle found"));
                } else if ("NO_RADIO".equals(res)) {
                    host.w(D4TLocale.tr("Turn on radio first"));
                } else if ("NONE".equals(res)) {
                    host.w(D4TLocale.tr("Not supported on this vehicle"));
                } else if ("NO_TARGET".equals(res)) {
                    host.w(D4TLocale.tr("Aim at an entity first"));
                } else if ("INVALID_MODEL".equals(res)) {
                    host.w(D4TLocale.tr("Model not available on " + GameVersionDetector.getShortDataLabel(host.a)));
                } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                } else if (okMsg != null && !okMsg.isEmpty()) {
                    host.w(D4TLocale.tr(okMsg));
                }
            }
        });
    }

    private static e.a execAction(final c.v host, final String cmd, final String okMsg) {
        return new e.a() {
            @Override public void a() {
                runWithFeedback(host, cmd, okMsg);
            }
        };
    }

    private static e.a timePresetAction(final c.v host, final int hour, final int min,
                                        final e.d syncItem, final e.d hourItem, final e.d minItem,
                                        final String okMsg) {
        return new e.a() {
            @Override public void a() {
                if (syncItem != null && syncItem.r) syncItem.b(false, false);
                if (hourItem != null) hourItem.e((double) hour, false);
                if (minItem != null) minItem.e((double) min, false);
                if (host.o != null) host.o.invalidate();
                runWithFeedback(host, "ext_time_set:" + hour + ":" + min, okMsg);
            }
        };
    }

    private static e.a execModCycle(final c.v host, final String cmd, final String label) {
        return new e.a() {
            @Override public void a() {
                if (isOnlineBlocked(host)) {
                    toastOnlineBlocked(host);
                    return;
                }
                D4ExtClient.execAsync(cmd, true, new D4ExtClient.ReplyCallback() {
                    @Override
                    public void onReply(String res) {
                        if (res == null) return;
                        if (res.startsWith("-3|")) {
                            toastOnlineBlocked(host);
                        } else if ("NO_VEH".equals(res)) {
                            host.w(D4TLocale.tr("Enter a vehicle first"));
                        } else if ("NONE".equals(res)) {
                            host.w(D4TLocale.tr("Not supported on this vehicle"));
                        } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                            host.w(D4TLocale.tr("Waiting for Story Mode"));
                        } else if (res.contains("/")) {
                            host.w(D4TLocale.tr(label) + ": " + res);
                        } else {
                            host.w(D4TLocale.tr(label) + ": OK");
                        }
                    }
                });
            }
        };
    }

    private static e.c execToggle(final c.v host, final String cmdPrefix) {
        return new e.c() {
            @Override public void b(e.d d) {
                runWithFeedback(host, cmdPrefix + (d.r ? 1 : 0), null);
            }
        };
    }

    private static e.c execOption(final c.v host, final String cmdPrefix) {
        return new e.c() {
            @Override public void b(e.d d) {
                runWithFeedback(host, cmdPrefix + d.t, null);
            }
        };
    }

    private static void moveBaseItemToSubmenu(e.i reg, String itemId, String targetSubId, String newBreadcrumb) {
        if (reg == null || itemId == null || targetSubId == null) return;
        e.d item = reg.b.get(itemId);
        e.l targetSub = reg.f(targetSubId);
        if (item == null || targetSub == null || targetSub.d == null) return;
        if (item.d != null && !targetSubId.equals(item.d)) {
            e.l oldSub = reg.f(item.d);
            if (oldSub != null && oldSub.d != null) {
                oldSub.d.remove(item);
            }
        }
        if (!targetSub.d.contains(item)) {
            targetSub.d.add(item);
        }
        try {
            Field fParent = e.d.class.getDeclaredField("d");
            fParent.setAccessible(true);
            fParent.set(item, targetSubId);
            if (newBreadcrumb != null && !newBreadcrumb.isEmpty()) {
                Field fPath = e.d.class.getDeclaredField("c");
                fPath.setAccessible(true);
                fPath.set(item, newBreadcrumb);
            }
        } catch (Throwable ignored) {}
        reg.c = null;
    }

    private static void removeItemById(e.i reg, String id) {
        if (reg == null || id == null) return;
        reg.b.remove(id);
        for (e.l sub : reg.a.values()) {
            if (sub == null || sub.d == null) continue;
            Iterator<e.d> it = sub.d.iterator();
            while (it.hasNext()) {
                e.d item = it.next();
                if (item != null && id.equals(item.a)) it.remove();
            }
        }
        reg.c = null;
    }

    private static void stripNonFunctionalItems(e.i reg) {
        if (reg == null) return;
        List<String> toRemove = new ArrayList<>();
        for (Map.Entry<String, e.d> entry : reg.b.entrySet()) {
            e.d item = entry.getValue();
            if (item == null) continue;
            String id = item.a != null ? item.a : "";
            if (item.g == e.j.c
                    || "main_players".equals(id)
                    || "misc_rect_mouse".equals(id)
                    || "set_show_unavail".equals(id)
                    || "set_experimental".equals(id)
                    || "pl_ward_rand".equals(id)
                    || "pl_ward_def".equals(id)
                    || "time_pause".equals(id)
                    || "time_sync".equals(id)
                    || "time_hour".equals(id)
                    || "time_minute".equals(id)
                    || "time_scale".equals(id)
                    || "time_preset".equals(id)
                    || "veh_fly".equals(id)
                    || "misc_freecam".equals(id)
                    || "spn_mode".equals(id)
                    || "veh_inf_boost".equals(id)
                    || "veh_speedo_mode".equals(id)
                    || "wpn_remove_all".equals(id)
                    || "misc_hud_hide".equals(id)) {
                toRemove.add(id);
            }
        }
        for (String id : toRemove) reg.b.remove(id);
        for (e.l sub : reg.a.values()) {
            if (sub == null || sub.d == null) continue;
            Iterator<e.d> it = sub.d.iterator();
            while (it.hasNext()) {
                e.d item = it.next();
                if (item == null || toRemove.contains(item.a)) it.remove();
            }
        }
        reg.c = null;
    }

    private static void exitOtherTouchHudMode(int targetMode) {
        if (TouchControlHud.isShowing() && TouchControlHud.getActiveMode() != targetMode) {
            TouchControlHud.exitActiveMode();
        }
    }

    private static void dismissTouchHudIfMode(int mode) {
        if (TouchControlHud.getActiveMode() == mode) {
            TouchControlHud.dismiss();
        }
    }

    public static void applyLanguageLive(c.v host) {
        if (host == null) return;
        localizeAllMenus(host.e);
        PedModScanner.onLanguageChanged(host);
        syncLiveUiTexts(host);
        try {
            host.p();
            host.q(false);
            if (WeaponAddOnPanel.isCustomSubmenu(host.h)) {
                WeaponAddOnPanel.show(host);
            } else if (CarAddOnPanel.isCustomSubmenu(host.h)) {
                CarAddOnPanel.show(host);
            } else if (SavedPositionPanel.isCustomSubmenu(host.h)) {
                SavedPositionPanel.show(host);
            } else if (AnimAddOnPanel.isCustomSubmenu(host.h)) {
                AnimAddOnPanel.show(host);
            }
        } catch (Throwable ignored) {}
    }

    private static void syncLiveUiTexts(c.v host) {
        if (host == null) return;
        try {
            if (host.e != null && host.e.b != null) {
                e.d langItem = host.e.b.get("ext_set_lang");
                if (langItem != null) {
                    langItem.t = D4TLocale.languageIndex();
                }
            }
        } catch (Throwable ignored) {}
        try {
            if (host.n != null) {
                if (host.n.c != null) {
                    host.n.c.setHint(D4TLocale.tr("Search features..."));
                }
                host.n.d();
            }
        } catch (Throwable ignored) {}
        try {
            if (host.o != null) {
                host.o.H = D4TLocale.tr("No options available");
                host.o.invalidate();
            }
        } catch (Throwable ignored) {}
    }

    public static void localizeAllMenus(e.i reg) {
        if (reg == null) return;
        try {
            Field fSubTitle = e.l.class.getDeclaredField("b");
            fSubTitle.setAccessible(true);
            Field fItemTitle = e.d.class.getDeclaredField("b");
            fItemTitle.setAccessible(true);
            // CRITICAL: e.d.c is search breadcrumb; e.d.e is targetSubmenuId ("settings", etc.) — NEVER mutate e.d.e!
            Field fItemPath = e.d.class.getDeclaredField("c");
            fItemPath.setAccessible(true);
            Field fItemDesc = e.d.class.getDeclaredField("h");
            fItemDesc.setAccessible(true);
            Field fItemInfo = e.d.class.getDeclaredField("w");
            fItemInfo.setAccessible(true);

            for (e.l sub : reg.a.values()) {
                if (sub == null || sub.b == null) continue;
                if (sub.a != null && sub.a.startsWith(PedModScanner.DYNAMIC_PACK_PREFIX)) continue;
                String[] orig = ORIG_TEXTS.get(sub);
                if (orig == null) {
                    orig = new String[]{sub.b};
                    ORIG_TEXTS.put(sub, orig);
                }
                fSubTitle.set(sub, D4TLocale.tr(orig[0]));
            }
            for (e.d item : reg.b.values()) {
                if (item == null) continue;
                if (item.a != null && (item.a.startsWith(PedModScanner.DYNAMIC_ITEM_PREFIX)
                        || item.a.startsWith(PedCatalog.ITEM_PREFIX)
                        || item.a.startsWith(WeaponCatalog.ITEM_PREFIX))) continue;
                String[] orig = ORIG_TEXTS.get(item);
                if (orig == null) {
                    orig = new String[]{item.b, item.h, item.w, item.c};
                    ORIG_TEXTS.put(item, orig);
                }
                if (orig[0] != null) fItemTitle.set(item, D4TLocale.tr(orig[0]));
                if (orig[1] != null) fItemDesc.set(item, D4TLocale.tr(orig[1]));
                if (orig[2] != null && !orig[2].isEmpty() && item != sGuideOpenRow && item != sGuideNitroRow) {
                    fItemInfo.set(item, D4TLocale.tr(orig[2]));
                }
                if (item == sGuideNitroRow) {
                    fItemInfo.set(item, D4TLocale.tr(NitroSpeedoHud.getNitroGpButtonLabel()));
                }
                if (orig[3] != null && !orig[3].isEmpty()) {
                    fItemPath.set(item, D4TLocale.tr(orig[3]));
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void ensureSubmenu(e.i reg, String id, String title, String parentSubmenuId) {
        if (reg.f(id) == null) {
            reg.a.put(id, new e.l(id, title, parentSubmenuId));
        }
    }

    private static void addSectionHeader(c.v host, String id, String parent, String title) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return;
        e.b b = new e.b(id, parent, title, TYPE_HEADER);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = "";
        b.i = "";
        host.e.h(new e.d(b));
    }

    private static e.d addInfoRow(c.v host, String id, String parent, String title, String value, String desc) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return null;
        e.b b = new e.b(id, parent, title, TYPE_INFO);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc != null ? desc : "";
        b.i = "guide info " + title;
        b.w = value != null ? value : "";
        e.d item = new e.d(b);
        host.e.h(item);
        return item;
    }

    private static void addClipAnim(final c.v host, String id, String parent,
                                    final String title, String desc, String tags,
                                    final String dict, final String clip) {
        addAction(host, id, parent, title, desc, tags, new e.a() {
            @Override
            public void a() {
                AnimAddOnPanel.playAnim(host, dict, clip, D4TLocale.tr(title));
            }
        });
    }

    private static void addSubmenuLink(c.v host, String id, String parent, String targetSub,
                                       String title, String desc, String tags) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return;
        e.b b = new e.b(id, parent, title, TYPE_SUBMENU);
        b.f = targetSub;
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        host.e.h(new e.d(b));
    }

    private static void addSubmenuLinkFront(c.v host, String id, String parent, String targetSub,
                                            String title, String desc, String tags) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return;
        e.b b = new e.b(id, parent, title, TYPE_SUBMENU);
        b.f = targetSub;
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        e.d item = new e.d(b);
        host.e.h(item);
        e.l sub = host.e.f(parent);
        if (sub != null && sub.d != null && sub.d.remove(item)) {
            sub.d.add(0, item);
        }
    }

    private static boolean isOnlineBlocked(c.v host) {
        if (host != null && host.d != null && host.d.h) return true;
        return D4ExtClient.isOnlineSessionFast();
    }

    private static boolean isUiOnlyItem(String id, String parent) {
        if (parent != null && (parent.startsWith("settings") || "about".equals(parent))) return true;
        if (id == null) return false;
        return id.startsWith("ext_set_") || id.startsWith("ext_gp_")
                || id.startsWith("set_") || id.startsWith("about_")
                || "ext_main_exit_game".equals(id);
    }

    private static void toastOnlineBlocked(c.v host) {
        if (host != null) {
            host.w(D4TLocale.tr("Disabled in Online / GWSC session (single-player offline only)"));
        }
    }

    private static e.a guardOnlineAction(final c.v host, String id, String parent, final e.a cb) {
        if (cb == null || isUiOnlyItem(id, parent)) return cb;
        return new e.a() {
            @Override public void a() {
                if (isOnlineBlocked(host)) {
                    toastOnlineBlocked(host);
                    return;
                }
                cb.a();
            }
        };
    }

    private static e.c guardOnlineToggle(final c.v host, String id, String parent, final e.c cb) {
        if (cb == null || isUiOnlyItem(id, parent)) return cb;
        return new e.c() {
            @Override public void b(e.d d) {
                if (isOnlineBlocked(host)) {
                    if (d != null) d.b(!d.r, false);
                    if (host != null && host.o != null) host.o.invalidate();
                    toastOnlineBlocked(host);
                    return;
                }
                cb.b(d);
            }
        };
    }

    private static e.c guardOnlineChange(final c.v host, String id, String parent, final e.c cb) {
        if (cb == null || isUiOnlyItem(id, parent)) return cb;
        return new e.c() {
            @Override public void b(e.d d) {
                if (isOnlineBlocked(host)) {
                    toastOnlineBlocked(host);
                    return;
                }
                cb.b(d);
            }
        };
    }

    private static e.d rebindBaseAction(c.v host, String id, e.a cb) {
        if (host == null || host.e == null || host.e.b == null) return null;
        e.d old = host.e.b.get(id);
        if (old == null) return null;
        e.l sub = host.e.f(old.d);
        if (sub == null || sub.d == null) return null;
        int idx = sub.d.indexOf(old);
        e.b b = new e.b(old.a, old.d, old.b, TYPE_ACTION);
        b.e = old.c != null ? old.c : "";
        b.a(e.j.a);
        b.h = old.h != null ? old.h : "";
        b.i = old.i != null ? old.i : "";
        e.d nw = new e.d(b);
        host.e.b.put(id, nw);
        if (idx >= 0) sub.d.set(idx, nw);
        host.f.c(id, guardOnlineAction(host, id, old.d, cb));
        host.e.c = null;
        return nw;
    }

    private static e.d rebindBaseToggle(c.v host, String id, e.c cb) {
        if (host == null || host.e == null || host.e.b == null) return null;
        e.d old = host.e.b.get(id);
        if (old == null) return null;
        e.l sub = host.e.f(old.d);
        if (sub == null || sub.d == null) return null;
        int idx = sub.d.indexOf(old);
        e.b b = new e.b(old.a, old.d, old.b, TYPE_TOGGLE);
        b.e = old.c != null ? old.c : "";
        b.a(e.j.a);
        b.h = old.h != null ? old.h : "";
        b.i = old.i != null ? old.i : "";
        b.r = old.r;
        e.d nw = new e.d(b);
        host.e.b.put(id, nw);
        if (idx >= 0) sub.d.set(idx, nw);
        host.f.d(id, guardOnlineToggle(host, id, old.d, cb));
        host.e.c = null;
        return nw;
    }

    private static e.d rebindBaseOption(c.v host, String id, e.c cb) {
        if (host == null || host.e == null || host.e.b == null) return null;
        e.d old = host.e.b.get(id);
        if (old == null || old.q == null || old.q.isEmpty()) return null;
        e.l sub = host.e.f(old.d);
        if (sub == null || sub.d == null) return null;
        int idx = sub.d.indexOf(old);
        e.b b = new e.b(old.a, old.d, old.b, TYPE_OPTION);
        b.e = old.c != null ? old.c : "";
        b.a(e.j.a);
        b.h = old.h != null ? old.h : "";
        b.i = old.i != null ? old.i : "";
        String[] opts = old.q.toArray(new String[old.q.size()]);
        b.b(old.t, opts);
        e.d nw = new e.d(b);
        host.e.b.put(id, nw);
        if (idx >= 0) sub.d.set(idx, nw);
        host.f.d(id, guardOnlineChange(host, id, old.d, cb));
        host.e.c = null;
        return nw;
    }

    private static e.d rebindBaseText(c.v host, String id, e.c cb) {
        if (host == null || host.e == null || host.e.b == null) return null;
        e.d old = host.e.b.get(id);
        if (old == null) return null;
        e.l sub = host.e.f(old.d);
        if (sub == null || sub.d == null) return null;
        int idx = sub.d.indexOf(old);
        e.b b = new e.b(old.a, old.d, old.b, TYPE_TEXT);
        b.e = old.c != null ? old.c : "";
        b.a(e.j.a);
        b.h = old.h != null ? old.h : "";
        b.i = old.i != null ? old.i : "";
        b.u = "";
        e.d nw = new e.d(b);
        host.e.b.put(id, nw);
        if (idx >= 0) sub.d.set(idx, nw);
        host.f.d(id, guardOnlineChange(host, id, old.d, cb));
        host.e.c = null;
        return nw;
    }

    private static e.d rebindBaseSlider(c.v host, String id, e.c cb) {
        if (host == null || host.e == null || host.e.b == null) return null;
        e.d old = host.e.b.get(id);
        if (old == null) return null;
        e.l sub = host.e.f(old.d);
        if (sub == null || sub.d == null) return null;
        int idx = sub.d.indexOf(old);
        e.b b = new e.b(old.a, old.d, old.b, TYPE_SLIDER);
        b.e = old.c != null ? old.c : "";
        b.a(e.j.a);
        b.h = old.h != null ? old.h : "";
        b.i = old.i != null ? old.i : "";
        b.p = old.p != null ? old.p : "";
        b.c(old.l, old.m, old.n, old.o, old.s);
        e.d nw = new e.d(b);
        host.e.b.put(id, nw);
        if (idx >= 0) sub.d.set(idx, nw);
        host.f.d(id, guardOnlineChange(host, id, old.d, cb));
        host.e.c = null;
        return nw;
    }

    public static void onMenuOpening(c.v host) {
        if (host == null || host.a == null) return;
        syncTopDown(host);
        int previousLanguage = D4TLocale.languageIndex();
        D4TLocale.syncFromDisk(host.a);
        if (previousLanguage != D4TLocale.languageIndex()) {
            applyLanguageLive(host);
        }
        if (GameVersionDetector.checkStateFileChanged(host.a)) {
            onDataVersionChanged(host);
        }
        if ("player_wardrobe".equals(host.h)
                || (host.j != null && host.j.contains("player_wardrobe"))) {
            syncWardrobeSelectors(host, false, 8);
        }
        triggerVehicleCatalogLiveFilter(host);
    }

    public static void onDataVersionChanged(c.v host) {
        resetWardrobe();
        if (host == null || host.a == null) return;
        boolean is173 = GameVersionDetector.is173(host.a);
        DualVehicleCatalog.syncVersion(is173);
        PedCatalog.rebuildForDataVersion(host);
        WeaponCatalog.rebuildForDataVersion(host);
        if (D4TLocale.isLocalized()) {
            localizeAllMenus(host.e);
        }
        refreshAboutDataRow(host);
        triggerVehicleCatalogLiveFilter(host);
        if (host.m != null) host.m.invalidate();
        if (host.o != null) host.o.invalidate();
    }

    public static void refreshAboutDataRow(c.v host) {
        if (host == null || host.e == null || host.e.b == null) return;
        e.d prod = host.e.b.get("about_product");
        if (prod != null) {
            try {
                Field fw = e.d.class.getDeclaredField("w");
                fw.setAccessible(true);
                fw.set(prod, GameVersionDetector.getStatusBadgeText(host.a));
            } catch (Throwable ignored) {}
        }
    }

    static void applyPlayerModelChecked(final c.v host, final String modelName) {
        if (host == null || modelName == null || modelName.isEmpty()) return;
        if (isOnlineBlocked(host)) {
            toastOnlineBlocked(host);
            return;
        }
        D4ExtClient.execAsync("ext_player_set_model:" + modelName, true, new D4ExtClient.ReplyCallback() {
            @Override public void onReply(String res) {
                if (res == null) return;
                if (res.startsWith("-3|")) {
                    toastOnlineBlocked(host);
                } else if ("INVALID_MODEL".equals(res)) {
                    host.w(D4TLocale.tr("Model not available on") + " " + GameVersionDetector.getShortDataLabel(host.a) + ": " + modelName);
                } else if ("BUSY".equals(res)) {
                    host.w("Vehicle spawn busy");
                } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                } else {
                    host.w(D4TLocale.tr("Model") + ": " + modelName);
                    scheduleWardrobeSync(host);
                }
            }
        });
    }

    public static void scheduleWardrobeSync(final c.v host) {
        if (host == null) return;
        try {
            Handler h = sMainHandler;
            if (h == null) {
                h = new Handler(Looper.getMainLooper());
                sMainHandler = h;
            }
            cancelRefresh();
            pendingRefresh = () -> syncWardrobeSelectors(host, false, 12);
            h.postDelayed(pendingRefresh, 300L);
        } catch (Throwable ignored) {}
    }

    private static void addAction(c.v host, String id, String parent,
                                  String title, String desc, String tags, e.a cb) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return;
        e.b b = new e.b(id, parent, title, TYPE_ACTION);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        host.e.h(new e.d(b));
        host.f.c(id, guardOnlineAction(host, id, parent, cb));
    }

    private static e.d addToggle(c.v host, String id, String parent,
                                 String title, String desc, String tags, e.c cb) {
        return addToggle(host, id, parent, title, desc, tags, false, cb);
    }

    private static e.d addToggle(c.v host, String id, String parent,
                                 String title, String desc, String tags, boolean initVal, e.c cb) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return null;
        e.b b = new e.b(id, parent, title, TYPE_TOGGLE);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        b.r = initVal;
        e.d item = new e.d(b);
        host.e.h(item);
        host.f.d(id, guardOnlineToggle(host, id, parent, cb));
        return item;
    }

    private static void addWardrobeSelector(c.v host, int slotIdx, String id, String parent,
                                            String title, String desc, String tags,
                                            int nativeSlot, int mode) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return;
        WardrobeIndexList list = new WardrobeIndexList(1);
        e.b b = new e.b(id, parent, title, TYPE_OPTION);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        b.q = list;
        b.t = 0;
        e.d item = new e.d(b);
        sWardItems[slotIdx] = item;
        sWardLists[slotIdx] = list;
        sWardLastIdx[slotIdx] = 0;
        host.e.h(item);
        host.f.d(id, new WardrobeSlotChange(host, slotIdx, nativeSlot, mode));
    }

    private static void syncWardrobeSelectors(final c.v host, final boolean showToast) {
        syncWardrobeSelectors(host, showToast, showToast ? 8 : 6);
    }

    private static void syncWardrobeSelectors(final c.v host, final boolean showToast, final int retriesLeft) {
        if (host == null) return;
        if (isOnlineBlocked(host)) {
            if (showToast) toastOnlineBlocked(host);
            return;
        }
        cancelRefresh();
        final int generation = wardrobeGeneration;
        final int serial = selectionSerial;
        D4ExtClient.sendLatest(sWardItems, "ext_wardrobe_info", new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(String res) {
                if (generation != wardrobeGeneration) return;
                if (res != null && res.startsWith("-3|")) {
                    if (showToast) toastOnlineBlocked(host);
                    return;
                }
                if ("BUSY".equals(res)) {
                    if (retriesLeft > 0) {
                        try {
                            Handler h = sMainHandler;
                            if (h == null) {
                                h = new Handler(Looper.getMainLooper());
                                sMainHandler = h;
                            }
                            pendingRefresh = () -> syncWardrobeSelectors(host, showToast, retriesLeft - 1);
                            h.postDelayed(pendingRefresh, 350L);
                        } catch (Throwable ignored) {}
                    } else if (showToast) {
                        host.w(D4TLocale.tr("Model still loading, try Refresh again"));
                    }
                    return;
                }
                if (res == null || res.isEmpty() || "NO_PED".equals(res)
                        || "TIMEOUT".equals(res) || res.startsWith("ERR:")) {
                    if (showToast) {
                        host.w(D4TLocale.tr("Waiting for Story Mode"));
                    }
                    return;
                }
                int slot = 0;
                int start = 0;
                int len = res.length();
                int activeSlots = 0;
                boolean changed = false;
                while (start <= len && slot < WARD_SLOT_COUNT) {
                    int comma = res.indexOf(',', start);
                    int end = (comma < 0) ? len : comma;
                    int colon = res.indexOf(':', start);
                    if (colon > start && colon < end) {
                        try {
                            int cur = Integer.parseInt(res.substring(start, colon));
                            int cnt = Integer.parseInt(res.substring(colon + 1, end));
                            if (cnt > 1) activeSlots++;
                            WardrobeIndexList list = sWardLists[slot];
                            e.d item = sWardItems[slot];
                            if (list != null && item != null && requested[slot] <= serial) {
                                int prevSize = list.size();
                                list.setCount(cnt);
                                int maxIdx = Math.max(0, list.size() - 1);
                                int clamped = cur < 0 ? 0 : (cur > maxIdx ? maxIdx : cur);
                                if (prevSize != list.size() || item.t != clamped) {
                                    changed = true;
                                }
                                item.t = clamped;
                                sWardLastIdx[slot] = clamped;
                            }
                        } catch (Throwable ignored) {}
                    }
                    slot++;
                    if (comma < 0) break;
                    start = comma + 1;
                }
                if ((changed || showToast) && host.o != null) {
                    host.o.invalidate();
                }
                if (showToast) {
                    host.w(D4TLocale.tr("Wardrobe data refreshed") + " (" + activeSlots + ")");
                }
            }
        });
    }

    private static e.d addOption(c.v host, String id, String parent,
                                  String title, String desc, String tags, String[] opts, e.c cb) {
        return addOption(host, id, parent, title, desc, tags, opts, 0, cb);
    }

    private static e.d addOption(c.v host, String id, String parent,
                                  String title, String desc, String tags, String[] opts, int defIdx, e.c cb) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return null;
        e.b b = new e.b(id, parent, title, TYPE_OPTION);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        b.b(defIdx, opts);
        e.d item = new e.d(b);
        host.e.h(item);
        host.f.d(id, guardOnlineChange(host, id, parent, cb));
        return item;
    }

    private static e.d addSlider(c.v host, String id, String parent,
                                  String title, String desc, String tags,
                                  double min, double max, double step, int dec, double defVal, String suffix, e.c cb) {
        if (host.e.f(parent) == null || host.e.b.containsKey(id)) return null;
        e.b b = new e.b(id, parent, title, TYPE_SLIDER);
        b.e = parent + " > " + title;
        b.a(e.j.a);
        b.h = desc;
        b.i = tags;
        b.p = suffix;
        b.c(min, max, step, dec, defVal);
        e.d item = new e.d(b);
        host.e.h(item);
        host.f.d(id, guardOnlineChange(host, id, parent, cb));
        return item;
    }
}
