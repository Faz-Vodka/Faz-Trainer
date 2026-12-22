package com.d4trainer.plus;

import android.content.Context;
import java.io.File;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.StandardCharsets;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.*;
import java.util.zip.ZipFile;

public final class HudAnimChecks {
    private static void check(boolean ok, String label) {
        if (!ok) throw new AssertionError(label);
    }

    // Small OPEN archive with one directory. Resources keep their RSC7 headers.
    static byte[] pack(Map<String, byte[]> files, boolean resource, boolean explicitSize) {
        int sectors = 1;
        for (byte[] b : files.values()) sectors += (b.length + 511) / 512;
        ByteBuffer r = ByteBuffer.allocate(sectors * 512).order(ByteOrder.LITTLE_ENDIAN);
        int names = 32 + files.size() * 16, offset = 1, sector = 1;
        r.putInt(0x52504637).putInt(files.size()+1).putInt(512-names).putInt(0x4e45504f);
        r.putInt(0).putInt(0x7fffff00).putInt(1).putInt(files.size());
        for (Map.Entry<String, byte[]> e : files.entrySet()) {
            byte[] name = e.getKey().getBytes(StandardCharsets.US_ASCII);
            byte[] b = e.getValue();
            System.arraycopy(name,0,r.array(),names + offset,name.length);
            int size = resource || explicitSize ? b.length : 0;
            r.putInt(offset | (size << 16)).putInt((sector << 8) | (size >>> 16) | (resource ? 0x80000000 : 0));
            if (resource) r.put(b,8,8);
            else r.putInt(b.length).putInt(0);
            System.arraycopy(b,0,r.array(),sector*512,b.length);
            sector += (b.length+511)/512;
            offset += name.length+1;
        }
        return r.array();
    }

    private static void verify(Map<String, AnimAddOnScanner.AddOnAnim> out, String label) {
        check(out.size()==8, label + " found " + out.size());
        for (int i=1; i<=8; ++i) {
            String dict="qpacc@gangsign"+i, clip="gangsign"+i+"_clip";
            AnimAddOnScanner.AddOnAnim a=out.get(dict+"|"+clip);
            check(a!=null && dict.equals(a.animDict) && clip.equals(a.animName), label+" "+dict);
        }
        System.out.println("PASS " + label + " 8/8 dictionary and clip pairs");
    }

    public static void main(String[] args) throws Exception {
        Path work = Files.createTempDirectory(Path.of(args[1]),"check-");
        Path loose = Files.createDirectory(work.resolve("animations"));
        Map<String,byte[]> files = new LinkedHashMap<>();
        try (ZipFile zip = new ZipFile(args[0])) {
            for (int i=1;i<=8;i++) {
                String name="qpacc@gangsign"+i+".ycd";
                try (var input=zip.getInputStream(zip.getEntry(name))) {
                    byte[] data=input.readNBytes(65537);
                    check(data.length<=65536, "sample size");
                    files.put(name,data);
                    Files.write(loose.resolve(name),data);
                }
            }
        }
        Method scan=AnimAddOnScanner.class.getDeclaredMethod("scanLooseModsAnimDir",
                Context.class,File.class,int.class,Set.class,Map.class);
        scan.setAccessible(true);
        Map<String, AnimAddOnScanner.AddOnAnim> out=new LinkedHashMap<>();
        scan.invoke(null,null,loose.toFile(),0,new HashSet<String>(),out);
        verify(out,"loose YCD");
        Method inspect=AnimAddOnScanner.class.getDeclaredMethod("inspectAnimDlcRpf",
                Context.class, File.class, String.class, Map.class);
        inspect.setAccessible(true);
        Path dlc=work.resolve("dlc.rpf");
        for (boolean explicit : new boolean[]{false,true}) {
            Files.write(dlc,pack(Map.of("stream.rpf",pack(files,true,true)),false,explicit));
            out.clear();
            inspect.invoke(null,null,dlc.toFile(),"sample",out);
            verify(out,"nested RPF explicitSize="+explicit);
        }
        scan.invoke(null,null,loose.toFile(),0,new HashSet<String>(),out);
        verify(out,"deduplicated");
        out.clear();
        byte[] legacy="pack:/wave_loop.clip\0".getBytes(StandardCharsets.US_ASCII);
        check(AnimAddOnScanner.extractClipsFromYcdBytes(legacy,"custom@wave","pack",out)==1 &&
                out.containsKey("custom@wave|wave_loop"),"legacy");
        byte[] raw=files.values().iterator().next();
        byte[] inflated=AnimAddOnScanner.inflateRawDeflateBounded(raw,16,raw.length-16,524288);
        Arrays.fill(inflated,0x28,0x30,(byte)0xff);
        check(AnimAddOnScanner.extractClipsFromYcdBytes(inflated,"custom@broken","pack",out)==0,
              "do not infer names from unrelated strings");
        check(AnimAddOnScanner.isExcludedDictName("veh@steer",false),"vehicle exclusion");
        System.out.println("PASS legacy, malformed and non-player checks");

        float unit=2.55f;
        int right=NitroSpeedoHud.speedoRightInset(2712,426,unit);
        int bottom=NitroSpeedoHud.speedoBottomInset(2712,unit);
        int shift=Math.round(226f*unit)-right;
        check(shift>=270 && shift<=280 && 2712-right<2430 && 1220-bottom<952,"control spacing");
        check(NitroSpeedoHud.speedoBottomInset(1100,unit)>172*unit,"raised NOS clearance");
        for (float scale : new float[]{1f,1.7f,2.55f,3.4f}) {
            int w=Math.round(800*scale);
            check(NitroSpeedoHud.speedoRightInset(w,Math.round(167*scale),scale)>110*scale,"handbrake");
            check(NitroSpeedoHud.speedoBottomInset(w,scale)>106*scale,"pedals");
        }
        System.out.println("PASS speedometer (2712x1220): shift="+shift+" x="+(2712-right-426)
                +".."+(2712-right)+" bottom Y="+(1220-bottom));
    }
}
