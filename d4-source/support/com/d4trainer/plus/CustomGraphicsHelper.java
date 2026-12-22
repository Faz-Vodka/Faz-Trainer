package com.d4trainer.plus;

import android.content.SharedPreferences;
import com.thegwchr.fuzzy.GraphicsPreset;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileReader;
import java.util.Locale;

/**
 * Deterministic Custom Graphics & CLI merge helper for LauncherActivity.
 *
 * Fixes:
 *  - Maps unset/empty ("") Custom Graphics prefs to each setting's TRUE native engine default
 *    in libgtav.so (1.73.0) & libgt61.so (1.61.1), and ALWAYS emits explicit key:value pairs
 *    in -androidGfx=... so shadows/reflections/ssao/fxaa/grass/particles/postfx/fog always apply.
 *  - Seamlessly migrates legacy saved prefs from older builds where "" was placed on non-default tiers.
 *  - Respects user-edited commandline.txt flags (ignoring # comment lines) when building settingsArgs().
 *  - Fixes LOW preset (-androidQuality=low) accidentally bumping PostFX from 1 (Normal) to 2 (High).
 *  - Provides accurate per-row descriptions for Custom Graphics and Low Memory Mode.
 */
public final class CustomGraphicsHelper {

    private static final String[] CUSTOM_KEYS = {
        "shadows", "softShadows", "hiresShadows", "longShadows", "shadowDistance",
        "reflections", "ssao", "fxaa", "grass", "particles",
        "water", "postfx", "motionBlur", "fog", "aniso"
    };

    // Exact verified native CGraphicsSettings defaults in libgtav.so & libgt61.so
    private static final String[] CUSTOM_DEFAULTS = {
        "2", "0", "0", "0", "1",
        "1", "1", "0", "1", "1",
        "1", "1", "0", "0", "0"
    };

    private static final String[] PC_DIST_KEYS = {
        "extendedDistance", "distanceScaling", "popDensity", "popVariety"
    };

    // Exact verified native defaults when -globalLOD >= 1.0
    private static final String[] PC_DIST_DEFAULTS = {
        "0", "1", "1", "0.8"
    };

    // Keys whose legacy buildCustomGraphics() stored "1" for NORMAL, now "" (index 1 = true engine default)
    private static final String[] LEGACY_ONE_IS_DEFAULT = {
        "gfx_reflections", "gfx_ssao", "gfx_grass", "gfx_particles", "gfx_postfx"
    };

    // Keys whose legacy buildCustomGraphics() stored "0" for OFF, now "" (index 0 = true engine default)
    private static final String[] LEGACY_ZERO_IS_DEFAULT = {
        "gfx_fxaa", "gfx_fog"
    };

    // Keys whose engine implementation only has 3 tiers (0=LOW, 1=NORMAL, 2=HIGH); legacy "3" (ULTRA) == "2" (HIGH)
    private static final String[] LEGACY_THREE_IS_TWO = {
        "gfx_ssao", "gfx_particles"
    };

    private CustomGraphicsHelper() {}

    /**
     * Migrates legacy saved prefs in-place (zero writes if already clean) so existing users
     * never see a shifted OptionRow index after fixing mismatched "" default slots or removed duplicate tiers.
     */
    public static void normalizeLegacyPrefs(SharedPreferences prefs) {
        if (prefs == null) return;
        SharedPreferences.Editor ed = null;
        try {
            for (String k : LEGACY_ONE_IS_DEFAULT) {
                String v = prefs.getString(k, "");
                if ("1".equals(v)) {
                    if (ed == null) ed = prefs.edit();
                    ed.putString(k, "");
                }
            }
            for (String k : LEGACY_ZERO_IS_DEFAULT) {
                String v = prefs.getString(k, "");
                if ("0".equals(v)) {
                    if (ed == null) ed = prefs.edit();
                    ed.putString(k, "");
                }
            }
            for (String k : LEGACY_THREE_IS_TWO) {
                String v = prefs.getString(k, "");
                if ("3".equals(v)) {
                    if (ed == null) ed = prefs.edit();
                    ed.putString(k, "2");
                }
            }
            if (ed != null) {
                ed.apply();
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Builds the complete, explicit -androidGfx value string for Custom Graphics preset.
     * Worst-case length is ~245 bytes (well within libgtav.so/libgt61.so's 511-byte stack buffer).
     */
    public static String buildCustomAndroidGfx(SharedPreferences prefs, boolean includePcDistance) {
        StringBuilder sb = new StringBuilder(256);
        appendPairs(sb, prefs, CUSTOM_KEYS, CUSTOM_DEFAULTS);
        if (includePcDistance) {
            appendPairs(sb, prefs, PC_DIST_KEYS, PC_DIST_DEFAULTS);
        }
        return sb.toString();
    }

    private static void appendPairs(StringBuilder sb, SharedPreferences prefs, String[] keys, String[] defaults) {
        for (int i = 0; i < keys.length; i++) {
            String key = keys[i];
            String defVal = defaults[i];
            String val = "";
            if (prefs != null) {
                try {
                    String raw = prefs.getString("gfx_" + key, "");
                    if (raw != null) val = raw.trim();
                } catch (Throwable ignored) {}
            }
            if (val.isEmpty()) {
                val = defVal;
            } else if ("3".equals(val) && ("ssao".equals(key) || "particles".equals(key))) {
                val = "2";
            }
            if (sb.length() > 0) {
                sb.append(';');
            }
            sb.append(key).append(':').append(val);
        }
    }

    public static boolean isPcDistanceLod(String lodVal) {
        if (lodVal == null || lodVal.isEmpty()) return false;
        try {
            return Float.parseFloat(lodVal.trim()) >= 1.0f;
        } catch (Throwable ignored) {
            return false;
        }
    }

    /**
     * Combines non-comment lines from user's commandline.txt with Intent extra args
     * so Launcher settingsArgs() respects manual CLI overrides instead of silently stomping them.
     */
    public static String combineUserCommandLine(File commandLineFile, String intentArgs) {
        StringBuilder sb = new StringBuilder(128);
        if (commandLineFile != null && commandLineFile.isFile() && commandLineFile.length() <= 65536L) {
            try (BufferedReader br = new BufferedReader(new FileReader(commandLineFile))) {
                String line;
                while ((line = br.readLine()) != null) {
                    int hash = line.indexOf('#');
                    if (hash >= 0) {
                        line = line.substring(0, hash);
                    }
                    line = line.trim();
                    if (!line.isEmpty()) {
                        if (sb.length() > 0) sb.append(' ');
                        sb.append(line);
                    }
                }
            } catch (Throwable ignored) {}
        }
        if (intentArgs != null) {
            String trimmed = intentArgs.trim();
            if (!trimmed.isEmpty()) {
                if (sb.length() > 0) sb.append(' ');
                sb.append(trimmed);
            }
        }
        return sb.toString();
    }

    /**
     * Case-insensitive, token-boundary CLI flag check matching rage::sysParam::Init.
     * Matches exact "-flag" or "-flag=..." tokens only.
     */
    public static boolean hasCliFlag(String cli, String flag) {
        if (cli == null || cli.isEmpty() || flag == null || flag.isEmpty()) return false;
        String lowerCli = cli.toLowerCase(Locale.ROOT);
        String lowerFlag = flag.toLowerCase(Locale.ROOT);
        int len = lowerCli.length();
        int flen = lowerFlag.length();
        int pos = 0;
        while (pos <= len - flen) {
            int idx = lowerCli.indexOf(lowerFlag, pos);
            if (idx < 0) return false;
            boolean startOk = (idx == 0) || Character.isWhitespace(lowerCli.charAt(idx - 1));
            int end = idx + flen;
            boolean endOk = (end == len) || Character.isWhitespace(lowerCli.charAt(end)) || lowerCli.charAt(end) == '=';
            if (startOk && endOk) {
                return true;
            }
            pos = idx + 1;
        }
        return false;
    }

    /**
     * Appends Custom Graphics or Graphics Preset flags cleanly into LauncherActivity.settingsArgs().
     */
    public static void appendCustomOrPresetArgs(StringBuilder out, SharedPreferences prefs, String effectiveUserCli) {
        if (out == null || prefs == null) return;
        // If user explicitly provided -androidGfx or -androidQuality in commandline.txt / Intent, respect it.
        if (hasCliFlag(effectiveUserCli, "-androidGfx") || hasCliFlag(effectiveUserCli, "-androidQuality")) {
            return;
        }
        String quality = "";
        try {
            String q = prefs.getString("quality", "");
            if (q != null) quality = q;
        } catch (Throwable ignored) {}

        if ("custom".equals(quality)) {
            String lod = "";
            try {
                String l = prefs.getString("gfx_lod", "");
                if (l != null) lod = l.trim();
            } catch (Throwable ignored) {}
            boolean pcDist = isPcDistanceLod(lod);
            String gfx = buildCustomAndroidGfx(prefs, pcDist);
            if (!gfx.isEmpty()) {
                out.append(" -androidGfx=").append(gfx);
            }
            if (!lod.isEmpty() && !hasCliFlag(effectiveUserCli, "-globalLOD")) {
                out.append(" -globalLOD=").append(lod);
            }
            return;
        }

        GraphicsPreset.appendPresetArgs(out, quality, effectiveUserCli);
    }

    /**
     * Concise, accurate descriptions for Low Memory Mode and Custom Graphics rows.
     * Returns null for keys handled by LauncherActivity's existing Tr switch.
     */
    public static String getDescription(String key) {
        if (key == null) return null;
        if ("lowMemoryMode".equals(key)) {
            return "Reduces RAM pressure via streaming budget limits, mipmap clamping, and LRU eviction. Preserves your Custom Graphics choices when Graphics Preset is set to Custom.";
        }
        if ("reset_sandbox".equals(key)) {
            return "Reset Sandbox save back to the original 100% template. Does not affect Story saves.";
        }
        if ("custom_ratio".equals(key)) {
            return "Override aspect ratio and render scaling (e.g. 16:9, 21:9, or full-screen stretch) applied on top of your selected resolution.";
        }
        if (!key.startsWith("gfx_")) return null;
        switch (key) {
            case "gfx_lod":
                return "Global draw distance multiplier (default x0.65). Setting x1.0 or higher unlocks PC Distance & Population sliders.";
            case "gfx_extendedDistance":
                return "Extends distant object detail (requires Draw Distance x1.0+). Heavy on RAM and GPU.";
            case "gfx_distanceScaling":
                return "Scales general world object draw distance (requires Draw Distance x1.0+).";
            case "gfx_popDensity":
                return "Controls traffic and pedestrian density (requires Draw Distance x1.0+).";
            case "gfx_popVariety":
                return "Controls variety of pedestrian and vehicle models in memory (requires Draw Distance x1.0+).";
            case "gfx_shadows":
                return "Shadow map resolution. LOW disables shadows completely for maximum FPS; Normal=512px, High=1024px (default), Ultra=2048px.";
            case "gfx_softShadows":
                return "Shadow edge filtering. LOW is sharp (default); ULTRA enables full soft/PCSS shadows.";
            case "gfx_hiresShadows":
                return "Upgrades shadow map from 2048px to 4096px. Only takes effect when Shadow Quality is set to ULTRA.";
            case "gfx_longShadows":
                return "Enables elongated shadows at sunrise and sunset.";
            case "gfx_shadowDistance":
                return "Multiplier for shadow draw distance (x1 default up to x3).";
            case "gfx_reflections":
                return "Environment & vehicle reflection map quality (Normal is engine default).";
            case "gfx_ssao":
                return "Screen-space ambient occlusion. LOW disables SSAO; NORMAL is engine default; HIGH enables full-resolution SSAO.";
            case "gfx_fxaa":
                return "Fast approximate anti-aliasing to smooth jagged edges (OFF by default).";
            case "gfx_grass":
                return "Foliage density and grass shadows. HIGH enables grass shadows; ULTRA increases density.";
            case "gfx_particles":
                return "Explosion, smoke, and weather particle quality (LOW, NORMAL engine default, or HIGH).";
            case "gfx_water":
                return "Water reflection and surface detail (ON by default).";
            case "gfx_postfx":
                return "Bloom, lens effects, and post-processing quality (Normal is engine default).";
            case "gfx_motionBlur":
                return "Extra camera motion blur strength during fast movement (OFF = 1\u00d7 base; 25%\u2013100% scales blur up to 4\u00d7).";
            case "gfx_fog":
                return "Volumetric atmospheric fog effects (OFF by default).";
            case "gfx_aniso":
                return "Anisotropic texture filtering at oblique angles. DEFAULT uses engine per-material filtering; OFF (1\u00d7) disables anisotropy; 2\u00d7\u201316\u00d7 forces sharper textures.";
            default:
                return null;
        }
    }
}
