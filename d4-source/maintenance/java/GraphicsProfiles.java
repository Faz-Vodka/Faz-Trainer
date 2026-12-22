package com.d4trainer.plus;

import android.app.Activity;
import android.app.ActivityManager;
import android.content.Context;
import android.content.SharedPreferences;
import android.graphics.Point;
import android.os.Build;
import java.io.*;
import java.util.Locale;

/** Launcher only. Zero means manual, -1 means automatic, 1..7 are fixed presets. */
public final class GraphicsProfiles {
    private static final long MIB=1048576L;
    private static final String KEY="graphicsPreset";
    private static final String[] IDS={"","d4_auto","endurance","d4_saver","performance","d4_balanced","clarity","fidelity","maximum"};
    private static final int[] EDGE={0,360,432,540,600,720,900,Integer.MAX_VALUE};
    private static final String[] LOD={"","0.5","0.5","0.65","0.8","1.0","1.25","1.5"};
    private static final String[] TEXTURE={"","0","0","0","1","1","2","2"};
    // shadow, soft, hires, long, range, AO, fog, reflection, grass, particles, water, post, blur, FXAA, AF
    private static final String[] FIELDS={"shadows","softShadows","hiresShadows","longShadows","shadowDistance","ssao","fog","reflections","grass","particles","water","postfx","motionBlur","fxaa","aniso"};
    private static final String[][] SETTINGS={
        null,
        {"0","0","0","0","1","0","0","0","0","0","0","0","0","0","0"},
        {"0","0","0","0","1","0","0","0","0","0","0","0","0","0","2"},
        {"0","0","0","0","1","0","0","0","0","1","1","1","0","1","4"},
        {"1","1","0","0","1","1","1","1","1","1","1","1","0","1","4"},
        {"1","1","0","0","1","1","1","2","1","2","1","2","0","1","8"},
        {"2","2","1","1","1.5","2","1","2","2","2","1","2","0.25","1","8"},
        {"3","3","1","1","2","3","1","3","3","3","1","3","0.5","1","16"}
    };
    private static final String[] DISTANCE={"","","","","",";distanceScaling:0.5;extendedDistance:0",";distanceScaling:0.75;extendedDistance:0.25",";distanceScaling:1;extendedDistance:0.5"};
    private GraphicsProfiles(){}

    public static String[] values(){return new String[]{"lowest","low","","ultra","custom"};}
    public static String[] labels(String[] original){original[0]=LauncherText.word("LOWEST");return original;}
    public static String[] presets(){return IDS.clone();}
    static int id(String code){
        for(int i=1;i<IDS.length;i++)if(IDS[i].equals(code))return i==1?-1:i-1;
        return 0;
    }
    public static void init(Activity a,SharedPreferences p,File bench){
        LauncherText.init(p);
        String old=p.getString("quality","");
        if("60".equals(p.getString("fpsTarget","")))p.edit().putString("fpsTarget","").apply();
        if(old!=null && old.startsWith("d4_") && id(old)!=0){
            SharedPreferences.Editor e=p.edit().putString("quality","");
            if(!p.contains(KEY))e.putString(KEY,old);
            e.apply();
        }
        // Read the last completed benchmark on the launcher worker, never on the render thread.
        if(benchmarkDir==null||!benchmarkDir.equals(bench))lastScore=0;
        benchmarkDir=bench;
        cachedAuto=0;
        if(bench!=null)try{
            java.util.concurrent.ForkJoinPool.commonPool().execute(()->{
                double score=benchmark(bench);
                if(bench==benchmarkDir)lastScore=score;
            });
        }catch(RuntimeException ignored){}
    }
    private static volatile File benchmarkDir;
    private static volatile double lastScore;
    private static File cachedFile;
    private static long cachedMtime,cachedLength;
    private static double cachedScore;
    private static String cachedDisplay;
    // Share the bounded parser with the original launcher status line.
    public static synchronized String lastResult(File folder){
        lastScore=benchmark(folder);
        return lastScore>0?cachedDisplay:null;
    }
    static synchronized double benchmark(File folder){
        try{
            File[] all=folder.listFiles();File latest=null;
            if(all==null)return 0;
            for(File f:all)if(f.getName().startsWith("Benchmark-")&&f.isFile()&&(latest==null||f.lastModified()>latest.lastModified()))latest=f;
            if(latest==null||latest.length()>262144)return 0;
            long modified=latest.lastModified(),length=latest.length();
            if(latest.equals(cachedFile)&&cachedMtime==modified&&cachedLength==length)return cachedScore;
            StringBuilder display=new StringBuilder();
            try(BufferedReader in=new BufferedReader(new InputStreamReader(new FileInputStream(latest),"UTF-8"))){
                boolean fps=false;int passes=0;double sum=0;
                for(String s;(s=in.readLine())!=null;){
                    if(s.startsWith("Frames Per Second")){fps=true;continue;}
                    if(!fps)continue;
                    if(!s.startsWith("Pass"))break;
                    String[] fields=s.split(",",5);if(fields.length<4)continue;
                    double rate=Double.parseDouble(fields[3].trim());
                    if(rate>0&&rate<=500){
                        if(passes>0)display.append(" / ");
                        display.append(String.format(Locale.ROOT,"%.1f",rate));
                        sum+=rate;
                        if(++passes==32)break;
                    }
                }
                cachedDisplay=display.toString();
                cachedFile=latest;cachedMtime=modified;cachedLength=length;
                return cachedScore=passes>0?sum/passes:0;
            }
        }catch(IOException|RuntimeException bad){return 0;}
    }
    static int recommend(long total,long free,int cores,boolean constrained,int gpu,double score,boolean mods,long pixels){
        if(constrained||total<3500||free<1152)return 1;
        int t=total<5500||cores<=4?2:total<7500||cores<6?3:total<9500||cores<8?4:total<11500?5:6;
        if(gpu==1)t=Math.min(t,3);
        if(gpu==0 && score<45)t=Math.min(t,4);
        if(free<2048)t=Math.min(t,2);
        else if(free<3072)t=Math.min(t,3);
        else if(free<4096)t=Math.min(t,4);
        if(score>0 && score<25)t=Math.max(1,t-1);
        if(mods)t=Math.min(t,free<4096?3:5);
        if(t==6 && gpu>=2 && score>=60 && free>=6144 && pixels<=2700000)t=7;
        return t;
    }
    private static int cachedAuto;
    public static boolean managed(SharedPreferences p){return id(p.getString(KEY,""))!=0;}
    public static int tier(Context c,SharedPreferences p){
        int tier=id(p.getString(KEY,""));
        if(tier>=0)return tier;
        if(cachedAuto!=0)return cachedAuto;
        try{
            ActivityManager am=(ActivityManager)c.getSystemService(Context.ACTIVITY_SERVICE);
            if(am==null)return 2;
            ActivityManager.MemoryInfo m=new ActivityManager.MemoryInfo();
            am.getMemoryInfo(m);
            android.util.DisplayMetrics dm=c.getResources().getDisplayMetrics();
            // GLES capability is a conservative hint, not a speed measurement.
            int gl=am.getDeviceConfigurationInfo().reqGlEsVersion;
            int gpu=gl==0?0:gl<0x30002?1:2;
            if(Build.VERSION.SDK_INT>=31&&Build.SOC_MODEL!=null){
                String soc=Build.SOC_MODEL.toLowerCase(Locale.ROOT);
                if(soc.startsWith("mt67")||soc.startsWith("sm4"))gpu=1;
            }
            return cachedAuto=recommend(m.totalMem/MIB,m.availMem/MIB,Runtime.getRuntime().availableProcessors(),
                 am.isLowRamDevice()||m.lowMemory,gpu,lastScore,p.getBoolean("d4HeavyLast",false),(long)dm.widthPixels*dm.heightPixels);
        }catch(RuntimeException unavailable){return 2;}
    }
    public static void refreshAuto(){cachedAuto=0;}
    public static String profileLabel(Context c,SharedPreferences p){return LauncherText.preset(tier(c,p)+1);}
    public static String textureLabel(Context c,SharedPreferences p){
        int t=tier(c,p);return LauncherText.word(t<=3?"NORMAL":t<=5?"HIGH":"VERY HIGH");
    }

    public static int[][] scales(int width,int height){
        int[][] all={{1,3},{11,30},{2,5},{1,2},{3,5},{2,3},{3,4},{5,6},{1,1}};
        int start=0;
        while(start<4 && (width*all[start][0]/all[start][1]<320||height*all[start][0]/all[start][1]<180))start++;
        return java.util.Arrays.copyOfRange(all,start,all.length);
    }
    static String size(int width,int height,int t,String fallback){
        if(t<=0||t>=EDGE.length||width<320||height<180)return fallback;
        int h=Math.min(height,EDGE[t])&~1;
        int x=(int)((long)width*h/height)&~1;
        return x<320||h<180?fallback:x+"x"+h;
    }
    public static String resolution(Activity a,SharedPreferences p,String fallback){
        int t=tier(a,p);if(t==0)return fallback;
        try{
            Point pt=new Point();a.getWindowManager().getDefaultDisplay().getRealSize(pt);
            return size(Math.max(pt.x,pt.y),Math.min(pt.x,pt.y),t,fallback);
        }catch(RuntimeException unavailable){return fallback;}
    }
    public static String resolutionLabel(String size,SharedPreferences p){
        return managed(p)?size+" ("+LauncherText.word("Recommended")+")":LauncherText.word("DEFAULT")+"  "+size;
    }
    public static String[] fpsValues(){return new String[]{"30","45","","90","120","off"};}
    public static String[] fpsLabels(String unlimited){return new String[]{"30","45","60","90","120",unlimited};}
    public static String fps(Activity a,SharedPreferences prefs){return "60";}
    public static String textureFor(String manual,String q,int t,boolean small){
        if(t>0)return TEXTURE[t];
        if("0".equals(manual)||"1".equals(manual)||"2".equals(manual))return manual;
        return small||"lowest".equals(q)?"0":"";
    }
    public static int defaultTexture(Context c,String q,boolean small){
        return small||"lowest".equals(q)?0:2;
    }
    public static void appendTexture(Context c,SharedPreferences p,StringBuilder out,String cli,boolean small){
        if(CustomGraphicsHelper.hasCliFlag(cli,"-textureQuality"))return;
        String value=textureFor(p.getString("textureQuality",""),p.getString("quality",""),tier(c,p),small);
        if(!value.isEmpty())out.append(" -textureQuality=").append(value);
    }
    static void effects(StringBuilder out,int t,boolean gfx,boolean lod){
        if(t<=0||!gfx)return;
        out.append(" -androidGfx=");
        for(int i=0;i<FIELDS.length;i++){
            if(i>0)out.append(';');
            out.append(FIELDS[i]).append(':').append(SETTINGS[t][i]);
        }
        out.append(DISTANCE[t]).append(";popDensity:1;popVariety:0.8");
        if(lod)out.append(" -globalLOD=").append(LOD[t]);
    }
    public static void appendEffects(Context c,SharedPreferences p,StringBuilder out,String cli){
        effects(out,tier(c,p),!CustomGraphicsHelper.hasCliFlag(cli,"-androidQuality")&&!CustomGraphicsHelper.hasCliFlag(cli,"-androidGfx"),
                !CustomGraphicsHelper.hasCliFlag(cli,"-globalLOD"));
    }
    public static String help(String key){return LauncherText.help(key);}
}
