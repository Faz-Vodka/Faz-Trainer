package com.d4trainer.plus;

import android.content.Context;
import java.util.HashSet;
import java.util.Locale;
import java.util.Set;

/**
 * Complete, organized GTA V built-in weapon catalog for individual weapon selection:
 *   - Build 1.61.1 (b2699): 103 built-in GTA V & GTA Online weapons across 10 categories
 *   - Build 1.73.0 (b3889): 110 built-in GTA V & GTA Online weapons (+7 newer Legacy DLC weapons)
 *
 * Zero-lag architecture:
 *   - Registers only 10 category links at startup (< 0.1 ms, 0 disk I/O).
 *   - Lazily populates each category on first open (< 0.3 ms) using lightweight click listeners.
 *   - Also supplies an authoritative O(1) stock-weapon filter for WeaponAddOnScanner.
 */
public final class WeaponCatalog {
    public static final String SELECTOR_SUBMENU_ID = "wpn_selector";
    public static final String CAT_PREFIX  = "wpn_cat_";
    public static final String LINK_PREFIX = "ext_wpncat_";
    public static final String ITEM_PREFIX = "ext_wc_";

    private static final int TYPE_SUBMENU = 1;
    private static final int TYPE_ACTION  = 3;

    private static final class CatDef {
        final String key;
        final String subId;
        final String linkId;
        final String title;
        final String desc;
        final String tags;
        final String[] baseEntries;    // "Display Name|WEAPON_CODE"
        final String[] extra173Entries;

        CatDef(String key, String title, String desc, String tags,
               String[] baseEntries, String[] extra173Entries) {
            this.key = key;
            this.subId = CAT_PREFIX + key;
            this.linkId = LINK_PREFIX + key;
            this.title = title;
            this.desc = desc;
            this.tags = tags;
            this.baseEntries = baseEntries;
            this.extra173Entries = extra173Entries;
        }

        int count(boolean v173) {
            return baseEntries.length + (v173 ? extra173Entries.length : 0);
        }
    }

    private static final class WeaponClick implements e.a {
        private final c.v host;
        private final String weaponCode;
        private final String displayName;

        WeaponClick(c.v host, String weaponCode, String displayName) {
            this.host = host;
            this.weaponCode = weaponCode;
            this.displayName = displayName;
        }

        @Override
        public void a() {
            giveWeaponChecked(host, weaponCode, displayName);
        }
    }

    private static final String[] EMPTY = new String[0];

    private static final CatDef[] CATEGORIES = new CatDef[] {
        new CatDef("melee", "Melee Weapons", "Knives, bats, axes, knuckles & close-combat weapons.", "melee knife bat axe crowbar hammer machete",
            new String[] {
                "Knife|WEAPON_KNIFE",
                "Nightstick|WEAPON_NIGHTSTICK",
                "Hammer|WEAPON_HAMMER",
                "Baseball Bat|WEAPON_BAT",
                "Crowbar|WEAPON_CROWBAR",
                "Golf Club|WEAPON_GOLFCLUB",
                "Broken Bottle|WEAPON_BOTTLE",
                "Antique Cavalry Dagger|WEAPON_DAGGER",
                "Hatchet|WEAPON_HATCHET",
                "Brass Knuckles|WEAPON_KNUCKLE",
                "Machete|WEAPON_MACHETE",
                "Flashlight|WEAPON_FLASHLIGHT",
                "Switchblade|WEAPON_SWITCHBLADE",
                "Pool Cue|WEAPON_POOLCUE",
                "Pipe Wrench|WEAPON_WRENCH",
                "Battle Axe|WEAPON_BATTLEAXE",
                "Stone Hatchet|WEAPON_STONE_HATCHET",
                "Fists (Unarmed)|WEAPON_UNARMED"
            },
            new String[] {
                "Candy Cane|WEAPON_CANDYCANE",
                "The Shocker|WEAPON_STUNROD"
            }
        ),
        new CatDef("handguns", "Handguns", "Pistols, revolvers, stun gun & sidearms.", "pistol handgun revolver deagle stungun atomizer",
            new String[] {
                "Pistol|WEAPON_PISTOL",
                "Pistol Mk II|WEAPON_PISTOL_MK2",
                "Combat Pistol|WEAPON_COMBATPISTOL",
                "AP Pistol|WEAPON_APPISTOL",
                "Stun Gun|WEAPON_STUNGUN",
                "Stun Gun (MP)|WEAPON_STUNGUN_MP",
                "Pistol .50|WEAPON_PISTOL50",
                "SNS Pistol|WEAPON_SNSPISTOL",
                "SNS Pistol Mk II|WEAPON_SNSPISTOL_MK2",
                "Heavy Pistol|WEAPON_HEAVYPISTOL",
                "Vintage Pistol|WEAPON_VINTAGEPISTOL",
                "Flare Gun|WEAPON_FLAREGUN",
                "Marksman Pistol|WEAPON_MARKSMANPISTOL",
                "Heavy Revolver|WEAPON_REVOLVER",
                "Heavy Revolver Mk II|WEAPON_REVOLVER_MK2",
                "Double-Action Revolver|WEAPON_DOUBLEACTION",
                "Up-n-Atomizer|WEAPON_RAYPISTOL",
                "Ceramic Pistol|WEAPON_CERAMICPISTOL",
                "Navy Revolver|WEAPON_NAVYREVOLVER",
                "Perico Pistol|WEAPON_GADGETPISTOL"
            },
            new String[] {
                "WM 29 Pistol|WEAPON_PISTOLXM3"
            }
        ),
        new CatDef("smg", "Submachine Guns", "Micro SMG, SMG Mk II, Combat PDW & machine pistols.", "smg submachine pdw micro uzi mp5",
            new String[] {
                "Micro SMG|WEAPON_MICROSMG",
                "SMG|WEAPON_SMG",
                "SMG Mk II|WEAPON_SMG_MK2",
                "Assault SMG|WEAPON_ASSAULTSMG",
                "Combat PDW|WEAPON_COMBATPDW",
                "Machine Pistol|WEAPON_MACHINEPISTOL",
                "Mini SMG|WEAPON_MINISMG",
                "Unholy Hellbringer|WEAPON_RAYCARBINE"
            },
            new String[] {
                "Tactical SMG|WEAPON_TECPISTOL"
            }
        ),
        new CatDef("shotguns", "Shotguns", "Pump, sawed-off, assault, bullpup & combat shotguns.", "shotgun pump sawedoff musket combat",
            new String[] {
                "Pump Shotgun|WEAPON_PUMPSHOTGUN",
                "Pump Shotgun Mk II|WEAPON_PUMPSHOTGUN_MK2",
                "Sawed-Off Shotgun|WEAPON_SAWNOFFSHOTGUN",
                "Assault Shotgun|WEAPON_ASSAULTSHOTGUN",
                "Bullpup Shotgun|WEAPON_BULLPUPSHOTGUN",
                "Musket|WEAPON_MUSKET",
                "Heavy Shotgun|WEAPON_HEAVYSHOTGUN",
                "Double Barrel Shotgun|WEAPON_DBSHOTGUN",
                "Sweeper Shotgun|WEAPON_AUTOSHOTGUN",
                "Combat Shotgun|WEAPON_COMBATSHOTGUN"
            },
            EMPTY
        ),
        new CatDef("rifles", "Assault Rifles", "AK, Carbine, Special Carbine, Bullpup & Service rifles.", "rifle assault carbine ak m4 bullpup military",
            new String[] {
                "Assault Rifle|WEAPON_ASSAULTRIFLE",
                "Assault Rifle Mk II|WEAPON_ASSAULTRIFLE_MK2",
                "Carbine Rifle|WEAPON_CARBINERIFLE",
                "Carbine Rifle Mk II|WEAPON_CARBINERIFLE_MK2",
                "Advanced Rifle|WEAPON_ADVANCEDRIFLE",
                "Special Carbine|WEAPON_SPECIALCARBINE",
                "Special Carbine Mk II|WEAPON_SPECIALCARBINE_MK2",
                "Bullpup Rifle|WEAPON_BULLPUPRIFLE",
                "Bullpup Rifle Mk II|WEAPON_BULLPUPRIFLE_MK2",
                "Compact Rifle|WEAPON_COMPACTRIFLE",
                "Military Rifle|WEAPON_MILITARYRIFLE",
                "Heavy Rifle|WEAPON_HEAVYRIFLE",
                "Service Carbine|WEAPON_TACTICALRIFLE"
            },
            new String[] {
                "Battle Rifle|WEAPON_BATTLERIFLE"
            }
        ),
        new CatDef("lmg", "Light Machine Guns", "MG, Combat MG, Combat MG Mk II & Gusenberg Sweeper.", "lmg mg machinegun gusenberg tommy",
            new String[] {
                "MG|WEAPON_MG",
                "Combat MG|WEAPON_COMBATMG",
                "Combat MG Mk II|WEAPON_COMBATMG_MK2",
                "Gusenberg Sweeper|WEAPON_GUSENBERG"
            },
            EMPTY
        ),
        new CatDef("snipers", "Sniper Rifles", "Sniper, Heavy Sniper Mk II, Marksman & Precision rifles.", "sniper marksman precision rifle scope",
            new String[] {
                "Sniper Rifle|WEAPON_SNIPERRIFLE",
                "Heavy Sniper|WEAPON_HEAVYSNIPER",
                "Heavy Sniper Mk II|WEAPON_HEAVYSNIPER_MK2",
                "Marksman Rifle|WEAPON_MARKSMANRIFLE",
                "Marksman Rifle Mk II|WEAPON_MARKSMANRIFLE_MK2",
                "Precision Rifle|WEAPON_PRECISIONRIFLE"
            },
            EMPTY
        ),
        new CatDef("heavy", "Heavy Weapons", "RPG, Minigun, Railgun, Grenade & Homing launchers.", "heavy rpg minigun railgun launcher firework emp",
            new String[] {
                "RPG|WEAPON_RPG",
                "Grenade Launcher|WEAPON_GRENADELAUNCHER",
                "Minigun|WEAPON_MINIGUN",
                "Firework Launcher|WEAPON_FIREWORK",
                "Railgun|WEAPON_RAILGUN",
                "Homing Launcher|WEAPON_HOMINGLAUNCHER",
                "Compact Grenade Launcher|WEAPON_COMPACTLAUNCHER",
                "Widowmaker|WEAPON_RAYMINIGUN",
                "Compact EMP Launcher|WEAPON_EMPLAUNCHER"
            },
            new String[] {
                "Railgun XM3|WEAPON_RAILGUNXM3",
                "Snowball Launcher|WEAPON_SNOWLAUNCHER"
            }
        ),
        new CatDef("throwables", "Throwables", "Grenades, C4 Sticky Bombs, Molotovs, Mines & Flares.", "throwable grenade sticky bomb c4 molotov mine flare",
            new String[] {
                "Grenade|WEAPON_GRENADE",
                "BZ Gas|WEAPON_BZGAS",
                "Molotov Cocktail|WEAPON_MOLOTOV",
                "Sticky Bomb|WEAPON_STICKYBOMB",
                "Proximity Mine|WEAPON_PROXMINE",
                "Snowball|WEAPON_SNOWBALL",
                "Pipe Bomb|WEAPON_PIPEBOMB",
                "Baseball|WEAPON_BALL",
                "Tear Gas|WEAPON_SMOKEGRENADE",
                "Flare|WEAPON_FLARE"
            },
            EMPTY
        ),
        new CatDef("misc", "Miscellaneous", "Jerry Cans, Fire Extinguisher & Parachute.", "misc jerry can fire extinguisher parachute",
            new String[] {
                "Jerry Can|WEAPON_PETROLCAN",
                "Hazardous Jerry Can|WEAPON_HAZARDCAN",
                "Fertilizer Can|WEAPON_FERTILIZERCAN",
                "Fire Extinguisher|WEAPON_FIREEXTINGUISHER",
                "Parachute|GADGET_PARACHUTE"
            },
            EMPTY
        )
    };

    private WeaponCatalog() {}

    /**
     * Authoritative O(1) check whether a weapon code belongs to built-in GTA V / engine internal
     * weapons (so WeaponAddOnScanner only surfaces genuine custom Add-On weapons).
     */
    public static boolean isStockWeaponCode(String code) {
        if (code == null || code.isEmpty()) return true;
        String up = code.trim().toUpperCase(Locale.ROOT);
        if (up.isEmpty()) return true;
        if (up.startsWith("VEHICLE_WEAPON_")
                || up.startsWith("AMMO_")
                || up.startsWith("COMPONENT_")
                || up.startsWith("GROUP_")
                || up.startsWith("LOADOUT_")
                || up.startsWith("PICKUP_")
                || up.startsWith("EFFECT_")) {
            return true;
        }
        Set<String> set = getStockCodeSet();
        if (set.contains(up)) return true;
        if (!up.startsWith("WEAPON_") && !up.startsWith("GADGET_")) {
            if (set.contains("WEAPON_" + up) || set.contains("GADGET_" + up)) return true;
        }
        return false;
    }

    private static volatile Set<String> sStockCodes161 = null;
    private static volatile Set<String> sStockCodes173 = null;

    private static Set<String> getStockCodeSet() {
        boolean v173 = GameVersionDetector.is173Cached();
        Set<String> cached = v173 ? sStockCodes173 : sStockCodes161;
        if (cached != null) return cached;
        HashSet<String> set = new HashSet<>(256);
        for (CatDef cat : CATEGORIES) {
            addCodesToSet(set, cat.baseEntries);
            if (v173) {
                addCodesToSet(set, cat.extra173Entries);
            }
        }
        // Additional built-in / cut / Gen9-exclusive / internal GTA V weapon hashes (non-addon)
        String[] extraBuiltins = {
            "WEAPON_STRICKLER",
            "WEAPON_TRANQUILIZER", "WEAPON_DIGISCANNER", "WEAPON_METALDETECTOR",
            "WEAPON_HACKINGDEVICE", "WEAPON_ACIDPACKAGE",
            "WEAPON_BRIEFCASE", "WEAPON_BRIEFCASE_02", "WEAPON_BRIEFCASE_03",
            "WEAPON_GARBAGEBAG", "WEAPON_HANDCUFFS", "WEAPON_NIGHTVISION", "GADGET_NIGHTVISION",
            "WEAPON_COUGAR", "WEAPON_ANIMAL", "WEAPON_BARBED_WIRE", "WEAPON_BLEEDING",
            "WEAPON_DROWNING", "WEAPON_DROWNING_IN_VEHICLE", "WEAPON_ELECTRIC_FENCE",
            "WEAPON_EXHAUSTION", "WEAPON_EXPLOSION", "WEAPON_FALL", "WEAPON_FIRE",
            "WEAPON_HELI_CRASH", "WEAPON_HIT_BY_WATER_CANNON", "WEAPON_PASSENGER_ROCKET",
            "WEAPON_RAMMED_BY_CAR", "WEAPON_RUN_OVER_BY_CAR", "WEAPON_AIRSTRIKE_ROCKET",
            "WEAPON_AIR_DEFENCE_GUN", "WEAPON_BIRD_CRAP", "WEAPON_STINGER",
            "WEAPON_FIREWORK_ROCKET", "WEAPON_ASSAULTSNIPER", "WEAPON_ASSAULTMG",
            "WEAPON_PROGRAMMABLEAR", "WEAPON_RUBBERGUN", "WEAPON_LOUDHAILER",
            "WEAPON_HARPOON", "WEAPON_REMOTESNIPER", "WEAPON_GRENADELAUNCHER_SMOKE"
        };
        for (String b : extraBuiltins) set.add(b);
        if (v173) sStockCodes173 = set;
        else sStockCodes161 = set;
        return set;
    }

    private static void addCodesToSet(Set<String> set, String[] entries) {
        if (entries == null) return;
        for (String e : entries) {
            int bar = e.indexOf('|');
            if (bar > 0 && bar + 1 < e.length()) {
                set.add(e.substring(bar + 1).toUpperCase(Locale.ROOT));
            }
        }
    }

    /**
     * Gives a single weapon (built-in or Add-On) to the active player ped with full ammo
     * and equips it immediately, showing clear localized toast feedback.
     */
    public static void giveWeaponChecked(final c.v host, final String weaponCode, final String displayName) {
        if (host == null || weaponCode == null) return;
        final String cleanCode = weaponCode.trim();
        if (cleanCode.isEmpty()) return;
        final String label = (displayName != null && !displayName.trim().isEmpty())
                ? displayName.trim() : cleanCode;

        D4ExtClient.execAsync("ext_wp_give:" + cleanCode, true, new D4ExtClient.ReplyCallback() {
            @Override
            public void onReply(String res) {
                if (res == null || "CANCELLED".equals(res)) return;
                if ("INVALID_WEAPON".equals(res)) {
                    host.w(D4TLocale.pick("Model not available on", "Model tidak tersedia di")
                            + " " + GameVersionDetector.getShortDataLabel(host.a) + ": " + cleanCode);
                } else if ("NO_HUMAN_PED".equals(res)) {
                    host.w(D4TLocale.tr("Switch to a human character first"));
                } else if ("NO_PED".equals(res) || "TIMEOUT".equals(res) || res.startsWith("ERR:") || res.startsWith("-")) {
                    host.w(D4TLocale.tr("Waiting for Story Mode"));
                } else {
                    host.w(D4TLocale.tr("Weapon given") + ": " + label);
                }
            }
        });
    }

    /**
     * Registers the "Select Weapon" submenu, "Give by Weapon Code" text input,
     * "My Add-On Weapons" link, and 10 organized built-in GTA V weapon categories.
     */
    public static void registerMenus(final c.v host) {
        if (host == null || host.e == null || host.f == null) return;
        if (host.e.f("weapon_ops") == null) return;
        e.i reg = host.e;

        // 1. Register Select Weapon container submenu under weapon_ops
        if (reg.f(SELECTOR_SUBMENU_ID) == null) {
            reg.a.put(SELECTOR_SUBMENU_ID, new e.l(SELECTOR_SUBMENU_ID, "Select Weapon", "weapon_ops"));
        }

        // 2. Register My Add-On Weapons & Manage Weapon List submenus (same system as AddOnCarPanel)
        if (reg.f(WeaponAddOnPanel.SUBMENU_ADDONS) == null) {
            reg.a.put(WeaponAddOnPanel.SUBMENU_ADDONS,
                    new e.l(WeaponAddOnPanel.SUBMENU_ADDONS, "My Add-On Weapons", "weapon_ops"));
        }
        if (reg.f(WeaponAddOnPanel.SUBMENU_MANAGE) == null) {
            reg.a.put(WeaponAddOnPanel.SUBMENU_MANAGE,
                    new e.l(WeaponAddOnPanel.SUBMENU_MANAGE, "Manage Weapon List", WeaponAddOnPanel.SUBMENU_ADDONS));
        }

        // 3. Add top-level links in weapon_ops (Select Weapon + My Add-On Weapons)
        if (!reg.b.containsKey("ext_wpn_selector_link")) {
            e.b b = new e.b("ext_wpn_selector_link", "weapon_ops", "Select Weapon", TYPE_SUBMENU);
            b.f = SELECTOR_SUBMENU_ID;
            b.e = "Main > Weapon Options > Select Weapon";
            b.a(e.j.a);
            b.h = "Choose individual built-in GTA V weapons organized by category.";
            b.i = "select weapon give individual gun pistol rifle shotgun sniper melee";
            reg.h(new e.d(b));
        }
        if (!reg.b.containsKey("ext_wpn_addons_direct")) {
            e.b b = new e.b("ext_wpn_addons_direct", "weapon_ops", "My Add-On Weapons", TYPE_SUBMENU);
            b.f = WeaponAddOnPanel.SUBMENU_ADDONS;
            b.e = "Main > Weapon Options > My Add-On Weapons";
            b.a(e.j.a);
            b.h = "Auto-detected and saved custom add-on weapons.";
            b.i = "add on addon custom mod weapons dlc rpf";
            reg.h(new e.d(b));
        }

        // 4. Inside Select Weapon: Give by Weapon Code + 10 organized built-in GTA V categories (no duplicate My Add-On Weapons!)
        if (!reg.b.containsKey("ext_wpn_code_input")) {
            e.b b = new e.b("ext_wpn_code_input", SELECTOR_SUBMENU_ID, "Give by Weapon Code", 7);
            b.e = "Main > Weapon Options > Select Weapon > Give by Weapon Code";
            b.a(e.j.a);
            b.h = "Enter any built-in or add-on weapon code (e.g. WEAPON_CARBINERIFLE or m4a1).";
            b.i = "give weapon code name input custom addon";
            b.u = "";
            reg.h(new e.d(b));
            host.f.d("ext_wpn_code_input", new e.c() {
                @Override public void b(e.d d) {
                    String typed = (d != null && d.u != null) ? d.u.trim() : "";
                    if (d != null) d.u = "";
                    if (!typed.isEmpty()) {
                        giveWeaponChecked(host, typed, WeaponAddOnScanner.formatDisplayName(typed));
                    }
                }
            });
        }

        boolean v173 = PedCatalog.isV173(host.a);
        for (CatDef cat : CATEGORIES) {
            int cnt = cat.count(v173);
            String titleWithCount = cat.title + " (" + cnt + ")";
            if (reg.f(cat.subId) == null) {
                reg.a.put(cat.subId, new e.l(cat.subId, titleWithCount, SELECTOR_SUBMENU_ID));
            }
            if (!reg.b.containsKey(cat.linkId)) {
                e.b b = new e.b(cat.linkId, SELECTOR_SUBMENU_ID, titleWithCount, TYPE_SUBMENU);
                b.f = cat.subId;
                b.e = "Main > Weapon Options > Select Weapon > " + cat.title;
                b.a(e.j.a);
                b.h = cat.desc;
                b.i = "weapon gun " + cat.tags;
                reg.h(new e.d(b));
            }
        }
        reg.c = null;
    }

    /**
     * Rebuilds WeaponCatalog category counts and clears lazily-populated submenus on data version change.
     * Note: e.l.b and e.d.d are final in host classes, so we replace entries cleanly in-place.
     */
    public static void rebuildForDataVersion(c.v host) {
        if (host == null || host.e == null) return;
        e.i reg = host.e;
        e.l parent = reg.f(SELECTOR_SUBMENU_ID);
        boolean v173 = PedCatalog.isV173(host.a);
        for (CatDef cat : CATEGORIES) {
            int cnt = cat.count(v173);
            String titleWithCount = cat.title + " (" + cnt + ")";
            e.l oldSub = reg.f(cat.subId);
            if (oldSub != null && oldSub.d != null) {
                for (e.d it : oldSub.d) {
                    if (it != null && it.a != null) reg.b.remove(it.a);
                }
                oldSub.d.clear();
            }
            reg.a.put(cat.subId, new e.l(cat.subId, titleWithCount, SELECTOR_SUBMENU_ID));

            e.b b = new e.b(cat.linkId, SELECTOR_SUBMENU_ID, titleWithCount, TYPE_SUBMENU);
            b.f = cat.subId;
            b.e = "Main > Weapon Options > Select Weapon > " + cat.title;
            b.a(e.j.a);
            b.h = cat.desc;
            b.i = "weapon gun " + cat.tags;
            e.d newLink = new e.d(b);
            reg.b.put(cat.linkId, newLink);
            if (parent != null && parent.d != null) {
                boolean replaced = false;
                for (int i = 0; i < parent.d.size(); i++) {
                    e.d cur = parent.d.get(i);
                    if (cur != null && cat.linkId.equals(cur.a)) {
                        parent.d.set(i, newLink);
                        replaced = true;
                        break;
                    }
                }
                if (!replaced) {
                    parent.d.add(newLink);
                }
            }
        }
        reg.c = null;
    }

    /**
     * O(1) lazy population triggered right before a weapon category submenu renders.
     */
    public static void onSubmenuOpening(c.v host, String submenuId) {
        if (host == null || host.e == null || host.f == null) return;
        if (submenuId == null || !submenuId.startsWith(CAT_PREFIX)) return;

        e.l sub = host.e.f(submenuId);
        if (sub == null || (sub.d != null && !sub.d.isEmpty())) return;

        CatDef cat = findCategory(submenuId);
        if (cat == null) return;

        boolean v173 = PedCatalog.isV173(host.a);
        int idx = populateEntries(host, cat, cat.baseEntries, 0);
        if (v173 && cat.extra173Entries.length > 0) {
            populateEntries(host, cat, cat.extra173Entries, idx);
        }
        host.e.c = null;
    }

    private static int populateEntries(c.v host, CatDef cat, String[] entries, int idx) {
        if (entries == null || entries.length == 0) return idx;
        e.i reg = host.e;
        String pathPrefix = "Select Weapon > " + cat.title + " > ";
        for (String entry : entries) {
            int bar = entry.indexOf('|');
            if (bar <= 0 || bar + 1 >= entry.length()) continue;
            String label = entry.substring(0, bar);
            String code = entry.substring(bar + 1);
            String itemId = ITEM_PREFIX + cat.key + "_" + idx;
            idx++;
            if (!reg.b.containsKey(itemId)) {
                e.b b = new e.b(itemId, cat.subId, label, TYPE_ACTION);
                b.e = pathPrefix + label;
                b.a(e.j.a);
                b.h = code;
                b.i = "weapon gun " + label.toLowerCase(Locale.ROOT) + " " + code.toLowerCase(Locale.ROOT);
                reg.h(new e.d(b));
                host.f.c(itemId, new WeaponClick(host, code, label));
            }
        }
        return idx;
    }

    private static CatDef findCategory(String subId) {
        for (CatDef cat : CATEGORIES) {
            if (cat.subId.equals(subId)) return cat;
        }
        return null;
    }
}
