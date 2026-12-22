package com.d4trainer.plus;

import android.content.SharedPreferences;
import java.lang.reflect.*;
import java.util.HashMap;

/** Host JVM only. Use the compile-time trainer stubs with a private in-memory preference store. */
public final class HudPreferencesChecks {
    static Field field(Object obj,String name) throws Exception {
        Field f=obj.getClass().getDeclaredField(name);
        f.setAccessible(true);
        return f;
    }
    static Object reload(SharedPreferences prefs,int speed,int nos) throws Exception {
        c.v host=new c.v();
        f.a settings=new f.a();
        field(settings,"a").set(settings,prefs);
        field(host,"c").set(host,settings);
        Constructor<?> ctor=NitroSpeedoHud.class.getDeclaredConstructor();
        ctor.setAccessible(true);
        Object hud=ctor.newInstance();
        field(hud,"host").set(hud,host);
        Method load=hud.getClass().getDeclaredMethod("loadPrefs");
        load.setAccessible(true);
        load.invoke(hud);
        if(field(hud,"customSpeed").getInt(hud)!=speed || field(hud,"customNos").getInt(hud)!=nos)
            throw new AssertionError("positions not restored independently");
        return hud;
    }
    public static void main(String[] args) throws Exception {
        HashMap<Object,Object> values=new HashMap<>(),pending=new HashMap<>();
        SharedPreferences prefs=(SharedPreferences)Proxy.newProxyInstance(HudPreferencesChecks.class.getClassLoader(),
            new Class<?>[]{SharedPreferences.class,SharedPreferences.Editor.class},(p,m,a)->{
                switch(m.getName()) {
                    case "contains": return values.containsKey(a[0]);
                    case "edit": return p;
                    case "putInt": pending.put(a[0],a[1]); return p;
                    case "apply": values.putAll(pending); pending.clear(); return null;
                    case "getBoolean": case "getInt": case "getFloat": case "getString":
                        return values.getOrDefault(a[0],a[1]);
                    default: throw new AssertionError(m.getName());
                }
            });
        Method save=NitroSpeedoHud.class.getDeclaredMethod("saveCustom",boolean.class,int.class);
        save.setAccessible(true);
        Object hud=reload(prefs,-1,-1);
        for(int i=0;i<=100;i++) {
            float x=i/100f;
            int s=NitroSpeedoHud.packPosition(x,1-x), n=NitroSpeedoHud.packPosition(1-x,x);
            save.invoke(hud,false,s);
            hud=reload(prefs,s,-1);
            save.invoke(hud,true,n);
            hud=reload(prefs,s,n);
            boolean nos=i%2!=0;
            save.invoke(hud,nos,-1);
            hud=reload(prefs,nos?s:-1,nos?-1:n);
            save.invoke(hud,!nos,-1);
            hud=reload(prefs,-1,-1);
        }
        System.out.println("PASS 404 HUD preference save/reset and reload transitions");
    }
}
