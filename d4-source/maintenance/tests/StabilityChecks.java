package com.d4trainer.plus;

import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.file.Files;
import java.nio.file.Path;
import java.util.Map;
import java.util.List;
import java.io.File;

public final class StabilityChecks {
    static void check(boolean value, String message) {
        if (!value) throw new AssertionError(message);
    }
    static String notes(String report) {
        StringBuilder b = new StringBuilder(report);
        CrashNotes.append(b);
        return b.substring(report.length());
    }
    static byte[] heist(boolean missing) {
        byte[] nested = HudAnimChecks.pack(Map.of("hair.ydd", new byte[64]), true, false);
        ByteBuffer b = ByteBuffer.allocate(512+nested.length).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0x52504637).putInt(5).putInt(416).putInt(0x4e45504f);
        for (int i=0, n=0; i<4; ++i) {
            b.putInt(n).putInt(0x7fffff00).putInt(i+1).putInt(1);
            n += new int[]{1,8,7,9}[i];
        }
        b.putInt(25).putInt(256).putInt(nested.length).putInt(0);
        b.put(("\0Android\0Models\0cdimages\0mpHeist4_"+(missing?"male":"female")+".rpf\0").getBytes());
        b.position(512).put(nested);
        return b.array();
    }
    public static void main(String[] args) throws Exception {
        char[] digits = new char[3];
        for (int n=999; n>=0; n--) {
            int count=NitroSpeedoHud.writeMaxDigits(n,digits);
            check(Integer.toString(n).equals(new String(digits,0,count)), "HUD MAX "+n);
        }
        byte[] statm = "11223344  1357911 3334 0 0 12 0\n".getBytes(java.nio.charset.StandardCharsets.US_ASCII);
        for (int size : new int[]{4096,16384,65536})
            check(GamePressure.residentFromStatm(statm,statm.length,size)==1357911L*size,"RSS page size "+size);
        for (int n=0; n<=17; n++)
            check(GamePressure.residentFromStatm(statm,n,4096)==0,"truncated statm "+n);
        for (String invalid : new String[]{"", "1 4", "x 1 0", "1 -1 0", "1 99x 2",
                "1 18446744073709551615 1", "1 9223372036854775807 0"}) {
            byte[] bytes=invalid.getBytes(java.nio.charset.StandardCharsets.US_ASCII);
            check(GamePressure.residentFromStatm(bytes,bytes.length,4096)==0,"invalid statm");
        }
        check(GamePressure.residentFromStatm(statm,statm.length,-1)==0,"invalid page size");
        System.out.println("PASS 1000 MAX values and RSS parser for 4/16/64 KiB pages, truncation and overflow");

        Path work = Files.createTempDirectory(Path.of(args[0]),"packs-");
        PackCheck check = new PackCheck();
        Path dlc = work.resolve("dlc.rpf");
        Files.write(dlc,heist(false));
        check(check.inspect(null,dlc.toFile(),true)==null,"valid mixed case mpHeist4");
        Files.write(dlc,heist(true));
        check("mpHeist4_female.rpf".equals(check.inspect(null,dlc.toFile(),true)),"missing female");
        Path extra = Files.write(work.resolve("dlc2.rpf"),heist(false));
        check(check.heistIssue(null,List.of(dlc.toFile(),extra.toFile())) == null,"split DLC");
        check(check.heistIssue(null,List.of(dlc.toFile())) != null,"missing DLC part");
        byte[] body=heist(false);
        ByteBuffer.wrap(body).position(16+5*16+25).put("dismemberment.rpf\0".getBytes());
        Path bodyPart=Files.write(work.resolve("dlc3.rpf"),body);
        check("dismemberment.rpf".equals(check.requiredIssue(null,List.of(dlc.toFile()),"dismemberment.rpf")),"missing dismemberment");
        check(check.requiredIssue(null,List.of(dlc.toFile(),bodyPart.toFile()),"dismemberment.rpf")==null,"split dismemberment");
        File download = new File("../androidv.rpf");
        File base = new File("../GTA V/androidv.rpf");
        if (download.length()==1713793536L && base.length()==1569329664L) {
            PackCheck mod = new PackCheck(), original = new PackCheck();
            String error = mod.inspect(null, download, false);
            check(error == null, "mod read failed " + error);
            check(mod.heavy() && mod.largeItems==15 && mod.largeBytes==566337536L
                    && mod.biggestBytes==(104L<<20) && "uppr_014_u.ydd".equals(mod.biggestName),
                    "mod profile "+mod.largeItems+" "+mod.largeBytes+" "+mod.biggestName);
            error = original.inspect(null,base,false);
            check(error == null && original.hasPlayers() && !original.heavy(), "base read "+error);
            System.out.println("PASS androidv.rpf mod vs base, 15 large entries "+mod.largeBytes+" bytes");
        }
        File folder = new File("../GTA V/update/android/dlcpacks/mpheist4");
        File main = new File(folder,"dlc.rpf"), first = new File(folder,"dlc1.rpf"),
                second = new File(folder,"dlc2.rpf");
        if (second.length()==927890944L && main.isFile() && first.isFile()) {
            String issue = check.heistIssue(null,List.of(main,first,second));
            check(issue==null, "split mpHeist4 "+issue);
            check("mpHeist4_female.rpf".equals(check.heistIssue(null,List.of(main,first))),
                    "missing real dlc2.rpf");
            System.out.println("PASS mpHeist4 real split with and without dlc2.rpf");
        }
        for (int i=0;i<15;++i) {
            String name=(i%2==0?"hair_":"cloth_")+i+".ydd";
            byte[] nested=HudAnimChecks.pack(Map.of(name,new byte[64]),true,false);
            Path file=work.resolve("pack"+i+".rpf");
            Files.write(file,HudAnimChecks.pack(Map.of("stream.rpf",nested),false,i%2==0));
            check(check.inspect(null,file.toFile(),false)==null,"valid pack "+i);
            ByteBuffer.wrap(nested).order(ByteOrder.LITTLE_ENDIAN).putInt(36,0x80000200);
            Files.write(file,HudAnimChecks.pack(Map.of("stream.rpf",nested),false,i%2==0));
            check(name.equals(check.inspect(null,file.toFile(),false)),"nested overflow "+i);
        }
        byte[] corrupt=heist(false);
        ByteBuffer.wrap(corrupt).order(ByteOrder.LITTLE_ENDIAN).putInt(28,Integer.MAX_VALUE);
        Files.write(dlc,corrupt);
        check(check.inspect(null,dlc.toFile(),true)!=null,"directory overflow");
        Files.write(dlc,java.util.Arrays.copyOf(heist(false),511));
        check(check.inspect(null,dlc.toFile(),true)!=null,"short archive");
        check(!check.exhausted(),"budget");
        check(GameWindow.useWindow(false,1918,856) && GameWindow.useWindow(false,1280,592)
                && GameWindow.useWindow(false,2712,1220),"landscape");
        check(!GameWindow.useWindow(true,1918,856) && !GameWindow.useWindow(false,0,0)
                && !GameWindow.useWindow(false,1080,2400),"fit and transient layouts");
        check(GamePressure.critical(true,500,500) && !GamePressure.critical(false,400,500)
                && !GamePressure.critical(true,550,500) && !GamePressure.critical(true,0,0),"memory gates");
        long mb = 1L<<20;
        check(GamePressure.nearLimit(2527*mb,890*mb,300*mb),"low memory before Android kill");
        check(!GamePressure.nearLimit(2527*mb,2500*mb,300*mb),"room for more memory");
        check(!GamePressure.nearLimit(2527*mb,0,300*mb),"unavailable memory");
        check(!GamePressure.nearLimit(900*mb,700*mb,300*mb),"small footprint");
        check(GamePressure.shouldPurge(24*mb,2100*mb,2000*mb,0,2000*mb,300*mb),"RSS spike");
        check(GamePressure.shouldPurge(64*mb,5035*mb,5035*mb,0,2000*mb,300*mb),"large resident heap");
        check(!GamePressure.shouldPurge(8*mb,5035*mb,3000*mb,0,2000*mb,300*mb),"busy heap");
        check(!GamePressure.shouldPurge(32*mb,2000*mb,2000*mb,0,2000*mb,300*mb),"stable memory");
        check(GamePressure.shouldPurge(20*mb,0,0,20*mb,2000*mb,300*mb),"released transient heap");
        Path mods=Files.createDirectory(work.resolve("mods"));
        Files.createFile(mods.resolve("AndroidV.rpf"));
        List<String> roots=List.of(mods.toString());
        check(D4ExtBridge.allocationTier(0,true,true,false,roots)==-2,"player-only Standard");
        check(D4ExtBridge.allocationTier(0,true,true,true,roots)==0,"extra DLC");
        check(D4ExtBridge.allocationTier(2,true,true,false,roots)==2,"Extreme unchanged");
        check(D4ExtBridge.allocationTier(1,true,true,false,roots)==1,"High unchanged");
        check(D4ExtBridge.allocationTier(2,false,false,false,List.of())==-1,"no unnecessary pools on clean launch");
        check(D4ExtBridge.allocationTier(0,false,false,false,List.of())==-1,"vanilla");
        Files.createFile(mods.resolve("update.rpf"));
        check(D4ExtBridge.allocationTier(0,true,true,false,roots)==0,"mixed mods");
        int logs=0;
        for(String[] pair : new String[][] {
                {"19-223645 (1)", "Community Stats"}, {"19-211745", "1.73.0 crSkeletonData"},
                {"19-231059", "1.73.0 crSkeletonData"}, {"19-232154", "dismemberment/"},
                {"19-105913","No matching"}, {"20-021714","No matching"}}) {
            Path file=Path.of("../GameCrash-202612"+pair[0]+".txt");
            if(!Files.isRegularFile(file)) continue;
            String raw=Files.readString(file).replace("\r\n","\n");
            int diagnostics=raw.indexOf("===== D4 diagnostics");
            if(diagnostics>=0) raw=raw.substring(0,diagnostics);
            check(notes(raw).contains(pair[1]),pair[0]);
            if(pair[1].startsWith("1.73") || pair[1].startsWith("Community"))
                check(!notes(raw.replace("46cdde8e","00000000")).contains(pair[1]),"wrong engine");
            ++logs;
        }
        for (String[] test : new String[][]{
            {"20261217-222310","No matching"}, {"20261217-222451","No matching"},
            {"20261217-222618","No matching"}, {"20261217-222711","No matching"},
            {"20261217-223129","No matching"}, {"20261217-234447","low-memory kill"},
            {"20261218-060646","mpHeist4_female.rpf"}, {"20261218-083528","crSkeletonData"}}) {
            Path log=Path.of("../GameCrash-"+test[0]+".txt");
            if (!Files.isRegularFile(log)) continue;
            String raw=Files.readString(log).replace("\r\n","\n");
            check(notes(raw).contains(test[1]), test[0]);
            if (test[1].equals("crSkeletonData")) {
                check(!notes(raw.replace("pid: 32499,", "pid: 77,")).contains(test[1]),"wrong PID");
                check(!notes(raw.replace("5043c77d","00000000")).contains(test[1]),"wrong engine");
            }
            ++logs;
        }
        System.out.println("PASS 15 synthetic DLC pairs, mpHeist4, truncation, viewport gates, pressure gates, "+logs+" crash logs");
    }
}
