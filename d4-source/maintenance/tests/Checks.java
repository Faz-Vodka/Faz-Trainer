package com.d4trainer.plus;

import java.nio.file.*;
import java.util.*;

public final class Checks {
    static int assertions;
    static void check(boolean ok, String label) {
        if (!ok) throw new AssertionError(label);
        assertions++;
    }
    static String notes(String raw) {
        StringBuilder b = new StringBuilder(raw);
        CrashNotes.append(b);
        check(b.substring(0,raw.length()).equals(raw), "raw preserved");
        return b.substring(raw.length());
    }
    public static void main(String[] args) throws Exception {
        String[] names = {"Settings", "Hair", "player_zero"};
        check(D4TLocale.trArray(names) == names, "English identity");
        D4TLocale.setLang(null, "ES");
        check(D4TLocale.languageIndex() == 2 && !D4TLocale.isIndonesian(), "ES");
        check(D4TLocale.getDisplayName().equals("Español"), "display name");
        check(Arrays.equals(D4TLocale.trArray(names),new String[]{"Ajustes","Pelo","player_zero"}),"array");
        check("Confirmar".equals(D4TLocale.pick("Confirm","Konfirmasi")), "pick");
        check("Atajo".equalsIgnoreCase(D4TLocale.tr("TRIGGER SLOT 8").split(" ")[0]), "slot");
        check("Ajustes > Pelo".equals(D4TLocale.tr("Settings > Hair")), "path");
        check(D4TLocale.tr("Apply the Azul preset live without rebuilding views (WCAG AA verified).").startsWith("Aplicar el tema Azul sin"), "preset");
        check("3 vehículos".equals(D4TLocale.tr("3 vehicles")), "count");
        check(D4TLocale.fingerprintError("abc123").contains("desconocida") && D4TLocale.fingerprintError("abc123").endsWith("(abc123)"),"fingerprint");
        for (Map.Entry<String,String> it : Spanish.MAP.entrySet()) {
            String v = it.getValue();
            check(!v.trim().isEmpty() && v.equals(D4TLocale.trExact(it.getKey())), it.getKey());
        }
        D4TLocale.setLang(null, "id");
        check(D4TLocale.isIndonesian() && "Pengaturan".equals(D4TLocale.tr("Settings")), "ID");
        var field = Class.forName("com.d4trainer.plus.D4TLocale$Indonesian").getDeclaredField("MAP");
        field.setAccessible(true);
        var keys = ((Map<?,?>)field.get(null)).keySet();
        Set<Object> missing = new TreeSet<>(keys);
        missing.removeAll(Spanish.MAP.keySet());
        System.out.println("ID keys " + keys.size() + " ES keys " + Spanish.MAP.size() + " missing " + missing);
        check(missing.isEmpty(),"coverage");
        D4TLocale.setLang(null, "de");
        check(D4TLocale.languageIndex()==0 && D4TLocale.trArray(names)==names,"fallback");
        for (String bad: new String[]{null,"","-1","20","1.0","abc","2147483648","99999999999999999999"})
            check(WardrobeNumber.parse(bad,20)==-1,"invalid " + bad);
        check(WardrobeNumber.parse(" 19 ",20)==19 && WardrobeNumber.parse("0",1)==0, "endpoints");
        check(WardrobeNumber.parse("12000",12001)==12000 && WardrobeNumber.parse("12000",37)==-1,"stale");
        String a = Files.readString(Path.of(args[0]));
        String b = Files.readString(Path.of(args[1]));
        check(notes(a).contains("SIGTRAP") && !notes(a).contains("HangDetect"),"A");
        check(notes(b).contains("rage::HangDetectThread") && !notes(b).contains("layout"),"B");
        check(notes(b.replace("5043c77d","00000000")).isEmpty(),"wrong build");
        check(notes(b.replace("2826604","2826600")).isEmpty(),"wrong PC");
        check(notes(b.replace("pid: 7175,","pid: 9000,")).isEmpty(),"wrong process");
        check(notes(a.substring(0,a.indexOf("===== Game process"))).isEmpty(),"no PID section");
        String noLayout = notes(a.replace("bad entry points","other"));
        check(!noLayout.contains("layout") && !noLayout.contains("SIGTRAP")
                && noLayout.contains("low-memory kill"),"independent Android exit reason");
        System.out.println("PASS " + assertions + " checks");
    }
}
