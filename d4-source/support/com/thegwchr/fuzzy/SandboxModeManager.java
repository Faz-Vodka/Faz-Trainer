package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Context;
import android.content.DialogInterface;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.AssetManager;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.system.Os;
import android.util.Log;
import android.view.View;
import android.widget.LinearLayout;
import android.widget.Toast;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Isolated SANDBOX 100% mode manager.
 *
 * Key guarantees:
 * - Dedicated user/save directory (<extFilesDir>/sandbox_userdata) completely separated from Story
 *   (including SGTA50015 autosaves and .bak files), sharing only the Vulkan shader cache.
 * - Automatically seeds sandbox_userdata/ from the genuine read-only 100% Ending C save bundled in
 *   assets/sandbox_save/ whenever sandbox_userdata/ has no valid SGTA5* save yet (triggered
 *   asynchronously on LauncherActivity.onCreate() and guaranteed atomically on launch).
 * - Existing Sandbox progress is NEVER overwritten on subsequent launches or app updates.
 * - Strictly blocked from ever being used in ONLINE mode.
 */
public final class SandboxModeManager {
    private static final String TAG = "SandboxModeManager";

    public static final int MODE_ONLINE  = 0;
    public static final int MODE_STORY   = 1;
    public static final int MODE_SANDBOX = 2;

    public static final String EXTRA_SANDBOX_MODE   = "d4tSandboxMode";
    public static final String PREF_LAUNCHER_MODE   = "launcher_mode";
    public static final String SANDBOX_USERDATA_DIR = "sandbox_userdata";
    public static final String TEMPLATE_ASSET_DIR   = "sandbox_save";
    public static final String TEMPLATE_EXT_DIR     = "sandbox_template";

    public static final String HERO_SUBTITLE        = "Grand Theft Auto V \u2022 Sandbox 100%";
    public static final String RESET_LABEL          = "Reset Sandbox";
    public static final String RESET_DESC           =
            "Reset Sandbox save back to the original 100% template. Does not affect Story saves.";

    private static final int MIN_SAVE_HEADER_BYTES = 0x108;
    private static final Object LOCK = new Object();
    private static final AtomicBoolean sAsyncInitRunning = new AtomicBoolean(false);
    private static final AtomicBoolean sResetRunning = new AtomicBoolean(false);

    private SandboxModeManager() {}

    /**
     * Lightweight background initialization invoked once from LauncherActivity.onCreate().
     * Creates sandbox_userdata/ and seeds the genuine bundled 100% Ending C save off the UI thread
     * so opening the launcher has zero main-thread disk I/O and SANDBOX is ready immediately.
     */
    public static void ensureInitializedAsync(Context ctx) {
        if (ctx == null) return;
        if (!sAsyncInitRunning.compareAndSet(false, true)) return;
        final Context appCtx = ctx.getApplicationContext() != null ? ctx.getApplicationContext() : ctx;
        Thread t = new Thread(new Runnable() {
            @Override
            public void run() {
                try {
                    prepareSandboxForLaunch(appCtx);
                } catch (Throwable tr) {
                    Log.w(TAG, "Async sandbox init failed: " + tr.getMessage());
                } finally {
                    sAsyncInitRunning.set(false);
                }
            }
        }, "d4t-sandbox-init");
        t.setDaemon(true);
        t.setPriority(Thread.NORM_PRIORITY - 1);
        t.start();
    }

    /**
     * Decodes a launcher asset bitmap cleanly. Uses RGB_565 for opaque JPEG backgrounds
     * (halving Story + Sandbox decoded RAM from ~18.38 MB to ~9.19 MB) while keeping default
     * ARGB_8888 for PNGs so cover/online transparency stays intact.
     */
    public static Bitmap decodeAssetBitmap(Context ctx, String assetPath) {
        if (ctx == null || assetPath == null || assetPath.isEmpty()) return null;
        InputStream in = null;
        try {
            AssetManager am = ctx.getAssets();
            if (am == null) return null;
            in = am.open(assetPath);
            String lo = assetPath.toLowerCase(Locale.ROOT);
            if (lo.endsWith(".jpg") || lo.endsWith(".jpeg")) {
                BitmapFactory.Options opts = new BitmapFactory.Options();
                opts.inPreferredConfig = Bitmap.Config.RGB_565;
                return BitmapFactory.decodeStream(in, null, opts);
            }
            return BitmapFactory.decodeStream(in);
        } catch (Throwable ignored) {
            return null;
        } finally {
            closeQuietly(in);
        }
    }

    // -------------------------------------------------------------------------
    // Mode persistence (ONLINE = 0, STORY = 1, SANDBOX = 2)
    // -------------------------------------------------------------------------

    public static int loadSavedMode(SharedPreferences prefs) {
        if (prefs == null) return MODE_STORY;
        String mode = prefs.getString(PREF_LAUNCHER_MODE, null);
        if ("online".equals(mode)) return MODE_ONLINE;
        if ("sandbox".equals(mode)) return MODE_SANDBOX;
        if ("story".equals(mode)) return MODE_STORY;
        return prefs.getBoolean("online", false) ? MODE_ONLINE : MODE_STORY;
    }

    public static void saveMode(SharedPreferences prefs, int mode) {
        if (prefs == null) return;
        String val = (mode == MODE_ONLINE) ? "online" : (mode == MODE_SANDBOX ? "sandbox" : "story");
        prefs.edit()
                .putString(PREF_LAUNCHER_MODE, val)
                .putBoolean("online", mode == MODE_ONLINE)
                .apply();
    }

    /**
     * Computes next tab for L1 (-1) / R1 (+1) across ONLINE (0) | STORY (1) | SANDBOX (2).
     * When onlineAvailable is false:
     *  - Pressing R1 from SANDBOX smoothly wraps to STORY (so R1 cycles STORY <-> SANDBOX cleanly).
     *  - Pressing L1 from STORY targets ONLINE (0) so selectMode(0) explains ONLINE availability.
     */
    public static int nextModeForBumper(int currentMode, int delta, boolean onlineAvailable) {
        int step = delta < 0 ? -1 : 1;
        if (!onlineAvailable) {
            if (currentMode == MODE_STORY && step > 0) return MODE_SANDBOX;
            if (currentMode == MODE_SANDBOX && step < 0) return MODE_STORY;
            if (currentMode == MODE_SANDBOX && step > 0) return MODE_STORY;
            if (currentMode == MODE_STORY && step < 0) return MODE_ONLINE;
        }
        int next = (currentMode + step) % 3;
        if (next < 0) next += 3;
        return next;
    }

    // -------------------------------------------------------------------------
    // Directory & safety guards
    // -------------------------------------------------------------------------

    public static File getSandboxUserDir(Context ctx) {
        if (ctx == null) return null;
        File extRoot = null;
        try {
            extRoot = ctx.getExternalFilesDir(null);
        } catch (Throwable ignored) {}
        if (extRoot != null) {
            return new File(extRoot, SANDBOX_USERDATA_DIR);
        }
        File internal = null;
        try {
            internal = ctx.getFilesDir();
        } catch (Throwable ignored) {}
        return internal != null ? new File(internal, SANDBOX_USERDATA_DIR) : null;
    }

    public static File getExternalTemplateDir(Context ctx) {
        if (ctx == null) return null;
        File extRoot = null;
        try {
            extRoot = ctx.getExternalFilesDir(null);
        } catch (Throwable ignored) {}
        if (extRoot != null) {
            return new File(extRoot, TEMPLATE_EXT_DIR);
        }
        File internal = null;
        try {
            internal = ctx.getFilesDir();
        } catch (Throwable ignored) {}
        return internal != null ? new File(internal, TEMPLATE_EXT_DIR) : null;
    }

    private static String canonicalPathSafe(File f) {
        if (f == null) return "";
        try {
            return f.getCanonicalPath();
        } catch (Throwable t) {
            return f.getAbsolutePath();
        }
    }

    public static boolean isDistinctFromStoryDir(Context ctx, File candidate) {
        if (candidate == null) return false;
        String candPath = canonicalPathSafe(candidate);
        if (candPath.isEmpty()) return false;
        try {
            File defUser = GameFolders.user(ctx);
            if (defUser != null && candPath.equalsIgnoreCase(canonicalPathSafe(defUser))) {
                return false;
            }
        } catch (Throwable ignored) {}
        try {
            File activeSave = SaveManager.getActiveSaveDir(ctx);
            if (activeSave != null && candPath.equalsIgnoreCase(canonicalPathSafe(activeSave))) {
                return false;
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static boolean isOnlineLaunchIntent(Intent intent) {
        if (intent != null) {
            try {
                String token = intent.getStringExtra("gwscLaunchToken");
                if (token != null && !token.trim().isEmpty()) return true;
            } catch (Throwable ignored) {}
            try {
                String args = intent.getStringExtra("args");
                if (hasOnlineArgMarker(args)) return true;
            } catch (Throwable ignored) {}
        }
        // Also check process env vars because GTAVNativeActivity removes gwscLaunchToken extra
        // right after calling Os.setenv("GTAV_LAUNCH_TOKEN", ...).
        try {
            String envTok = Os.getenv("GTAV_LAUNCH_TOKEN");
            if (envTok != null && !envTok.trim().isEmpty()) return true;
        } catch (Throwable ignored) {}
        try {
            String envArgs = Os.getenv("GTAV_EXTRA_ARGS");
            if (hasOnlineArgMarker(envArgs)) return true;
        } catch (Throwable ignored) {}
        return false;
    }

    private static boolean hasOnlineArgMarker(String args) {
        if (args == null || args.isEmpty()) return false;
        String lo = args.toLowerCase(Locale.ROOT);
        return lo.contains("-straightintofreemode")
                || lo.contains("-roshost=")
                || lo.contains("-fuzzybuild=");
    }

    // -------------------------------------------------------------------------
    // Genuine GTA V SGTA500xx save validation (never accepts fake/empty files)
    // -------------------------------------------------------------------------

    public static boolean isValidPrimarySaveName(String name) {
        if (name == null || name.length() != 9) return false;
        String up = name.toUpperCase(Locale.ROOT);
        if (!up.startsWith("SGTA500")) return false;
        char d1 = up.charAt(7);
        char d2 = up.charAt(8);
        if (d1 < '0' || d1 > '9' || d2 < '0' || d2 > '9') return false;
        int slot = (d1 - '0') * 10 + (d2 - '0');
        return slot >= 0 && slot <= 15;
    }

    public static boolean isValidBackupSaveName(String name) {
        if (name == null || name.length() != 13) return false;
        String up = name.toUpperCase(Locale.ROOT);
        if (!up.endsWith(".BAK")) return false;
        return isValidPrimarySaveName(up.substring(0, 9));
    }

    public static boolean isValidGta5SaveHeaderBytes(byte[] buf, int len) {
        if (buf == null || len < MIN_SAVE_HEADER_BYTES) return false;
        int ver = ((buf[0] & 0xFF) << 24)
                | ((buf[1] & 0xFF) << 16)
                | ((buf[2] & 0xFF) << 8)
                | (buf[3] & 0xFF);
        if (ver != 1) return false;
        boolean hasPayload = false;
        for (int i = 4; i < MIN_SAVE_HEADER_BYTES; i++) {
            if (buf[i] != 0) {
                hasPayload = true;
                break;
            }
        }
        return hasPayload;
    }

    public static boolean isValidGta5SaveFile(File f) {
        if (f == null || !f.isFile() || f.length() < MIN_SAVE_HEADER_BYTES) return false;
        if (!isValidPrimarySaveName(f.getName())) return false;
        byte[] hdr = new byte[MIN_SAVE_HEADER_BYTES];
        FileInputStream fis = null;
        try {
            fis = new FileInputStream(f);
            int got = readFully(fis, hdr, MIN_SAVE_HEADER_BYTES);
            return isValidGta5SaveHeaderBytes(hdr, got);
        } catch (Throwable t) {
            return false;
        } finally {
            closeQuietly(fis);
        }
    }

    private static boolean isValidGta5SaveAsset(AssetManager am, String assetPath) {
        if (am == null || assetPath == null) return false;
        byte[] hdr = new byte[MIN_SAVE_HEADER_BYTES];
        InputStream in = null;
        try {
            in = am.open(assetPath);
            int got = readFully(in, hdr, MIN_SAVE_HEADER_BYTES);
            return isValidGta5SaveHeaderBytes(hdr, got);
        } catch (Throwable t) {
            return false;
        } finally {
            closeQuietly(in);
        }
    }

    // -------------------------------------------------------------------------
    // Template discovery & first-time-only seeding
    // -------------------------------------------------------------------------

    public static boolean hasExistingSandboxSave(Context ctx) {
        File dir = getSandboxUserDir(ctx);
        return hasValidPrimarySaveInDir(dir);
    }

    private static boolean hasValidPrimarySaveInDir(File dir) {
        if (dir == null || !dir.isDirectory()) return false;
        File[] files = dir.listFiles();
        if (files == null || files.length == 0) return false;
        for (File f : files) {
            if (isValidGta5SaveFile(f)) return true;
        }
        return false;
    }

    public static boolean hasGenuineTemplate(Context ctx) {
        if (ctx == null) return false;
        if (listValidAssetTemplateNames(ctx).size() > 0) return true;
        File extTpl = getExternalTemplateDir(ctx);
        return hasValidPrimarySaveInDir(extTpl);
    }

    public static boolean verifySaveHeaderChecksum(byte[] hdr, int len) {
        if (!isValidGta5SaveHeaderBytes(hdr, len)) return false;
        int stored = ((hdr[0x104] & 0xFF) << 24)
                | ((hdr[0x105] & 0xFF) << 16)
                | ((hdr[0x106] & 0xFF) << 8)
                | (hdr[0x107] & 0xFF);
        int hash = 0x009DBEE6;
        for (int i = 4; i < 0x104; i++) {
            hash += hdr[i];
            hash += (hash << 10);
            hash ^= (hash >>> 6);
        }
        hash += (hash << 3);
        hash ^= (hash >>> 11);
        hash += (hash << 15);
        return hash == stored;
    }

    private static ArrayList<String> listValidAssetTemplateNames(Context ctx) {
        ArrayList<String> valid = new ArrayList<String>();
        if (ctx == null) return valid;
        try {
            AssetManager am = ctx.getAssets();
            if (am == null) return valid;
            String[] names = am.list(TEMPLATE_ASSET_DIR);
            if (names == null || names.length == 0) return valid;
            Arrays.sort(names);
            for (String n : names) {
                if (isValidPrimarySaveName(n)
                        && isValidGta5SaveAsset(am, TEMPLATE_ASSET_DIR + "/" + n)) {
                    valid.add(n);
                }
            }
        } catch (Throwable ignored) {}
        return valid;
    }

    /**
     * Ensures sandbox_userdata is ready for launch.
     * - Copies settings.xml / pc_settings.bin / commandline.txt from Story userdata if missing.
     * - If a Sandbox save already exists, NEVER overwrites it (preserves progress across launches/updates).
     * - If no Sandbox save exists yet, copies read-only template (assets/sandbox_save/ or
     *   <extFilesDir>/sandbox_template/) once.
     * - NEVER fabricates a fake save; returns false if no genuine template exists.
     */
    public static boolean prepareSandboxForLaunch(Context ctx) {
        if (ctx == null) return false;
        synchronized (LOCK) {
            File sandboxDir = getSandboxUserDir(ctx);
            if (sandboxDir == null || !isDistinctFromStoryDir(ctx, sandboxDir)) {
                Log.e(TAG, "Sandbox directory refused (null or overlaps Story directory)");
                return false;
            }
            if (!sandboxDir.exists()) {
                sandboxDir.mkdirs();
            }
            if (!sandboxDir.isDirectory()) return false;

            copyNonSaveConfigsIfMissing(ctx, sandboxDir);

            // Preserve existing Sandbox progress — NEVER overwrite on launch or update!
            if (hasValidPrimarySaveInDir(sandboxDir)) {
                return true;
            }

            return seedFromTemplateLocked(ctx, sandboxDir);
        }
    }

    private static boolean seedFromTemplateLocked(Context ctx, File sandboxDir) {
        // 1. Prefer read-only APK asset template (assets/sandbox_save/)
        try {
            AssetManager am = ctx.getAssets();
            ArrayList<String> assetPrimaries = listValidAssetTemplateNames(ctx);
            if (am != null && !assetPrimaries.isEmpty()) {
                String[] allAssets = am.list(TEMPLATE_ASSET_DIR);
                int copied = 0;
                long now = System.currentTimeMillis();
                for (int i = 0; i < assetPrimaries.size(); i++) {
                    String name = assetPrimaries.get(i);
                    String canonicalName = name.toUpperCase(Locale.ROOT);
                    File dst = new File(sandboxDir, canonicalName);
                    if (copyAssetAtomic(am, TEMPLATE_ASSET_DIR + "/" + name, dst)) {
                        try { dst.setLastModified(now + (assetPrimaries.size() - i) * 1000L); } catch (Throwable ignored) {}
                        copied++;
                        // Copy companion .bak if present in assets
                        String bakWant = canonicalName + ".BAK";
                        if (allAssets != null) {
                            for (String a : allAssets) {
                                if (a != null && a.toUpperCase(Locale.ROOT).equals(bakWant)) {
                                    File bakDst = new File(sandboxDir, canonicalName + ".bak");
                                    if (copyAssetAtomic(am, TEMPLATE_ASSET_DIR + "/" + a, bakDst)) {
                                        try { bakDst.setLastModified(dst.lastModified()); } catch (Throwable ignored) {}
                                    }
                                    break;
                                }
                            }
                        }
                    }
                }
                if (copied > 0) {
                    Log.i(TAG, "Seeded Sandbox from bundled asset template (" + copied + " save(s))");
                    return true;
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "Asset template seed failed: " + t.getMessage());
        }

        // 2. Fallback: external read-only template folder (<extFilesDir>/sandbox_template/)
        try {
            File tplDir = getExternalTemplateDir(ctx);
            if (tplDir != null && tplDir.isDirectory()) {
                File[] files = tplDir.listFiles();
                if (files != null && files.length > 0) {
                    Arrays.sort(files);
                    int copied = 0;
                    long now = System.currentTimeMillis();
                    for (int i = 0; i < files.length; i++) {
                        File src = files[i];
                        if (!isValidGta5SaveFile(src)) continue;
                        String canonicalName = src.getName().toUpperCase(Locale.ROOT);
                        File dst = new File(sandboxDir, canonicalName);
                        if (copyFileAtomic(src, dst)) {
                            try { dst.setLastModified(now + (files.length - i) * 1000L); } catch (Throwable ignored) {}
                            copied++;
                            File bakSrc = findChildIgnoreCase(tplDir, canonicalName + ".bak");
                            if (bakSrc != null && bakSrc.isFile() && bakSrc.length() >= MIN_SAVE_HEADER_BYTES) {
                                File bakDst = new File(sandboxDir, canonicalName + ".bak");
                                if (copyFileAtomic(bakSrc, bakDst)) {
                                    try { bakDst.setLastModified(dst.lastModified()); } catch (Throwable ignored) {}
                                }
                            }
                        }
                    }
                    if (copied > 0) {
                        Log.i(TAG, "Seeded Sandbox from external template (" + copied + " save(s))");
                        return true;
                    }
                }
            }
        } catch (Throwable t) {
            Log.w(TAG, "External template seed failed: " + t.getMessage());
        }

        // No genuine template available — NEVER create a fake save.
        return false;
    }

    /**
     * Resets Sandbox saves ONLY (strictly isolated from Story saves) and re-seeds from read-only
     * template if available.
     *
     * @return true if re-seeded from a valid template, false if cleared and template is not yet present.
     */
    public static boolean resetSandbox(Context ctx) {
        if (ctx == null) return false;
        synchronized (LOCK) {
            File sandboxDir = getSandboxUserDir(ctx);
            if (sandboxDir == null || !isDistinctFromStoryDir(ctx, sandboxDir)) {
                Log.e(TAG, "Refusing Reset Sandbox: invalid or overlapping directory");
                return false;
            }
            if (sandboxDir.isDirectory()) {
                File[] files = sandboxDir.listFiles();
                if (files != null) {
                    for (File f : files) {
                        if (f == null || !f.isFile()) continue;
                        String up = f.getName().toUpperCase(Locale.ROOT);
                        if (up.startsWith("SGTA5") || up.endsWith(".SANDBOX.TMP")) {
                            f.delete();
                        }
                    }
                }
            } else {
                sandboxDir.mkdirs();
            }
            copyNonSaveConfigsIfMissing(ctx, sandboxDir);
            return seedFromTemplateLocked(ctx, sandboxDir);
        }
    }

    /**
     * Authoritative GTAV_USER_DIR resolver called by GTAVNativeActivity.onCreate().
     * - Always preserves shared Vulkan shader cache at <default userdata>/shader-cache.
     * - Strictly delegates to SaveManager for STORY and ONLINE (Sandbox is NEVER used in ONLINE).
     * - Returns dedicated sandbox_userdata for verified SANDBOX launches.
     */
    public static File resolveUserDirForGame(Context ctx, Intent intent) {
        // Always keep Vulkan shader cache shared across Story & Sandbox (0 recompile cost)
        File defUser = null;
        try {
            defUser = GameFolders.user(ctx);
            if (defUser != null) {
                File shaderCache = new File(defUser, "shader-cache");
                if (!shaderCache.exists()) shaderCache.mkdirs();
                Os.setenv("GTAV_VULKAN_CACHE_PATH", shaderCache.getAbsolutePath(), true);
            }
        } catch (Throwable ignored) {}

        boolean wantSandbox = false;
        if (intent != null) {
            try {
                wantSandbox = intent.getBooleanExtra(EXTRA_SANDBOX_MODE, false);
            } catch (Throwable ignored) {}
        }

        // Hard safety: ONLINE must NEVER use Sandbox saves
        if (!wantSandbox || isOnlineLaunchIntent(intent)) {
            return SaveManager.resolveActiveUserDirForGame(ctx);
        }

        File sandboxDir = getSandboxUserDir(ctx);
        if (sandboxDir == null || !isDistinctFromStoryDir(ctx, sandboxDir)) {
            return SaveManager.resolveActiveUserDirForGame(ctx);
        }

        prepareSandboxForLaunch(ctx);
        return sandboxDir;
    }

    // -------------------------------------------------------------------------
    // UI Wiring & Dialogs (GtaFrontend.Builder native launcher styling)
    // -------------------------------------------------------------------------

    public static void attachSandboxTabClick(View tab, final LauncherActivity activity) {
        if (tab == null || activity == null) return;
        tab.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try { UiSounds.move(); } catch (Throwable ignored) {}
                activity.selectMode(MODE_SANDBOX);
            }
        });
    }

    public static void attachResetSandboxToolRow(
            final LauncherActivity activity,
            LinearLayout settingsContent,
            List<GtaFrontend.Row> rowsList,
            Map<GtaFrontend.Row, String> settingKeys) {
        if (activity == null || settingsContent == null) return;
        GtaFrontend.Row row = new GtaFrontend.Row(activity, RESET_LABEL);
        row.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                showResetSandboxDialog(activity, new Runnable() {
                    @Override
                    public void run() {
                        activity.refreshLandingStatus();
                    }
                });
            }
        });
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.bottomMargin = GtaFrontend.dp(activity, 5f);
        settingsContent.addView(row, lp);
        if (rowsList != null) rowsList.add(row);
        if (settingKeys != null) settingKeys.put(row, "reset_sandbox");
    }

    public static void showStorageErrorToast(Context ctx) {
        if (ctx == null) return;
        try {
            Toast.makeText(ctx,
                    "Failed to prepare Sandbox folder. Check device storage permissions.",
                    Toast.LENGTH_LONG).show();
        } catch (Throwable ignored) {}
    }

    public static void showResetSandboxDialog(final Activity activity, final Runnable onAfterReset) {
        if (activity == null) return;
        try {
            new GtaFrontend.Builder(activity, RESET_LABEL)
                    .setMessage("Reset SANDBOX mode progress back to the original 100% save template?\n\n"
                            + "Story Mode saves will not be affected.")
                    .setPositiveButton("Reset", new DialogInterface.OnClickListener() {
                        @Override
                        public void onClick(DialogInterface dialog, int which) {
                            if (!sResetRunning.compareAndSet(false, true)) return;
                            final Context appCtx = activity.getApplicationContext() != null
                                    ? activity.getApplicationContext() : activity;
                            Thread t = new Thread(new Runnable() {
                                @Override
                                public void run() {
                                    boolean seeded = false;
                                    try {
                                        seeded = resetSandbox(appCtx);
                                    } catch (Throwable tr) {
                                        Log.w(TAG, "Background resetSandbox failed: " + tr.getMessage());
                                    } finally {
                                        sResetRunning.set(false);
                                    }
                                    final boolean result = seeded;
                                    try {
                                        activity.runOnUiThread(new Runnable() {
                                            @Override
                                            public void run() {
                                                if (!activity.isFinishing() && !activity.isDestroyed()) {
                                                    if (onAfterReset != null) {
                                                        try { onAfterReset.run(); } catch (Throwable ignored) {}
                                                    }
                                                }
                                                String feedback = result
                                                        ? "Sandbox reset to the 100% save template."
                                                        : "Failed to reset Sandbox. Check device storage permissions.";
                                                try {
                                                    Toast.makeText(appCtx, feedback, Toast.LENGTH_LONG).show();
                                                } catch (Throwable ignored) {}
                                            }
                                        });
                                    } catch (Throwable ignored) {}
                                }
                            }, "d4t-sandbox-reset");
                            t.setDaemon(true);
                            t.start();
                        }
                    })
                    .setNegativeButton("Cancel", null)
                    .show();
        } catch (Throwable t) {
            Log.w(TAG, "Failed to open Reset Sandbox dialog: " + t.getMessage());
        }
    }

    // -------------------------------------------------------------------------
    // Internal I/O helpers
    // -------------------------------------------------------------------------

    private static void copyNonSaveConfigsIfMissing(Context ctx, File sandboxDir) {
        File defUser = null;
        try {
            defUser = GameFolders.user(ctx);
        } catch (Throwable ignored) {}
        if (defUser == null || !defUser.isDirectory()) return;
        String[] configFiles = new String[] { "settings.xml", "pc_settings.bin" };
        for (String name : configFiles) {
            File src = new File(defUser, name);
            File dst = new File(sandboxDir, name);
            if (src.isFile() && !dst.exists()) {
                copyFileAtomic(src, dst);
            }
        }
        syncCommandLineFile(defUser, sandboxDir);
    }

    /**
     * Keeps sandbox_userdata/commandline.txt strictly synchronized with default userdata/commandline.txt
     * on every launch: updates when content changed, deletes stale copy if removed from default userdata,
     * and skips writes when byte-identical.
     */
    private static void syncCommandLineFile(File srcDir, File dstDir) {
        if (srcDir == null || dstDir == null) return;
        String srcPath = canonicalPathSafe(srcDir);
        String dstPath = canonicalPathSafe(dstDir);
        if (srcPath.isEmpty() || srcPath.equalsIgnoreCase(dstPath)) return;

        File src = new File(srcDir, "commandline.txt");
        File dst = new File(dstDir, "commandline.txt");
        if (!src.isFile()) {
            if (dst.isFile()) {
                dst.delete();
            }
            return;
        }
        if (dst.isFile() && dst.length() == src.length() && filesByteEqual(src, dst)) {
            return;
        }
        if (copyFileAtomic(src, dst)) {
            try {
                dst.setLastModified(src.lastModified());
            } catch (Throwable ignored) {}
        }
    }

    private static boolean filesByteEqual(File a, File b) {
        if (a == null || b == null || !a.isFile() || !b.isFile()) return false;
        long len = a.length();
        if (len != b.length()) return false;
        if (len == 0L) return true;
        FileInputStream inA = null;
        FileInputStream inB = null;
        try {
            inA = new FileInputStream(a);
            inB = new FileInputStream(b);
            byte[] bufA = new byte[4096];
            byte[] bufB = new byte[4096];
            while (true) {
                int rA = inA.read(bufA);
                int rB = inB.read(bufB);
                if (rA <= 0 && rB <= 0) return true;
                if (rA <= 0 || rB <= 0) return false;
                // Handle partial reads symmetrically
                int offA = rA;
                while (offA < rB) {
                    int more = inA.read(bufA, offA, rB - offA);
                    if (more <= 0) return false;
                    offA += more;
                }
                int offB = rB;
                while (offB < offA) {
                    int more = inB.read(bufB, offB, offA - offB);
                    if (more <= 0) return false;
                    offB += more;
                }
                for (int i = 0; i < offA; i++) {
                    if (bufA[i] != bufB[i]) return false;
                }
            }
        } catch (Throwable t) {
            return false;
        } finally {
            closeQuietly(inA);
            closeQuietly(inB);
        }
    }

    private static File findChildIgnoreCase(File dir, String name) {
        if (dir == null || name == null) return null;
        File direct = new File(dir, name);
        if (direct.exists()) return direct;
        File[] list = dir.listFiles();
        if (list == null) return null;
        for (File f : list) {
            if (f != null && f.getName().equalsIgnoreCase(name)) return f;
        }
        return null;
    }

    private static boolean copyAssetAtomic(AssetManager am, String assetPath, File dst) {
        File tmp = new File(dst.getParentFile(), dst.getName() + ".sandbox.tmp");
        InputStream in = null;
        FileOutputStream out = null;
        try {
            in = am.open(assetPath);
            out = new FileOutputStream(tmp);
            byte[] buf = new byte[32768];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.getFD().sync();
            out.close();
            out = null;
            in.close();
            in = null;
            if (dst.exists()) dst.delete();
            return tmp.renameTo(dst);
        } catch (Throwable t) {
            tmp.delete();
            return false;
        } finally {
            closeQuietly(in);
            closeQuietly(out);
        }
    }

    private static boolean copyFileAtomic(File src, File dst) {
        if (src == null || !src.isFile() || dst == null) return false;
        File tmp = new File(dst.getParentFile(), dst.getName() + ".sandbox.tmp");
        FileInputStream in = null;
        FileOutputStream out = null;
        try {
            in = new FileInputStream(src);
            out = new FileOutputStream(tmp);
            byte[] buf = new byte[32768];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
            out.getFD().sync();
            out.close();
            out = null;
            in.close();
            in = null;
            if (dst.exists()) dst.delete();
            return tmp.renameTo(dst);
        } catch (Throwable t) {
            tmp.delete();
            return false;
        } finally {
            closeQuietly(in);
            closeQuietly(out);
        }
    }

    private static int readFully(InputStream in, byte[] buf, int want) throws IOException {
        int off = 0;
        while (off < want) {
            int r = in.read(buf, off, want - off);
            if (r <= 0) break;
            off += r;
        }
        return off;
    }

    private static void closeQuietly(java.io.Closeable c) {
        if (c != null) {
            try { c.close(); } catch (Throwable ignored) {}
        }
    }
}
