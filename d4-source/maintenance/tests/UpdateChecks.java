package com.d4trainer.plus;

import java.util.*;
import java.nio.file.*;

public final class UpdateChecks {
    static void check(boolean ok,String why) {
        if(!ok) throw new AssertionError(why);
    }
    public static void main(String[] args) throws Exception {
        check(GameVersionDetector.getStatusBadgeTextCached().startsWith("App v2.6 "),"launcher version");
        check(GameVersionDetector.getHeaderBadgeCached().startsWith("2.6 "),"trainer version");
        int rpmChanges=0, chargeChanges=0;
        float lastRpm=0, lastCharge=0;
        for(int i=1;i<=10000;i++) {
            float next=i/10000f;
            if(NitroSpeedoHud.rpmChanged(lastRpm,next)){lastRpm=next;rpmChanges++;}
            if(NitroSpeedoHud.chargeChanged(lastCharge,next)){lastCharge=next;chargeChanges++;}
            check(Math.round(lastRpm*16)==Math.round(next*16) && (lastRpm>=.87f)==(next>=.87f),"RPM transition");
            check(Math.round(lastCharge*100)==Math.round(next*100),"charge transition");
        }
        check(rpmChanges==17 && lastCharge==1f && chargeChanges<400,"redraw count");
        check(!NitroSpeedoHud.rpmChanged(.30f,.33f) && NitroSpeedoHud.chargeChanged(.001f,0),"stable RPM and empty NOS");
        System.out.println("PASS 10000 slow samples, RPM transitions="+rpmChanges+", charge transitions="+chargeChanges);
        int n=0;
        String[] codes={"en","id","es","pt-BR","zh_CN","vi"};
        String[] settings={"Settings","Pengaturan","Ajustes","Configurações","设置","Cài đặt"};
        for(int cycle=0;cycle<3;cycle++) for(int i=0;i<codes.length;i++) {
            D4TLocale.setLang(null,codes[i]);
            check(D4TLocale.languageIndex()==i && D4TLocale.getDisplayName().equals(D4TLocale.languages()[i]),codes[i]);
            check(settings[i].equals(D4TLocale.tr("Settings")),codes[i]+" settings");
            check(D4TLocale.tr("D4 TRAINER V2.6").contains("2.6"), "localized version");
            check(D4TLocale.tr("Settings > Hair").startsWith(settings[i]),"path");
            if(i==0) continue;
            for(String key:new String[]{"Custom Position","SAVE CURRENT SCENE","SAVED SCENES","Manage Saved Files","Scene name","Delete scene?"})
                check(!key.equals(D4TLocale.tr(key)),codes[i]+" "+key);
            if(i<3) continue;
            Map<String,String> m=TrainerLanguages.get(D4TLocale.getLang());
            for(String key:Spanish.MAP.keySet()) {
                check(m.containsKey(key) && !m.get(key).trim().isEmpty(),codes[i]+" key "+key);
                check(m.get(key).equals(D4TLocale.trExact(key)),key);
                n++;
            }
        }
        D4TLocale.setLang(null,"en");
        check(SavedPositionPanel.isCustomSubmenu("ext_spn_scenes") && SavedPositionPanel.isCustomSubmenu("tp_saved_pos"),"panels");
        String row="1,4294967295,2.000,-50.001,12.000,0.000,-90.000,180.000";
        String data=row+";"+row;
        check(SavedPositionPanel.validScene(data),"scene");
        for(String bad:new String[]{"",row+";",row+";2",row.replace("2.000","NaN"),row.replace("-90.","-400."),row.replace("1,","4,"),row.replace("4294967295","4294967296"),(row+";").repeat(64)+row})
            check(!SavedPositionPanel.validScene(bad),"reject "+bad);
        ArrayList<SavedPositionPanel.SavedPos> list=SavedPositionPanel.parseScenes("道路\t"+data+"\n测试\t"+row+"\n");
        check(list.size()==2 && list.get(0).name.equals("道路"),"Unicode names");
        list.remove(0);
        check(SavedPositionPanel.serializeScenes(list).equals("测试\t"+row+"\n"),"remove scene");
        check(SavedPositionPanel.parseScenes("loc\t1.0\t2.0\t3.0\t90.0").isEmpty(),"teleport separation");
        for(int width:new int[]{1280,1918,2340,2712,3200}) for(int pad:new int[]{0,48,125})
            for(int i=0;i<=100;i++) {
                float x=i*.01f;
                int packed=NitroSpeedoHud.packPosition(x,1f-x);
                int actual=NitroSpeedoHud.positionPixel(packed,false,pad,width-20,420);
                int y=NitroSpeedoHud.positionPixel(packed,true,8,792,154);
                check(Math.abs(actual-pad-x*(width-pad-440))<=1 && Math.abs(y-8-(1f-x)*630)<=1,"HUD mapping");
                float at=GameWindow.origin(pad,48)+x*(width-2*pad);
                check(Math.abs(at+48-pad-x*(width-2*pad))<.01f,"touch X");
            }
        System.out.println("PASS "+n+" translations across three switch cycles, scene storage and 1515 HUD/touch positions");
        if(args.length>0) {
            int skeleton=0,hang=0;
            Set<String> unique=new HashSet<>();
            for(String name:new String[]{"062750 (1)","062750","083528 (1)","101152","105302","112537","145319","151544","152145"}) {
                Path f=Paths.get(args[0],"GameCrash-20261218-"+name+".txt");
                if(!Files.isRegularFile(f)) continue;
                String raw=Files.readString(f);
                if(!unique.add(raw)) continue;
                StringBuilder report=new StringBuilder(raw);
                CrashNotes.append(report);
                String notes=report.substring(raw.length());
                if(notes.contains("crSkeletonData")) skeleton++;
                else if(notes.contains("HangDetectThread")) hang++;
                else throw new AssertionError("unclassified "+name);
            }
            System.out.println("Crash logs unique="+unique.size()+" skeleton="+skeleton+" hang="+hang);
            if(unique.size()==8) check(skeleton==7 && hang==1,"crash counts");
        }
    }
}
