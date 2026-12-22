package com.d4trainer.plus;

import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.os.Bundle;
import android.app.Instrumentation;
import android.view.View;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.nio.ByteBuffer;
import java.security.MessageDigest;

/** Test-only instrumentation. Package with the unmodified DEX files of each build. */
public final class PopulationAndroidChecks extends Instrumentation {
    static void require(boolean ok, String message) {
        if (!ok) throw new AssertionError(message);
    }
    static String launch(String quality, String cli) throws Exception {
        SharedPreferences prefs=(SharedPreferences)Proxy.newProxyInstance(
                PopulationAndroidChecks.class.getClassLoader(),new Class[]{SharedPreferences.class},
                (p,m,a)->"quality".equals(a[0]) ? quality : a[1]);
        StringBuilder out=new StringBuilder();
        Class.forName("com.d4trainer.plus.CustomGraphicsHelper")
            .getMethod("appendCustomOrPresetArgs",StringBuilder.class,SharedPreferences.class,String.class)
            .invoke(null,out,prefs,cli);
        return out.toString();
    }
    static Method method(Class<?> cls,String name,Class<?>... types) throws Exception {
        Method m=cls.getDeclaredMethod(name,types);
        m.setAccessible(true);
        return m;
    }
    static void check(boolean baseline, Context context, Bundle result) throws Exception {
        String lowest=launch("lowest","");
        String fields=baseline?"popDensity:0;popVariety:0":"popDensity:1;popVariety:0.8";
        require(lowest.contains(fields),lowest);
        require(lowest.contains("-globalLOD=0.5") && lowest.contains("-androidQuality=low"),lowest);
        require(!launch("lowest","-globalLOD=0.7").contains("-globalLOD="),"LOD override");
        require(launch("lowest","-androidGfx=popDensity:0.25").isEmpty(),"manual override");
        result.putString("POP",fields);
        result.putString("GRAPHICS",lowest.replace(fields,"")+" | "+launch("low","")+" | "+launch("ultra","")+" | "+launch("custom",""));
        Class<?> cls=Class.forName("com.d4trainer.plus.NitroSpeedoHud$SpeedoView");
        Constructor<?> ctor=cls.getDeclaredConstructor(Context.class,boolean.class,int.class,int.class,int.class,boolean.class);
        ctor.setAccessible(true);
        Method update=method(cls,"updateTelemetry",int.class,float.class,int.class,int.class,int.class,
                             int.class,float.class,float.class,boolean.class);
        Method unit=method(cls,"setUnitMph",boolean.class);
        Method setMax=method(cls,"setMaxSpeed",int.class);
        Method draw=method(cls,"onDraw",Canvas.class);
        MessageDigest digest=MessageDigest.getInstance("SHA-256");
        for (int mode=0;mode<4;mode++) {
            int color=mode<2 ? 0xffffffff : 0xff000000;
            View view=(View)ctor.newInstance(context,mode>1,color,color,0xff1367ee,(mode&1)!=0);
            view.measure(0,0);
            int w=view.getMeasuredWidth(),h=view.getMeasuredHeight();
            view.layout(0,0,w,h);
            Bitmap image=Bitmap.createBitmap(w,h,Bitmap.Config.ARGB_8888);
            Canvas canvas=new Canvas(image);
            ByteBuffer pixels=ByteBuffer.allocate(image.getByteCount());
            for (int i=0;i<64;i++) {
                if(i>0){
                    unit.invoke(view,(i/8)%2==0);
                    update.invoke(view,i*17%1000,(i%16)/15f,i%12-1,i*19%1000,
                            i%5==0?-1:i*143,i*7%101,(i%31)/30f,(i%8)/7f,i%2==0);
                    if(i%4==0) setMax.invoke(view,i%8==0?9:999);
                }
                image.eraseColor(0);
                draw.invoke(view,canvas);
                pixels.clear();
                image.copyPixelsToBuffer(pixels);
                digest.update(pixels.array());
            }
            image.recycle();
        }
        result.putString("HUD256",android.util.Base64.encodeToString(digest.digest(),android.util.Base64.NO_WRAP));
    }
    @Override public void onCreate(Bundle args) {
        Bundle result = new Bundle();
        try {
            check("baseline".equals(args.getString("mode")), getTargetContext(), result);
            finish(android.app.Activity.RESULT_OK, result);
        } catch(Throwable error) {
            result.putString("error",android.util.Log.getStackTraceString(error));
            finish(android.app.Activity.RESULT_CANCELED,result);
        }
    }
}
