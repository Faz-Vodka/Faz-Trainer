package com.d4trainer.plus;

import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.os.SystemClock;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.util.LinkedHashMap;
import java.util.Map;

/**
 * Modular Low Memory Mode configuration & memory-pressure coordinator (Optimization Levers #1-#4).
 *
 * Hard constraints strictly enforced:
 *  1. NEVER reduces Population Density, Population Variety, PedPool, or VehiclePool.
 *  2. NEVER overrides user Resolution (-width/-height), V-Sync (-androidNoVSync), or Target FPS (-androidFpsTarget).
 *  3. Zero blocking I/O on render/main threads during gameplay; onTrimMemory forwards lock-free to native.
 *  4. Decoupled from Launcher UI (LauncherActivity only persists the preference and invokes applyLaunchArgs).
 */
public final class LowMemoryManager {
    public static final int MODE_OFF = 0;
    public static final int MODE_BALANCED = 1;    // Skip mip 0, 82% streaming ceiling, low shadow map, MSAA/reflections off
    public static final int MODE_AGGRESSIVE = 2;  // Skip mip 0-1, 75% streaming ceiling, shadows/postfx off, no HD assets

    public static final String PREF_KEY = "lowMemoryMode";
    public static final String VALUE_OFF = "";
    public static final String VALUE_BALANCED = "on";
    public static final String VALUE_AGGRESSIVE = "aggressive";

    private static final String FILE_NAME = "d4t_low_mem.txt";
    private static final long LOW_RAM_THRESHOLD_BYTES = 0x251c00000L; // 10 GB
    private static final long CACHE_TTL_MS = 1500L;

    private static volatile int sCachedMode = MODE_OFF;
    private static volatile long sLastReadMs = 0L;
    private static volatile long sFileMtime = -1L;
    private static volatile long sFileLen = -1L;

    private LowMemoryManager() {}

    public static int parseMode(String prefValue) {
        if (prefValue == null) return MODE_OFF;
        String v = prefValue.trim();
        if (VALUE_AGGRESSIVE.equalsIgnoreCase(v) || "2".equals(v)) {
            return MODE_AGGRESSIVE;
        }
        if (VALUE_BALANCED.equalsIgnoreCase(v) || "1".equals(v)) {
            return MODE_BALANCED;
        }
        return MODE_OFF;
    }

    public static String[] optionValues() {
        return new String[] { VALUE_OFF, VALUE_BALANCED, VALUE_AGGRESSIVE };
    }

    public static String[] optionLabels(String[] baseOffOn) {
        String offLbl = (baseOffOn != null && baseOffOn.length > 0 && baseOffOn[0] != null) ? baseOffOn[0] : "OFF";
        return new String[] { offLbl, "BALANCED", "AGGRESSIVE" };
    }

    public static boolean isUnder10GbRam(Context ctx) {
        if (ctx == null) return false;
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) return false;
            ActivityManager.MemoryInfo mi = new ActivityManager.MemoryInfo();
            am.getMemoryInfo(mi);
            return mi.totalMem > 0L && mi.totalMem < LOW_RAM_THRESHOLD_BYTES;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Reads the persisted Low Memory Mode (0=Off, 1=Balanced, 2=Aggressive) from app files dir.
     * Safe to call across :launcher, :game, and :trainer processes.
     */
    public static int getMode(Context ctx) {
        if (ctx == null) return MODE_OFF;
        long now = SystemClock.uptimeMillis();
        long last = sLastReadMs;
        if (last > 0L && (now - last) < CACHE_TTL_MS) {
            return sCachedMode;
        }
        int mode = MODE_OFF;
        try {
            File f = new File(ctx.getFilesDir(), FILE_NAME);
            long mt = f.lastModified();
            long len = f.length();
            if (mt != 0L) {
                if (mt == sFileMtime && len == sFileLen) {
                    sLastReadMs = now;
                    return sCachedMode;
                }
                try (BufferedReader br = new BufferedReader(new FileReader(f), 256)) {
                    String s = br.readLine();
                    mode = parseMode(s);
                }
            }
            sFileMtime = mt;
            sFileLen = len;
        } catch (Throwable ignored) {}
        sCachedMode = mode;
        sLastReadMs = now;
        return mode;
    }

    public static boolean isEnabled(Context ctx) {
        return getMode(ctx) > MODE_OFF;
    }

    public static void writeModeFile(Context ctx, int mode) {
        int clamped = (mode <= MODE_OFF) ? MODE_OFF : (mode >= MODE_AGGRESSIVE ? MODE_AGGRESSIVE : MODE_BALANCED);
        sCachedMode = clamped;
        sLastReadMs = SystemClock.uptimeMillis();
        if (ctx == null) return;
        try {
            File dir = ctx.getFilesDir();
            if (dir == null) return;
            File f = new File(dir, FILE_NAME);
            try (FileOutputStream fos = new FileOutputStream(f)) {
                fos.write((clamped + "\n").getBytes());
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Applies Low Memory Mode launch arguments cleanly without touching population, display,
     * or explicitly chosen Custom Graphics settings.
     */
    public static void applyLaunchArgs(Context ctx, SharedPreferences prefs, StringBuilder args) {
        applyLaunchArgs(ctx, prefs, args, null);
    }

    /**
     * Applies Low Memory Mode launch arguments while respecting explicit user overrides
     * (-textureQuality, -androidGfx, -androidQuality, -HDStreamingInFlight, -multiSample,
     * -txaa, -reflectionBlur, -particleShadows) from commandline.txt / Intent CLI.
     */
    public static void applyLaunchArgs(Context ctx, SharedPreferences prefs, StringBuilder args, String effectiveUserCli) {
        int mode = MODE_OFF;
        boolean preserveCustomGfx = false;
        if (prefs != null) {
            try {
                mode = parseMode(prefs.getString(PREF_KEY, VALUE_OFF));
                preserveCustomGfx = "custom".equals(prefs.getString("quality", ""));
            } catch (Throwable ignored) {}
        }
        writeModeFile(ctx, mode);
        if (mode == MODE_OFF || args == null) {
            return;
        }
        applyLaunchArgsForMode(mode, args, preserveCustomGfx, effectiveUserCli);
    }

    /**
     * Pure transformation helper (also directly unit-testable outside Android runtime).
     * Defaults preserveCustomGfx=false (preset mode: caps secondary RTs via -androidGfx).
     */
    public static void applyLaunchArgsForMode(int mode, StringBuilder args) {
        applyLaunchArgsForMode(mode, args, false, null);
    }

    public static void applyLaunchArgsForMode(int mode, StringBuilder args, boolean preserveCustomGfx) {
        applyLaunchArgsForMode(mode, args, preserveCustomGfx, null);
    }

    /**
     * Pure transformation helper with explicit Custom Graphics and user CLI override preservation.
     *
     * IMPORTANT ENGINE NOTE (verified in libgtav.so 1.73.0 & libgt61.so 1.61.1):
     *   1. Standalone Rockstar PC flags (-shadowQuality, -reflectionQuality, -SSAO, -grassQuality,
     *      -particleQuality, -shadowSoftness, -shadowLongShadows, -shadowDistance, -ultraShadows,
     *      -postFX, -MaxLODScale) run AFTER -androidGfx and OVERWRITE it!
     *   2. Worse, standalone -shadowQuality=N executes `clamp(N, 0, 2) + 1`, so -shadowQuality=0
     *      sets ShadowQuality=1 (Normal 512px) and -shadowQuality=1 sets ShadowQuality=2 (High 1024px)!
     *      It can NEVER set 0 (Off).
     * Therefore, we NEVER emit -shadowQuality or Stage-6 flags that conflict with -androidGfx!
     * All secondary RT reductions are applied cleanly through mergeAndroidGfx() only when not in
     * Custom Graphics mode and not explicitly overridden via commandline.txt / Intent CLI,
     * and never raise an already-lower value (e.g. LOWEST preset shadows:0).
     */
    public static void applyLaunchArgsForMode(int mode, StringBuilder args, boolean preserveCustomGfx, String effectiveUserCli) {
        if (mode <= MODE_OFF || args == null) return;
        boolean aggressive = (mode >= MODE_AGGRESSIVE);

        boolean userHasTexQ = CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-textureQuality");
        boolean userHasAndroidGfx = CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-androidGfx")
                || CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-androidQuality");

        // Lever 1: Texture Mipmap Clamping (cap to <=1 in Balanced, 0 in Aggressive)
        // Never raises an already-lower -textureQuality=0 back up to 1, and respects user CLI override.
        if (!userHasTexQ) {
            int targetTexQ = aggressive ? 0 : 1;
            capIntFlag(args, "-textureQuality", targetTexQ);
        }
        appendFlagIfAbsent(args, "-noHDTextures");
        if (aggressive) {
            appendFlagIfAbsent(args, "-noHDAssets");
            appendFlagIfAbsent(args, "-noHDVehicles");
            appendFlagIfAbsent(args, "-noHDWeapons");
        }

        // Lever 2: Suppress HD streaming inflight (respects user CLI override)
        if (!CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-HDStreamingInFlight")) {
            setOrAppendFlag(args, "-HDStreamingInFlight", "0");
        }

        // Lever 3: Trim non-custom secondary buffers (MSAA/TXAA/reflection blur/particle shadows)
        // Preserves user FXAA, Resolution, V-Sync, Target FPS, user CLI overrides, and (when Custom) all Custom Graphics!
        if (!CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-multiSample")) {
            setOrAppendFlag(args, "-multiSample", "0");
        }
        if (!CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-txaa")) {
            setOrAppendFlag(args, "-txaa", "0");
        }
        if (!CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-reflectionBlur")) {
            setOrAppendFlag(args, "-reflectionBlur", "0");
        }
        if (!CustomGraphicsHelper.hasCliFlag(effectiveUserCli, "-particleShadows")) {
            setOrAppendFlag(args, "-particleShadows", "0");
        }

        // Note: Do NOT emit -nogpuparticles. Verified in libgtav.so (1.73.0) & libgt61.so (1.61.1):
        // PARAM_nogpuparticles is never checked in rage::ptxgpuBase::Init (0 MB RAM saved), and only
        // short-circuits rage::ptxgpuDrop::Update/Render — making falling rain drops & snow invisible
        // while road wetness/puddles still appear.

        // Smart-merge secondary RT / grass / particles / extendedDistance ONLY via -androidGfx=
        // when using non-Custom presets (DEFAULT, LOW, ULTRA, LOWEST) and user did not pass
        // explicit -androidGfx / -androidQuality in commandline.txt or Intent args.
        // Never raises already-lower values (e.g. shadows:0 / postfx:0 in LOWEST).
        if (!preserveCustomGfx && !userHasAndroidGfx) {
            mergeAndroidGfx(args, aggressive);
        }
    }

    /**
     * Receives ComponentCallbacks2.onTrimMemory(level) / onLowMemory() from GTAVNativeActivity (:game)
     * and dispatches lock-free to native libd4ext.so (debounce + stepped eviction handled natively).
     */
    public static void onGameTrimMemory(int level) {
        try {
            D4ExtBridge.onTrimMemory(level);
        } catch (Throwable ignored) {}
    }

    private static void mergeAndroidGfx(StringBuilder args, boolean aggressive) {
        String s = args.toString();
        String prefix = "-androidGfx=";
        int idx = findFlagTokenStart(s, prefix);
        LinkedHashMap<String, String> map = new LinkedHashMap<>();
        int end = -1;
        if (idx >= 0) {
            int valStart = idx + prefix.length();
            end = valStart;
            while (end < s.length() && !Character.isWhitespace(s.charAt(end))) {
                end++;
            }
            String existing = s.substring(valStart, end);
            if (!existing.isEmpty()) {
                String[] parts = existing.split(";");
                for (String part : parts) {
                    int colon = part.indexOf(':');
                    if (colon > 0) {
                        String k = part.substring(0, colon);
                        String v = part.substring(colon + 1);
                        map.put(k, v);
                    }
                }
            }
        }

        // Lever 2: Extended Distance Scaling locked to 0
        map.put("extendedDistance", "0");

        // Lever 3: Shadow map & secondary RT reductions (never raise shadows if user already set 0)
        if (aggressive) {
            map.put("shadows", "0");
            map.put("postfx", "0");
        } else {
            String curShadows = map.get("shadows");
            if (!"0".equals(curShadows)) {
                map.put("shadows", "1");
            }
        }
        map.put("softShadows", "0");
        map.put("hiresShadows", "0");
        map.put("longShadows", "0");
        map.put("shadowDistance", "1");
        map.put("reflections", "0");
        map.put("ssao", "0");

        // Lever 4: Non-population secondary pools (grass & particles only)
        map.put("grass", "0");
        map.put("particles", "0");

        StringBuilder rebuilt = new StringBuilder();
        boolean first = true;
        for (Map.Entry<String, String> e : map.entrySet()) {
            if (!first) rebuilt.append(';');
            first = false;
            rebuilt.append(e.getKey()).append(':').append(e.getValue());
        }

        if (idx >= 0) {
            args.replace(idx + prefix.length(), end, rebuilt.toString());
        } else {
            if (args.length() > 0 && !Character.isWhitespace(args.charAt(args.length() - 1))) {
                args.append(' ');
            }
            args.append(prefix).append(rebuilt);
        }
    }

    private static int findFlagTokenStart(String s, String keyWithEqOrName) {
        return findFlagTokenStart(s, keyWithEqOrName, 0);
    }

    private static int findFlagTokenStart(String s, String keyWithEqOrName, int fromIndex) {
        int pos = Math.max(0, fromIndex);
        int len = s.length();
        int klen = keyWithEqOrName.length();
        while (pos <= len - klen) {
            int idx = s.indexOf(keyWithEqOrName, pos);
            if (idx < 0) return -1;
            boolean startOk = (idx == 0) || Character.isWhitespace(s.charAt(idx - 1));
            if (startOk) {
                return idx;
            }
            pos = idx + 1;
        }
        return -1;
    }

    private static void setOrAppendFlag(StringBuilder args, String key, String value) {
        String s = args.toString();
        String eqPrefix = key + "=";
        int idx = findFlagTokenStart(s, eqPrefix);
        if (idx >= 0) {
            int end = idx + eqPrefix.length();
            while (end < s.length() && !Character.isWhitespace(s.charAt(end))) {
                end++;
            }
            args.replace(idx, end, eqPrefix + value);
            return;
        }
        if (args.length() > 0 && !Character.isWhitespace(args.charAt(args.length() - 1))) {
            args.append(' ');
        }
        args.append(eqPrefix).append(value);
    }

    private static void capIntFlag(StringBuilder args, String key, int maxVal) {
        String s = args.toString();
        String eqPrefix = key + "=";
        int idx = findFlagTokenStart(s, eqPrefix);
        if (idx >= 0) {
            int valStart = idx + eqPrefix.length();
            int end = valStart;
            while (end < s.length() && !Character.isWhitespace(s.charAt(end))) {
                end++;
            }
            String curStr = s.substring(valStart, end);
            try {
                int cur = Integer.parseInt(curStr);
                if (cur <= maxVal) {
                    return; // Already at or below cap
                }
            } catch (Throwable ignored) {}
            args.replace(idx, end, eqPrefix + maxVal);
            return;
        }
        if (args.length() > 0 && !Character.isWhitespace(args.charAt(args.length() - 1))) {
            args.append(' ');
        }
        args.append(eqPrefix).append(maxVal);
    }

    private static void appendFlagIfAbsent(StringBuilder args, String flag) {
        String s = args.toString();
        int idx = findFlagTokenStart(s, flag, 0);
        while (idx >= 0) {
            int end = idx + flag.length();
            if (end == s.length() || Character.isWhitespace(s.charAt(end))) {
                return; // Exact flag already present
            }
            idx = findFlagTokenStart(s, flag, end);
        }
        if (args.length() > 0 && !Character.isWhitespace(args.charAt(args.length() - 1))) {
            args.append(' ');
        }
        args.append(flag);
    }
}
