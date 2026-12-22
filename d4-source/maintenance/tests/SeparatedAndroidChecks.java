package com.thegwchr.fuzzy;

import android.content.*;
import android.net.Uri;
import android.os.Looper;
import java.io.File;
import java.lang.reflect.Method;
import java.lang.reflect.Proxy;
import java.nio.file.Files;
import java.util.*;
import static com.thegwchr.fuzzy.ModInstallChecks.*;

/** Run only on a disposable emulator using the production APK on the app_process classpath. */
public final class SeparatedAndroidChecks {
    public static void main(String[] args) throws Exception {
        try { run(args[0]); } catch (Throwable t) { t.printStackTrace(System.out); System.exit(1); }
        System.exit(0);
    }
    static void run(String dir) throws Exception {
        if (Looper.getMainLooper()==null) Looper.prepareMainLooper();
        Class<?> thread=Class.forName("android.app.ActivityThread");
        Context system=(Context)thread.getMethod("getSystemContext").invoke(thread.getMethod("systemMain").invoke(null));
        File home=Files.createTempDirectory(new File(dir).toPath(),"worker-").toFile();
        File game=new File(home,"game");
        require(game.mkdir());
        SharedPreferences prefs=(SharedPreferences)Proxy.newProxyInstance(SeparatedAndroidChecks.class.getClassLoader(),
            new Class[]{SharedPreferences.class},(p,m,a)-> {
                if (a!=null && "d4_separate_import".equals(a[0])) return true;
                if (a!=null && a.length==2) return a[1];
                if (m.getReturnType()==boolean.class) return false;
                return null;
            });
        Context ctx=new ContextWrapper(system) {
            public Context getApplicationContext() { return this; }
            public File getFilesDir() { return home; }
            public File getCacheDir() { return home; }
            public File getExternalFilesDir(String type) { return type==null?home:new File(home,type); }
            public File[] getExternalFilesDirs(String type) { return new File[]{getExternalFilesDir(type)}; }
            public SharedPreferences getSharedPreferences(String name,int mode) { return prefs; }
        };
        java.lang.reflect.Field version=Class.forName("com.d4trainer.plus.GameVersionDetector").getDeclaredField("sCachedVersion");
        version.setAccessible(true);
        version.setInt(null,1);
        File archive=new File(game,"androidv.rpf");
        byte[] source=fixture("inside.rpf",fixture("one.dat",original));
        Files.write(archive.toPath(),source);
        File input=new File(home,"hair.zip");
        Class<?> engine=Class.forName("com.thegwchr.fuzzy.ModsEngine");
        Object worker=engine.getDeclaredMethod("get").invoke(null);
        Method run=engine.getDeclaredMethod("runImport",Context.class,Uri.class);
        run.setAccessible(true);
        for (String entry:new String[]{"one.dat","missing.dat"}) {
            Files.write(input.toPath(),zip("mods/x64v.rpf/inside.rpf/"+entry,replacement));
            run.invoke(worker,ctx,Uri.fromFile(input));
            Object error=engine.getDeclaredMethod("getLastImportError").invoke(worker);
            System.out.println("Import "+entry+" result "+error);
            same(archive,source);
            require(!new File(game,"update").exists());
            ArrayList<String> roots=new ArrayList<>();
            ModMethods.addRoots(ctx,game,roots);
            if (entry.equals("one.dat")) {
                ModMethods.addRoots(ctx,game,roots);
                require(roots.size()==1 && new File(roots.get(0)).equals(new File(game,"mods")));
                byte[] edited=Files.readAllBytes(new File(roots.get(0),"androidv.rpf").toPath());
                require(Arrays.equals(readSlot(readSlot(edited,0),0),replacement));
                ModVault vault=new ModVault(home,game,1,Collections.emptyList());
                vault.change(find(vault,"hair.zip"),false,true);
            } else require(roots.isEmpty() && error!=null);
        }
        File stock=new File(game,"update/update.rpf");
        require(stock.getParentFile().mkdirs());
        // Optional fixture contains the supplied OIV's update directives and
        // distinct synthetic stock/manual archives with an unrelated custom entry.
        File sample=new File(dir,"rgs-update.oiv");
        if (sample.isFile()) {
            byte[] pristine=Files.readAllBytes(new File(dir,"stock.rpf").toPath());
            byte[] manual=Files.readAllBytes(new File(dir,"manual.rpf").toPath());
            Files.write(stock.toPath(),pristine);
            File live=new File(game,"mods/Update.rpf");
            Files.write(live.toPath(),manual);
            // runImport is invoked directly here, so mirror the reset in startImport.
            engine.getDeclaredMethod("refresh",Context.class).invoke(worker,ctx);
            run.invoke(worker,ctx,Uri.fromFile(sample));
            Object result=engine.getDeclaredMethod("getLastImportError").invoke(worker);
            if (result!=null) throw new AssertionError(result);
            ModVault v=new ModVault(home,game,1,Collections.emptyList());
            ModVault.Pack pack=find(v,"rgs-update.oiv");
            File marker=new File(home,"custom.dat");
            ModVault.Editor editor=ModMethods.editor(ctx,new java.util.concurrent.atomic.AtomicBoolean());
            editor.extract(live,"custom.dat",marker);
            same(marker,"MOD".getBytes());
            int checked=0;
            try(java.util.zip.ZipFile oiv=new java.util.zip.ZipFile(sample);
                java.io.BufferedReader entries=Files.newBufferedReader(new File(dir,"rgs-targets.tsv").toPath())) {
                String line;
                while ((line=entries.readLine())!=null) {
                    String[] fields=line.split("\t");
                    File weapon=new File(home,"asset"+checked+".meta");
                    editor.extract(live,fields[0],weapon);
                    if (fields[0].endsWith(".rpf")) {
                        // Oversized PC particle pages must leave the mobile archive intact.
                        same(weapon,Files.readAllBytes(new File(dir,fields[1]).toPath()));
                    } else try(java.io.InputStream in=new java.io.BufferedInputStream(oiv.getInputStream(oiv.getEntry(fields[1])))) {
                        byte[] value=Files.readAllBytes(weapon.toPath());
                        for (byte b:value) require(in.read()==(b&255));
                        require(in.read()==-1 && value.length>3);
                    }
                    checked++;
                }
            }
            require(checked==11);
            require(!new File(game,"mods/update/update.rpf").exists());
            same(stock,pristine);
            v.change(pack,false,true);
            same(live,manual);
            same(stock,pristine);
            System.out.println("PASS 8 RGS metadata entries and 3 preserved particle archives");
            File nested=new File(dir,"nested.oiv");
            run.invoke(worker,ctx,Uri.fromFile(nested));
            Object nestedError=engine.getDeclaredMethod("getLastImportError").invoke(worker);
            if (nestedError!=null) throw new AssertionError(nestedError);
            ModVault.Pack nestedPack=find(v,"nested.oiv");
            File child=new File(home,"child.rpf");
            editor.extract(live,"android/patch/data/effects/ptfx.rpf",child);
            File kept=new File(home,"kept.dat");
            File changed=new File(home,"changed.meta");
            editor.extract(child,"custom.dat",kept);
            editor.extract(child,"sample.meta",changed);
            same(kept,"MOD".getBytes());
            same(changed,"<fixture/>".getBytes());
            v.change(nestedPack,false,true);
            same(live,manual);
            same(stock,pristine);
            System.out.println("PASS nested OIV uses the pre-existing mod archive");
            Files.delete(live.toPath());
            System.out.println("PASS RGS OIV update directives, weapons.meta, existing custom entry and byte-exact uninstall");
        }
        Files.write(stock.toPath(),updateFixture());
        File dlc=new File(home,"sunrise.zip");
        Files.write(dlc.toPath(),zip("mods/update/x64/dlcpacks/sunrise/dlc.rpf",fixture("one.dat",original)));
        run.invoke(worker,ctx,Uri.fromFile(dlc));
        require(new File(game,"mods/update/android/dlcpacks/sunrise/dlc.rpf").isFile());
        Class<?> toggle=Class.forName("com.thegwchr.fuzzy.ModsToggleManager");
        List<String> direct=new ArrayList<>();
        toggle.getDeclaredMethod("discoverCustomDlcPacksOnDisk",Context.class,File.class,LinkedHashSet.class,List.class)
            .invoke(null,ctx,game,new LinkedHashSet<String>(),direct);
        require(!direct.contains("sunrise"));
        toggle.getDeclaredMethod("reconcileActiveDlcListIfNeeded",Context.class,File.class,boolean.class)
            .invoke(null,ctx,game,true);
        same(stock,updateFixture());
        System.out.println("PASS Separated DLC not registered in original by Direct reconciler");
        System.out.println("PASS Android runImport, active roots, removal and failed import");
    }
}
