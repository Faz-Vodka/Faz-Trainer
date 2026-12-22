package com.d4trainer.plus;

import android.app.Activity;
import android.os.Build;
import android.view.View;
import android.view.WindowInsets;
import android.view.WindowInsetsController;
import com.thegwchr.fuzzy.CustomRatio;

/** NativeActivity takes the entire window surface. Its MotionEvents are
 * window-relative, even when the render buffer has a smaller fixed size. */
public final class GameWindow implements View.OnLayoutChangeListener {
    private GameWindow() {}
    private static final int[] location = new int[2];
    private static float frameX,frameY;
    private static int frameW,frameH;
    private static java.lang.ref.WeakReference<View> fit;

    static void viewport(float x,float y,int w,int h) {
        if(w>=320 && h>=180 && w<=8192 && h<=8192) {
            frameX=x; frameY=y; frameW=w; frameH=h;
        }
    }
    public static void trackFit(View v) {
        if(fit==null || fit.get()!=v) fit=new java.lang.ref.WeakReference<>(v);
    }

    static float origin(float frameOffset,int overlayOffset) { return frameOffset-overlayOffset; }

    // Native input is window-relative, while Canvas already includes the overlay's
    // parent offsets. Subtract those offsets once, even on asymmetric cutouts.
    public static void align(View view,android.graphics.Canvas canvas,float w,float h) {
        if(!(w>0 && h>0)) return;
        if(frameW<=0 || frameH<=0) {
            CustomRatio.applyTouchOverlayCanvasTransform(view,canvas,w,h);
            return;
        }
        view.getLocationInWindow(location);
        float dx=origin(frameX,location[0]), dy=origin(frameY,location[1]);
        if(dx!=0 || dy!=0) canvas.translate(dx,dy);
        if(frameW!=w || frameH!=h) canvas.scale(frameW/w,frameH/h);
    }


    public static void attach(Activity activity) {
        View decor = activity.getWindow().getDecorView();
        decor.addOnLayoutChangeListener(new GameWindow());
        decor.getViewTreeObserver().addOnGlobalLayoutListener(()->{
            if(CustomRatio.isFramedActive()) syncFit(decor,false);
        });
        sync(decor);
    }

    @Override public void onLayoutChange(View v, int l, int t, int r, int b,
                                         int ol, int ot, int or, int ob) {
        if (r - l != or - ol || b - t != ob - ot) sync(v);
    }

    static boolean useWindow(boolean framed, int w, int h) {
        return !framed && w >= h && w >= 320 && h >= 180 && w <= 8192 && h <= 8192;
    }

    private static void syncFit(View decor,boolean force) {
        View surface=fit==null?null:fit.get();
        if(surface==null || !surface.isAttachedToWindow() || surface.getRootView()!=decor.getRootView()) return;
        int w=surface.getWidth(),h=surface.getHeight();
        if(!useWindow(false,w,h)) return;
        surface.getLocationInWindow(location);
        if(force || frameX!=location[0] || frameY!=location[1] || frameW!=w || frameH!=h)
            D4ExtBridge.setTouchViewport(location[0],location[1],w,h);
    }

    public static void sync(View decor) {
        if(CustomRatio.isFramedActive()) {syncFit(decor,true); return;}
        int w = decor.getWidth(), h = decor.getHeight();
        // Fit owns a separate, centred SurfaceView and its non-zero offsets.
        if (useWindow(CustomRatio.isFramedActive(), w, h))
            D4ExtBridge.setTouchViewport(0f, 0f, w, h);
    }

    public static void immersive(View decor) {
        if (Build.VERSION.SDK_INT >= 30) {
            try {
                WindowInsetsController controller = decor.getWindowInsetsController();
                WindowInsets insets = decor.getRootWindowInsets();
                if (controller != null && (insets == null || !insets.isVisible(WindowInsets.Type.ime()))) {
                    controller.setSystemBarsBehavior(WindowInsetsController.BEHAVIOR_SHOW_TRANSIENT_BARS_BY_SWIPE);
                    controller.hide(WindowInsets.Type.systemBars());
                }
            } catch (RuntimeException ignored) { /* OEM fallback already applied by activity */ }
        }
        sync(decor);
    }
}
