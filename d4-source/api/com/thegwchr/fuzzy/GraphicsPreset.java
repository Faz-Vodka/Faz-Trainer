package com.thegwchr.fuzzy;

import android.content.SharedPreferences;

public final class GraphicsPreset {
    public static void appendPresetArgs(StringBuilder sb, String quality, String existingArgs) {}
    public static String defaultTextureQuality(String quality) { return ""; }
    public static String resolveTextureQuality(SharedPreferences prefs, boolean lowRam) { return ""; }
}
