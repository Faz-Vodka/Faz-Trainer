package com.d4trainer.plus;

import java.util.ArrayList;

/**
 * D4 Trainer v2.5 — Centralized Hybrid Grid UI Design Tokens & 8 Modern Themes.
 *
 * Every preset shares identical geometry tokens, WCAG-AA text contrast (>= 4.5:1 primary &
 * muted), clean 1dp hairline borders, and zero neon blur/bloom. Includes both Dark & Light modes.
 */
public final class TrainerDesignTokens {
    // Standardized geometry tokens (dp)
    public static final float PANEL_RADIUS_DP        = 18.0f;
    public static final float CARD_RADIUS_DP         = 12.0f;
    public static final float BORDER_WIDTH_DP        = 1.0f;
    public static final float ICON_BOX_DP            = 36.0f;
    public static final float VECTOR_ICON_DP         = 22.0f;
    public static final float PADDING_DP             = 12.0f;
    public static final float GRID_GAP_DP            = 8.0f;
    public static final float HEADER_HEIGHT_DP       = 56.0f;
    public static final float TAB_BAR_HEIGHT_DP      = 40.0f;
    public static final float FOOTER_HEIGHT_DP       = 38.0f;
    public static final float TOGGLE_WIDTH_DP        = 44.0f;
    public static final float TOGGLE_HEIGHT_DP       = 24.0f;
    public static final float SLIDER_TRACK_HEIGHT_DP = 4.0f;
    public static final float SLIDER_THUMB_DIAM_DP   = 14.0f;
    public static final float RUN_PILL_HEIGHT_DP     = 30.0f;

    // Unified typography scale (dp) — consistent, comfortable & crisp across all Trainer views
    public static final float FONT_HEADER_TITLE_DP   = 15.5f;
    public static final float FONT_HEADER_SUB_DP     = 11.5f;
    public static final float FONT_TAB_DP            = 12.5f;
    public static final float FONT_SECTION_DP        = 11.5f;
    public static final float FONT_CARD_TITLE_DP     = 13.0f;
    public static final float FONT_CARD_SUB_DP       = 11.2f;
    public static final float FONT_CONTROL_DP        = 11.2f;
    public static final float FONT_FOOTER_DP         = 11.2f;
    public static final float FONT_INPUT_DP          = 13.0f;

    // 8 Modern Theme Names
    public static final String THEME_MIDNIGHT_CYAN = "Midnight Cyan";
    public static final String THEME_OBSIDIAN      = "Obsidian";
    public static final String THEME_ARCTIC        = "Arctic";
    public static final String THEME_EMERALD       = "Emerald";
    public static final String THEME_VIOLET_PULSE  = "Violet Pulse";
    public static final String THEME_MONOCHROME    = "Monochrome";
    public static final String THEME_DARK          = "Dark";
    public static final String THEME_LIGHT         = "Light";

    public static final class ThemeSpec {
        public final String name;
        public final int panelBg;
        public final int cardSurface;
        public final int accentPrimary;
        public final int accentSecondary;
        public final int textPrimary;
        public final int textMuted;
        public final int border;
        public final int toggleOn;
        public final int toggleOff;
        public final int orbBg;
        public final int orbText;
        public final int orbBorder;

        ThemeSpec(String name,
                  int panelBg, int cardSurface,
                  int accentPrimary, int accentSecondary,
                  int textPrimary, int textMuted,
                  int border, int toggleOn, int toggleOff,
                  int orbBg, int orbText, int orbBorder) {
            this.name = name;
            this.panelBg = panelBg;
            this.cardSurface = cardSurface;
            this.accentPrimary = accentPrimary;
            this.accentSecondary = accentSecondary;
            this.textPrimary = textPrimary;
            this.textMuted = textMuted;
            this.border = border;
            this.toggleOn = toggleOn;
            this.toggleOff = toggleOff;
            this.orbBg = orbBg;
            this.orbText = orbText;
            this.orbBorder = orbBorder;
        }
    }

    // Exact 8 WCAG-AA verified modern themes (Index 0 = Midnight Cyan DEFAULT)
    public static final ThemeSpec[] PRESETS = new ThemeSpec[] {
        new ThemeSpec(
            THEME_MIDNIGHT_CYAN,
            0xF00B111C, // dark navy panel bg (#0B111C)
            0xFF121C2B, // card surface (#121C2B)
            0xFF14E0E8, // cyan primary accent (#14E0E8)
            0xFF0EA5B7, // teal secondary accent (#0EA5B7)
            0xFFF1F5F9, // primary text (#F1F5F9, >15:1)
            0xFF8EA4BA, // muted text (#8EA4BA, >6.5:1 on surface)
            0xFF1F3047, // crisp 1dp hairline border
            0xFF14E0E8, // toggle ON track
            0xFF26374E, // toggle OFF track
            0xF20B111C, // floating D4 badge core
            0xFF14E0E8, // floating D4 monogram
            0xFF14E0E8  // floating D4 outline
        ),
        new ThemeSpec(
            THEME_OBSIDIAN,
            0xF208090C, // pitch black (#08090C)
            0xFF14161D, // dark grey card surface (#14161D)
            0xFFE5E7EB, // crisp silver/white accent (#E5E7EB)
            0xFF94A3B8, // slate secondary (#94A3B8)
            0xFFF8FAFC, // primary text (#F8FAFC)
            0xFF9CA3AF, // muted text (#9CA3AF, >6.8:1)
            0xFF262A36, // hairline border
            0xFFE5E7EB, // toggle ON track
            0xFF2B303D, // toggle OFF track
            0xF208090C, // orb core
            0xFFE5E7EB, // orb text
            0xFF94A3B8  // orb outline
        ),
        new ThemeSpec(
            THEME_ARCTIC,
            0xF00C1524, // dark blue (#0C1524)
            0xFF15243B, // slate blue card (#15243B)
            0xFF7DD3FC, // ice blue primary (#7DD3FC)
            0xFF38BDF8, // sky secondary (#38BDF8)
            0xFFF0F9FF, // primary text (#F0F9FF)
            0xFF96B8D6, // muted text (#96B8D6, >6.8:1)
            0xFF243C5E, // hairline border
            0xFF38BDF8, // toggle ON track
            0xFF243B59, // toggle OFF track
            0xF20C1524, // orb core
            0xFF7DD3FC, // orb text
            0xFF38BDF8  // orb outline
        ),
        new ThemeSpec(
            THEME_EMERALD,
            0xF00B1210, // deep charcoal (#0B1210)
            0xFF13211C, // dark slate-green card (#13211C)
            0xFF10B981, // emerald primary (#10B981)
            0xFF34D399, // mint secondary (#34D399)
            0xFFECFDF5, // primary text (#ECFDF5)
            0xFF8CBAA8, // muted text (#8CBAA8, >6.9:1)
            0xFF1F382F, // hairline border
            0xFF10B981, // toggle ON track
            0xFF233A31, // toggle OFF track
            0xF20B1210, // orb core
            0xFF34D399, // orb text
            0xFF10B981  // orb outline
        ),
        new ThemeSpec(
            THEME_VIOLET_PULSE,
            0xF0110C1D, // dark purple (#110C1D)
            0xFF1C1430, // plum card (#1C1430)
            0xFFA78BFA, // soft violet primary (#A78BFA)
            0xFF8B5CF6, // electric violet secondary (#8B5CF6)
            0xFFF5F3FF, // primary text (#F5F3FF)
            0xFFA99EC8, // muted text (#A99EC8, >6.5:1)
            0xFF312454, // hairline border
            0xFF8B5CF6, // toggle ON track
            0xFF2E224C, // toggle OFF track
            0xF2110C1D, // orb core
            0xFFA78BFA, // orb text
            0xFF8B5CF6  // orb outline
        ),
        new ThemeSpec(
            THEME_MONOCHROME,
            0xF2070707, // pure black (#070707)
            0xFF161616, // neutral dark card (#161616)
            0xFFEFEFEF, // clean white accent (#EFEFEF)
            0xFF9CA3AF, // neutral grey secondary (#9CA3AF)
            0xFFFFFFFF, // primary text (#FFFFFF)
            0xFFA1A1AA, // muted text (#A1A1AA, >7.1:1)
            0xFF2B2B2B, // hairline border
            0xFFEFEFEF, // toggle ON track
            0xFF2E2E2E, // toggle OFF track
            0xF2070707, // orb core
            0xFFEFEFEF, // orb text
            0xFF9CA3AF  // orb outline
        ),
        new ThemeSpec(
            THEME_DARK,
            0xF2121417, // neutral matte graphite (#121417)
            0xFF1C1F24, // elevated dark slate card (#1C1F24)
            0xFF3B82F6, // clean electric blue primary (#3B82F6)
            0xFF60A5FA, // soft sky-blue secondary (#60A5FA)
            0xFFF3F4F6, // crisp off-white primary text (#F3F4F6, >14.5:1)
            0xFF9CA3AF, // balanced cool grey muted text (#9CA3AF, >6.3:1)
            0xFF2D3139, // subtle 1dp graphite border
            0xFF3B82F6, // toggle ON track
            0xFF323741, // toggle OFF track
            0xF2121417, // orb core
            0xFF60A5FA, // orb monogram accent
            0xFF3B82F6  // orb outline
        ),
        new ThemeSpec(
            THEME_LIGHT,
            0xF5F1F5F9, // airy cool light panel bg (#F1F5F9, zero glare, g.a.i() == true)
            0xFFFFFFFF, // crisp elevated white card surface (#FFFFFF)
            0xFF2563EB, // rich royal blue primary (#2563EB, >5.1:1 on white)
            0xFF1D4ED8, // deep cobalt secondary (#1D4ED8)
            0xFF0F172A, // deep slate ink primary text (#0F172A, 17.9:1 on white)
            0xFF475569, // slate muted text (#475569, 7.5:1 on white)
            0xFFCBD5E1, // crisp 1dp light hairline border (#CBD5E1)
            0xFF2563EB, // toggle ON track
            0xFFCBD5E1, // toggle OFF track
            0xF5F8FAFC, // frosted light silver-white orb core
            0xFF2563EB, // royal blue orb monogram "4"
            0xFF2563EB  // royal blue orb outline
        )
    };

    private TrainerDesignTokens() {}

    public static void applyPreset(g.a t, ThemeSpec spec) {
        if (t == null || spec == null) return;
        t.a = spec.name;
        t.b = spec.panelBg;         // header start
        t.c = spec.panelBg;         // header end
        t.d = spec.textPrimary;     // header title text
        t.e = 0x00000000;           // header outline (none)
        t.f = spec.cardSurface;     // card / submenu surface color
        t.g = spec.textMuted;       // secondary text
        t.h = spec.panelBg;         // panel background
        t.i = spec.textPrimary;     // primary option text
        t.j = spec.textMuted;       // muted/subtitle text
        t.k = withAlpha(spec.accentPrimary, 0x22); // selected card tint
        t.l = spec.accentSecondary; // secondary accent / selected highlight end
        t.m = spec.textPrimary;     // selected text color
        t.n = spec.accentPrimary;   // primary accent color
        t.o = spec.toggleOn;        // toggle ON track
        t.p = spec.toggleOff;       // toggle OFF track
        t.q = spec.border;          // hairline divider & card border
        t.r = spec.panelBg;         // footer bg start
        t.s = spec.panelBg;         // footer bg end
        t.t = blendColor(spec.textMuted, spec.textPrimary, 0.30f); // footer counter
        t.u = spec.panelBg;         // footer surface
        t.v = spec.textMuted;       // footer description
        t.w = 18;                   // 18dp panel corner radius
        t.G = 2;                    // clean card outline highlight style
        t.x = 94;                   // crisp 94% panel surface opacity
        t.y = 100;                  // 100% UI scale
        t.z = false;                // flat clean surfaces (no heavy glow/gradient haze)
        t.A = 48;                   // 48dp CNC Anodized Squircle floating D4 button
        t.H = 2;                    // rounded squircle matching Concept A
        t.B = spec.orbBg;           // floating D4 fill
        t.C = spec.orbText;         // floating D4 monogram color
        t.D = spec.orbBorder;       // floating D4 crisp border
        t.E = 95;                   // floating D4 opacity
        t.F = 2;                    // crisp 1.5-2dp outlined rim
    }

    public static void applyDefaultTheme(g.a t) {
        applyPreset(t, PRESETS[0]);
    }

    public static void populateOnlyNewPresets(ArrayList<g.a> list) {
        if (list == null) return;
        list.clear();
        for (int i = 0; i < PRESETS.length; i++) {
            g.a preset = new g.a();
            applyPreset(preset, PRESETS[i]);
            preset.m();
            list.add(preset);
        }
    }

    public static int withAlpha(int color, int alpha) {
        return (color & 0x00FFFFFF) | ((alpha & 0xFF) << 24);
    }

    public static int blendColor(int c1, int c2, float ratio) {
        float inv = 1.0f - ratio;
        int a = Math.round(((c1 >>> 24) & 0xFF) * inv + ((c2 >>> 24) & 0xFF) * ratio);
        int r = Math.round(((c1 >>> 16) & 0xFF) * inv + ((c2 >>> 16) & 0xFF) * ratio);
        int g = Math.round(((c1 >>> 8) & 0xFF) * inv + ((c2 >>> 8) & 0xFF) * ratio);
        int b = Math.round((c1 & 0xFF) * inv + (c2 & 0xFF) * ratio);
        return (a << 24) | (r << 16) | (g << 8) | b;
    }

    public static int colorLuma(int argb) {
        int r = (argb >>> 16) & 0xFF;
        int g = (argb >>> 8) & 0xFF;
        int b = argb & 0xFF;
        return (r * 299 + g * 587 + b * 114) / 1000;
    }

    public static int panelAlpha(g.a th) {
        int pct = (th != null) ? Math.max(55, Math.min(100, th.x)) : 94;
        return Math.max(145, Math.min(255, Math.round(pct * 2.55f)));
    }

    /**
     * Resolves elevated card surface color dynamically from active theme (supports all 8 presets
     * including Light mode, plus any custom Menu Colours edits).
     */
    public static int resolveCardSurface(g.a th) {
        if (th == null) return PRESETS[0].cardSurface;
        int panelRgb = th.h & 0x00FFFFFF;
        int subRgb = th.f & 0x00FFFFFF;
        if (subRgb != 0 && subRgb != panelRgb) {
            return withAlpha(th.f, th.i() ? 0xF5 : 0xEC);
        }
        boolean light = th.i();
        int base = (th.h != 0) ? th.h : PRESETS[0].panelBg;
        return withAlpha(blendColor(base, light ? 0xFFFFFFFF : 0xFF1F2D42, light ? 0.55f : 0.34f), light ? 0xF5 : 0xEE);
    }

    public static int resolveCardPressedSurface(g.a th) {
        int surf = resolveCardSurface(th);
        int acc = (th != null && th.n != 0) ? th.n : PRESETS[0].accentPrimary;
        return withAlpha(blendColor(surf, acc, 0.14f), 0xF5);
    }

    public static int resolveCardBorder(g.a th, boolean highlighted) {
        int acc = (th != null && th.n != 0) ? th.n : PRESETS[0].accentPrimary;
        if (highlighted) {
            return withAlpha(acc, 0xB8);
        }
        if (th != null && th.q != 0) {
            int alpha = (th.q >>> 24) & 0xFF;
            return (alpha < 0x30) ? withAlpha(th.q, 0x48) : th.q;
        }
        return PRESETS[0].border;
    }

    public static int resolveControlSurface(g.a th) {
        if (th != null && th.i()) {
            // On Light theme (white cards), give option capsules & search inputs a crisp cool-slate tint
            int panel = (th.h != 0) ? th.h : 0xFFF1F5F9;
            return withAlpha(blendColor(panel, 0xFFCBD5E1, 0.22f), 0xF5);
        }
        int panel = (th != null && th.h != 0) ? th.h : PRESETS[0].panelBg;
        int surf = resolveCardSurface(th);
        return withAlpha(blendColor(panel, surf, 0.72f), 0xF2);
    }

    public static int resolveSecondaryAccent(g.a th) {
        if (th == null) return PRESETS[0].accentSecondary;
        if (th.l != 0 && ((th.l >>> 24) & 0xFF) >= 0xC0 && (th.l & 0x00FFFFFF) != (th.h & 0x00FFFFFF)) {
            return th.l;
        }
        return blendColor(th.n != 0 ? th.n : PRESETS[0].accentPrimary, 0xFF000000, 0.18f);
    }

    public static int resolveRunPillFill(g.a th, boolean pressed) {
        int acc = (th != null && th.n != 0) ? th.n : PRESETS[0].accentPrimary;
        int surf = resolveCardSurface(th);
        boolean light = th != null && th.i();
        float ratio = light ? (pressed ? 0.26f : 0.14f) : (pressed ? 0.34f : 0.18f);
        return withAlpha(blendColor(surf, acc, ratio), 0xF5);
    }

    public static int resolveRunPillStroke(g.a th, boolean pressed) {
        int acc = (th != null && th.n != 0) ? th.n : PRESETS[0].accentPrimary;
        return withAlpha(acc, pressed ? 0xFF : 0xD8);
    }

    public static int resolveRunPillText(g.a th) {
        int acc = (th != null && th.n != 0) ? th.n : PRESETS[0].accentPrimary;
        if (th != null && th.i()) {
            // Light theme: keep RUN text dark/vivid accent for WCAG-AA contrast on soft light pill fill
            return (colorLuma(acc) > 130) ? blendColor(acc, 0xFF0F172A, 0.45f) : acc;
        }
        return (colorLuma(acc) < 95) ? 0xFFF8FAFC : blendColor(acc, 0xFFFFFFFF, 0.25f);
    }

    public static int resolveToggleKnobColor(int trackColor, boolean checked, boolean lightTheme) {
        if (checked) {
            // White thumb on cyan/teal/emerald/violet/blue; dark charcoal thumb on bright white/silver (Obsidian/Monochrome)
            return (colorLuma(trackColor) > 195) ? 0xFF0B0E14 : 0xFFFFFFFF;
        }
        return lightTheme ? 0xFFFFFFFF : 0xFF9FB0C4;
    }
}
