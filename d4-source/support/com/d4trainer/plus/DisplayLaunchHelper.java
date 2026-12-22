package com.d4trainer.plus;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.system.Os;
import android.util.Log;
import android.view.KeyEvent;
import android.view.SurfaceHolder;
import android.view.View;
import android.view.inputmethod.EditorInfo;
import android.widget.EditText;
import android.widget.TextView;
import android.widget.Toast;
import com.thegwchr.fuzzy.CustomRatio;
import java.io.File;
import java.lang.reflect.Field;
import java.lang.reflect.Method;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Deterministic display, resolution, and :game process lifecycle helper.
 *
 * Zero gameplay overhead: all methods execute strictly during Launcher UI interaction,
 * game launch preparation, or one-time SurfaceHolder creation before NativeActivity
 * forwards ANativeWindow to libgtav.so / libgt61.so.
 */
public final class DisplayLaunchHelper {

    private static final String TAG = "D4Display";

    // Validated bounds for ANativeWindow fixed-size swapchain geometry
    public static final int SURFACE_MIN_W = 320;
    public static final int SURFACE_MIN_H = 180;
    public static final int SURFACE_MAX_W = 4096;
    public static final int SURFACE_MAX_H = 4096;

    // Exact CustomResolution.smali preference keys & minimums
    public static final int CUSTOM_MIN_W = 320;
    public static final int CUSTOM_MIN_H = 180;
    private static final String PREF_CUSTOM_RES_ENABLED = "custom_res_enabled";
    private static final String PREF_CUSTOM_RES_WIDTH   = "custom_res_width";
    private static final String PREF_CUSTOM_RES_HEIGHT  = "custom_res_height";

    private static final Pattern PAT_WIDTH  = Pattern.compile("(?i)(?:^|\\s)-width=(\\d+)(?=$|\\s)");
    private static final Pattern PAT_HEIGHT = Pattern.compile("(?i)(?:^|\\s)-height=(\\d+)(?=$|\\s)");

    private static volatile int sLastLoggedW = 0;
    private static volatile int sLastLoggedH = 0;

    private DisplayLaunchHelper() {}

    /**
     * Called from GTAVNativeActivity.surfaceCreated(SurfaceHolder) BEFORE super.surfaceCreated(holder).
     *
     * Forces ANativeWindow buffer geometry to the requested -width/-height via holder.setFixedSize()
     * so HWC scales it fullscreen at zero GPU cost and Vulkan OEM drivers with rigid
     * minImageExtent == maxImageExtent == currentExtent cannot clamp VkSwapchainKHR back to native.
     *
     * Yields only when CustomRatio's framed Fit SurfaceView owns the surface; in Stretch mode
     * (!CustomRatio.isFramedActive()) or when CustomRatio is off, still applies setFixedSize()
     * so resolution scaling works on rigid-extent Android Vulkan drivers.
     */
    public static void onSurfaceCreated(Activity activity, SurfaceHolder holder) {
        if (activity == null || holder == null) return;
        try {
            if (CustomRatio.isFramedActive()) {
                return;
            }
            int[] dims = resolveRequestedSurfaceSize(activity);
            if (dims == null) {
                return;
            }
            int w = dims[0];
            int h = dims[1];
            int[] phys = null;
            try {
                phys = CustomRatio.getPhysicalLandscapeSize(activity);
            } catch (Throwable ignored) {}
            if (phys != null && phys.length >= 2 && phys[0] >= 320 && phys[1] >= 180) {
                if (w == phys[0] && h == phys[1]) {
                    // Already at native physical surface dimensions: skip redundant setFixedSize()
                    // surface reconfiguration and skip unnecessary native ANativeWindow GOT hooks.
                    return;
                }
                // Keep libgtav.so's touch layout & hitbox space at full physical screen dimensions even when
                // holder.setFixedSize(w, h) lowers the Vulkan swapchain resolution (Stretch CustomRatio / CustomRes).
                try {
                    D4ExtBridge.setTouchViewport(0f, 0f, phys[0], phys[1]);
                } catch (Throwable ignored) {}
            }
            holder.setFixedSize(w, h);
            if (sLastLoggedW != w || sLastLoggedH != h) {
                sLastLoggedW = w;
                sLastLoggedH = h;
                try {
                    Log.i(TAG, "SurfaceHolder.setFixedSize(" + w + ", " + h + ")");
                } catch (Throwable ignored) {}
            }
        } catch (Throwable t) {
            try {
                Log.w(TAG, "onSurfaceCreated skipped: " + t.getMessage());
            } catch (Throwable ignored) {}
        }
    }

    /**
     * Called from LauncherActivity.startGame() BEFORE launching GTAVNativeActivity.
     *
     * Terminates any lingering :game process belonging to this package and waits briefly
     * (up to ~120ms in 20ms steps) so Android never reuses a stale GTAVNativeActivity / libgtav.so
     * process whose static engine guards have already locked in an older resolution or graphics config.
     */
    public static void killStaleGameProcess(Context ctx) {
        if (ctx == null) return;
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) return;
            String pkg = ctx.getPackageName();
            int myPid = Process.myPid();

            boolean killedAny = false;
            List<ActivityManager.RunningAppProcessInfo> procs = am.getRunningAppProcesses();
            if (procs != null) {
                for (int i = 0; i < procs.size(); i++) {
                    ActivityManager.RunningAppProcessInfo p = procs.get(i);
                    if (p != null && isOwnGameProcess(p.processName, pkg, p.pid, myPid)) {
                        Process.killProcess(p.pid);
                        killedAny = true;
                        try {
                            Log.i(TAG, "Killed stale :game process pid=" + p.pid + " (" + p.processName + ")");
                        } catch (Throwable ignored) {}
                    }
                }
            }
            if (!killedAny) return;

            for (int attempt = 0; attempt < 12; attempt++) {
                if (!hasLiveGameProcess(am, pkg, myPid)) {
                    break;
                }
                try {
                    Thread.sleep(10L);
                } catch (InterruptedException ie) {
                    Thread.currentThread().interrupt();
                    break;
                }
            }
        } catch (Throwable t) {
            try {
                Log.w(TAG, "killStaleGameProcess error: " + t.getMessage());
            } catch (Throwable ignored) {}
        }
    }

    /**
     * Symmetrical CLI override check for both -width and -height tokens.
     */
    public static boolean hasResolutionOverrideInCli(String cli) {
        return CustomGraphicsHelper.hasCliFlag(cli, "-width")
                || CustomGraphicsHelper.hasCliFlag(cli, "-height");
    }

    /**
     * Safely resolves the user's saved Custom Resolution from SharedPreferences.
     *
     * Returns null when Custom Resolution is disabled or has invalid (<= 0) saved dimensions.
     * Otherwise clamps into valid even bounds [CUSTOM_MIN_W..maxW] x [CUSTOM_MIN_H..maxH],
     * preserving the user's aspect ratio if scaled down to fit a changed native display size
     * (e.g., Samsung Game Booster, MIUI Game Turbo, dynamic resolution, or foldables), and
     * shows a brief non-blocking Toast (if ctx != null) when adjustment occurred.
     */
    public static int[] resolveCustomResolutionSafe(Context ctx, SharedPreferences prefs, int nativeW, int nativeH) {
        if (prefs == null) return null;
        boolean enabled;
        int rawW;
        int rawH;
        try {
            enabled = prefs.getBoolean(PREF_CUSTOM_RES_ENABLED, false);
            rawW = prefs.getInt(PREF_CUSTOM_RES_WIDTH, 0);
            rawH = prefs.getInt(PREF_CUSTOM_RES_HEIGHT, 0);
        } catch (Throwable ignored) {
            return null;
        }
        if (!enabled || rawW <= 0 || rawH <= 0) {
            return null;
        }

        int maxW = (nativeW > 0)
                ? Math.min(SURFACE_MAX_W, Math.max(CUSTOM_MIN_W, nativeW & ~1))
                : SURFACE_MAX_W;
        int maxH = (nativeH > 0)
                ? Math.min(SURFACE_MAX_H, Math.max(CUSTOM_MIN_H, nativeH & ~1))
                : SURFACE_MAX_H;

        int w = rawW;
        int h = rawH;
        if (w > maxW || h > maxH) {
            double scale = Math.min((double) maxW / (double) w, (double) maxH / (double) h);
            w = roundToEven(w * scale);
            h = roundToEven(h * scale);
        } else {
            w = w & ~1;
            h = h & ~1;
        }

        if (w < CUSTOM_MIN_W) w = CUSTOM_MIN_W;
        if (h < CUSTOM_MIN_H) h = CUSTOM_MIN_H;
        if (w > maxW) w = maxW;
        if (h > maxH) h = maxH;
        w = w & ~1;
        h = h & ~1;

        if (w != rawW || h != rawH) {
            try {
                Log.i(TAG, "Custom resolution adjusted " + rawW + "x" + rawH + " -> " + w + "x" + h
                        + " (display " + nativeW + "x" + nativeH + ")");
            } catch (Throwable ignored) {}
            if (ctx != null) {
                String msg = D4TLocale.pick(
                        "Custom Resolution adjusted to " + w + "\u00d7" + h,
                        "Custom Resolution disesuaikan ke " + w + "\u00d7" + h);
                showShortToast(ctx, msg);
            }
        }
        return new int[] { w, h };
    }

    /**
     * Attaches an OnEditorActionListener so keyboard Done / Go / Enter submits the dialog
     * by triggering applyButton.performClick() whenever applyButton is enabled.
     */
    public static void attachDoneAction(EditText editText, final View applyButton) {
        if (editText == null || applyButton == null) return;
        try {
            editText.setOnEditorActionListener(new TextView.OnEditorActionListener() {
                @Override
                public boolean onEditorAction(TextView v, int actionId, KeyEvent event) {
                    if (event != null && event.getAction() != KeyEvent.ACTION_DOWN) {
                        int kc = event.getKeyCode();
                        return kc == KeyEvent.KEYCODE_ENTER || kc == KeyEvent.KEYCODE_NUMPAD_ENTER;
                    }
                    boolean isDoneOrGo = (actionId == EditorInfo.IME_ACTION_DONE
                            || actionId == EditorInfo.IME_ACTION_GO);
                    boolean isEnter = (event != null
                            && (event.getKeyCode() == KeyEvent.KEYCODE_ENTER
                                || event.getKeyCode() == KeyEvent.KEYCODE_NUMPAD_ENTER));
                    if (isDoneOrGo || isEnter) {
                        if (applyButton.isEnabled()) {
                            applyButton.performClick();
                        }
                        return true;
                    }
                    return false;
                }
            });
        } catch (Throwable ignored) {}
    }

    /**
     * Returns a short user-facing conflict warning (or null if none) when Custom Ratio is active
     * and/or commandline.txt sets -width/-height, so CustomResDialog can inform the user clearly.
     */
    public static String getResolutionConflictWarning(Context ctx, SharedPreferences prefs, File commandLineFile) {
        boolean ratioActive = isCustomRatioActive(ctx, prefs);
        File cmdFile = (commandLineFile != null) ? commandLineFile : resolveCommandLineFile(ctx);
        boolean cliOverride = false;
        if (cmdFile != null && cmdFile.isFile()) {
            String cli = CustomGraphicsHelper.combineUserCommandLine(cmdFile, null);
            cliOverride = hasResolutionOverrideInCli(cli);
        }
        if (!ratioActive && !cliOverride) {
            return null;
        }
        if (ratioActive && cliOverride) {
            return D4TLocale.pick(
                    "Custom Ratio is active & commandline.txt sets -width/-height \u2014 both override Custom Resolution.",
                    "Custom Ratio aktif & commandline.txt berisi -width/-height \u2014 menimpa Custom Resolution.");
        }
        if (ratioActive) {
            return D4TLocale.pick(
                    "Custom Ratio is active \u2014 it will adjust/override Custom Resolution.",
                    "Custom Ratio aktif \u2014 akan menyesuaikan/menimpa Custom Resolution.");
        }
        return D4TLocale.pick(
                "commandline.txt contains -width/-height \u2014 it overrides Custom Resolution.",
                "commandline.txt berisi -width/-height \u2014 menimpa Custom Resolution.");
    }

    /**
     * Parses -width=W and -height=H from a CLI string, validates bounds
     * [SURFACE_MIN_W..SURFACE_MAX_W] x [SURFACE_MIN_H..SURFACE_MAX_H], and forces even dimensions.
     * Returns int[2]{w, h} or null if absent/invalid.
     */
    public static int[] parseResolutionArgs(String args) {
        if (args == null || args.isEmpty()) return null;
        int w = parseLastIntFlag(PAT_WIDTH, args);
        int h = parseLastIntFlag(PAT_HEIGHT, args);
        if (w < SURFACE_MIN_W || h < SURFACE_MIN_H || w > SURFACE_MAX_W || h > SURFACE_MAX_H) {
            return null;
        }
        return new int[] { w & ~1, h & ~1 };
    }

    static boolean isOwnGameProcess(String processName, String pkg, int pid, int myPid) {
        if (processName == null || pid <= 0 || pid == myPid) return false;
        if (!processName.endsWith(":game")) return false;
        if (pkg != null && !pkg.isEmpty()) {
            return processName.equals(pkg + ":game");
        }
        return true;
    }

    static boolean isCustomRatioActive(Context ctx, SharedPreferences prefs) {
        if (prefs != null) {
            try {
                if (prefs.getBoolean(CustomRatio.PREF_ENABLED, false)) {
                    float w = prefs.getFloat(CustomRatio.PREF_W, 16f);
                    float h = prefs.getFloat(CustomRatio.PREF_H, 9f);
                    if (w > 0f && h > 0f) {
                        float r = w / h;
                        if (r >= 0.5f && r <= 4.5f) return true;
                    }
                }
            } catch (Throwable ignored) {}
        }
        if (ctx != null) {
            try {
                float r = CustomRatio.readRatioFile(ctx);
                if (r >= 0.5f && r <= 4.5f) return true;
            } catch (Throwable ignored) {}
            if (prefs == null) {
                try {
                    CustomRatio cr = CustomRatio.load(ctx);
                    if (cr != null && cr.enabled && cr.aspectValue() >= 0.5f) return true;
                } catch (Throwable ignored) {}
            }
        }
        return false;
    }

    /**
     * Resolves the effective render resolution (-width / -height) from GTAV_EXTRA_ARGS
     * (authoritative after CustomRatio.prepareBeforeNativeCreate), Intent "args", or
     * <GTAV_USER_DIR>/commandline.txt.
     */
    public static int[] resolveRequestedSurfaceSize(Activity activity) {
        String envArgs = readEnv("GTAV_EXTRA_ARGS");
        String intentArgs = null;
        if (activity != null) {
            try {
                Intent intent = activity.getIntent();
                intentArgs = (intent != null) ? intent.getStringExtra("args") : null;
            } catch (Throwable ignored) {}
        }
        File cmdFile = null;
        String userDir = readEnv("GTAV_USER_DIR");
        if (userDir != null && !userDir.isEmpty()) {
            cmdFile = new File(userDir, "commandline.txt");
        } else if (activity != null) {
            cmdFile = resolveCommandLineFile(activity);
        }
        return resolveRequestedSurfaceSize(envArgs, intentArgs, cmdFile);
    }

    /**
     * Pure resolution lookup helper (also directly unit-testable outside Android runtime).
     */
    public static int[] resolveRequestedSurfaceSize(String envArgs, String intentArgs, File commandLineFile) {
        int[] dims = parseResolutionArgs(envArgs);
        if (dims != null) return dims;

        dims = parseResolutionArgs(intentArgs);
        if (dims != null) return dims;

        if (commandLineFile != null && commandLineFile.isFile()) {
            try {
                String cli = CustomGraphicsHelper.combineUserCommandLine(commandLineFile, null);
                return parseResolutionArgs(cli);
            } catch (Throwable ignored) {}
        }
        return null;
    }

    private static String readEnv(String name) {
        try {
            String v = Os.getenv(name);
            if (v != null && !v.isEmpty()) return v;
        } catch (Throwable ignored) {}
        try {
            String v = System.getenv(name);
            if (v != null && !v.isEmpty()) return v;
        } catch (Throwable ignored) {}
        return null;
    }

    private static int parseLastIntFlag(Pattern pattern, String input) {
        int val = -1;
        Matcher m = pattern.matcher(input);
        while (m.find()) {
            try {
                int parsed = Integer.parseInt(m.group(1));
                if (parsed > 0) {
                    val = parsed;
                }
            } catch (Throwable ignored) {}
        }
        return val;
    }

    private static boolean hasLiveGameProcess(ActivityManager am, String pkg, int myPid) {
        try {
            List<ActivityManager.RunningAppProcessInfo> procs = am.getRunningAppProcesses();
            if (procs == null) return false;
            for (int i = 0; i < procs.size(); i++) {
                ActivityManager.RunningAppProcessInfo p = procs.get(i);
                if (p != null && isOwnGameProcess(p.processName, pkg, p.pid, myPid)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static File resolveCommandLineFile(Context ctx) {
        if (ctx == null) return null;
        try {
            Field f = ctx.getClass().getDeclaredField("commandLineFile");
            f.setAccessible(true);
            Object val = f.get(ctx);
            if (val instanceof File) {
                return (File) val;
            }
        } catch (Throwable ignored) {}
        try {
            Class<?> gf = Class.forName("com.thegwchr.fuzzy.GameFolders");
            Method m = gf.getDeclaredMethod("user", Context.class);
            m.setAccessible(true);
            Object dir = m.invoke(null, ctx);
            if (dir instanceof File) {
                return new File((File) dir, "commandline.txt");
            }
        } catch (Throwable ignored) {}
        return null;
    }

    private static int roundToEven(double v) {
        if (Double.isNaN(v) || v <= 0.0) return 0;
        if (v >= 1000000.0) return 1000000;
        int even = ((int) Math.round(v / 2.0)) << 1;
        return Math.max(0, even);
    }

    private static void showShortToast(final Context ctx, final String msg) {
        if (ctx == null || msg == null || msg.isEmpty()) return;
        try {
            Context app = ctx.getApplicationContext();
            final Context target = (app != null) ? app : ctx;
            if (Looper.myLooper() == Looper.getMainLooper()) {
                Toast.makeText(target, msg, Toast.LENGTH_SHORT).show();
            } else {
                new Handler(Looper.getMainLooper()).post(new Runnable() {
                    @Override
                    public void run() {
                        try {
                            Toast.makeText(target, msg, Toast.LENGTH_SHORT).show();
                        } catch (Throwable ignored) {}
                    }
                });
            }
        } catch (Throwable ignored) {}
    }
}
