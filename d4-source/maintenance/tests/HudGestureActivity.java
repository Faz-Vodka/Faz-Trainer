package com.d4trainer.plus;

import android.app.Activity;
import android.os.Bundle;
import android.view.*;
import android.widget.*;
import android.util.Log;
import java.lang.reflect.*;
import android.graphics.Bitmap;
import android.graphics.Canvas;

/** Emulator-only fixture. It runs the packaged HUD editor in a test window without overlay privileges. */
public final class HudGestureActivity extends Activity {
    int step;
    final int[] positions={-1,-1};
    private void alignment(View panel) {
        int[] offset=new int[2];
        panel.getLocationInWindow(offset);
        Bitmap buf=Bitmap.createBitmap(1,1,Bitmap.Config.ARGB_8888);
        for(int left:new int[]{0,117,65}) {
            int top=left/5, w=panel.getWidth()-2*left, h=panel.getHeight()-2*top;
            Canvas canvas=new Canvas(buf);
            GameWindow.viewport(left,top,w,h);
            GameWindow.align(panel,canvas,1280,720);
            float[] points={0,0,640,360,1280,720};
            canvas.getMatrix().mapPoints(points);
            for(int i=0;i<3;i++)
                if(Math.abs(points[2*i]+offset[0]-left-w*i*.5f)>.1f ||
                   Math.abs(points[2*i+1]+offset[1]-top-h*i*.5f)>.1f)
                    throw new AssertionError("overlay offset");
        }
        buf.recycle();
    }
    private static Field field(Object instance,String name) throws Exception {
        Field f=instance.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }
    private static void dispatch(View panel,int action,float x,float y) {
        MotionEvent e=MotionEvent.obtain(100,100+action,action,x,y,0);
        boolean touch=panel.dispatchTouchEvent(e);
        e.recycle();
        if(!touch) throw new AssertionError("missed touch");
    }
    private void checkView(Object h,boolean nos) throws Exception {
        int width=step<2?2400:step<4?1918:1280;
        int height=step<2?1080:step<4?856:650;
        int x0=step<2?0:42,y0=step<2?0:13;
        field(h,"screenW").setInt(h,width+x0);
        field(h,"screenH").setInt(h,height+y0);
        field(h,"vpSafeLeft").setInt(h,x0);
        field(h,"vpSafeTop").setInt(h,y0);
        D4TLocale.setLang(null,nos?"vi":"zh");
        Class<?> type=Class.forName("com.d4trainer.plus.NitroSpeedoHud$HudEditor");
        Constructor<?> c=type.getDeclaredConstructor(NitroSpeedoHud.class,boolean.class);
        c.setAccessible(true);
        ViewGroup panel=(ViewGroup)c.newInstance(h,nos);
        field(h,"editor").set(h,panel);
        FrameLayout frame=new FrameLayout(this);
        FrameLayout.LayoutParams layout=new FrameLayout.LayoutParams(width,height);
        layout.leftMargin=x0;
        layout.topMargin=y0;
        frame.addView(panel,layout);
        setContentView(frame);
        frame.postDelayed(()->{
            try { exercise(h,panel,nos); }
            catch(Throwable e) { Log.e("D4HudTest","FAILED gesture",e);finish(); }
        },350);
    }
    private void exercise(Object h,ViewGroup panel,boolean nos) throws Exception {
        int width=panel.getWidth(),height=panel.getHeight();
        alignment(panel);
        int index=nos?1:0, action=step<2?2:step<4?0:1;
        float targetX=width*(nos ^ (step>=2)?.62f:.4f), targetY=height*(nos?.55f:.46f);
        View preview=panel.getChildAt(0);
        if(positions[index]>=0) {
            int px=NitroSpeedoHud.positionPixel(positions[index],false,0,width,preview.getWidth());
            int py=NitroSpeedoHud.positionPixel(positions[index],true,0,height,preview.getHeight());
            if(Math.abs(preview.getX()-px)>1 || Math.abs(preview.getY()-py)>1)
                throw new AssertionError("reopen "+preview.getX()+","+preview.getY()+" expected "+px+","+py);
        }
        ViewGroup bar=(ViewGroup)panel.getChildAt(1);
        ViewGroup buttons=(ViewGroup)bar.getChildAt(1);
        Bitmap b=Bitmap.createBitmap(width,height,Bitmap.Config.ARGB_8888);
        panel.draw(new Canvas(b));
        b.recycle();
        float x=preview.getX()+preview.getWidth()/2f, y=preview.getY()+preview.getHeight()/2f;
        dispatch(panel,0,x,y);
        dispatch(panel,2,targetX,targetY);
        dispatch(panel,1,targetX,targetY);
        if(Math.abs(preview.getX()+preview.getWidth()/2f-targetX)>2) throw new AssertionError("drag X");
        if(Math.abs(preview.getY()+preview.getHeight()/2f-targetY)>2) throw new AssertionError("drag Y");
        float x1=preview.getX(), y1=preview.getY();
        int packed=NitroSpeedoHud.packPosition(x1/(width-preview.getWidth()),y1/(height-preview.getHeight()));
        dispatch(panel,0,targetX,targetY);
        dispatch(panel,2,1200,300);
        dispatch(panel,3,1200,300);
        if(preview.getX()!=x1 || preview.getY()!=y1) throw new AssertionError("cancel moved target");
        View save=buttons.getChildAt(action);
        float sx=bar.getX()+buttons.getX()+save.getX()+save.getWidth()/2f;
        float sy=bar.getY()+buttons.getY()+save.getY()+save.getHeight()/2f;
        Log.i("D4HudTest","panel="+width+"x"+height+" button="+save.getWidth()+"x"+save.getHeight()+" at "+sx+","+sy);
        dispatch(panel,0,sx,sy);
        dispatch(panel,1,sx,sy);
        panel.postDelayed(()->{
            try {
                if(action==2) positions[index]=packed;
                if(action==1) positions[index]=-1;
                if(field(h,"editor").get(h)!=null || field(h,"customSpeed").getInt(h)!=positions[0] ||
                   field(h,"customNos").getInt(h)!=positions[1] || NitroSpeedoHud.isCustom(nos)!=(positions[index]>=0))
                    throw new AssertionError("button "+action+" step "+step);
                Log.i("D4HudTest","PASS "+(nos?"NOS":"Speedometer")+" "+width+"x"+height+
                    " alignment, drag, ACTION_CANCEL and "+new String[]{"Cancel","Reset","Save"}[action]);
                if(++step<6) {
                    checkView(h,step%2==1);
                    return;
                }
            } catch(Throwable e) {Log.e("D4HudTest","FAILED button",e);}
            finish();
        },250);
    }

    @Override protected void onCreate(Bundle b) {
        super.onCreate(b);
        try {
            com.thegwchr.fuzzy.UpdatePackageChecks.android(this);
            Log.i("D4HudTest","PASS release certificate, incorrect version, foreign package, partial APK and different certificate");
            UpdateChecks.main(new String[0]);
            Log.i("D4HudTest","PASS Android dictionary, Spooner scene and position checks");
            Method inst=NitroSpeedoHud.class.getDeclaredMethod("inst");
            inst.setAccessible(true);
            Object h=inst.invoke(null);
            field(h,"ctx").set(h,this);
            getWindow().setDecorFitsSystemWindows(false);
            getWindow().getDecorView().getWindowInsetsController().hide(WindowInsets.Type.systemBars());
            field(h,"density").setFloat(h,2f);
            checkView(h,false);
            return;
        } catch(Throwable ex) {
            Log.e("D4HudTest","FAILED",ex);
        }
        finish();
    }
}
