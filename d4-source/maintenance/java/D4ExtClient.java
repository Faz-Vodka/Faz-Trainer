package com.d4trainer.plus;

import android.os.Handler;
import android.os.IBinder;
import android.os.Looper;
import android.os.Parcel;
import android.os.SystemClock;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/**
 * Low-latency Binder client in :trainer process talking to D4ExtBridge in :game process.
 * Uses a single reusable background worker thread (with 60s idle core-thread timeout) to avoid
 * per-tap thread allocation while releasing idle thread stack memory when the menu is closed.
 */
public final class D4ExtClient {
    public interface ReplyCallback {
        void onReply(String reply);
    }

    private static final String ONLINE_BLOCKED_REPLY = "-3|Disabled in Online session (SP-only)";
    private static final long ONLINE_CACHE_TTL_MS = 2000L;
    private static volatile a.d sSession;
    private static volatile IBinder sOnlineCacheBinder;
    private static volatile long sOnlineCacheTimeMs;
    private static volatile boolean sOnlineCacheVal;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService EXEC = createIpcExecutor();

    private static ExecutorService createIpcExecutor() {
        ThreadPoolExecutor exec = new ThreadPoolExecutor(
                1, 1, 60L, TimeUnit.SECONDS,
                new LinkedBlockingQueue<Runnable>(),
                new ThreadFactory() {
                    @Override
                    public Thread newThread(Runnable r) {
                        Thread t = new Thread(r, "D4Ext-IPC");
                        t.setDaemon(true);
                        return t;
                    }
                });
        exec.allowCoreThreadTimeOut(true);
        return exec;
    }

    private D4ExtClient() {}

    public static void attach(a.d session) {
        sSession = session;
        sOnlineCacheBinder = null;
        sOnlineCacheTimeMs = 0L;
        sOnlineCacheVal = false;
    }

    public static boolean isOnlineSessionFast() {
        a.d s = sSession;
        if (s == null) return false;
        if (s.h) return true;
        IBinder b = s.f;
        if (b != null && b == sOnlineCacheBinder && sOnlineCacheVal
                && (SystemClock.elapsedRealtime() - sOnlineCacheTimeMs) < ONLINE_CACHE_TTL_MS) {
            return true;
        }
        return false;
    }

    public static boolean isOnlineSession() {
        a.d s = sSession;
        if (s == null) return false;
        if (s.h) return true;
        IBinder b = s.f;
        if (b == null || !b.isBinderAlive()) return false;
        long now = SystemClock.elapsedRealtime();
        if (b == sOnlineCacheBinder && sOnlineCacheTimeMs > 0L
                && (now - sOnlineCacheTimeMs) < ONLINE_CACHE_TTL_MS) {
            return sOnlineCacheVal;
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            return b == sOnlineCacheBinder && sOnlineCacheVal;
        }
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        boolean online = false;
        try {
            data.writeInterfaceToken(D4ExtBridge.IFACE);
            if (b.transact(2, data, reply, 0)) {
                reply.readException();
                online = reply.readInt() != 0;
            }
        } catch (Throwable ignored) {
            online = false;
        } finally {
            data.recycle();
            reply.recycle();
        }
        sOnlineCacheBinder = b;
        sOnlineCacheTimeMs = now;
        sOnlineCacheVal = online;
        return online;
    }

    private static IBinder binder() {
        a.d s = sSession;
        if (s == null) return null;
        IBinder b = s.f;
        if (b == null || !b.isBinderAlive()) return null;
        return b;
    }

    public static boolean isConnected() {
        if (isOnlineSessionFast()) return false;
        return binder() != null;
    }

    // Only consecutive absolute changes to one selector may replace each other.
    // The worker claims the request before IPC. No lock is held during a transaction.
    private static Request tail;
    private static long lastWardrobeSend;
    private static final class Request implements Runnable {
        final Object slot;
        final boolean waitReply;
        final IBinder session;
        String cmd;
        ReplyCallback callback;

        Request(Object slot, String cmd, boolean waitReply, ReplyCallback cb) {
            this.slot = slot;
            this.cmd = cmd;
            this.waitReply = waitReply;
            this.callback = cb;
            this.session = slot == null ? null : binder();
        }

        @Override public void run() {
            if (slot != null) {
                synchronized (D4ExtClient.class) {
                    // Send the first tap immediately. During a burst leave the
                    // next absolute selection replaceable for up to 96 ms.
                    // A different operation wakes us immediately to keep FIFO.
                    if (cmd.startsWith("ext_wardrobe_set_")) {
                        long remaining;
                        while (tail == this && lastWardrobeSend != 0 &&
                                (remaining = lastWardrobeSend + 96 - SystemClock.elapsedRealtime()) > 0) {
                            try { D4ExtClient.class.wait(remaining); }
                            catch (InterruptedException e) { Thread.currentThread().interrupt(); break; }
                        }
                        lastWardrobeSend = SystemClock.elapsedRealtime();
                    }
                    if (tail == this) tail = null;
                }
                if (session == null || session != binder()) return;
            }
            final String reply = exec(cmd, waitReply, session);
            if (callback != null) MAIN.post(() -> {
                if (slot == null || session == binder()) callback.onReply(reply);
            });
        }
    }

    static synchronized void sendLatest(Object slot, String cmd, ReplyCallback cb) {
        if (tail != null && tail.slot == slot && tail.session == binder()) {
            tail.cmd = cmd;
            tail.callback = cb;
            return;
        }
        tail = new Request(slot, cmd, true, cb);
        D4ExtClient.class.notifyAll();
        EXEC.execute(tail);
    }

    public static synchronized void execAsync(String cmd, boolean waitReply, ReplyCallback cb) {
        tail = null;
        D4ExtClient.class.notifyAll();
        EXEC.execute(new Request(null, cmd, waitReply, cb));
    }

    public static String exec(String cmd, boolean waitReply) {
        return exec(cmd, waitReply, null);
    }

    private static String exec(String cmd, boolean waitReply, IBinder expected) {
        if (isOnlineSession()) return ONLINE_BLOCKED_REPLY;
        IBinder b = binder();
        if (expected != null && b != expected) return "ERR:SESSION_CHANGED";
        if (b == null) return "ERR:NOT_CONNECTED";
        Parcel data = Parcel.obtain();
        Parcel reply = Parcel.obtain();
        try {
            data.writeInterfaceToken(D4ExtBridge.IFACE);
            data.writeString(cmd);
            data.writeInt(waitReply ? 1 : 0);
            int flags = waitReply ? 0 : IBinder.FLAG_ONEWAY;
            boolean ok = b.transact(D4ExtBridge.TX_EXEC_SYNC, data, waitReply ? reply : null, flags);
            if (!ok) return "ERR:TRANSACT";
            if (!waitReply) return "QUEUED";
            reply.readException();
            String res = reply.readString();
            return res != null ? res : "OK";
        } catch (Throwable t) {
            return "ERR:" + t.getClass().getSimpleName();
        } finally {
            data.recycle();
            reply.recycle();
        }
    }

    public static final int TOUCH_ACT_LOOK_DELTA = 0x40000000;

    public static void sendTouch(int mode, float mx, float my, float mz, float lx, float ly, float speed, int actions) {
        if (isOnlineSessionFast()) return;
        IBinder b = binder();
        if (b == null) return;
        Parcel data = Parcel.obtain();
        try {
            data.writeInterfaceToken(D4ExtBridge.IFACE);
            data.writeInt(mode);
            data.writeFloat(mx);
            data.writeFloat(my);
            data.writeFloat(mz);
            data.writeFloat(lx);
            data.writeFloat(ly);
            data.writeFloat(speed);
            data.writeInt(actions);
            b.transact(D4ExtBridge.TX_SET_TOUCH, data, null, IBinder.FLAG_ONEWAY);
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
        }
    }

    /**
     * Streams 1:1 screen-swipe look/rotation delta (degrees) without touching stick axes or speed.
     */
    public static void sendLookDelta(int mode, float deltaYawDeg, float deltaPitchDeg) {
        if (deltaYawDeg == 0f && deltaPitchDeg == 0f) return;
        sendTouch(mode, 0f, 0f, 0f, deltaYawDeg, deltaPitchDeg, 1f, TOUCH_ACT_LOOK_DELTA);
    }

    public static void setAspectRatio(float ratio) {
        if (isOnlineSessionFast()) return;
        IBinder b = binder();
        if (b == null) return;
        Parcel data = Parcel.obtain();
        try {
            data.writeInterfaceToken(D4ExtBridge.IFACE);
            data.writeFloat(ratio);
            b.transact(D4ExtBridge.TX_SET_ASPECT, data, null, IBinder.FLAG_ONEWAY);
        } catch (Throwable ignored) {
        } finally {
            data.recycle();
        }
    }

    public static void registerGamepadCallback(final IBinder cb) {
        EXEC.execute(new Runnable() {
            @Override
            public void run() {
                if (isOnlineSession()) return;
                IBinder b = binder();
                if (b == null) return;
                Parcel data = Parcel.obtain();
                try {
                    data.writeInterfaceToken(D4ExtBridge.IFACE);
                    data.writeStrongBinder(cb);
                    b.transact(D4ExtBridge.TX_REGISTER_GAMEPAD_CB, data, null, IBinder.FLAG_ONEWAY);
                } catch (Throwable ignored) {
                } finally {
                    data.recycle();
                }
            }
        });
    }

    public static void pushGamepadConfig(final int[] cfg) {
        if (cfg == null) return;
        final int[] copy = cfg.clone();
        EXEC.execute(new Runnable() {
            @Override
            public void run() {
                if (isOnlineSession()) return;
                IBinder b = binder();
                if (b == null) return;
                Parcel data = Parcel.obtain();
                try {
                    data.writeInterfaceToken(D4ExtBridge.IFACE);
                    data.writeIntArray(copy);
                    b.transact(D4ExtBridge.TX_SET_GAMEPAD_CONFIG, data, null, IBinder.FLAG_ONEWAY);
                } catch (Throwable ignored) {
                } finally {
                    data.recycle();
                }
            }
        });
    }

    public static void pushMenuState(final boolean open) {
        EXEC.execute(new Runnable() {
            @Override
            public void run() {
                if (isOnlineSession()) return;
                IBinder b = binder();
                if (b == null) return;
                Parcel data = Parcel.obtain();
                try {
                    data.writeInterfaceToken(D4ExtBridge.IFACE);
                    data.writeInt(open ? 1 : 0);
                    b.transact(D4ExtBridge.TX_SET_MENU_STATE, data, null, IBinder.FLAG_ONEWAY);
                } catch (Throwable ignored) {
                } finally {
                    data.recycle();
                }
            }
        });
    }
}
