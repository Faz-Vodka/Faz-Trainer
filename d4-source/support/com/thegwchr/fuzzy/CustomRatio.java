package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.NativeActivity;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.PixelFormat;
import android.graphics.Point;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.os.Build;
import android.system.Os;
import android.util.DisplayMetrics;
import android.util.Log;
import android.view.Display;
import android.view.Gravity;
import android.view.SurfaceHolder;
import android.view.SurfaceView;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.view.WindowManager;
import android.widget.FrameLayout;
import android.widget.LinearLayout;
import com.d4trainer.plus.CustomGraphicsHelper;
import com.d4trainer.plus.D4ExtBridge;
import com.d4trainer.plus.DisplayLaunchHelper;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileOutputStream;
import java.io.FileReader;
import java.nio.charset.StandardCharsets;
import java.util.Locale;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

/**
 * Custom Screen Aspect Ratio manager.
 * Persists ratio + display mode (fit / stretch) to both SharedPreferences ("launcher") and
 * <filesDir>/d4t_custom_ratio.txt so Launcher, :game (GTAVNativeActivity + libd4ext.so), and
 * :trainer stay 100% synchronized across processes.
 */
public final class CustomRatio {
    public static final String PREF_ENABLED = "custom_ratio_enabled";
    public static final String PREF_W       = "custom_ratio_w";
    public static final String PREF_H       = "custom_ratio_h";
    public static final String PREF_MODE    = "custom_ratio_mode";
    public static final String MODE_FIT     = "fit";
    public static final String MODE_STRETCH = "stretch";
    public static final String FILE_NAME    = "d4t_custom_ratio.txt";

    private static final String TAG = "D4CustomRatio";
    private static final Pattern PAT_WIDTH  = Pattern.compile("(?i)(?:^|\\s)-width=(\\d+)(?=$|\\s)");
    private static final Pattern PAT_HEIGHT = Pattern.compile("(?i)(?:^|\\s)-height=(\\d+)(?=$|\\s)");

    private static volatile GtaFrontend.Row sRatioRow;

    // Active :game session viewport state (used by GTAVNativeActivity)
    private static volatile Activity sActiveActivity;
    private static volatile SurfaceHolder sFramedHolder;
    private static volatile boolean sFramedActive;
    private static volatile float sSessionRatio;
    private static volatile int sSessionWinW;
    private static volatile int sSessionWinH;
    private static volatile int sSessionOffX;
    private static volatile int sSessionOffY;

    public final boolean enabled;
    public final float ratioW;
    public final float ratioH;
    public final String mode;

    public CustomRatio(boolean enabled, float ratioW, float ratioH) {
        this(enabled, ratioW, ratioH, MODE_FIT);
    }

    public CustomRatio(boolean enabled, float ratioW, float ratioH, String mode) {
        this.enabled = enabled;
        this.ratioW = ratioW;
        this.ratioH = ratioH;
        this.mode = MODE_STRETCH.equalsIgnoreCase(mode) ? MODE_STRETCH : MODE_FIT;
    }

    public boolean isStretchMode() {
        return MODE_STRETCH.equals(mode);
    }

    public float aspectValue() {
        if (!enabled || ratioW <= 0f || ratioH <= 0f) return 0f;
        return ratioW / ratioH;
    }

    public String formatValue() {
        if (!enabled || ratioW <= 0f || ratioH <= 0f) {
            return "AUTO";
        }
        String wStr = (ratioW == Math.floor(ratioW)) ? String.valueOf((int) ratioW) : String.format(Locale.US, "%.2f", ratioW);
        String hStr = (ratioH == Math.floor(ratioH)) ? String.valueOf((int) ratioH) : String.format(Locale.US, "%.2f", ratioH);
        return isStretchMode() ? (wStr + ":" + hStr + " · FILL") : (wStr + ":" + hStr);
    }

    public static CustomRatio load(Context ctx) {
        if (ctx == null) return new CustomRatio(false, 16f, 9f, MODE_FIT);
        try {
            SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
            boolean en = sp.getBoolean(PREF_ENABLED, false);
            float w = sp.getFloat(PREF_W, 16f);
            float h = sp.getFloat(PREF_H, 9f);
            String mode = sp.getString(PREF_MODE, MODE_FIT);
            if (!en || w <= 0f || h <= 0f) return new CustomRatio(false, 16f, 9f, mode);
            return new CustomRatio(true, w, h, mode);
        } catch (Throwable t) {
            return new CustomRatio(false, 16f, 9f, MODE_FIT);
        }
    }

    public static void save(Context ctx, boolean enabled, float w, float h) {
        CustomRatio prev = load(ctx);
        save(ctx, enabled, w, h, prev.mode);
    }

    public static void save(Context ctx, boolean enabled, float w, float h, String mode) {
        if (ctx == null) return;
        String normMode = MODE_STRETCH.equalsIgnoreCase(mode) ? MODE_STRETCH : MODE_FIT;
        SharedPreferences sp = ctx.getSharedPreferences("launcher", Context.MODE_PRIVATE);
        sp.edit()
                .putBoolean(PREF_ENABLED, enabled)
                .putFloat(PREF_W, w)
                .putFloat(PREF_H, h)
                .putString(PREF_MODE, normMode)
                .apply();
        writeRatioFile(ctx, enabled && w > 0f && h > 0f ? (w / h) : 0f, normMode);
        refreshRow(ctx);
    }

    public static void writeRatioFile(Context ctx, float ratio) {
        writeRatioFile(ctx, ratio, load(ctx).mode);
    }

    public static void writeRatioFile(Context ctx, float ratio, String mode) {
        if (ctx == null) return;
        try {
            File f = new File(ctx.getFilesDir(), FILE_NAME);
            if (ratio <= 0.01f) {
                if (f.exists()) f.delete();
            } else {
                String normMode = MODE_STRETCH.equalsIgnoreCase(mode) ? MODE_STRETCH : MODE_FIT;
                try (FileOutputStream fos = new FileOutputStream(f)) {
                    String s = String.format(Locale.US, "%.6f\n%s\n", ratio, normMode);
                    fos.write(s.getBytes(StandardCharsets.UTF_8));
                    fos.flush();
                }
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Reads both aspect ratio (line 1) and display mode (line 2) from d4t_custom_ratio.txt
     * in a single file open / BufferedReader pass (zero redundant I/O).
     */
    public static float readRatioAndModeFile(Context ctx, String[] modeOut) {
        if (modeOut != null && modeOut.length > 0) {
            modeOut[0] = MODE_FIT;
        }
        if (ctx == null) return 0f;
        try {
            File f = new File(ctx.getFilesDir(), FILE_NAME);
            if (!f.exists()) return 0f;
            try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                String line = br.readLine();
                if (line != null) {
                    float r = Float.parseFloat(line.trim());
                    if (r >= 0.5f && r <= 4.5f) {
                        if (modeOut != null && modeOut.length > 0) {
                            String modeLine = br.readLine();
                            if (modeLine != null && MODE_STRETCH.equalsIgnoreCase(modeLine.trim())) {
                                modeOut[0] = MODE_STRETCH;
                            }
                        }
                        return r;
                    }
                }
            }
        } catch (Throwable ignored) {}
        return 0f;
    }

    public static float readRatioFile(Context ctx) {
        return readRatioAndModeFile(ctx, null);
    }

    public static String readModeFile(Context ctx) {
        if (ctx == null) return MODE_FIT;
        try {
            File f = new File(ctx.getFilesDir(), FILE_NAME);
            if (!f.exists()) return load(ctx).mode;
            try (BufferedReader br = new BufferedReader(new FileReader(f))) {
                br.readLine(); // skip ratio line
                String modeLine = br.readLine();
                if (modeLine != null && MODE_STRETCH.equalsIgnoreCase(modeLine.trim())) {
                    return MODE_STRETCH;
                }
                return MODE_FIT;
            }
        } catch (Throwable ignored) {}
        return MODE_FIT;
    }

    public static void refreshRow(Context ctx) {
        GtaFrontend.Row row = sRatioRow;
        if (row != null && ctx != null) {
            CustomRatio cr = load(ctx);
            row.label.setText("CUSTOM RATIO");
            row.value.setText(cr.formatValue());
        }
    }

    /**
     * Attached directly below CUSTOM RESOLUTION inside LauncherActivity.addResolutionAndCustomRow().
     */
    public static void attachRow(final LauncherActivity activity, LinearLayout parent) {
        attachRow(activity, parent, null, null);
    }

    public static GtaFrontend.Row attachRow(
            final LauncherActivity activity,
            LinearLayout parent,
            java.util.List<GtaFrontend.Row> settingRows,
            java.util.Map<GtaFrontend.Row, String> settingKeys) {
        if (activity == null || parent == null) return null;
        final GtaFrontend.Row row = new GtaFrontend.Row(activity, "CUSTOM RATIO");
        row.value.setText(load(activity).formatValue());
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                CustomRatioDialog.show(activity);
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = GtaFrontend.dp(activity, 5f);
        parent.addView(row, lp);
        if (settingRows != null) settingRows.add(row);
        if (settingKeys != null) settingKeys.put(row, "custom_ratio");
        sRatioRow = row;
        return row;
    }

    /**
     * Returns real physical landscape screen size [width, height], even-aligned.
     */
    public static int[] getPhysicalLandscapeSize(Context ctx) {
        int w = 0;
        int h = 0;
        if (ctx != null) {
            try {
                WindowManager wm = (WindowManager) ctx.getSystemService(Context.WINDOW_SERVICE);
                if (wm != null) {
                    if (Build.VERSION.SDK_INT >= 30) {
                        Rect b = wm.getMaximumWindowMetrics().getBounds();
                        w = b.width();
                        h = b.height();
                    } else {
                        Display d = wm.getDefaultDisplay();
                        if (d != null) {
                            Point pt = new Point();
                            d.getRealSize(pt);
                            w = pt.x;
                            h = pt.y;
                        }
                    }
                }
            } catch (Throwable ignored) {}
            if (w <= 0 || h <= 0) {
                try {
                    DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
                    w = dm.widthPixels;
                    h = dm.heightPixels;
                } catch (Throwable ignored) {}
            }
        }
        int lw = Math.max(w, h) & ~1;
        int lh = Math.min(w, h) & ~1;
        if (lw < 640 || lh < 360) {
            lw = 1920;
            lh = 1080;
        }
        return new int[]{lw, lh};
    }

    /**
     * Fits exact aspect ratio inside (boundW, boundH) without exceeding either dimension.
     * Guarantees <= pixel count (lighter GPU load) and even-aligned dimensions.
     */
    public static int[] computeFittedSize(int boundW, int boundH, float ratio) {
        int bw = Math.max(320, boundW & ~1);
        int bh = Math.max(180, boundH & ~1);
        float cur = (float) bw / (float) bh;
        int outW;
        int outH;
        if (cur > ratio) {
            outH = bh;
            outW = Math.round(outH * ratio) & ~1;
        } else {
            outW = bw;
            outH = Math.round(outW / ratio) & ~1;
        }
        if (outW > bw) {
            outW = bw;
            outH = Math.round(outW / ratio) & ~1;
        }
        if (outH > bh) {
            outH = bh;
            outW = Math.round(outH * ratio) & ~1;
        }
        outW = Math.max(320, outW & ~1);
        outH = Math.max(180, outH & ~1);
        return new int[]{outW, outH};
    }

    /**
     * Adjusts launch resolution string ("WxH") in LauncherActivity.settingsArgs whenever Custom Ratio
     * is active (works with Default, Resolution presets, Native, AND Custom Resolution).
     */
    public static String applyToLaunchResolution(Context ctx, String res) {
        CustomRatio cr = load(ctx);
        float ratio = cr.aspectValue();
        writeRatioFile(ctx, ratio, cr.mode);
        if (!cr.enabled || ratio < 0.5f || ratio > 4.5f) return res;

        int[] phys = getPhysicalLandscapeSize(ctx);
        int[] win = computeFittedSize(phys[0], phys[1], ratio);
        int boundW = cr.isStretchMode() ? phys[0] : win[0];
        int boundH = cr.isStretchMode() ? phys[1] : win[1];

        int baseW = 0;
        int baseH = 0;
        if (res != null && res.contains("x")) {
            String[] parts = res.split("x");
            if (parts.length == 2) {
                try {
                    baseW = Integer.parseInt(parts[0].trim());
                    baseH = Integer.parseInt(parts[1].trim());
                } catch (Throwable ignored) {}
            }
        }
        if (baseW < 320 || baseH < 180) {
            baseW = boundW;
            baseH = boundH;
        }
        baseW = Math.min(baseW, boundW);
        baseH = Math.min(baseH, boundH);
        int[] fitted = computeFittedSize(baseW, baseH, ratio);
        return fitted[0] + "x" + fitted[1];
    }

    /**
     * Called in GTAVNativeActivity.onCreate() BEFORE super.onCreate(savedInstanceState).
     * Sets GTAV_DISPLAY_WIDTH/HEIGHT and ensures GTAV_EXTRA_ARGS (-width/-height) match Custom Ratio
     * BEFORE libgtav.so starts its native engine thread.
     */
    public static void prepareBeforeNativeCreate(Activity activity) {
        sActiveActivity = activity;
        sFramedHolder = null;
        sFramedActive = false;
        sSessionRatio = 0f;
        sSessionWinW = 0;
        sSessionWinH = 0;
        sSessionOffX = 0;
        sSessionOffY = 0;
        if (activity == null) return;

        String[] modeHolder = new String[1];
        float ratio = readRatioAndModeFile(activity, modeHolder);
        String mode = modeHolder[0];
        if (ratio < 0.5f || ratio > 4.5f) {
            CustomRatio cr = load(activity);
            if (cr.enabled) {
                ratio = cr.aspectValue();
                mode = cr.mode;
                writeRatioFile(activity, ratio, mode);
            }
        }
        if (ratio < 0.5f || ratio > 4.5f) return;

        int[] phys = getPhysicalLandscapeSize(activity);
        int[] win = computeFittedSize(phys[0], phys[1], ratio);
        boolean stretch = MODE_STRETCH.equalsIgnoreCase(mode);
        int offX = Math.max(0, (phys[0] - win[0]) / 2);
        int offY = Math.max(0, (phys[1] - win[1]) / 2);

        sSessionRatio = ratio;
        sSessionWinW = win[0];
        sSessionWinH = win[1];
        sSessionOffX = stretch ? 0 : offX;
        sSessionOffY = stretch ? 0 : offY;
        sFramedActive = !stretch && (offX > 1 || offY > 1);

        try {
            Os.setenv("GTAV_DISPLAY_WIDTH", Integer.toString(win[0]), true);
            Os.setenv("GTAV_DISPLAY_HEIGHT", Integer.toString(win[1]), true);
        } catch (Throwable ignored) {}

        // Ensure GTAV_EXTRA_ARGS has exact aspect-matched -width= and -height= (covers OpenIV / direct launch too)
        // without overwriting explicit -width/-height overrides in user's commandline.txt.
        try {
            String extra = readEnv("GTAV_EXTRA_ARGS");
            String cmdLineCli = readCommandLineForActivity(activity);
            String updated = computeAdjustedExtraArgs(
                    extra, cmdLineCli, phys[0], phys[1], win[0], win[1], ratio, stretch);
            if (updated != null) {
                Os.setenv("GTAV_EXTRA_ARGS", updated, true);
            }
        } catch (Throwable ignored) {}
    }

    /**
     * Pure helper for computing adjusted GTAV_EXTRA_ARGS in prepareBeforeNativeCreate().
     * Returns the updated args string if GTAV_EXTRA_ARGS should be updated, or null to keep it unchanged
     * (including whenever commandline.txt specifies -width or -height).
     */
    static String computeAdjustedExtraArgs(
            String extra, String cmdLineCli, int physW, int physH, int winW, int winH, float ratio, boolean stretch) {
        if (DisplayLaunchHelper.hasResolutionOverrideInCli(cmdLineCli)) {
            return null;
        }
        int boundW = stretch ? physW : winW;
        int boundH = stretch ? physH : winH;
        String safeExtra = (extra != null) ? extra : "";

        Matcher mw = PAT_WIDTH.matcher(safeExtra);
        Matcher mh = PAT_HEIGHT.matcher(safeExtra);
        boolean hasW = mw.find();
        boolean hasH = mh.find();

        if (hasW && hasH) {
            int curW = Integer.parseInt(mw.group(1));
            int curH = Integer.parseInt(mh.group(1));
            float curRatio = (curH > 0) ? ((float) curW / (float) curH) : 0f;
            if (Math.abs(curRatio - ratio) > 0.03f || curW > boundW || curH > boundH) {
                int[] fit = computeFittedSize(Math.min(curW, boundW), Math.min(curH, boundH), ratio);
                return safeExtra
                        .replaceFirst("(?i)(^|\\s)-width=\\d+(?=$|\\s)", "$1-width=" + fit[0])
                        .replaceFirst("(?i)(^|\\s)-height=\\d+(?=$|\\s)", "$1-height=" + fit[1]);
            }
            return null;
        }
        if (hasW || hasH || DisplayLaunchHelper.hasResolutionOverrideInCli(safeExtra)) {
            return null;
        }
        // Lightweight default render budget matching stock defaultResolution (~half height, min 600p)
        int defH = Math.min(boundH, Math.max(600, physH / 2));
        int defW = Math.min(boundW, Math.round(defH * ratio) & ~1);
        int[] fit = computeFittedSize(defW, defH, ratio);
        String trimmed = safeExtra.trim();
        String added = "-width=" + fit[0] + " -height=" + fit[1];
        return trimmed.isEmpty() ? added : (trimmed + " " + added);
    }

    private static String readCommandLineForActivity(Context ctx) {
        File cmdFile = null;
        String userDir = readEnv("GTAV_USER_DIR");
        if (userDir != null && !userDir.isEmpty()) {
            cmdFile = new File(userDir, "commandline.txt");
        } else if (ctx != null) {
            try {
                File dir = GameFolders.user(ctx);
                if (dir != null) {
                    cmdFile = new File(dir, "commandline.txt");
                }
            } catch (Throwable ignored) {}
        }
        if (cmdFile == null || !cmdFile.isFile()) {
            return "";
        }
        return CustomGraphicsHelper.combineUserCommandLine(cmdFile, null);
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

    /**
     * Called in GTAVNativeActivity.onCreate() IMMEDIATELY AFTER super.onCreate(savedInstanceState).
     * In Fit mode, hosts a centered hardware SurfaceView of exact aspect dimensions (sSessionWinW x sSessionWinH)
     * inside a solid pure-black fullscreen backdrop with zero extra GPU passes, and syncs exact touch offsets
     * + native MonitorConfiguration override to libd4ext.so.
     */
    public static void installAfterNativeCreate(final NativeActivity activity) {
        if (activity == null || sSessionRatio < 0.5f) return;

        try {
            Window window = activity.getWindow();
            if (window != null) {
                window.setBackgroundDrawable(new ColorDrawable(Color.BLACK));
                if (Build.VERSION.SDK_INT >= 28) {
                    WindowManager.LayoutParams lp = window.getAttributes();
                    if (lp != null) {
                        lp.layoutInDisplayCutoutMode = WindowManager.LayoutParams.LAYOUT_IN_DISPLAY_CUTOUT_MODE_SHORT_EDGES;
                        window.setAttributes(lp);
                    }
                }
            }
        } catch (Throwable ignored) {}

        if (sFramedActive && sSessionWinW >= 320 && sSessionWinH >= 180) {
            try {
                Window window = activity.getWindow();
                if (window != null) {
                    // Release NativeActivity's window surface capture so DecorView draws crisp black bars
                    // and our centered SurfaceView provides the exact-aspect ANativeWindow to Vulkan!
                    window.takeSurface(null);
                    // RGBA_8888 ensures SurfaceView's PorterDuff.CLEAR punches a transparent hole cleanly
                    // even when hardwareAccelerated="false".
                    window.setFormat(PixelFormat.RGBA_8888);
                }

                ViewGroup content = (ViewGroup) activity.findViewById(android.R.id.content);
                if (content != null) {
                    content.setBackgroundColor(Color.BLACK);

                    // Keep NativeContentView attached and centered so NativeActivity.onGlobalLayout / IME work seamlessly
                    if (content.getChildCount() > 0) {
                        View nativeContent = content.getChildAt(0);
                        nativeContent.setBackground(null);
                        nativeContent.setWillNotDraw(true);
                        nativeContent.setLayoutParams(new FrameLayout.LayoutParams(
                                sSessionWinW, sSessionWinH, Gravity.CENTER));
                    }

                    final SurfaceView sv = new SurfaceView(activity);
                    SurfaceHolder svHolder = sv.getHolder();
                    svHolder.setFormat(PixelFormat.RGBA_8888);
                    applyFramedFixedSize(activity, svHolder);
                    sFramedHolder = svHolder;

                    svHolder.addCallback(new SurfaceHolder.Callback2() {
                        @Override
                        public void surfaceCreated(SurfaceHolder holder) {
                            activity.surfaceCreated(holder);
                        }

                        @Override
                        public void surfaceChanged(SurfaceHolder holder, int format, int width, int height) {
                            activity.surfaceChanged(holder, format, width, height);
                        }

                        @Override
                        public void surfaceRedrawNeeded(SurfaceHolder holder) {
                            activity.surfaceRedrawNeeded(holder);
                        }

                        @Override
                        public void surfaceDestroyed(SurfaceHolder holder) {
                            activity.surfaceDestroyed(holder);
                        }
                    });

                    // Measure exact laid-out screen offset & frame size so touch controls and hitboxes align to 0.0px
                    sv.addOnLayoutChangeListener(new View.OnLayoutChangeListener() {
                        private final int[] loc = new int[2];

                        @Override
                        public void onLayoutChange(View v, int l, int t, int r, int b,
                                                   int ol, int ot, int or, int ob) {
                            v.getLocationInWindow(loc);
                            int vw = v.getWidth();
                            int vh = v.getHeight();
                            sSessionOffX = loc[0];
                            sSessionOffY = loc[1];
                            if (vw >= 320 && vh >= 180) {
                                sSessionWinW = vw;
                                sSessionWinH = vh;
                            }
                            D4ExtBridge.setTouchViewport((float) loc[0], (float) loc[1], sSessionWinW, sSessionWinH);
                        }
                    });

                    // Install native touch viewport hook BEFORE attaching sv so onNativeWindowCreated sees exact frame size
                    D4ExtBridge.setTouchViewport((float) sSessionOffX, (float) sSessionOffY, sSessionWinW, sSessionWinH);

                    FrameLayout.LayoutParams svLp = new FrameLayout.LayoutParams(
                            sSessionWinW, sSessionWinH, Gravity.CENTER);
                    content.addView(sv, 0, svLp);
                }
            } catch (Throwable ignored) {
                // Fallback gracefully to fullscreen surface if anything unexpected occurs
                sFramedActive = false;
                sFramedHolder = null;
                sSessionOffX = 0;
                sSessionOffY = 0;
            }
        }

        // Sync touch viewport + native MonitorConfiguration aspect override immediately (libgtav.so is already mapped!)
        try {
            if (sFramedActive && sSessionWinW >= 320 && sSessionWinH >= 180) {
                D4ExtBridge.setTouchViewport((float) sSessionOffX, (float) sSessionOffY, sSessionWinW, sSessionWinH);
            } else {
                int[] phys = getPhysicalLandscapeSize(activity);
                D4ExtBridge.setTouchViewport(0f, 0f, phys[0], phys[1]);
            }
        } catch (Throwable ignored) {}
        D4ExtBridge.setAspectRatio(sSessionRatio);
    }

    /**
     * Called from TouchOverlay.onDraw() instead of blindly scaling windowWidth/windowHeight across
     * the entire physical View. In Fit mode, translates into the centered game frame (sSessionOffX/Y,
     * sSessionWinW/H) so buttons stay crisp, circular, normal-sized, and 0.0px aligned with hitboxes.
     * Zero allocations per frame.
     */
    public static void applyTouchOverlayCanvasTransform(View view, Canvas canvas, float windowWidth, float windowHeight) {
        if (view == null || canvas == null || windowWidth <= 0f || windowHeight <= 0f) return;
        if (sFramedActive && sSessionWinW >= 320 && sSessionWinH >= 180) {
            if (sSessionOffX != 0 || sSessionOffY != 0) {
                canvas.translate((float) sSessionOffX, (float) sSessionOffY);
            }
            float sx = (float) sSessionWinW / windowWidth;
            float sy = (float) sSessionWinH / windowHeight;
            if (Math.abs(sx - 1.0f) > 0.001f || Math.abs(sy - 1.0f) > 0.001f) {
                canvas.scale(sx, sy);
            }
            return;
        }
        float vw = (float) view.getWidth();
        float vh = (float) view.getHeight();
        if (vw > 0f && vh > 0f) {
            float sx = vw / windowWidth;
            float sy = vh / windowHeight;
            if (Math.abs(sx - 1.0f) > 0.001f || Math.abs(sy - 1.0f) > 0.001f) {
                canvas.scale(sx, sy);
            }
        }
    }

    /**
     * Called from GTAVNativeActivity.publishDisplaySize() right after GTAV_DISPLAY_DPI is exported.
     * In letterboxed Fit modes where the game frame's shortest side shrinks below the physical display's
     * shortest side (e.g., 21:9 Fit on a 4:3 tablet), scales GTAV_DISPLAY_DPI proportionally so touch
     * buttons never crowd or overlap inside the shorter viewport.
     */
    public static void applyDisplayDpiEnv(Activity activity) {
        if (activity == null || !sFramedActive || sSessionWinW < 320 || sSessionWinH < 180) return;
        try {
            int[] phys = getPhysicalLandscapeSize(activity);
            int minPhys = Math.min(phys[0], phys[1]);
            int minWin = Math.min(sSessionWinW, sSessionWinH);
            if (minPhys <= 0 || minWin <= 0 || minWin >= minPhys) return;
            String curStr = readEnv("GTAV_DISPLAY_DPI");
            if (curStr == null || curStr.isEmpty()) return;
            float curDpi = Float.parseFloat(curStr.trim());
            if (curDpi <= 160.0f) return;
            float scaled = Math.max(160.0f, curDpi * ((float) minWin / (float) minPhys));
            Os.setenv("GTAV_DISPLAY_DPI", Float.toString(scaled), true);
        } catch (Throwable ignored) {}
    }

    /**
     * Returns true ONLY when Fit mode has an active framed SurfaceView owning the game surface.
     * In Stretch mode or when Custom Ratio is disabled, returns false so DisplayLaunchHelper
     * still applies SurfaceHolder.setFixedSize() to NativeActivity's window surface.
     */
    public static boolean isFramedActive() {
        return sFramedActive;
    }

    /**
     * Applies the resolved render resolution (-width / -height) to the framed Fit SurfaceView's
     * SurfaceHolder so rigid-extent Android Vulkan swapchains respect resolution scaling while
     * SurfaceFlinger/HWC scales the buffer into the exact sSessionWinW x sSessionWinH frame.
     */
    static boolean applyFramedFixedSize(Activity activity, SurfaceHolder holder) {
        if (activity == null || holder == null) return false;
        try {
            int[] dims = DisplayLaunchHelper.resolveRequestedSurfaceSize(activity);
            if (dims != null) {
                holder.setFixedSize(dims[0], dims[1]);
                try {
                    Log.i(TAG, "Framed SurfaceHolder.setFixedSize(" + dims[0] + ", " + dims[1]
                            + ") in " + sSessionWinW + "x" + sSessionWinH);
                } catch (Throwable ignored) {}
                return true;
            }
        } catch (Throwable ignored) {}
        return false;
    }

    /**
     * Guards GTAVNativeActivity's SurfaceHolder.Callback2 overrides so only the framed SurfaceView
     * delivers its ANativeWindow to NativeActivity when Fit framing is active.
     */
    public static boolean shouldForwardSurface(Activity activity, SurfaceHolder holder) {
        if (!sFramedActive || sActiveActivity != activity) {
            return true;
        }
        return holder != null && holder == sFramedHolder;
    }

    public static void clearFramedSurface(Activity activity) {
        if (sActiveActivity == activity) {
            sActiveActivity = null;
            sFramedHolder = null;
            sFramedActive = false;
        }
    }

    /**
     * Called from GTAVNativeActivity.publishDisplaySize() so GTAV_DISPLAY_WIDTH/HEIGHT stay synced
     * to the exact Custom Ratio dimensions instead of reverting to raw physical screen size.
     */
    public static void applyDisplayEnv(Activity activity) {
        if (activity == null) return;
        if (sSessionRatio >= 0.5f && sSessionWinW >= 320 && sSessionWinH >= 180) {
            try {
                Os.setenv("GTAV_DISPLAY_WIDTH", Integer.toString(sSessionWinW), true);
                Os.setenv("GTAV_DISPLAY_HEIGHT", Integer.toString(sSessionWinH), true);
            } catch (Throwable ignored) {}
            return;
        }
        float ratio = readRatioFile(activity);
        if (ratio < 0.5f || ratio > 4.5f) return;
        try {
            int[] phys = getPhysicalLandscapeSize(activity);
            int[] win = computeFittedSize(phys[0], phys[1], ratio);
            Os.setenv("GTAV_DISPLAY_WIDTH", Integer.toString(win[0]), true);
            Os.setenv("GTAV_DISPLAY_HEIGHT", Integer.toString(win[1]), true);
        } catch (Throwable ignored) {}
    }
}
