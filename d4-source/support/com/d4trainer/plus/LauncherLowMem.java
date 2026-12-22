package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;

/**
 * Thin backwards-compatible facade delegating to modular {@link LowMemoryManager}.
 * Preserves all existing entry points called by LauncherActivity and :trainer overlay.
 */
public final class LauncherLowMem {
    private LauncherLowMem() {}

    public static boolean isUnder10GbRam(Context ctx) {
        return LowMemoryManager.isUnder10GbRam(ctx);
    }

    public static void applyLaunchArgs(Context ctx, SharedPreferences prefs, StringBuilder args) {
        applyLaunchArgs(ctx, prefs, args, null);
    }

    public static void applyLaunchArgs(Context ctx, SharedPreferences prefs, StringBuilder args, String effectiveUserCli) {
        LowMemoryManager.applyLaunchArgs(ctx, prefs, args, effectiveUserCli);
        if (ctx != null && prefs != null) {
            try {
                D4ExtBridge.onModPoolOptionChanged(ctx, prefs.getString(D4ExtBridge.MOD_POOL_PREF_KEY, ""));
            } catch (Throwable ignored) {}
        }
    }

    public static boolean isLowMemoryEnabled(Context ctx) {
        return LowMemoryManager.isEnabled(ctx);
    }

    public static int getLowMemoryMode(Context ctx) {
        return LowMemoryManager.getMode(ctx);
    }
}
