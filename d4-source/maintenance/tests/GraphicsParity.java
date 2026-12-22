package com.d4trainer.tests;
import android.app.*;
import android.content.*;
import android.content.pm.*;
import android.os.*;
import android.view.*;
import java.lang.reflect.*;
import java.security.MessageDigest;
import java.util.*;
import java.util.regex.*;

/**
 * Instrumentation-only test. Run in a separate test package with the launcher
 * DEX files. Pass -e test true for D4. Compare the hash of the ordered graphics
 * flags to the 1.73.0 baseline. The low-memory AVD exercises lowRam(), while a
 * context without ActivityManager exercises its false branch.
 */
public class GraphicsParity extends Instrumentation {
  static void check(boolean b,String s){if(!b)throw new AssertionError(s);}
  static void set(Object obj,String field,Object val)throws Exception{
    Field f=obj.getClass().getDeclaredField(field);f.setAccessible(true);f.set(obj,val);
  }
  static Object call(Activity a,String name,String...vals)throws Exception{
    Method m=a.getClass().getDeclaredMethod(name,vals.length==0?new Class[0]:new Class[]{String.class});
    m.setAccessible(true);return m.invoke(a,(Object[])vals);
  }
  Bundle args;
  public void onCreate(Bundle args) { this.args=args; start(); }
  public void onStart() {
    Looper.prepare();
    Bundle report=new Bundle();
    try {
      Context c=getTargetContext();
      boolean d4="true".equals(args.getString("test"));
      Class<?> cls=Class.forName("com.thegwchr.fuzzy.LauncherActivity");
      MessageDigest digest=MessageDigest.getInstance("SHA-256");
      int count=0,lowest=0,textureCases=0;
      for(boolean small:new boolean[]{false,true}){
        Context ctx=new ContextWrapper(c){
          public Object getSystemService(String s){
            return !small&&ACTIVITY_SERVICE.equals(s)?null:super.getSystemService(s);
          }
        };
        ActivityInfo info=new ActivityInfo();info.applicationInfo=c.getApplicationInfo();
        info.name=cls.getName();info.packageName=c.getPackageName();
        Activity a=newActivity(cls,ctx,null,(Application)c.getApplicationContext(),new Intent(c,cls),info,"",null,"",null);
        check(small==(Boolean)call(a,"lowRam"),"RAM branch");
        Map<String,String> data=new HashMap<>();
        SharedPreferences prefs=(SharedPreferences)Proxy.newProxyInstance(cls.getClassLoader(),new Class[]{SharedPreferences.class},
          (o,m,ar)->m.getName().equals("getString")?data.getOrDefault(ar[0],(String)ar[1]):m.getName().equals("contains")?data.containsKey(ar[0]):ar[1]);
        set(a,"prefs",prefs);
        for(String quality:new String[]{"low","","ultra","custom","lowest"}){
          if(!d4 && quality.equals("lowest"))continue;
          for(String texture:new String[]{"","0","1","2"})
          for(String lod:new String[]{"","0.5","1.0","1.5"})
          for(String mode:new String[]{"","on","aggressive"})
          for(String cli:new String[]{"","-textureQuality=1","-globalLOD=0.8","-androidGfx=water:2","-androidQuality=ultra"}){
            if(!mode.isEmpty() && (!texture.equals("2") || !lod.equals("1.0")))continue;
            if(!cli.isEmpty() && (!texture.equals("1")|| !lod.equals("1.5")))continue;
            data.clear();data.put("resolution","1280x720");data.put("quality",quality);data.put("textureQuality",texture);data.put("lowMemoryMode",mode);
            if(!lod.isEmpty()){
              data.put("gfx_lod",lod);data.put("gfx_popDensity","0.75");data.put("gfx_popVariety","0.4");data.put("gfx_shadows","1");data.put("gfx_water","2");data.put("gfx_aniso","8");data.put("gfx_fog","0");data.put("gfx_postfx","3");data.put("gfx_grass","2");data.put("gfx_extendedDistance","0.5");
            }
            String s=(String)call(a,"settingsArgs",cli);
            Matcher mat=Pattern.compile("-(androidQuality|androidGfx|textureQuality|globalLOD|noHD\\w*|multiSample|txaa|reflectionBlur|particleShadows)\\S*").matcher(s);
            String g="";while(mat.find())g+=mat.group()+" ";
            if(quality.equals("lowest")){
              if(cli.isEmpty())check(g.contains("popDensity:1;popVariety:0.8")&&g.contains("-globalLOD=0.5")&&g.contains("-androidQuality=low")&&g.contains("-textureQuality="+(texture.isEmpty()?"0":texture)),g);
              lowest++;
            }else{
              // Verify the intentional override first, then compare all other flags to stock.
              if(d4 && small && !texture.isEmpty() && !cli.startsWith("-textureQuality")){
                check(g.contains("-textureQuality="+texture+" "),g);
                g=g.replace("-textureQuality="+texture+" ","-textureQuality=0 ");
              }
              digest.update((g+"\n").getBytes("UTF-8"));count++;
            }
          }
        }
        if(d4){
          for(String tex:new String[]{"0","1","2"}){
            data.clear();data.put("textureQuality",tex);
            for(String q:new String[]{"lowest","low","","ultra","custom"}){
              data.put("quality",q);
              for(String cli:new String[]{"","-textureQuality=0","-textureQuality 1","-textureQualityExtra=1"}){
                String launch=(String)call(a,"settingsArgs",cli);
                boolean override=cli.startsWith("-textureQuality=")||cli.startsWith("-textureQuality ");
                String flag="-textureQuality=";
                check(override?!launch.contains(flag):launch.contains(flag+tex)&&launch.indexOf(flag)==launch.lastIndexOf(flag),q+" "+tex+" "+cli+" "+launch);
                check(tex.equals(data.get("textureQuality")),"lost texture setting");
                textureCases++;
              }
            }
          }
          int countProfiles=0;
          int profileIndex=0;
          for(String selected:new String[]{"d4_auto","endurance","d4_saver","performance","d4_balanced","clarity","fidelity","maximum"}){
            int wanted=new int[]{0,360,432,540,600,720,720,720}[profileIndex];
            String expectedTex=new String[]{"0","0","0","0","1","1","2","2"}[profileIndex++];
            data.clear(); data.put("graphicsPreset",selected);
            data.put("quality","custom");data.put("textureQuality","2");data.put("gfx_grass","3");
            String launch=(String)call(a,"settingsArgs","");
            check(!launch.contains("d4_")&&launch.contains("-androidGfx=")&&launch.contains("popDensity:1;popVariety:0.8"),launch);
            check(launch.contains("-androidFpsTarget=60") && launch.contains("-textureQuality="+expectedTex),launch);
            check(wanted==0||launch.contains("-height="+wanted),launch);
            check(data.size()==4 && data.get("gfx_grass").equals("3"),"overwrote custom");
            for(String rate:new String[]{"30","45","60","90","120","off"}){
                data.put("resolution","960x540");data.put("fpsTarget",rate);data.put("vsync","off");
                launch=(String)call(a,"settingsArgs","");
                check(launch.contains("-width=960 -height=540")&&launch.contains("-androidNoVSync")&&launch.contains("-textureQuality="+expectedTex),launch);
                check(rate.equals("off")?!launch.contains("androidFpsTarget"):launch.contains("-androidFpsTarget="+rate),launch);
                countProfiles++;
            }
            launch=(String)call(a,"settingsArgs","-width=1280 -height=720 -androidFpsTarget=45 -androidQuality=ultra -textureQuality=1");
            for(String key:new String[]{"-androidGfx","-androidQuality","-width=","-height=","-androidFpsTarget","-textureQuality"})
              check(!launch.contains(key),"manual override "+launch);
            data.put("graphicsPreset","");
            String custom=(String)call(a,"settingsArgs","");
            check(custom.contains("grass:3")&&custom.contains("-textureQuality=2")&&!custom.contains("androidFpsTarget"),custom);
          }
          check(countProfiles==48,"profile coverage");
          if(small){
            Class<?> gp=Class.forName("com.d4trainer.plus.GraphicsProfiles");
            Class<?> ui=Class.forName("com.d4trainer.plus.LauncherText");
            SharedPreferences actual=c.getSharedPreferences("launcher",0);
            for(String legacy:new String[]{"d4_saver","d4_auto","d4_balanced"}){
                actual.edit().clear().putString("quality",legacy).putString("textureQuality","2").putString("fpsTarget","90").commit();
                gp.getMethod("init",Activity.class,SharedPreferences.class,java.io.File.class).invoke(null,a,actual,null);
                check(legacy.equals(actual.getString("graphicsPreset","")) && actual.getString("quality","-").isEmpty() &&
                    actual.getString("textureQuality","").equals("2") && actual.getString("fpsTarget","").equals("90"),"migration");
            }
            for(String lang:new String[]{"en","id","es","pt","zh","vi"}){
                actual.edit().putString("launcherLanguage",lang).commit();
                gp.getMethod("init",Activity.class,SharedPreferences.class,java.io.File.class).invoke(null,a,actual,null);
                String[] names=(String[])ui.getMethod("presetNames").invoke(null);
                check(new HashSet<>(Arrays.asList(names)).size()==9,"localized preset names "+lang);
                String help=(String)ui.getMethod("help",String.class).invoke(null,"launcherMusic");
                check(help!=null && !help.isEmpty(),"help "+lang);
            }
            for(String music:new String[]{"off","","off"}){
                actual.edit().putString("launcherMusic",music).commit();
                check((Boolean)ui.getMethod("play",Context.class).invoke(null,c)==music.isEmpty(),"music");
            }
            Method commands=ui.getMethod("inspectCommands",String.class);
            Method hint=ui.getMethod("help",String.class);
            String original=(String)hint.invoke(null,"textureQuality");
            commands.invoke(null,"# -textureQuality=0\n-width=800");
            check(original.equals(hint.invoke(null,"textureQuality")),"commented command");
            commands.invoke(null,"-textureQuality=2");
            check(!original.equals(hint.invoke(null,"textureQuality")),"command notice");
            report.putString("commands","PASS");
            Class<?> updater=Class.forName("com.thegwchr.fuzzy.AppUpdate");
            Method isNewer=updater.getDeclaredMethod("isNewer",Context.class,org.json.JSONObject.class);
            isNewer.setAccessible(true);
            long installed=c.getPackageManager().getPackageInfo(c.getPackageName(),0).getLongVersionCode();
            Method stamp=updater.getDeclaredMethod("buildStamp",Context.class);
            stamp.setAccessible(true);
            long current=(Long)stamp.invoke(null,c);
            org.json.JSONObject update=new org.json.JSONObject().put("versionCode",installed);
            check((Boolean)isNewer.invoke(null,c,update.put("build",current+1)),"same code, newer build");
            check(!(Boolean)isNewer.invoke(null,c,update.put("build",current)),"same release");
            check(!(Boolean)isNewer.invoke(null,c,update.put("build",current-1)),"older release");
            report.putString("updates","PASS");
            report.putString("migration","PASS 3 profiles, 6 languages, music");
          }
          report.putString("profiles","PASS");
        }
      }
      report.putString("cases",count+" lowest="+lowest);
      if(d4){check(textureCases==120,"texture coverage");report.putString("textures","PASS "+textureCases);}
      String hash=android.util.Base64.encodeToString(digest.digest(),2);
      report.putString("hash",hash);
      check(count==176 && lowest==(d4?44:0),"Missing combinations");
      check(hash.equals("WbDCLESSn6wlJ5roNy39mOLxaZzdVFkV4bpGyeRoSho="),"Graphics flags differ from game 1.73.0");
      finish(Activity.RESULT_OK,report);
    }catch(Throwable t){
      report.putString("error",android.util.Log.getStackTraceString(t));
      finish(Activity.RESULT_CANCELED,report);
    }
  }
}
