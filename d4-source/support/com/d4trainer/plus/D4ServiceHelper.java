package com.d4trainer.plus;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.Notification;
import android.app.NotificationChannel;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.app.Service;
import android.content.ComponentName;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.content.pm.ServiceInfo;
import android.os.Build;
import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import android.util.Log;
import com.d4trainer.adapter.GameSessionBridge;
import com.d4trainer.core.D4TBootstrap;
import com.d4trainer.overlay.TrainerOverlayService;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.List;

/**
 * Bulletproof :trainer service lifecycle helper for Android 11-16 & OpenIV.apk:
 * - Promotes :trainer to a silent IMPORTANCE_MIN specialUse Foreground Service while :game is
 *   active so Android LMKD and OEM killers do not terminate the overlay mid-gameplay.
 * - Automatically re-binds and re-registers :trainer from :game if onServiceDisconnected() or
 *   onBindingDied() ever occurs under extreme RAM pressure (with bounded backoff).
 * - Detects active :game process during slow OpenIV wrap. cold boots so launcherExitCheck never suicides.
 */
public final class D4ServiceHelper {
    private static final String TAG = "D4ServiceHelper";
    private static final String CHANNEL_ID = "d4t_overlay_channel";
    private static final String EXTRA_FGS = "d4t_fgs";
    private static final String ACTION_STOP_OVERLAY = "com.d4trainer.action.STOP_OVERLAY";
    private static final String TRAINER_ENABLED_FILE = "d4t_trainer_enabled.txt";
    private static final String PREF_LAUNCHER = "launcher";
    private static final String PREF_TRAINER_ENABLED = "d4t_trainer_enabled";
    private static final int NOTIF_ID = 0xD470;
    private static final long[] RECONNECT_DELAYS_MS = { 1000L, 2500L, 5000L, 10000L };
    private static final Handler MAIN = new Handler(Looper.getMainLooper());

    private static volatile long sTrainerFileMtime = Long.MIN_VALUE;
    private static volatile boolean sTrainerCachedVal = true;
    private static volatile Context sGameAppContext;
    private static volatile boolean sLauncherBound = false;
    private static volatile boolean sGameForeground = false;
    private static volatile long sLastRegisterMs = 0L;
    private static int sReconnectAttempt = 0;

    private static final Runnable RECONNECT_TASK = new Runnable() {
        @Override
        public void run() {
            Context ctx = sGameAppContext;
            if (ctx == null || !GameSessionBridge.b || !sGameForeground || GameSessionBridge.c
                    || !isTrainerEnabled(ctx)) {
                return;
            }
            if (Build.VERSION.SDK_INT >= 23) {
                try {
                    if (!Settings.canDrawOverlays(ctx)) return;
                } catch (Throwable ignored) {}
            }
            sReconnectAttempt++;
            Log.i(TAG, "Auto-recovering :trainer overlay binding (attempt " + sReconnectAttempt + ")");
            try {
                GameSessionBridge.b(ctx);
            } catch (Throwable t) {
                Log.w(TAG, "Auto-recover :trainer failed: " + t.getMessage());
            }
            if (!GameSessionBridge.c && GameSessionBridge.b && sGameForeground
                    && sReconnectAttempt < RECONNECT_DELAYS_MS.length) {
                MAIN.postDelayed(this, RECONNECT_DELAYS_MS[sReconnectAttempt]);
            }
        }
    };

    private static final ServiceConnection LAUNCHER_CONN = new ServiceConnection() {
        @Override public void onServiceConnected(ComponentName name, IBinder service) {}
        @Override public void onServiceDisconnected(ComponentName name) { sLauncherBound = false; }
        @Override public void onBindingDied(ComponentName name) { sLauncherBound = false; }
    };

    private D4ServiceHelper() {}

    /**
     * Multi-process-safe persistent Trainer ON/OFF check (default: ON / true).
     * Uses a tiny 1-byte marker file in app filesDir with mtime caching (~0.005ms) so Launcher,
     * :game, and :trainer always stay 100% in sync with zero stale SharedPreferences caches.
     */
    public static boolean isTrainerEnabled(Context ctx) {
        if (ctx == null) return true;
        try {
            File dir = ctx.getFilesDir();
            if (dir != null) {
                File f = new File(dir, TRAINER_ENABLED_FILE);
                if (f.isFile()) {
                    long mt = f.lastModified();
                    if (mt == sTrainerFileMtime && mt != 0L) {
                        return sTrainerCachedVal;
                    }
                    boolean val = readToggleMarkerFile(f, true);
                    sTrainerCachedVal = val;
                    sTrainerFileMtime = mt;
                    return val;
                }
            }
        } catch (Throwable ignored) {}
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_LAUNCHER, Context.MODE_PRIVATE);
            if (sp != null && sp.contains(PREF_TRAINER_ENABLED)) {
                return sp.getBoolean(PREF_TRAINER_ENABLED, true);
            }
        } catch (Throwable ignored) {}
        return true;
    }

    public static boolean isTrainerEnabledFromDir(String filesDir) {
        if (filesDir == null || filesDir.isEmpty()) return true;
        try {
            File f = new File(filesDir, TRAINER_ENABLED_FILE);
            if (!f.isFile()) return true;
            return readToggleMarkerFile(f, true);
        } catch (Throwable ignored) {
            return true;
        }
    }

    private static boolean readToggleMarkerFile(File f, boolean defVal) {
        try (FileInputStream fis = new FileInputStream(f)) {
            int b;
            while ((b = fis.read()) != -1) {
                if (b == '0') return false;
                if (b == '1') return true;
                if (b > ' ') break;
            }
        } catch (Throwable ignored) {}
        return defVal;
    }

    private static void writeTrainerEnabledMarker(Context ctx, boolean enabled) {
        if (ctx == null) return;
        try {
            File dir = ctx.getFilesDir();
            if (dir != null) {
                if (!dir.exists()) dir.mkdirs();
                File target = new File(dir, TRAINER_ENABLED_FILE);
                File tmp = new File(dir, TRAINER_ENABLED_FILE + ".tmp");
                byte[] data = (enabled ? "1" : "0").getBytes(StandardCharsets.UTF_8);
                try (FileOutputStream fos = new FileOutputStream(tmp)) {
                    fos.write(data);
                    fos.flush();
                }
                if (!tmp.renameTo(target)) {
                    try (FileOutputStream fos = new FileOutputStream(target)) {
                        fos.write(data);
                        fos.flush();
                    }
                    tmp.delete();
                }
                sTrainerCachedVal = enabled;
                sTrainerFileMtime = target.lastModified();
            }
        } catch (Throwable t) {
            Log.w(TAG, "writeTrainerEnabledMarker failed: " + t.getMessage());
        }
        try {
            SharedPreferences sp = ctx.getSharedPreferences(PREF_LAUNCHER, Context.MODE_PRIVATE);
            if (sp != null) {
                sp.edit().putBoolean(PREF_TRAINER_ENABLED, enabled).apply();
            }
        } catch (Throwable ignored) {}
    }

    public static void unbindFromLauncher(Context ctx) {
        if (ctx == null || !sLauncherBound) return;
        sLauncherBound = false;
        try {
            Context app = ctx.getApplicationContext();
            if (app == null) app = ctx;
            app.unbindService(LAUNCHER_CONN);
        } catch (Throwable ignored) {}
    }

    public static boolean isTrainerProcessAlive(Context ctx) {
        if (ctx == null) return false;
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) return false;
            List<ActivityManager.RunningAppProcessInfo> procs = am.getRunningAppProcesses();
            if (procs == null) return false;
            String trainerProc = ctx.getPackageName() + ":trainer";
            for (ActivityManager.RunningAppProcessInfo p : procs) {
                if (trainerProc.equals(p.processName)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }

    private static void resetLauncherFgFlag() {
        try {
            Class<?> pr = Class.forName("com.d4trainer.perf.PerfRuntime");
            Field f = pr.getDeclaredField("sLauncherFgSent");
            f.setAccessible(true);
            f.setBoolean(null, false);
        } catch (Throwable ignored) {}
    }

    /**
     * Toggles the D4 Trainer ON or OFF persistently and applies the change live in the Launcher:
     * - OFF: unbinds :trainer, tears down TrainerOverlayService (hides floating D4 button & clears
     *   notification without ever cold-spawning :trainer), and prevents :game from spawning :trainer
     *   or loading libd4trainer/libd4bodyguard.
     * - ON: re-enables Trainer and immediately attaches TrainerOverlayService (or prompts overlay
     *   permission if not yet granted).
     */
    public static boolean setTrainerEnabled(Activity activity, boolean enabled) {
        if (activity == null) return enabled;
        Context app = activity.getApplicationContext();
        if (app == null) app = activity;
        writeTrainerEnabledMarker(app, enabled);
        resetLauncherFgFlag();
        if (!enabled) {
            unbindFromLauncher(app);
            if (isTrainerProcessAlive(app)) {
                try {
                    Intent stop = new Intent(app, TrainerOverlayService.class);
                    stop.setAction(ACTION_STOP_OVERLAY);
                    app.startService(stop);
                } catch (Throwable ignored) {}
            }
            try {
                app.stopService(new Intent(app, TrainerOverlayService.class));
            } catch (Throwable ignored) {}
            try {
                NotificationManager nm = (NotificationManager) app.getSystemService(Context.NOTIFICATION_SERVICE);
                if (nm != null) nm.cancel(NOTIF_ID);
            } catch (Throwable ignored) {}
        } else {
            try {
                D4TBootstrap.b = false;
                D4TBootstrap.onLauncherResume(activity);
            } catch (Throwable t) {
                Log.w(TAG, "Re-enabling Trainer overlay failed: " + t.getMessage());
            }
        }
        return enabled;
    }

    public static void bindFromLauncher(Context ctx) {
        if (ctx == null || sLauncherBound || !isTrainerEnabled(ctx)) return;
        try {
            Context app = ctx.getApplicationContext();
            Intent i = new Intent(app, TrainerOverlayService.class);
            sLauncherBound = app.bindService(i, LAUNCHER_CONN, Context.BIND_AUTO_CREATE | Context.BIND_IMPORTANT);
        } catch (Throwable t) {
            Log.w(TAG, "bindFromLauncher failed: " + t.getMessage());
        }
    }

    public static void rememberGameContext(Context ctx) {
        if (ctx != null) {
            sGameAppContext = ctx.getApplicationContext();
            sGameForeground = true;
        }
    }

    public static void onServiceConnectedReRegister() {
        GameSessionBridge.c = true;
        sReconnectAttempt = 0;
        MAIN.removeCallbacks(RECONNECT_TASK);
        Context ctx = sGameAppContext;
        if (ctx != null && GameSessionBridge.b) {
            long now = SystemClock.uptimeMillis();
            // Always re-register after a reconnect; skip redundant double-register within 800ms of cold start
            if ((now - sLastRegisterMs) > 800L) {
                try {
                    GameSessionBridge.b(ctx);
                } catch (Throwable t) {
                    Log.w(TAG, "re-register onServiceConnected failed", t);
                }
            }
        }
    }

    public static void onServiceDisconnected() {
        GameSessionBridge.c = false;
        scheduleReconnect();
    }

    public static void onBindingDied(ServiceConnection conn) {
        GameSessionBridge.c = false;
        Context ctx = sGameAppContext;
        if (ctx != null && conn != null) {
            try {
                ctx.unbindService(conn);
            } catch (Throwable ignored) {}
        }
        scheduleReconnect();
    }

    private static void scheduleReconnect() {
        if (sGameAppContext == null || !GameSessionBridge.b || !sGameForeground) return;
        int idx = Math.min(sReconnectAttempt, RECONNECT_DELAYS_MS.length - 1);
        MAIN.removeCallbacks(RECONNECT_TASK);
        MAIN.postDelayed(RECONNECT_TASK, RECONNECT_DELAYS_MS[idx]);
    }

    private static boolean isForegroundStartAction(String action) {
        return "com.d4trainer.action.LAUNCHER_ATTACHED".equals(action)
                || "com.d4trainer.action.REGISTER_GAME_SESSION".equals(action)
                || "com.d4trainer.action.GAME_RESUMED".equals(action)
                || "com.d4trainer.action.START_OVERLAY".equals(action)
                || "com.d4trainer.action.OPEN_MENU".equals(action)
                || "com.d4trainer.action.LAUNCHER_FG".equals(action)
                || "com.d4trainer.action.GAME_FG".equals(action);
    }

    private static boolean isActiveGameFgsAction(String action) {
        return "com.d4trainer.action.REGISTER_GAME_SESSION".equals(action)
                || "com.d4trainer.action.GAME_FG".equals(action)
                || "com.d4trainer.action.GAME_RESUMED".equals(action);
    }

    public static void startServiceSafe(Context ctx, Intent intent) {
        if (ctx == null || intent == null) return;
        String action = intent.getAction();
        if (!ACTION_STOP_OVERLAY.equals(action) && !isTrainerEnabled(ctx)) {
            return;
        }
        if ("com.d4trainer.action.REGISTER_GAME_SESSION".equals(action)) {
            sGameForeground = true;
            sLastRegisterMs = SystemClock.uptimeMillis();
        } else if ("com.d4trainer.action.GAME_FG".equals(action)
                || "com.d4trainer.action.GAME_RESUMED".equals(action)) {
            sGameForeground = true;
        } else if ("com.d4trainer.action.GAME_BG".equals(action)
                || "com.d4trainer.action.GAME_SESSION_ENDED".equals(action)) {
            sGameForeground = false;
            MAIN.removeCallbacks(RECONNECT_TASK);
        }
        try {
            ctx.startService(intent);
        } catch (Throwable first) {
            // ONLY promote to startForegroundService for foreground-attach actions, NEVER BG/DESTROYED
            if (Build.VERSION.SDK_INT >= 26 && isForegroundStartAction(action)) {
                try {
                    intent.putExtra(EXTRA_FGS, true);
                    ctx.startForegroundService(intent);
                } catch (Throwable second) {
                    Log.w(TAG, "startForegroundService fallback skipped: " + second.getMessage());
                }
            }
        }
    }

    public static boolean ensureForegroundIfNeeded(Service service, Intent intent, boolean alreadyStarted) {
        if (service == null) return alreadyStarted;
        if (alreadyStarted) return true;
        if (intent == null) return false;
        String action = intent.getAction();
        boolean wantFgs = intent.getBooleanExtra(EXTRA_FGS, false)
                || isActiveGameFgsAction(action)
                || ("com.d4trainer.action.OPEN_MENU".equals(action) && isGameProcessAlive(service));
        if (!wantFgs) {
            return false;
        }
        return ensureForeground(service, false);
    }

    public static boolean stopForegroundSafe(Service service, boolean alreadyStarted) {
        if (service == null || !alreadyStarted) return false;
        try {
            if (Build.VERSION.SDK_INT >= 24) {
                service.stopForeground(Service.STOP_FOREGROUND_REMOVE);
            } else {
                service.stopForeground(true);
            }
        } catch (Throwable ignored) {}
        return false;
    }

    public static boolean ensureForeground(Service service, boolean alreadyStarted) {
        if (service == null) return alreadyStarted;
        if (alreadyStarted) return true;
        try {
            if (Build.VERSION.SDK_INT >= 26) {
                NotificationManager nm = (NotificationManager) service.getSystemService(Context.NOTIFICATION_SERVICE);
                if (nm != null && nm.getNotificationChannel(CHANNEL_ID) == null) {
                    NotificationChannel ch = new NotificationChannel(
                            CHANNEL_ID, "D4 Trainer Overlay", NotificationManager.IMPORTANCE_MIN);
                    ch.setShowBadge(false);
                    ch.setSound(null, null);
                    ch.enableVibration(false);
                    nm.createNotificationChannel(ch);
                }
            }
            Intent open = new Intent(service, TrainerOverlayService.class);
            open.setAction("com.d4trainer.action.OPEN_MENU");
            int piFlags = PendingIntent.FLAG_UPDATE_CURRENT;
            if (Build.VERSION.SDK_INT >= 23) piFlags |= PendingIntent.FLAG_IMMUTABLE;
            PendingIntent pi = PendingIntent.getService(service, 1, open, piFlags);

            Notification.Builder b = Build.VERSION.SDK_INT >= 26
                    ? new Notification.Builder(service, CHANNEL_ID)
                    : new Notification.Builder(service);
            b.setSmallIcon(android.R.drawable.ic_menu_manage)
             .setContentTitle("D4 TRAINER")
             .setContentText("Overlay active (Single-player)")
             .setOngoing(true)
             .setOnlyAlertOnce(true)
             .setContentIntent(pi);
            Notification notif = b.build();

            if (Build.VERSION.SDK_INT >= 34) {
                service.startForeground(NOTIF_ID, notif, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE);
            } else {
                service.startForeground(NOTIF_ID, notif);
            }
            return true;
        } catch (Throwable t) {
            Log.w(TAG, "ensureForeground skipped: " + t.getMessage());
            return false;
        }
    }

    public static boolean isGameProcessAlive(Context ctx) {
        if (ctx == null) return false;
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) return false;
            List<ActivityManager.RunningAppProcessInfo> procs = am.getRunningAppProcesses();
            if (procs == null) return false;
            String gameProc = ctx.getPackageName() + ":game";
            for (ActivityManager.RunningAppProcessInfo p : procs) {
                if (gameProc.equals(p.processName)) {
                    return true;
                }
            }
        } catch (Throwable ignored) {}
        return false;
    }
}
