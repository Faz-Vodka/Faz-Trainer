package com.d4trainer.plus;

import java.io.File;
import java.nio.file.Files;
public final class GraphicsProfileChecks {
    static void require(boolean ok){if(!ok)throw new AssertionError();}
    public static void main(String[] args)throws Exception{
        require(GraphicsProfiles.values()[4].equals("custom"));
        require(GraphicsProfiles.presets().length==9);
        require(LauncherText.names().length==6 && LauncherText.presetNames().length==9);
        require(GraphicsProfiles.fpsValues().length==GraphicsProfiles.fpsLabels("off").length);
        require(GraphicsProfiles.recommend(12000,2500,8,false,2,70,false,2592000)==3);
        require(GraphicsProfiles.recommend(12000,7000,8,false,2,70,false,2592000)==7);
        require(GraphicsProfiles.recommend(12000,7000,8,false,2,0,false,2592000)==6);
        require(GraphicsProfiles.recommend(12000,7000,8,false,2,70,true,2592000)==5);
        require(GraphicsProfiles.recommend(12000,7000,8,false,2,70,false,3700000)==6);
        require(GraphicsProfiles.recommend(8192,4000,8,true,2,0,false,2592000)==1);
        require(GraphicsProfiles.recommend(4096,2800,4,false,2,0,false,2592000)==2);
        require(GraphicsProfiles.recommend(8192,4200,8,false,2,30,false,2592000)==4);
        require(GraphicsProfiles.recommend(8192,4200,8,false,2,15,false,2592000)==3);
        String[] example={"base","800x360","960x432","1200x540","1332x600","1600x720","2000x900","2400x1080"};
        String[] textures={"","0","0","0","1","1","2","2"};
        for(int t=0;t<=7;t++){
            require(GraphicsProfiles.size(2400,1080,t,"base").equals(example[t]));
            for(boolean small:new boolean[]{false,true})
            for(String tex:new String[]{"","0","1","2","-1","2 -bad"}){
                String exp=t==0?(tex.matches("[012]")?tex:small?"0":""):textures[t];
                require(GraphicsProfiles.textureFor(tex,"",t,small).equals(exp));
            }
            StringBuilder flags=new StringBuilder(); GraphicsProfiles.effects(flags,t,true,true);
            if(t==0)require(flags.length()==0);
            else require(flags.toString().contains("popDensity:1;popVariety:0.8")&&!flags.toString().contains("Fps")&&!flags.toString().contains("VSync"));
        }
        File tmp=Files.createTempDirectory("bench26").toFile();File sample=new File(tmp,"Benchmark-test.txt");
        try{
            Files.writeString(sample.toPath(),"Frames Per Second\nPass 0,10,60,40\nPass 1,20,80,60\n");
            require(GraphicsProfiles.benchmark(tmp)==50);
            Files.writeString(sample.toPath(),"Frames Per Second\nPass 0,10,60,invalid\n");
            require(GraphicsProfiles.benchmark(tmp)==0);
        }finally{sample.delete();tmp.delete();}
        int count=0;
        for(int[] res:new int[][]{{640,360},{1280,720},{1920,1080},{2400,1080},{2712,1220},{3840,2160},{3088,1440},{2520,1080},{2208,1768},{2560,1600},{4096,1024}}){
            int w=res[0],h=res[1],last=0;
            for(int[] f:GraphicsProfiles.scales(w,h)){
                int x=(w*f[0]/f[1])&~1,y=(h*f[0]/f[1])&~1;
                require(x>=320&&y>=180&&x>last&&x<=w&&y<=h);
                last=x;
            }
            require(last==w);last=0;
            for(int tier=1;tier<=7;tier++){
                String[] pair=GraphicsProfiles.size(w,h,tier,"").split("x");
                int x=Integer.parseInt(pair[0]),y=Integer.parseInt(pair[1]);
                require((x&1)==0&&(y&1)==0&&x>=320&&y>=180&&x<=w&&y<=h);
                require(Math.abs((double)x/y-(double)w/h)<0.025);
                require(x*y>=last);last=x*y;count++;
            }
        }
        System.out.println("PASS "+count+" profile/display pairs, 96 texture cases, benchmark inputs and Auto");
    }
}
