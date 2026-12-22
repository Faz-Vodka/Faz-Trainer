package com.d4trainer.overlay;
import android.app.Service;
import android.content.Context;
import android.content.Intent;
import android.os.IBinder;
import android.view.WindowManager;
public final class TrainerOverlayService extends Service {
    public boolean appHidden;
    @Override public IBinder onBind(Intent i) { return null; }
    public Context getOverlayContext() { return this; }
    public void applyThemeLive() {}
    public static WindowManager.LayoutParams g(TrainerOverlayService svc) { return null; }
    public static void j(TrainerOverlayService svc) {}
    public static void k(TrainerOverlayService svc) {}
    public static void m(TrainerOverlayService svc) {}
}
