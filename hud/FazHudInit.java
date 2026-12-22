// SPDX-License-Identifier: GPL-3.0-only
// Added for FazTrainer, 2026-12-22. Attaches FazHud to the game without editing smali.
package com.d4trainer.overlay;

import android.app.Activity;
import android.app.Application;
import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.graphics.PixelFormat;
import android.net.Uri;
import android.os.Bundle;
import android.view.Gravity;
import android.view.View;
import android.view.WindowManager;

public final class FazHudInit extends ContentProvider implements Application.ActivityLifecycleCallbacks {
    private View hud;
    private View enb;
    private Activity owner;

    @Override public boolean onCreate() {
        ((Application) getContext().getApplicationContext()).registerActivityLifecycleCallbacks(this);
        return true;
    }

    @Override public void onActivityResumed(final Activity a) {
        if (hud != null || !a.getClass().getName().contains("GTAVNativeActivity")) return;
        a.getWindow().getDecorView().post(() -> {
            if (hud != null || a.isFinishing() || a.isDestroyed()) return;
            WindowManager.LayoutParams lp = new WindowManager.LayoutParams(-2, -2,
                    WindowManager.LayoutParams.TYPE_APPLICATION_PANEL,
                    WindowManager.LayoutParams.FLAG_NOT_FOCUSABLE | WindowManager.LayoutParams.FLAG_NOT_TOUCHABLE,
                    PixelFormat.TRANSLUCENT);
            lp.token = a.getWindow().getDecorView().getWindowToken();
            lp.gravity = Gravity.TOP | Gravity.START;
            WindowManager.LayoutParams full = new WindowManager.LayoutParams();
            full.copyFrom(lp);
            full.width = full.height = -1;
            full.flags |= WindowManager.LayoutParams.FLAG_LAYOUT_IN_SCREEN | WindowManager.LayoutParams.FLAG_LAYOUT_NO_LIMITS;
            if (android.os.Build.VERSION.SDK_INT >= 28) full.layoutInDisplayCutoutMode = 1;
            enb = new FazEnb(a);
            a.getWindowManager().addView(enb, full);
            final FazHud h = new FazHud(a);
            hud = h;
            owner = a;
            a.getWindowManager().addView(hud, lp);
        });
    }

    @Override public void onActivityDestroyed(Activity a) {
        if (a == owner) {
            a.getWindowManager().removeViewImmediate(hud);
            a.getWindowManager().removeViewImmediate(enb);
            enb = null;
            hud = null;
            owner = null;
        }
    }

    @Override public void onActivityCreated(Activity a, Bundle b) {}
    @Override public void onActivityStarted(Activity a) {}
    @Override public void onActivityPaused(Activity a) {}
    @Override public void onActivityStopped(Activity a) {}
    @Override public void onActivitySaveInstanceState(Activity a, Bundle b) {}
    @Override public Cursor query(Uri u, String[] p, String s, String[] a, String o) { return null; }
    @Override public String getType(Uri u) { return null; }
    @Override public Uri insert(Uri u, ContentValues v) { return null; }
    @Override public int delete(Uri u, String s, String[] a) { return 0; }
    @Override public int update(Uri u, ContentValues v, String s, String[] a) { return 0; }
}
