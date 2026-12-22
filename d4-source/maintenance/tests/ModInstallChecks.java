package com.thegwchr.fuzzy;

import java.io.*;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.file.Files;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.*;

public final class ModInstallChecks {
    static final AtomicBoolean stop = new AtomicBoolean();
    static final byte[] original = {1,2,3}, replacement = {9,8,7,6};
    static int rejected;
    static void require(boolean ok) { if (!ok) throw new AssertionError(); }
    interface Attempt { void go() throws Exception; }
    static void reject(Attempt task) throws Exception {
        try { task.go(); throw new AssertionError("Unexpected success"); }
        catch (IOException expected) { rejected++; }
    }
    static byte[] zip(Object... entries) throws Exception {
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        try (ZipOutputStream z = new ZipOutputStream(bytes)) {
            for (int i=0;i<entries.length;i+=2) {
                z.putNextEntry(new ZipEntry((String)entries[i]));
                z.write((byte[])entries[i+1]);
                z.closeEntry();
            }
        }
        return bytes.toByteArray();
    }
    static void put(ModVault v,String name,byte[] data) throws Exception {
        v.read(true);
        v.install(name,new ByteArrayInputStream(data),data.length,stop);
    }
    static ModVault.Pack find(ModVault v,String name) throws IOException {
        for(ModVault.Pack p:v.read(false)) if (p.name().equals(name)) return p;
        throw new AssertionError(name);
    }
    static void same(File f,byte[] b) throws IOException { require(Arrays.equals(Files.readAllBytes(f.toPath()),b)); }

    static void android(File base,File game,File target,File mod) throws Exception {
        // Exercise the actual packaged smali (including its verifier), not the javac stubs.
        for (String cls:new String[]{"ModsEngine","ModsPage","ModMethods","ModsToggleManager","ModsManifest"})
            Class.forName("com.thegwchr.fuzzy."+cls,false,ModInstallChecks.class.getClassLoader()).getDeclaredMethods();
        Class<?> txn = Class.forName("com.thegwchr.fuzzy.ModsEngine$InstallTxn");
        File backups = new File(base,"txn-backup");
        Object obj = txn.getDeclaredConstructor(File.class,File.class).newInstance(game,backups);
        txn.getDeclaredMethod("installFile",File.class,String.class,AtomicBoolean.class).invoke(obj,mod,"common/sample.dat",stop);
        same(target,replacement);
        same(new File(backups,"common/sample.dat"),original);
        txn.getDeclaredMethod("rollback").invoke(obj);
        same(target,original);
        System.out.println("PASS Android InstallTxn.installFile + rollback");
    }

    // Small OPEN RPF7 fixtures. One directory, two binary slots.
    static byte[] fixture(String name,byte[] value) {
        byte[] bytes=new byte[512+((value.length+511)/512)*512+512];
        ByteBuffer b=ByteBuffer.wrap(bytes).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0x52504637).putInt(3).putInt(32).putInt(0x4e45504f);
        b.putInt(0).putInt(0x7fffff00).putInt(1).putInt(2);
        b.putInt(1).putInt(256).putInt(value.length).putInt(0);
        b.putInt(name.length()+2).putInt((bytes.length/512-1)<<8).putInt(3).putInt(0);
        b.put(("\0"+name+"\0two.dat\0").getBytes());
        b.position(512);
        b.put(value);
        b.position(bytes.length-512);
        b.put(original);
        return bytes;
    }
    static byte[] readSlot(byte[] archive,int i) throws IOException {
        ByteBuffer b=ByteBuffer.wrap(archive).order(ByteOrder.LITTLE_ENDIAN);
        int slot=32+i*16;
        int offset=(b.getInt(slot+4)>>>8)*512;
        int compressed=b.getInt(slot+2)&0xffffff;
        int len=b.getInt(slot+8);
        if (compressed==0) return Arrays.copyOfRange(archive,offset,offset+len);
        byte[] out=new byte[len];
        try (DataInputStream in=new DataInputStream(new InflaterInputStream(
                new ByteArrayInputStream(archive,offset,compressed),new Inflater(true)))) {
            in.readFully(out);
        }
        return out;
    }
    static byte[] updateFixture() {
        byte[] value="<SMandatoryPacksData>\n<Paths>\n<Item>dlcpacks:/stock/</Item>\n</Paths>\n</SMandatoryPacksData>".getBytes();
        byte[] data=new byte[1024];
        ByteBuffer b=ByteBuffer.wrap(data).order(ByteOrder.LITTLE_ENDIAN);
        b.putInt(0x52504637).putInt(4).putInt(32).putInt(0x4e45504f);
        b.putInt(0).putInt(0x7fffff00).putInt(1).putInt(1);
        b.putInt(1).putInt(0x7fffff00).putInt(2).putInt(1);
        b.putInt(8).putInt(0x7fffff00).putInt(3).putInt(1);
        b.putInt(13).putInt(256).putInt(value.length).putInt(0);
        b.put("\0common\0data\0dlclist.xml\0".getBytes());
        b.position(512);
        b.put(value);
        return data;
    }

    static void installData(ModVault v,String name,byte[] data,ModVault.Editor editor) throws Exception {
        v.read(true);
        v.install(name,new ByteArrayInputStream(data),data.length,stop,null,null,editor);
    }

    static void archiveChecks(File base,File game,boolean android) throws Exception {
        File rpf=new File(game,"androidv.rpf");
        byte[] nested=fixture("one.dat",original);
        byte[] initial=fixture("inside.rpf",nested);
        Files.write(rpf.toPath(),initial);
        File update=new File(game,"update/update.rpf");
        require(update.getParentFile().mkdirs());
        Files.write(update.toPath(),nested);
        ModVault vault=new ModVault(base,game,1,Collections.emptyList());
        String path="mods/x64v.rpf/inside.rpf/one.dat";
        byte[] input=zip(path,replacement,"androidv.rpf/two.dat",replacement,"update.rpf/one.dat",replacement);
        ModVault.Editor simulated=new ModVault.Editor() {
            public void extract(File archive,String key,File out) throws IOException {
                require(key.equals("inside.rpf"));
                Files.write(out.toPath(),readSlot(Files.readAllBytes(archive.toPath()),0));
            }
            public int patch(File archive,String path,Map<String,File> changes) throws IOException {
                try (RandomAccessFile f=new RandomAccessFile(archive,"rw")) {
                    for (String name:changes.keySet()) {
                        int slot=name.equals("two.dat")?1:0;
                        if (!name.equals("one.dat") && !name.equals("inside.rpf") && slot==0) return 0;
                        byte[] data=Files.readAllBytes(changes.get(name).toPath());
                        f.seek(40+slot*16);
                        f.writeInt(Integer.reverseBytes(data.length));
                        f.seek(slot==0?512:f.length()-512);
                        f.write(data);
                    }
                }
                return changes.size();
            }
        };
        ModVault.Editor actual=android ? (ModVault.Editor)Class.forName("com.thegwchr.fuzzy.ModMethods")
            .getDeclaredMethod("editor",Class.forName("android.content.Context"),AtomicBoolean.class)
            .invoke(null,null,stop) : simulated;
        class Import {
            void run(byte[] data,ModVault.Editor editor) throws Exception {
                vault.read(true);
                vault.install("mixed.zip",new ByteArrayInputStream(data),data.length,stop,null,null,editor);
            }
        }
        Import install=new Import();
        install.run(input,actual);
        ModVault.Pack pack=find(vault,"mixed.zip");
        require(pack.paths.size()==2 && pack.files.getName().equals("mods"));
        File copy=new File(pack.files,"androidv.rpf");
        byte[] result=Files.readAllBytes(copy.toPath());
        require(Arrays.equals(readSlot(readSlot(result,0),0),replacement));
        require(Arrays.equals(readSlot(readSlot(result,0),1),original));
        require(Arrays.equals(readSlot(result,1),replacement));
        require(Arrays.equals(readSlot(Files.readAllBytes(new File(pack.files,"update/update.rpf").toPath()),0),replacement));
        same(rpf,initial);
        same(update,nested);
        reject(()->install.run(input,actual));
        vault.change(find(vault,"mixed.zip"),false,false);
        vault.change(find(vault,"mixed.zip"),true,false);
        vault.change(find(vault,"mixed.zip"),false,true);
        require(!copy.exists());
        require(copy.equals(new File(game,"mods/androidv.rpf").getCanonicalFile()));
        byte[] hair=zip("Archive/mods/x64v.rpf/inside.rpf/one.dat",replacement);
        byte[] clothes=zip("mods/androidv.rpf/inside.rpf/two.dat",replacement);
        installData(vault,"hair.zip",hair,actual);
        installData(vault,"clothes.zip",clothes,actual);
        byte[] both=readSlot(Files.readAllBytes(copy.toPath()),0);
        require(Arrays.equals(readSlot(both,0),replacement) && Arrays.equals(readSlot(both,1),replacement));
        reject(()->installData(vault,"overlap.zip",hair,actual));
        vault.change(find(vault,"hair.zip"),false,false);
        byte[] only=readSlot(Files.readAllBytes(copy.toPath()),0);
        require(Arrays.equals(readSlot(only,0),original) && Arrays.equals(readSlot(only,1),replacement));
        vault.change(find(vault,"hair.zip"),true,false);
        vault.change(find(vault,"clothes.zip"),false,true);
        only=readSlot(Files.readAllBytes(copy.toPath()),0);
        require(Arrays.equals(readSlot(only,0),replacement) && Arrays.equals(readSlot(only,1),original));
        vault.change(find(vault,"hair.zip"),false,true);
        require(!copy.exists());
        Files.write(copy.toPath(),initial);
        installData(vault,"manual.zip",hair,actual);
        vault.change(find(vault,"manual.zip"),false,true);
        same(copy,initial);
        Files.delete(copy.toPath());
        require(ModVault.archivePath("androidv.rpf/mods/a.dat").equals("androidv.rpf/mods/a.dat"));
        reject(()->installData(vault,"partial.zip",zip("dlcpacks/missing/dlc1.rpf",nested),actual));
        String txn=".work-"+java.util.UUID.randomUUID();
        File stale=new File(vault.mirror.store,txn+"/old/androidv.rpf");
        require(stale.getParentFile().mkdirs() && new File(vault.root,txn).mkdir());
        Files.write(stale.toPath(),initial);
        Properties moving=new Properties();
        moving.setProperty("count","1");
        moving.setProperty("s0",copy.getPath());
        moving.setProperty("d0",stale.getPath());
        ModMirror.save(moving,vault.mirror.journal);
        vault.read(true);
        same(copy,initial);
        require(!stale.getParentFile().exists() && !vault.mirror.journal.exists());
        Files.delete(copy.toPath());
        System.out.println("PASS interrupted transaction recovery and temporary file cleanup");
        byte[] personal=fixture("one.dat",new byte[]{11,12,13});
        byte[] patch2=zip("mods/update/update.rpf/two.dat",replacement);
        byte[] patch1=zip("mods/update.rpf/one.dat",replacement);
        File flat=new File(game,"mods/UpDate.RPF");
        File canonical=new File(game,"mods/update/update.rpf");
        File appMods=new File(base,"app/game/Mods");
        File external=new File(appMods,"Update/UPDATE.rpf");
        require(external.getParentFile().mkdirs());
        for (File manual:new File[]{flat,canonical,external}) {
            Files.write(manual.toPath(),personal);
            ModVault owner=new ModVault(base,game,1,Arrays.asList(appMods.getPath(),new File(game,"mods").getPath()));
            installData(owner,"rgs.oiv.zip",patch2,actual);
            byte[] first=Files.readAllBytes(manual.toPath());
            require(Arrays.equals(readSlot(first,0),new byte[]{11,12,13}));
            require(Arrays.equals(readSlot(first,1),replacement));
            require(manual.equals(canonical) || !canonical.exists());
            reject(()->installData(owner,"same.zip",patch2,actual));
            reject(()->put(owner,"update.rpf",nested));
            same(manual,first);
            installData(owner,"second-patch.zip",patch1,actual);
            byte[] merged=Files.readAllBytes(manual.toPath());
            require(Arrays.equals(readSlot(merged,0),replacement) && Arrays.equals(readSlot(merged,1),replacement));
            owner.change(find(owner,"rgs.oiv.zip"),false,true);
            byte[] remaining=Files.readAllBytes(manual.toPath());
            require(Arrays.equals(readSlot(remaining,0),replacement) && Arrays.equals(readSlot(remaining,1),original));
            owner.change(find(owner,"second-patch.zip"),false,false);
            same(manual,personal);
            owner.change(find(owner,"second-patch.zip"),true,false);
            owner.change(find(owner,"second-patch.zip"),false,true);
            same(manual,personal);
            same(update,nested);
            Files.delete(manual.toPath());
        }
        Files.write(flat.toPath(),personal);
        Files.write(canonical.toPath(),nested);
        reject(()->installData(vault,"ambiguous.zip",patch2,actual));
        same(flat,personal);
        same(canonical,nested);
        Files.delete(canonical.toPath());
        Files.delete(update.toPath());
        installData(vault,"only-in-mods.zip",patch2,actual);
        vault.change(find(vault,"only-in-mods.zip"),false,true);
        same(flat,personal);
        Files.delete(flat.toPath());
        Files.write(update.toPath(),nested);
        installData(vault,"generated.zip",patch2,actual);
        require(canonical.exists());
        vault.change(find(vault,"generated.zip"),false,true);
        require(!canonical.exists());
        same(update,nested);
        System.out.println("PASS existing update RPF, alternate root, case, independent removal, ambiguity and generated cleanup");
        System.out.println("PASS shared game/mods archive, nested merge, overlap rejection, independent toggles and manual restore");
        if (android) {
            byte[] stock=updateFixture();
            Files.write(update.toPath(),stock);
            File dlclist=new File(game,"mods/update/update.rpf");
            File oneDlc=new File(game,"mods/update/android/dlcpacks/first/dlc.rpf");
            installData(vault,"dlc1.zip",zip("mods/update/x64/dlcpacks/first/dlc.rpf",nested),actual);
            installData(vault,"dlc2.zip",zip("dlcpacks/second/dlc.rpf",nested),actual);
            same(oneDlc,nested);
            String xml=new String(readSlot(Files.readAllBytes(dlclist.toPath()),2));
            require(xml.contains("stock") && xml.contains("first") && xml.contains("second"));
            same(update,stock);
            vault.change(find(vault,"dlc1.zip"),false,false);
            require(!oneDlc.exists());
            xml=new String(readSlot(Files.readAllBytes(dlclist.toPath()),2));
            require(xml.contains("stock") && !xml.contains("first") && xml.contains("second"));
            vault.change(find(vault,"dlc1.zip"),true,false);
            same(oneDlc,nested);
            vault.change(find(vault,"dlc2.zip"),false,true);
            vault.change(find(vault,"dlc1.zip"),false,true);
            same(update,stock);
            require(!oneDlc.exists() && !dlclist.exists());
            Files.write(update.toPath(),nested);
            System.out.println("PASS two DLCs, copied update.rpf registration, independent removal and unchanged base");
        }
        reject(()->install.run(zip(path,original,"androidv.rpf/inside.rpf/ONE.DAT",replacement),actual));
        reject(()->install.run(zip("androidv.rpf/../../escape.dat",replacement),actual));
        reject(()->install.run(zip("androidv.rpf/unknown.dat",replacement),actual));
        reject(()->install.run(zip("androidv.rpf/two.dat",replacement,"update.rpf/unknown.dat",replacement),actual));
        reject(()->install.run(input,new ModVault.Editor() {
            public void extract(File f,String key,File out) throws IOException { simulated.extract(f,key,out); }
            public int patch(File f,String path,Map<String,File> items) throws IOException {
                int count=simulated.patch(f,path,items);
                stop.set(true);
                return count;
            }
        }));
        stop.set(false);
        require(vault.read(false).isEmpty() && pack.dir.getParentFile().list().length==0);
        same(rpf,initial);
        same(update,nested);
        System.out.println("PASS grouped RPFs, nested edits, aliases, cancellation, removal, conflicts and unchanged originals. Android editor="+android);
    }

    public static void main(String[] args) throws Exception {
        File base = Files.createTempDirectory(new File(args[0]).toPath(),"mods-test-").toFile();
        File many=new File(base,"many");
        require(many.mkdir());
        ModVault wide=new ModVault(base,many,2,Collections.emptyList());
        for(int i=0;i<33;i++) put(wide,"pack-"+i+".zip",zip("mods/common/sample-"+i+".dat",replacement));
        require(wide.read(true).size()==33);
        same(new File(many,"mods/common/sample-32.dat"),replacement);
        reject(()->put(wide,"duplicate.zip",zip("mods/common/sample-32.dat",original)));
        same(new File(many,"mods/common/sample-32.dat"),replacement);
        File oldFile=new File(base,"old.dat"), newFile=new File(base,"new.dat");
        Files.write(oldFile.toPath(),original);
        Files.write(newFile.toPath(),replacement);
        Exception unavailable=new java.nio.file.AtomicMoveNotSupportedException("a","b","test");
        reject(()->ModVault.renameLocal(newFile,oldFile,false,unavailable));
        same(oldFile,original);
        if (File.separatorChar=='\\') {
            // Windows renameTo cannot replace a file. Failure must leave both files intact.
            reject(()->ModVault.renameLocal(newFile,oldFile,true,unavailable));
            same(oldFile,original);
            same(newFile,replacement);
            File other=new File(base,"other.dat");
            ModVault.renameLocal(newFile,other,false,unavailable);
            same(other,replacement);
        } else {
            ModVault.renameLocal(newFile,oldFile,true,unavailable);
            same(oldFile,replacement);
        }
        require(!newFile.exists());
        System.out.println("PASS 33 Separated packs, explicit new assets, duplicate protection and fallback rename");
        File game = new File(base,"game");
        File target = new File(game,"common/sample.dat");
        require(target.getParentFile().mkdirs());
        Files.write(target.toPath(),original);
        File mod=new File(base,"input"), bak=new File(base,"backup"), tmp=new File(target.getParent(),"tmp");
        Files.write(mod.toPath(),replacement);
        if (args.length>1 && args[1].equals("android")) android(base,game,target,mod);
        archiveChecks(base,game,args.length>1 && args[1].equals("android"));
        ModVault.backup(target,bak,stop);
        reject(()->ModVault.backup(mod,bak,stop));
        same(bak,original);
        for(int i=0;i<2;i++) {
            ModVault.backup(mod,tmp,stop);
            ModVault.publish(tmp,target);
            same(target,replacement);
            ModVault.backup(bak,tmp,stop);
            ModVault.publish(tmp,target);
            same(target,original);
        }
        reject(()->ModVault.publish(mod,target));
        same(target,original);
        System.out.println("PASS Direct file backup, replacement and restoration cycles");
        ModVault v=new ModVault(base,game,1,Collections.emptyList());
        File model=new File(game,"android/Car.yft");
        require(model.getParentFile().mkdirs());
        Files.write(model.toPath(),original);
        byte[] resource=new byte[512];
        ByteBuffer.wrap(resource).putInt(0x52534337);
        byte[] a=zip("mods/common/sample.dat",replacement,"d4mod.properties","gameVersion=1.61.1\nrequires=assets".getBytes());
        byte[] b=zip("x64/car.yft",resource);
        put(v,"first.zip",a);
        put(v,"second.zip",b);
        require(v.read(false).size()==2);
        ModVault.Pack one=find(v,"first.zip");
        v.validate(one,v.occupied(one));
        same(new File(one.files,"common/sample.dat"),replacement);
        same(target,original);
        same(model,original);
        reject(()->put(v,"duplicate.zip",a));
        reject(()->put(v,"alias.zip",zip("android/Car.yft",resource)));
        one=find(v,"first.zip");
        v.change(one,false,false);
        require(!find(v,"first.zip").enabled());
        put(v,"third.zip",a);
        ModVault.Pack disabled=find(v,"first.zip");
        reject(()->v.change(disabled,true,false));
        v.change(find(v,"third.zip"),false,true);
        v.change(find(v,"first.zip"),true,false);
        require(find(v,"first.zip").enabled());
        v.change(find(v,"first.zip"),false,true);
        require(v.read(false).size()==1);
        same(new File(find(v,"second.zip").files,"android/Car.yft"),resource);
        same(target,original);
        same(model,original);
        require(find(new ModVault(base,game,2,Collections.emptyList()),"second.zip").problem!=null);
        v.claimed.add("common/sample.dat");
        reject(()->put(v,"direct.zip",a));
        v.claimed.clear();
        reject(()->put(v,"bad.zip",zip("common/sample.dat",replacement,"../escape",original)));
        reject(()->put(v,"bad.zip",zip("common/sample.dat",new byte[0])));
        reject(()->put(v,"bad.zip",zip("common/sample.dat",original,"common/MISSING.dat",replacement)));
        reject(()->put(v,"bad.zip",Arrays.copyOf(a,a.length-10)));
        reject(()->put(v,"empty.zip",zip()));
        reject(()->put(v,"mixed.zip",zip("common/sample.dat",replacement,"scripts/extra.ASI",replacement)));
        reject(()->put(v,"mod.dll",replacement));
        reject(()->put(v,"mod.lua",replacement));
        reject(()->put(v,"mod.zip",zip("common/sample.dat",replacement,"d4mod.properties","requires=ScriptHookV".getBytes())));
        reject(()->put(v,"mod.zip",zip("common/sample.dat",replacement,"d4mod.properties","gameVersion=1.73.0".getBytes())));
        stop.set(true);
        reject(()->put(v,"cancel.zip",a));
        stop.set(false);
        reject(()->ModVault.space(base,Long.MAX_VALUE));
        require(v.read(false).size()==1 && !new File(base,"escape").exists());
        File rpf=new File(game,"androidv.rpf");
        Files.write(rpf.toPath(),original);
        reject(()->put(v,"androidv.rpf",replacement));
        byte[] archive=new byte[512];
        ByteBuffer buf=ByteBuffer.wrap(archive).order(ByteOrder.LITTLE_ENDIAN);
        buf.putInt(0x52504637).putInt(2).putInt(1).putInt(0x4e45504f);
        buf.putInt(0).putInt(0x7fffff00).putInt(1).putInt(1);
        buf.putInt(0).putInt(256).putInt(32);
        reject(()->put(v,"androidv.rpf",archive));
        put(v,"androidv.rpf",Arrays.copyOf(archive,1024));
        same(rpf,original);
        if (args.length>1 && !args[1].equals("android")) {
            File sample=new File(args[1]);
            ModVault.validateRpf(sample);
            ModVault heavy=new ModVault(base,game,1,Collections.emptyList());
            heavy.read(false);
            heavy.change(find(heavy,"androidv.rpf"),false,true);
            try (InputStream in=new FileInputStream(sample)) {
                heavy.install("androidv.rpf",in,sample.length(),stop);
            }
            File imported=new File(find(heavy,"androidv.rpf").files,"androidv.rpf");
            require(imported.length()==sample.length());
            same(rpf,original);
            heavy.change(find(heavy,"androidv.rpf"),false,true);
            require(!imported.exists());
            System.out.println("PASS streamed sample "+sample.length()+" bytes");
        }
        // Non-canonical home (mirrors Android /data/user/0 -> /data/data symlink) and capitalized Mods folder.
        File aliasGame=new File(base,"case-game");
        File aliasMods=new File(aliasGame,"Mods");
        File aliasSample=new File(aliasGame,"common/sample.dat");
        require(aliasMods.mkdirs() && aliasSample.getParentFile().mkdirs());
        Files.write(aliasSample.toPath(),original);
        File realHome=new File(base,"real-home");
        require(realHome.mkdirs());
        File nonCanonHome=new File(realHome,"../real-home");
        ModVault aliasVault=new ModVault(nonCanonHome,aliasGame,1,Collections.emptyList());
        require(aliasVault.root.equals(aliasVault.root.getCanonicalFile()));
        require(aliasVault.mirror.mods.getName().equals("Mods"));
        put(aliasVault,"case-mod.zip",a);
        aliasVault.change(find(aliasVault,"case-mod.zip"),false,false);
        aliasVault.change(find(aliasVault,"case-mod.zip"),true,false);
        aliasVault.change(find(aliasVault,"case-mod.zip"),false,true);
        require(!new File(aliasMods,"common/sample.dat").exists());
        same(aliasSample,original);
        // Also exercise a real symlink/junction if the host OS allows creating one.
        File linkHome=new File(base,"link-home");
        boolean linked=false;
        try {
            Files.createSymbolicLink(linkHome.toPath(),realHome.toPath());
            linked=true;
        } catch (IOException | UnsupportedOperationException ignored) {
            if (File.separatorChar=='\\') try {
                linked=new ProcessBuilder("cmd","/c","mklink","/J",linkHome.getAbsolutePath(),realHome.getAbsolutePath())
                    .start().waitFor()==0 && linkHome.exists();
            } catch (Exception ignoredToo) {}
        }
        if (linked) {
            try {
                ModVault linkVault=new ModVault(linkHome,aliasGame,1,Collections.emptyList());
                require(linkVault.root.equals(linkVault.root.getCanonicalFile()));
                if (Files.isSymbolicLink(linkHome.toPath())) require(linkVault.root.equals(aliasVault.root));
                put(linkVault,"link-mod.zip",a);
                linkVault.change(find(linkVault,"link-mod.zip"),false,true);
                same(aliasSample,original);
                System.out.println("PASS symlinked/junctioned home canonicalization");
            } finally {
                Files.deleteIfExists(linkHome.toPath());
            }
        }
        System.out.println("PASS non-canonical home and Mods casing regression");
        // Direct-parity checks: junk/screenshots skipped in explicit ZIP, full-parser handoff,
        // expanded update/ & extension support, hybrid PSO/RBF/XML headers, dotted DLC names,
        // new overlay files via installPlan, and download display names with colons/spaces.
        File updateData = new File(game, "update/android/data/tuning.meta");
        File audioRel = new File(game, "android/audio/sounds.rel");
        File mapYmt = new File(game, "common/data/world.ymt");
        File psoFile = new File(game, "common/data/pop.ymf");
        require(updateData.getParentFile().mkdirs() && audioRel.getParentFile().mkdirs() && mapYmt.getParentFile().mkdirs());
        Files.write(updateData.toPath(), original);
        Files.write(audioRel.toPath(), original);
        Files.write(mapYmt.toPath(), original);
        Files.write(psoFile.toPath(), original);
        byte[] xmlYmt = "<?xml version=\"1.0\" encoding=\"UTF-8\"?><data/>".getBytes();
        byte[] psoData = new byte[32];
        ByteBuffer.wrap(psoData).putInt(0x5053494e);
        byte[] noisyZip = zip(
            "__MACOSX/._sample.dat", original,
            ".DS_Store", original,
            "preview.png", original,
            "How to install.txt", original,
            "mods/update/android/data/tuning.meta", replacement,
            "mods/x64/audio/sounds.rel", replacement,
            "mods/common/data/world.ymt", xmlYmt,
            "mods/common/data/pop.ymf", psoData
        );
        File noisyZipFile = new File(base, "noisy.zip");
        Files.write(noisyZipFile.toPath(), noisyZip);
        try (ZipFile zf = new ZipFile(noisyZipFile)) { require(ModVault.explicit(zf)); }
        put(v, "Noisy Mod: v1.0 .zip", noisyZip);
        ModVault.Pack noisy = find(v, "Noisy Mod: v1.0 .zip");
        require(noisy.paths.size() == 4);
        v.change(noisy, false, true);
        // Verify full-parser handoff (never hijacked by explicitZip)
        for (Object[] sample : new Object[][]{
            {"mods/common/sample.dat", replacement, "assembly.xml", original},
            {"mods/common/sample.dat", replacement, "extra/nested.oiv", original},
            {"mods/common/sample.dat", replacement, "models/car.obj", original},
            {"mods/common/sample.dat", replacement, "loose_file.yft", resource}
        }) {
            File f = new File(base, "handoff.zip");
            Files.write(f.toPath(), zip(sample));
            try (ZipFile zf = new ZipFile(f)) { require(!ModVault.explicit(zf)); }
        }
        // Verify dotted DLC name + existing DLC name in plan.dlc + new file via installPlan (prepared!=null)
        File dottedDlc = new File(base, "dotted_dlc.rpf");
        Files.write(dottedDlc.toPath(), Arrays.copyOf(archive, 1024));
        File existingDlc = new File(game, "update/android/dlcpacks/stockdlc/dlc.rpf");
        require(existingDlc.getParentFile().mkdirs());
        Files.write(existingDlc.toPath(), Arrays.copyOf(archive, 1024));
        File newOverlayMeta = new File(base, "custom_mod.meta");
        Files.write(newOverlayMeta.toPath(), replacement);
        File updRpf = new File(game, "update/update.rpf");
        require(updRpf.getParentFile().isDirectory() || updRpf.getParentFile().mkdirs());
        Files.write(updRpf.toPath(), updateFixture());
        ModVault.Plan plan = new ModVault.Plan();
        plan.replacements.put("update/android/dlcpacks/mycar_v1.2/dlc.rpf", dottedDlc);
        plan.replacements.put("update/android/dlcpacks/stockdlc/dlc.rpf", dottedDlc);
        plan.replacements.put("common/data/custom_mod.meta", newOverlayMeta);
        plan.dlc.add("mycar_v1.2");
        plan.dlc.add("stockdlc");
        ModVault.Editor noopEditor = new ModVault.Editor() {
            public void register(File u, List<String> dlcs) {}
            public void extract(File a2, String e, File o) throws IOException { throw new IOException("unexpected"); }
            public int patch(File a2, String p, Map<String, File> c) { return c.size(); }
        };
        v.read(true);
        v.install("Plan: Direct-Parity .oiv", null, 0, stop, null, plan, noopEditor);
        ModVault.Pack planned = find(v, "Plan: Direct-Parity .oiv");
        require(planned.paths.contains("update/android/dlcpacks/mycar_v1.2/dlc.rpf"));
        require(planned.paths.contains("update/android/dlcpacks/stockdlc/dlc.rpf"));
        require(planned.paths.contains("common/data/custom_mod.meta"));
        same(new File(game, "mods/common/data/custom_mod.meta"), replacement);
        v.change(planned, false, true);
        require(!new File(game, "mods/common/data/custom_mod.meta").exists());
        // Garbage .yft must still be rejected
        reject(() -> put(v, "bad_yft.zip", zip("x64/car.yft", replacement)));
        System.out.println("PASS Direct-parity: junk/docs skip, full-parser handoff, extended types, hybrid headers, dotted/existing DLC, installPlan new files");
        System.out.println("PASS separate imports, assets, enable/disable, uninstall, conflicts, incomplete packages and scripts. Rejections: "+rejected);
    }
}
