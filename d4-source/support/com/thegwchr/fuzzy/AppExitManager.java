package com.thegwchr.fuzzy;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.ApplicationExitInfo;
import android.app.NotificationManager;
import android.content.Context;
import android.content.Intent;
import android.content.ServiceConnection;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Process;
import android.util.Log;
import android.view.KeyEvent;
import android.view.View;
import android.view.ViewGroup;
import com.d4trainer.overlay.TrainerOverlayService;
import com.d4trainer.perf.PerfRuntime;
import com.d4trainer.plus.D4TMenuRegistrar;
import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStreamReader;
import java.lang.ref.WeakReference;
import java.lang.reflect.Field;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Set;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * Full-kill instant EXIT GAME shutdown coordinator + landing screen D-pad/A focus handler.
 *
 * Guarantees on EXIT GAME press (touch or D-pad focus + A, zero confirmation dialog):
 *  1. Synchronously commits all existing SharedPreferences (never loses recent settings).
 *  2. Immediately releases LauncherMusic.
 *  3. Unbinds D4ServiceHelper's BIND_AUTO_CREATE connection to :trainer before stopping services.
 *  4. Stops DownloadService and (when :trainer is alive) sends STOP_OVERLAY + stopService to
 *     TrainerOverlayService so all overlays (including floating D4 button) & FGS tear down cleanly.
 *  5. Cancels all app notifications.
 *  6. Removes all app tasks from Recent Apps via finishAndRemoveTask().
 *  7. Kills :game first (dropping GameSessionBridge's :trainer binding), then :trainer and any
 *     other secondary app PIDs, and kills the Launcher process LAST (+ System.exit(0)).
 */
public final class AppExitManager {
    private static final String TAG = "AppExitManager";

    public static final String TAG_EXIT_GAME          = "d4t_exit_game";
    public static final String TAG_TRAINER_TOGGLE     = "d4t_trainer_toggle";
    public static final String TAG_FRIENDS_PANEL      = "d4t_friends_panel";
    public static final String ACTION_STOP_OVERLAY    = "com.d4trainer.action.STOP_OVERLAY";
    public static final String TRAINER_OVERLAY_CLASS  = "com.d4trainer.overlay.TrainerOverlayService";
    public static final String DOWNLOAD_SERVICE_CLASS = "com.thegwchr.fuzzy.DownloadService";
    private static final String SERVICE_HELPER_CLASS  = "com.d4trainer.plus.D4ServiceHelper";
    public static final String TRAINER_EXIT_ITEM_ID   = "ext_main_exit_game";
    static final String CLEAN_EXIT_FILE               = "d4t_clean_exit.txt";
    static final String PREF_TRAINER_SETTINGS         = "d4t_settings_v1";
    static final String PREF_CRASH_REPORT             = "crash-report";
    static final String KEY_CRASH_SEEN_AT             = "seenAt";
    static final String KEY_RECENTS_CSV               = "recents_csv";
    static final String KEY_EXIT_FLUSH_TS             = "_d4t_exit_flush_ts";
    private static final long CLEAN_EXIT_PRE_TOLERANCE_MS       = 15_000L;
    private static final long CLEAN_EXIT_POST_TOLERANCE_MS      = 60_000L;
    private static final long CLEAN_EXIT_FALLBACK_PRE_MS        = 5_000L;
    private static final long CLEAN_EXIT_FALLBACK_POST_MS       = 12_000L;

    private static final AtomicBoolean sExiting = new AtomicBoolean(false);
    private static volatile WeakReference<View> sExitPillRef = new WeakReference<View>(null);
    private static volatile WeakReference<View> sTrainerPillRef = new WeakReference<View>(null);

    private AppExitManager() {}

    // -------------------------------------------------------------------------
    // Landing EXIT GAME & TRAINER toggle D-pad / Left-Stick focus & A activation
    // -------------------------------------------------------------------------

    public static void registerExitPill(View pill) {
        sExitPillRef = new WeakReference<View>(pill);
    }

    public static void registerTrainerPill(View pill) {
        sTrainerPillRef = new WeakReference<View>(pill);
    }

    public static void playAcceptSoundSafe() {
        try { UiSounds.accept(); } catch (Throwable ignored) {}
    }

    public static void clearLandingExitFocus() {
        View exitPill = sExitPillRef.get();
        if (exitPill != null) unfocusPill(exitPill);
        View trainerPill = sTrainerPillRef.get();
        if (trainerPill != null) unfocusPill(trainerPill);
    }

    public static boolean clearLandingExitFocusIfActive() {
        boolean cleared = false;
        View exitPill = sExitPillRef.get();
        if (exitPill != null && exitPill.isShown() && (exitPill.isFocused() || exitPill.isSelected())) {
            unfocusPill(exitPill);
            cleared = true;
        }
        View trainerPill = sTrainerPillRef.get();
        if (trainerPill != null && trainerPill.isShown() && (trainerPill.isFocused() || trainerPill.isSelected())) {
            unfocusPill(trainerPill);
            cleared = true;
        }
        return cleared;
    }

    private static void focusPill(View pill) {
        pill.setFocusable(true);
        pill.setFocusableInTouchMode(true);
        pill.setSelected(true);
        pill.requestFocus();
    }

    private static void unfocusPill(View pill) {
        if (pill.isSelected()) {
            pill.setSelected(false);
        }
        if (pill.isFocused()) {
            pill.clearFocus();
        }
        pill.setFocusable(false);
        pill.setFocusableInTouchMode(false);
    }

    interface ExitFocusTarget {
        boolean isActive();
        void focus();
        void unfocus();
        void triggerClick();
        void playMoveSound();
        void playAcceptSound();
    }

    /**
     * Pure-Java core for landing D-pad / Left-Stick / A key dispatch (directly unit-tested).
     */
    static boolean handleLandingKeyCore(int keyCode, int repeatCount, ExitFocusTarget target) {
        if (target == null) return false;

        boolean active = target.isActive();

        if (keyCode == KeyEvent.KEYCODE_BUTTON_A
                || keyCode == KeyEvent.KEYCODE_DPAD_CENTER
                || keyCode == KeyEvent.KEYCODE_ENTER) {
            if (!active) {
                return false; // Let GtaFrontend press "A" -> PLAY normally
            }
            if (repeatCount == 0) {
                target.playAcceptSound();
                target.triggerClick();
            }
            return true;
        }

        if (keyCode == KeyEvent.KEYCODE_DPAD_DOWN
                || keyCode == KeyEvent.KEYCODE_DPAD_LEFT
                || keyCode == KeyEvent.KEYCODE_DPAD_RIGHT) {
            if (!active) {
                target.focus();
                target.playMoveSound();
            }
            return true;
        }

        if (keyCode == KeyEvent.KEYCODE_DPAD_UP) {
            if (active) {
                target.unfocus();
                target.playMoveSound();
                return true;
            }
            return false;
        }

        return false;
    }

    /**
     * Pure-Java core for landing bottom bar D-pad navigation across EXIT GAME (left) and
     * TRAINER ON/OFF toggle (right), while leaving A -> PLAY untouched when neither is focused.
     */
    static boolean handleLandingBarKeyCore(
            int keyCode, int repeatCount, ExitFocusTarget exitTarget, ExitFocusTarget trainerTarget) {
        if (exitTarget == null && trainerTarget == null) return false;
        if (trainerTarget == null) {
            return handleLandingKeyCore(keyCode, repeatCount, exitTarget);
        }
        if (exitTarget == null) {
            return handleLandingKeyCore(keyCode, repeatCount, trainerTarget);
        }

        boolean exitActive = exitTarget.isActive();
        boolean trainerActive = trainerTarget.isActive();

        if (keyCode == KeyEvent.KEYCODE_BUTTON_A
                || keyCode == KeyEvent.KEYCODE_DPAD_CENTER
                || keyCode == KeyEvent.KEYCODE_ENTER) {
            if (!exitActive && !trainerActive) {
                return false; // Let GtaFrontend press "A" -> PLAY normally
            }
            if (repeatCount == 0) {
                ExitFocusTarget active = trainerActive ? trainerTarget : exitTarget;
                active.playAcceptSound();
                active.triggerClick();
            }
            return true;
        }

        if (keyCode == KeyEvent.KEYCODE_DPAD_DOWN) {
            if (!exitActive && !trainerActive) {
                exitTarget.focus();
                exitTarget.playMoveSound();
            }
            return true;
        }

        if (keyCode == KeyEvent.KEYCODE_DPAD_LEFT) {
            if (trainerActive) {
                trainerTarget.unfocus();
                exitTarget.focus();
                exitTarget.playMoveSound();
            } else if (!exitActive) {
                exitTarget.focus();
                exitTarget.playMoveSound();
            }
            return true;
        }

        if (keyCode == KeyEvent.KEYCODE_DPAD_RIGHT) {
            if (exitActive) {
                exitTarget.unfocus();
                trainerTarget.focus();
                trainerTarget.playMoveSound();
            } else if (!trainerActive) {
                trainerTarget.focus();
                trainerTarget.playMoveSound();
            }
            return true;
        }

        if (keyCode == KeyEvent.KEYCODE_DPAD_UP) {
            if (exitActive || trainerActive) {
                if (exitActive) exitTarget.unfocus();
                if (trainerActive) trainerTarget.unfocus();
                (trainerActive ? trainerTarget : exitTarget).playMoveSound();
                return true;
            }
            return false;
        }

        return false;
    }

    private static ExitFocusTarget wrapPillTarget(final View pill, final boolean playAcceptOnKey) {
        if (pill == null) return null;
        return new ExitFocusTarget() {
            @Override public boolean isActive() { return pill.isFocused() || pill.isSelected(); }
            @Override public void focus() { focusPill(pill); }
            @Override public void unfocus() { unfocusPill(pill); }
            @Override public void triggerClick() { pill.performClick(); }
            @Override public void playMoveSound() { try { UiSounds.move(); } catch (Throwable ignored) {} }
            @Override public void playAcceptSound() {
                if (playAcceptOnKey) {
                    try { UiSounds.accept(); } catch (Throwable ignored) {}
                }
            }
        };
    }

    /**
     * Invoked by GtaFrontend.handleKey() ONLY when the active screen has no GtaFrontend$Row list
     * (i.e., the Launcher landing screen). Allows D-pad / Left-Stick to focus EXIT GAME or the
     * adjacent TRAINER toggle pill and press A / DPAD_CENTER / ENTER to activate them, while
     * leaving A -> PLAY 100% untouched when neither pill is focused.
     */
    public static boolean handleLandingKey(View root, int keyCode, int repeatCount) {
        final View exitPill = resolveVisibleExitPill(root);
        final View trainerPill = resolveVisibleTrainerPill(root);
        if (exitPill == null && trainerPill == null) return false;
        // Trainer pill's OnClickListener already plays UiSounds.accept() for both touch and D-pad,
        // so suppress the extra key-level accept SFX on trainerTarget to prevent double-audio.
        return handleLandingBarKeyCore(
                keyCode, repeatCount,
                wrapPillTarget(exitPill, true),
                wrapPillTarget(trainerPill, false));
    }

    private static View resolveVisibleExitPill(View root) {
        if (root == null) return null;
        // Never steal D-pad / A focus while the Social Club Friends drawer is open over landingPage
        if (findVisibleByTag(root, TAG_FRIENDS_PANEL) != null) return null;
        View cached = sExitPillRef.get();
        if (cached != null && cached.isShown() && cached.isEnabled() && isDescendantOf(cached, root)) {
            return cached;
        }
        View found = findVisibleByTag(root, TAG_EXIT_GAME);
        if (found != null && found.isEnabled()) {
            sExitPillRef = new WeakReference<View>(found);
            return found;
        }
        return null;
    }

    private static View resolveVisibleTrainerPill(View root) {
        if (root == null) return null;
        if (findVisibleByTag(root, TAG_FRIENDS_PANEL) != null) return null;
        View cached = sTrainerPillRef.get();
        if (cached != null && cached.isShown() && cached.isEnabled() && isDescendantOf(cached, root)) {
            return cached;
        }
        View found = findVisibleByTag(root, TAG_TRAINER_TOGGLE);
        if (found != null && found.isEnabled()) {
            sTrainerPillRef = new WeakReference<View>(found);
            return found;
        }
        return null;
    }

    private static boolean isDescendantOf(View child, View ancestor) {
        if (child == ancestor) return true;
        android.view.ViewParent p = child.getParent();
        while (p instanceof View) {
            if (p == ancestor) return true;
            p = p.getParent();
        }
        return false;
    }

    private static View findVisibleByTag(View v, String tag) {
        if (v == null || v.getVisibility() != View.VISIBLE) return null;
        if (tag.equals(v.getTag())) return v;
        if (v instanceof ViewGroup) {
            ViewGroup vg = (ViewGroup) v;
            for (int i = vg.getChildCount() - 1; i >= 0; i--) {
                View hit = findVisibleByTag(vg.getChildAt(i), tag);
                if (hit != null) return hit;
            }
        }
        return null;
    }

    // -------------------------------------------------------------------------
    // Instant Full Shutdown Orchestration (testable via ShutdownOps)
    // -------------------------------------------------------------------------

    static final class ProcEntry {
        final int pid;
        final int uid;
        final String processName;

        ProcEntry(int pid, int uid, String processName) {
            this.pid = pid;
            this.uid = uid;
            this.processName = processName != null ? processName : "";
        }
    }

    interface ShutdownOps {
        String packageName();
        int myPid();
        int myUid();
        long nowMs();
        void commitAllPrefsSynchronously();
        void stopMusic();
        void unbindTrainerFromLauncher();
        List<ProcEntry> listAppProcesses();
        void recordCleanGameExit(long startTsMs, long endTsMs, List<Integer> gamePids);
        void stopDownloadService();
        void sendStopOverlayAction();
        void stopTrainerOverlayService();
        void cancelAllNotifications();
        void finishAndRemoveAllTasks();
        void briefTrainerTeardownYield();
        void advanceCrashReportSeenAt(long nowMs);
        void killProcess(int pid);
        void exitVm(int code);
    }

    interface TrainerShutdownOps {
        String packageName();
        int myPid();
        int myUid();
        long nowMs();
        void flushTrainerPrefsSynchronously();
        List<ProcEntry> listAppProcesses();
        void recordCleanGameExit(long startTsMs, long endTsMs, List<Integer> gamePids);
        void teardownTrainerOverlay();
        void stopDownloadService();
        void cancelAllNotifications();
        void finishAndRemoveAllTasks();
        void briefGameReapYield();
        void advanceCrashReportSeenAt(long nowMs);
        void killProcess(int pid);
        void exitVm(int code);
    }

    /**
     * Clean, immediate full-app exit triggered from the Launcher EXIT GAME pill.
     */
    public static void exitGameNow(Activity activity) {
        if (activity == null) return;
        if (!sExiting.compareAndSet(false, true)) return;
        try {
            executeShutdown(new AndroidShutdownOps(activity));
        } catch (Throwable t) {
            Log.e(TAG, "exitGameNow failed, forcing process termination", t);
            try { Process.killProcess(Process.myPid()); } catch (Throwable ignored) {}
            try { System.exit(0); } catch (Throwable ignored) {}
        }
    }

    /**
     * Clean, immediate full-game + full-app exit triggered from the Trainer main menu's Exit Game button.
     *
     * Guarantees zero false crashlogs on next app launch:
     *  1. Flushes trainer settings synchronously (without clobbering Launcher prefs) and removes
     *     the Exit Game item from Recents.
     *  2. Writes an fsynced clean-exit marker (d4t_clean_exit.txt) containing the killed :game PID(s)
     *     and timestamp BEFORE killing anything so CrashReport.collect() ignores this exit even on
     *     strict/quirky OEM ROMs.
     *  3. Tears down Trainer overlays & foreground service synchronously.
     *  4. Kills Launcher first (if alive) so it cannot briefly flash/resume or race on crash-report.
     *  5. Kills :game PID(s) directly with SIGKILL BEFORE finishAndRemoveAllTasks() so
     *     GTAVNativeActivity.onDestroy()/libgtav.so native teardown & nativeCrashRelay never fire.
     *  6. Removes all app tasks from Recents, briefly yields for kernel reap, advances crash-report
     *     seenAt past the exit timestamp, and terminates :trainer LAST.
     */
    public static void exitGameFromTrainer(Context context) {
        if (context == null) return;
        if (!sExiting.compareAndSet(false, true)) return;
        try {
            executeTrainerShutdown(new AndroidTrainerShutdownOps(context));
        } catch (Throwable t) {
            Log.e(TAG, "exitGameFromTrainer failed, forcing process termination", t);
            try { Process.killProcess(Process.myPid()); } catch (Throwable ignored) {}
            try { System.exit(0); } catch (Throwable ignored) {}
        }
    }

    static void executeShutdown(ShutdownOps ops) {
        if (ops == null) return;

        // 1. Flush/commit preferences synchronously so zero settings are lost
        try { ops.commitAllPrefsSynchronously(); } catch (Throwable ignored) {}

        // 2. Immediately stop and release Launcher audio
        try { ops.stopMusic(); } catch (Throwable ignored) {}

        // 3. Unbind Launcher's BIND_AUTO_CREATE connection to :trainer before stopping/killing it
        try { ops.unbindTrainerFromLauncher(); } catch (Throwable ignored) {}

        // 4. Snapshot all live processes belonging to this app
        final int myPid = ops.myPid();
        final int myUid = ops.myUid();
        final String pkg = ops.packageName();
        final List<Integer> gamePids = new ArrayList<Integer>();
        final List<Integer> trainerPids = new ArrayList<Integer>();
        final List<Integer> otherPids = new ArrayList<Integer>();

        List<ProcEntry> procs = null;
        try { procs = ops.listAppProcesses(); } catch (Throwable ignored) {}
        if (procs != null) {
            for (int i = 0; i < procs.size(); i++) {
                ProcEntry p = procs.get(i);
                if (p == null || p.pid <= 0 || p.pid == myPid) continue;
                boolean sameApp = (p.uid == myUid)
                        || (pkg != null && !pkg.isEmpty()
                            && (p.processName.equals(pkg) || p.processName.startsWith(pkg + ":")));
                if (!sameApp) continue;

                if (p.processName.endsWith(":game")) {
                    gamePids.add(p.pid);
                } else if (p.processName.endsWith(":trainer")) {
                    trainerPids.add(p.pid);
                } else {
                    otherPids.add(p.pid);
                }
            }
        }

        // 5. Record clean-exit marker BEFORE killing :game so CrashReport never logs this shutdown
        final long startTs = safeNowMs(ops.nowMs());
        try { ops.recordCleanGameExit(startTs, startTs, gamePids); } catch (Throwable ignored) {}

        // 6. Stop DownloadService cleanly via stopService (never DownloadService.finish())
        try { ops.stopDownloadService(); } catch (Throwable ignored) {}

        // 7. Tear down TrainerOverlayService (only send STOP_OVERLAY when :trainer is alive
        //    so we never cold-spawn :trainer just to stop it), then stopService unconditionally.
        if (!trainerPids.isEmpty()) {
            try { ops.sendStopOverlayAction(); } catch (Throwable ignored) {}
        }
        try { ops.stopTrainerOverlayService(); } catch (Throwable ignored) {}

        // 8. Cancel all notifications from this package
        try { ops.cancelAllNotifications(); } catch (Throwable ignored) {}

        // 9. Kill :game PID(s) FIRST (before finishAndRemoveAllTasks so GTAVNativeActivity.onDestroy
        //    never runs native teardown / crash relay, and releasing GameSessionBridge's binding).
        for (int i = 0; i < gamePids.size(); i++) {
            try { ops.killProcess(gamePids.get(i)); } catch (Throwable ignored) {}
        }

        // 10. Close and remove all app tasks so the app disappears from Recent Apps
        try { ops.finishAndRemoveAllTasks(); } catch (Throwable ignored) {}

        // 11. If :trainer or :game was running, give a brief yield for overlay detach & kernel reap
        if (!trainerPids.isEmpty() || !gamePids.isEmpty()) {
            try { ops.briefTrainerTeardownYield(); } catch (Throwable ignored) {}
        }

        // 12. Finalize clean-exit window & advance crash-report seenAt synchronously
        final long endTs = Math.max(startTs, safeNowMs(ops.nowMs()));
        try { ops.recordCleanGameExit(startTs, endTs, gamePids); } catch (Throwable ignored) {}
        try { ops.advanceCrashReportSeenAt(endTs); } catch (Throwable ignored) {}

        // 13. Kill :trainer PID(s) and any other non-Launcher app PIDs
        for (int i = 0; i < trainerPids.size(); i++) {
            try { ops.killProcess(trainerPids.get(i)); } catch (Throwable ignored) {}
        }
        for (int i = 0; i < otherPids.size(); i++) {
            try { ops.killProcess(otherPids.get(i)); } catch (Throwable ignored) {}
        }

        // 14. Final notification sweep & kill Launcher process LAST
        try { ops.cancelAllNotifications(); } catch (Throwable ignored) {}
        try { ops.killProcess(myPid); } catch (Throwable ignored) {}
        try { ops.exitVm(0); } catch (Throwable ignored) {}
    }

    static void executeTrainerShutdown(TrainerShutdownOps ops) {
        if (ops == null) return;

        // 1. Flush trainer preferences synchronously & keep Exit Game out of Recents
        try { ops.flushTrainerPrefsSynchronously(); } catch (Throwable ignored) {}

        // 2. Snapshot all live app processes (:game, Launcher main process, any others)
        final int myPid = ops.myPid();
        final int myUid = ops.myUid();
        final String pkg = ops.packageName();
        final List<Integer> gamePids = new ArrayList<Integer>();
        final List<Integer> launcherPids = new ArrayList<Integer>();
        final List<Integer> otherPids = new ArrayList<Integer>();

        List<ProcEntry> procs = null;
        try { procs = ops.listAppProcesses(); } catch (Throwable ignored) {}
        if (procs != null) {
            for (int i = 0; i < procs.size(); i++) {
                ProcEntry p = procs.get(i);
                if (p == null || p.pid <= 0 || p.pid == myPid) continue;
                boolean sameApp = (p.uid == myUid)
                        || (pkg != null && !pkg.isEmpty()
                            && (p.processName.equals(pkg) || p.processName.startsWith(pkg + ":")));
                if (!sameApp) continue;

                if (p.processName.endsWith(":game")) {
                    gamePids.add(p.pid);
                } else if (pkg != null && !pkg.isEmpty() && p.processName.equals(pkg)) {
                    launcherPids.add(p.pid);
                } else {
                    otherPids.add(p.pid);
                }
            }
        }

        // 3. Persist fsynced clean-exit marker BEFORE terminating any process
        final long startTs = safeNowMs(ops.nowMs());
        try { ops.recordCleanGameExit(startTs, startTs, gamePids); } catch (Throwable ignored) {}

        // 4. Synchronously detach all floating Trainer overlays, HUDs & foreground notification
        try { ops.teardownTrainerOverlay(); } catch (Throwable ignored) {}
        try { ops.stopDownloadService(); } catch (Throwable ignored) {}
        try { ops.cancelAllNotifications(); } catch (Throwable ignored) {}

        // 5. Kill Launcher main process FIRST (if still resident) so it cannot briefly resume or
        //    clobber crash-report SharedPreferences when :game dies.
        for (int i = 0; i < launcherPids.size(); i++) {
            try { ops.killProcess(launcherPids.get(i)); } catch (Throwable ignored) {}
        }

        // 6. Kill :game PID(s) IMMEDIATELY with SIGKILL BEFORE finishAndRemoveAllTasks() so
        //    GTAVNativeActivity.onDestroy() / libgtav.so teardown & nativeCrashRelay never run.
        for (int i = 0; i < gamePids.size(); i++) {
            try { ops.killProcess(gamePids.get(i)); } catch (Throwable ignored) {}
        }

        // 7. Remove all app tasks from Recent Apps cleanly now that Launcher & :game are dead
        try { ops.finishAndRemoveAllTasks(); } catch (Throwable ignored) {}

        // 8. Kill any other secondary app PIDs
        for (int i = 0; i < otherPids.size(); i++) {
            try { ops.killProcess(otherPids.get(i)); } catch (Throwable ignored) {}
        }

        // 9. Brief reap yield so kernel & ActivityManagerService finalize :game's exit record
        if (!gamePids.isEmpty()) {
            try { ops.briefGameReapYield(); } catch (Throwable ignored) {}
        }

        // 10. Finalize clean-exit marker window & advance crash-report seenAt synchronously
        final long endTs = Math.max(startTs, safeNowMs(ops.nowMs()));
        try { ops.recordCleanGameExit(startTs, endTs, gamePids); } catch (Throwable ignored) {}
        try { ops.advanceCrashReportSeenAt(endTs); } catch (Throwable ignored) {}

        // 11. Final notification sweep & terminate :trainer LAST
        try { ops.cancelAllNotifications(); } catch (Throwable ignored) {}
        try { ops.killProcess(myPid); } catch (Throwable ignored) {}
        try { ops.exitVm(0); } catch (Throwable ignored) {}
    }

    private static long safeNowMs(long candidate) {
        return candidate > 0L ? candidate : System.currentTimeMillis();
    }

    /**
     * Called by CrashReport.collect() on Launcher startup to suppress false crash logs caused by
     * intentional Exit Game shutdowns (either from Trainer or Launcher), while keeping real crashes
     * in other/future :game PIDs 100% reportable.
     */
    public static boolean isCleanExitInfo(Context context, ApplicationExitInfo info) {
        if (context == null || info == null || Build.VERSION.SDK_INT < 30) return false;
        try {
            File filesDir = context.getFilesDir();
            return matchesCleanExitFile(filesDir, info.getPid(), info.getTimestamp());
        } catch (Throwable ignored) {
            return false;
        }
    }

    static void writeCleanExitFile(File filesDir, long startTs, long endTs, List<Integer> gamePids) {
        if (filesDir == null) return;
        try {
            if (!filesDir.exists()) filesDir.mkdirs();
            long safeEnd = Math.max(startTs, endTs);
            StringBuilder sb = new StringBuilder(64);
            sb.append(startTs).append('\n').append(safeEnd).append('\n');
            if (gamePids != null) {
                boolean first = true;
                for (int i = 0; i < gamePids.size(); i++) {
                    Integer pidObj = gamePids.get(i);
                    if (pidObj == null || pidObj.intValue() <= 0) continue;
                    if (!first) sb.append(',');
                    sb.append(pidObj.intValue());
                    first = false;
                }
            }
            sb.append('\n');
            byte[] data = sb.toString().getBytes(StandardCharsets.UTF_8);

            File target = new File(filesDir, CLEAN_EXIT_FILE);
            File tmp = new File(filesDir, CLEAN_EXIT_FILE + ".tmp");
            FileOutputStream fos = null;
            try {
                fos = new FileOutputStream(tmp);
                fos.write(data);
                fos.flush();
                try { fos.getFD().sync(); } catch (Throwable ignored) {}
            } finally {
                if (fos != null) {
                    try { fos.close(); } catch (Throwable ignored) {}
                }
            }
            if (!tmp.renameTo(target)) {
                FileOutputStream direct = null;
                try {
                    direct = new FileOutputStream(target);
                    direct.write(data);
                    direct.flush();
                    try { direct.getFD().sync(); } catch (Throwable ignored) {}
                } finally {
                    if (direct != null) {
                        try { direct.close(); } catch (Throwable ignored) {}
                    }
                }
                tmp.delete();
            }
        } catch (Throwable t) {
            Log.w(TAG, "writeCleanExitFile failed: " + t.getMessage());
        }
    }

    static boolean matchesCleanExitFile(File filesDir, int exitPid, long exitTimestampMs) {
        if (filesDir == null || exitTimestampMs <= 0L) return false;
        File f = new File(filesDir, CLEAN_EXIT_FILE);
        if (!f.isFile()) return false;
        BufferedReader br = null;
        try {
            br = new BufferedReader(new InputStreamReader(new FileInputStream(f), StandardCharsets.UTF_8));
            String lineStart = br.readLine();
            String lineEnd = br.readLine();
            String linePids = br.readLine();
            if (lineStart == null || lineEnd == null) return false;
            long startTs = Long.parseLong(lineStart.trim());
            long endTs = Long.parseLong(lineEnd.trim());
            if (startTs <= 0L) return false;
            if (endTs < startTs) endTs = startTs;

            boolean hasAnyPid = false;
            boolean pidMatched = false;
            if (linePids != null && !linePids.trim().isEmpty()) {
                String[] parts = linePids.split(",");
                for (int i = 0; i < parts.length; i++) {
                    String tok = parts[i].trim();
                    if (tok.isEmpty()) continue;
                    try {
                        int recordedPid = Integer.parseInt(tok);
                        if (recordedPid > 0) {
                            hasAnyPid = true;
                            if (recordedPid == exitPid) {
                                pidMatched = true;
                            }
                        }
                    } catch (NumberFormatException ignored) {}
                }
            }

            if (hasAnyPid) {
                return pidMatched
                        && exitTimestampMs >= (startTs - CLEAN_EXIT_PRE_TOLERANCE_MS)
                        && exitTimestampMs <= (endTs + CLEAN_EXIT_POST_TOLERANCE_MS);
            }
            return exitTimestampMs >= (startTs - CLEAN_EXIT_FALLBACK_PRE_MS)
                    && exitTimestampMs <= (endTs + CLEAN_EXIT_FALLBACK_POST_MS);
        } catch (Throwable ignored) {
            return false;
        } finally {
            if (br != null) {
                try { br.close(); } catch (Throwable ignored) {}
            }
        }
    }

    static String removeItemFromCsv(String csv, String targetId) {
        if (csv == null || csv.isEmpty() || targetId == null || targetId.isEmpty()) return csv;
        String[] parts = csv.split(",");
        StringBuilder sb = new StringBuilder(csv.length());
        boolean changed = false;
        for (int i = 0; i < parts.length; i++) {
            String tok = parts[i].trim();
            if (tok.isEmpty()) {
                changed = true;
                continue;
            }
            if (targetId.equals(tok)) {
                changed = true;
                continue;
            }
            if (sb.length() > 0) sb.append(',');
            sb.append(tok);
        }
        return changed ? sb.toString() : csv;
    }

    private static void advanceCrashReportSeenAtImpl(Context app, String pkg, long nowMs) {
        if (app == null) return;
        long maxTs = nowMs > 0L ? nowMs : System.currentTimeMillis();
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                ActivityManager am = (ActivityManager) app.getSystemService(Context.ACTIVITY_SERVICE);
                if (am != null) {
                    List<ApplicationExitInfo> reasons = am.getHistoricalProcessExitReasons(pkg, 0, 16);
                    if (reasons != null) {
                        for (int i = 0; i < reasons.size(); i++) {
                            ApplicationExitInfo info = reasons.get(i);
                            if (info != null) {
                                long ts = info.getTimestamp();
                                if (ts > maxTs) maxTs = ts;
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {}
        }
        try {
            SharedPreferences sp = app.getSharedPreferences(PREF_CRASH_REPORT, Context.MODE_PRIVATE);
            if (sp != null) {
                long prev = sp.getLong(KEY_CRASH_SEEN_AT, 0L);
                long next = Math.max(prev, maxTs);
                sp.edit().putLong(KEY_CRASH_SEEN_AT, next).commit();
            }
        } catch (Throwable ignored) {}
    }

    private static List<ProcEntry> listAppProcessesImpl(Context app) {
        List<ProcEntry> out = new ArrayList<ProcEntry>();
        try {
            ActivityManager am = (ActivityManager) app.getSystemService(Context.ACTIVITY_SERVICE);
            if (am == null) return out;
            List<ActivityManager.RunningAppProcessInfo> running = am.getRunningAppProcesses();
            if (running == null) return out;
            for (ActivityManager.RunningAppProcessInfo info : running) {
                if (info != null) {
                    out.add(new ProcEntry(info.pid, info.uid, info.processName));
                }
            }
        } catch (Throwable ignored) {}
        return out;
    }

    private static void removeAllAppTasksImpl(Context app) {
        try {
            ActivityManager am = (ActivityManager) app.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                List<ActivityManager.AppTask> tasks = am.getAppTasks();
                if (tasks != null) {
                    for (ActivityManager.AppTask task : tasks) {
                        if (task != null) {
                            try { task.finishAndRemoveTask(); } catch (Throwable ignored) {}
                        }
                    }
                }
            }
        } catch (Throwable ignored) {}
    }

    private static void cancelAllNotificationsImpl(Context app) {
        try {
            NotificationManager nm = (NotificationManager) app.getSystemService(Context.NOTIFICATION_SERVICE);
            if (nm != null) {
                nm.cancelAll();
            }
        } catch (Throwable ignored) {}
    }

    private static void stopDownloadServiceImpl(Context app, String pkg) {
        try {
            Intent i = new Intent();
            i.setClassName(pkg, DOWNLOAD_SERVICE_CLASS);
            app.stopService(i);
        } catch (Throwable ignored) {}
    }

    /**
     * Forces Android's SharedPreferencesImpl to perform a real synchronous disk write + fsync
     * barrier so any queued async apply() writes are guaranteed flushed before Process.killProcess.
     * Mutates a strictly-advancing timestamp key because a no-op edit().commit() skips disk I/O.
     */
    static boolean flushPrefsSynchronously(SharedPreferences sp) {
        if (sp == null) return false;
        long prev = 0L;
        try {
            prev = sp.getLong(KEY_EXIT_FLUSH_TS, 0L);
        } catch (Throwable ignored) {}
        long next = System.currentTimeMillis();
        if (next <= prev) {
            next = prev + 1L;
        }
        return sp.edit().putLong(KEY_EXIT_FLUSH_TS, next).commit();
    }

    private static final class AndroidShutdownOps implements ShutdownOps {
        private final Activity activity;
        private final Context app;
        private final String pkg;

        AndroidShutdownOps(Activity activity) {
            this.activity = activity;
            Context a = activity.getApplicationContext();
            this.app = (a != null) ? a : activity;
            String p = this.app.getPackageName();
            this.pkg = (p != null) ? p : "com.d4trainer.gtav";
        }

        @Override public String packageName() { return pkg; }
        @Override public int myPid() { return Process.myPid(); }
        @Override public int myUid() { return Process.myUid(); }
        @Override public long nowMs() { return System.currentTimeMillis(); }

        @Override
        public void commitAllPrefsSynchronously() {
            Set<String> names = new LinkedHashSet<String>();
            names.add("launcher");
            names.add("game-location");
            names.add("d4t_settings_v1");
            names.add("crash-report");
            File spDir = null;
            try {
                File filesDir = app.getFilesDir();
                if (filesDir != null) {
                    File dataDir = filesDir.getParentFile();
                    spDir = (dataDir != null) ? new File(dataDir, "shared_prefs") : null;
                    if (spDir != null && spDir.isDirectory()) {
                        File[] xmls = spDir.listFiles();
                        if (xmls != null) {
                            for (File f : xmls) {
                                if (f != null && f.isFile()) {
                                    String fn = f.getName();
                                    if (fn.endsWith(".xml") && fn.length() > 4) {
                                        names.add(fn.substring(0, fn.length() - 4));
                                    }
                                }
                            }
                        }
                    }
                }
            } catch (Throwable ignored) {}

            for (String name : names) {
                try {
                    SharedPreferences sp = app.getSharedPreferences(name, Context.MODE_PRIVATE);
                    if (sp == null) continue;
                    boolean fileExists = (spDir != null && new File(spDir, name + ".xml").isFile());
                    boolean hasKeys = false;
                    try {
                        java.util.Map<String, ?> all = sp.getAll();
                        hasKeys = (all != null && !all.isEmpty());
                    } catch (Throwable ignored) {}
                    if (fileExists || hasKeys) {
                        flushPrefsSynchronously(sp);
                    }
                } catch (Throwable ignored) {}
            }
        }

        @Override
        public void stopMusic() {
            try { LauncherMusic.release(); } catch (Throwable ignored) {}
        }

        @Override
        public void unbindTrainerFromLauncher() {
            try {
                Class<?> helper = Class.forName(SERVICE_HELPER_CLASS);
                Field boundField = helper.getDeclaredField("sLauncherBound");
                boundField.setAccessible(true);
                boolean isBound = boundField.getBoolean(null);
                if (isBound) {
                    Field connField = helper.getDeclaredField("LAUNCHER_CONN");
                    connField.setAccessible(true);
                    Object connObj = connField.get(null);
                    boundField.setBoolean(null, false);
                    if (connObj instanceof ServiceConnection) {
                        app.unbindService((ServiceConnection) connObj);
                    }
                }
            } catch (Throwable ignored) {}
        }

        @Override
        public List<ProcEntry> listAppProcesses() {
            return listAppProcessesImpl(app);
        }

        @Override
        public void recordCleanGameExit(long startTsMs, long endTsMs, List<Integer> gamePids) {
            writeCleanExitFile(app.getFilesDir(), startTsMs, endTsMs, gamePids);
        }

        @Override
        public void stopDownloadService() {
            stopDownloadServiceImpl(app, pkg);
        }

        @Override
        public void sendStopOverlayAction() {
            try {
                Intent i = new Intent(ACTION_STOP_OVERLAY);
                i.setClassName(pkg, TRAINER_OVERLAY_CLASS);
                app.startService(i);
            } catch (Throwable ignored) {}
        }

        @Override
        public void stopTrainerOverlayService() {
            try {
                Intent i = new Intent();
                i.setClassName(pkg, TRAINER_OVERLAY_CLASS);
                app.stopService(i);
            } catch (Throwable ignored) {}
        }

        @Override
        public void cancelAllNotifications() {
            cancelAllNotificationsImpl(app);
        }

        @Override
        public void finishAndRemoveAllTasks() {
            removeAllAppTasksImpl(app);
            try {
                activity.finishAndRemoveTask();
            } catch (Throwable t) {
                try { activity.finishAffinity(); } catch (Throwable ignored) {}
            }
        }

        @Override
        public void briefTrainerTeardownYield() {
            try { Thread.sleep(60L); } catch (InterruptedException ignored) {}
        }

        @Override
        public void advanceCrashReportSeenAt(long nowMs) {
            advanceCrashReportSeenAtImpl(app, pkg, nowMs);
        }

        @Override
        public void killProcess(int pid) {
            Process.killProcess(pid);
        }

        @Override
        public void exitVm(int code) {
            System.exit(code);
        }
    }

    private static final class AndroidTrainerShutdownOps implements TrainerShutdownOps {
        private final Context rawContext;
        private final Context app;
        private final String pkg;

        AndroidTrainerShutdownOps(Context context) {
            this.rawContext = context;
            Context a = context.getApplicationContext();
            this.app = (a != null) ? a : context;
            String p = this.app.getPackageName();
            this.pkg = (p != null) ? p : "com.d4trainer.gtav";
        }

        @Override public String packageName() { return pkg; }
        @Override public int myPid() { return Process.myPid(); }
        @Override public int myUid() { return Process.myUid(); }
        @Override public long nowMs() { return System.currentTimeMillis(); }

        @Override
        public void flushTrainerPrefsSynchronously() {
            try { PerfRuntime.flushPendingPrefs(true); } catch (Throwable ignored) {}
            try {
                SharedPreferences sp = app.getSharedPreferences(PREF_TRAINER_SETTINGS, Context.MODE_PRIVATE);
                if (sp != null) {
                    String recents = sp.getString(KEY_RECENTS_CSV, "");
                    if (recents != null && recents.contains(TRAINER_EXIT_ITEM_ID)) {
                        String cleaned = removeItemFromCsv(recents, TRAINER_EXIT_ITEM_ID);
                        sp.edit().putString(KEY_RECENTS_CSV, cleaned).commit();
                    }
                    flushPrefsSynchronously(sp);
                }
            } catch (Throwable ignored) {}
        }

        @Override
        public List<ProcEntry> listAppProcesses() {
            return listAppProcessesImpl(app);
        }

        @Override
        public void recordCleanGameExit(long startTsMs, long endTsMs, List<Integer> gamePids) {
            writeCleanExitFile(app.getFilesDir(), startTsMs, endTsMs, gamePids);
        }

        @Override
        public void teardownTrainerOverlay() {
            if (rawContext instanceof TrainerOverlayService) {
                try {
                    TrainerOverlayService.m((TrainerOverlayService) rawContext);
                    return;
                } catch (Throwable ignored) {}
            }
            try { D4TMenuRegistrar.onTrainerDestroy(); } catch (Throwable ignored) {}
            try {
                Intent i = new Intent();
                i.setClassName(pkg, TRAINER_OVERLAY_CLASS);
                app.stopService(i);
            } catch (Throwable ignored) {}
        }

        @Override
        public void stopDownloadService() {
            stopDownloadServiceImpl(app, pkg);
        }

        @Override
        public void cancelAllNotifications() {
            cancelAllNotificationsImpl(app);
        }

        @Override
        public void finishAndRemoveAllTasks() {
            removeAllAppTasksImpl(app);
        }

        @Override
        public void briefGameReapYield() {
            try { Thread.sleep(60L); } catch (InterruptedException ignored) {}
        }

        @Override
        public void advanceCrashReportSeenAt(long nowMs) {
            advanceCrashReportSeenAtImpl(app, pkg, nowMs);
        }

        @Override
        public void killProcess(int pid) {
            Process.killProcess(pid);
        }

        @Override
        public void exitVm(int code) {
            System.exit(code);
        }
    }
}
