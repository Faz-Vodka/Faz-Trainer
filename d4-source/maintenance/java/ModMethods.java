package com.thegwchr.fuzzy;

import android.app.Activity;
import android.content.Context;
import android.net.Uri;
import android.util.Log;
import android.view.View;
import android.widget.Toast;
import com.d4trainer.plus.D4TLocale;
import com.d4trainer.plus.GameVersionDetector;
import com.d4trainer.plus.OpenIVModSync;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.zip.ZipFile;

/** Launcher controls and the hand-off to the existing OpenIV read redirect. */
public final class ModMethods {
    private static final String PREF = "d4_separate_import";
    private static final String TITLE = "Mod Installation Method";
    private static final String[] METHODS = {"Direct Installation", "Separate Mod Directory"};

    private static String tr(String en,String id,String es) {
        return D4TLocale.isIndonesian() ? id : D4TLocale.isSpanish() ? es : D4TLocale.tr(en);
    }
    private static String cancel() { return tr("Cancel","Batal","Cancelar"); }
    static boolean separate(Context c) {
        return c.getSharedPreferences("launcher",0).getBoolean(PREF,false);
    }
    private static boolean busy() {
        return ModsEngine.get().isBusy() || ModsBatchInstaller.isRunning() || ModsToggleManager.isToggling();
    }
    private static void toast(Activity a,String msg) {
        if (!a.isFinishing() && !a.isDestroyed()) Toast.makeText(a,msg,Toast.LENGTH_LONG).show();
    }
    private static boolean ready(Activity a) {
        if (!busy()) return true;
        toast(a,tr("Mods Manager busy","Tunggu proses mod selesai","Gestor ocupado"));
        return false;
    }
    private static void selection(Activity a,GtaFrontend.Row row) {
        row.value.setVisibility(View.VISIBLE);
        row.value.setText(METHODS[separate(a)?1:0]);
    }

    static GtaFrontend.Row methodRow(Activity a) {
        GtaFrontend.Row row = new GtaFrontend.Row(a,TITLE);
        selection(a,row);
        row.setOnClickListener(v -> {
            if (!ready(a)) return;
            new GtaFrontend.Builder(a,TITLE).setItems(METHODS.clone(),(dialog,index) -> {
                if (index < 0 || index > 1) return;
                String message = index == 0
                    ? tr("Replaces game files after backup. Uninstall to restore.",
                         "Berkas game dicadangkan sebelum diganti. Hapus mod untuk memulihkannya.",
                         "Reemplaza archivos tras crear una copia. Desinstala para restaurar.")
                    : tr("Installs into game/mods. Compatible mods share RPF copies. New DLC is registered in the copy of update.rpf. Originals stay intact.",
                         "Mod dipasang di game/mods. Mod yang cocok berbagi salinan RPF. DLC baru didaftarkan di salinan update.rpf. Berkas asli tetap utuh.",
                         "Instala en game/mods. Los mods compatibles comparten copias RPF. Los DLC se registran en la copia de update.rpf. Se conservan los originales.");
                message += "\n\n"+tr("New imports only. Existing mods stay in place. No Script Hook V, .NET or external scripts.",
                       "Hanya untuk impor berikutnya. Mod lama tidak dipindahkan. Script Hook V, .NET dan skrip eksternal belum didukung.",
                       "Solo para nuevas importaciones. Los mods actuales no se mueven. Sin Script Hook V, .NET ni scripts externos.");
                new GtaFrontend.Builder(a,METHODS[index]).setMessage(message)
                    .setPositiveButton(tr("Select","Pilih","Elegir"),(d,i) -> {
                        if (!ready(a)) return;
                        a.getSharedPreferences("launcher",0).edit().putBoolean(PREF,index==1).apply();
                        selection(a,row);
                    }).setNegativeButton(cancel(),null).show();
            }).setNegativeButton(cancel(),null).show();
        });
        return row;
    }

    static GtaFrontend.Row managedRow(Activity a) {
        GtaFrontend.Row row = new GtaFrontend.Row(a,tr("Manage separate mods","Kelola mod terpisah","Gestionar mods separados"));
        row.setOnClickListener(v -> manage(a,null,0));
        return row;
    }

    private static void manage(Activity a, File selected, int action) {
        if (!ready(a)) return;
        android.os.AsyncTask.SERIAL_EXECUTOR.execute(() -> {
            try {
                Context c = a.getApplicationContext();
                List<ModVault.Pack> packs;
                synchronized (ModMethods.class) {
                    if (busy()) throw new IOException("Mods Manager busy");
                    File game = GameFolders.game(c);
                    ModVault vault = vault(c,game,action!=0);
                    packs = vault.read(action!=0);
                    if (selected != null) {
                        ModVault.Pack match = null;
                        for (ModVault.Pack p : packs) if (p.dir.equals(selected)) match = p;
                        if (match == null) throw new IOException("Refresh Mods Manager");
                        vault.change(match,action==1,action==3);
                    }
                }
                a.runOnUiThread(() -> {
                    if (a.isFinishing() || a.isDestroyed()) return;
                    if (action!=0) toast(a,tr("Saved. Restart the game.","Tersimpan. Mulai ulang game.","Guardado. Reinicia el juego."));
                    if (packs.isEmpty()) {
                        if (action==0) toast(a,tr("No separate mods installed","Belum ada mod terpisah","No hay mods separados"));
                        return;
                    }
                    String[] labels = new String[packs.size()];
                    for (int i=0;i<labels.length;i++) {
                        ModVault.Pack p = packs.get(i);
                        labels[i] = (p.problem!=null?"[!] ":p.enabled()?"[ON] ":"[OFF] ")+p.name();
                    }
                    new GtaFrontend.Builder(a,METHODS[1]).setItems(labels,(d,i) -> detail(a,packs.get(i)))
                        .setNegativeButton(cancel(),null).show();
                });
            } catch (Exception ex) { a.runOnUiThread(() -> toast(a,ex.toString())); }
        });
    }
    private static void detail(Activity a,ModVault.Pack p) {
        String remove = tr("Uninstall","Hapus","Desinstalar");
        String toggle = p.enabled()?tr("Disable","Nonaktifkan","Desactivar"):tr("Enable","Aktifkan","Activar");
        int action = p.enabled()?2:1;
        String msg = p.problem!=null?p.problem:String.join("\n",p.paths.subList(0,Math.min(4,p.paths.size())));
        if (ModMirror.shared(p)) msg="game/mods/\n"+msg;
        if (p.paths.size()>4) msg+="\n+"+(p.paths.size()-4);
        msg+="\n\n"+tr("Applies on the next launch with Mods ON.","Berlaku saat game dibuka lagi dengan Mods ON.","Se aplica al reiniciar con Mods ON.");
        new GtaFrontend.Builder(a,p.name()).setMessage(msg)
            .setPositiveButton(toggle,(d,i) -> manage(a,p.dir,action))
            .setNeutralButton(remove,(d,i) -> new GtaFrontend.Builder(a,remove+"?")
                .setMessage(p.name()).setPositiveButton(remove,(x,j) -> manage(a,p.dir,3))
                .setNegativeButton(cancel(),null).show())
            .setNegativeButton(cancel(),null).show();
    }

    private static String patchTarget(String path) throws IOException {
        // Same bounded URP1/URP2 header used by ModsRpf7.readRollbackTargetRelPath.
        try (RandomAccessFile in = new RandomAccessFile(path,"r")) {
            int magic = Integer.reverseBytes(in.readInt());
            if (magic == 0x31505255) return "update/update.rpf";
            in.seek(24);
            int n = Integer.reverseBytes(in.readInt());
            if (magic != 0x32505255 || n<=0 || n>4096) throw new IOException("Invalid rollback: "+path);
            byte[] rel = new byte[n];
            in.readFully(rel);
            return ModVault.key(new String(rel,StandardCharsets.UTF_8));
        }
    }

    private static ModVault vault(Context c,File game,boolean claims) throws IOException {
        if (game==null) throw new IOException("Select a game folder");
        ModVault v = new ModVault(c.getFilesDir(),game,GameVersionDetector.getDetectedVersion(c),
            OpenIVModSync.collectActiveModsDirs(c,game.getAbsolutePath()));
        v.currentEditor=editor(c,new AtomicBoolean());
        if (claims) claimDirect(c,game,v,new HashSet<>());
        return v;
    }

    // OIV resolves entries and repacks nested archives before installPlan.
    // Use the same mod archive for both stages, and only read it here.
    static synchronized ModMirror oivMirror(Context c,File game) throws IOException {
        if (c==null || game==null || !separate(c)) return null;
        ModMirror mirror=vault(c,game,false).mirror;
        mirror.recover();
        return mirror;
    }

    private static void claimDirect(Context c,File game,ModVault v,Set<String> patches) throws IOException {
        for (ModsManifest.ModEntry e : ModsManifest.loadForGameFolder(c,game,false)) {
            for (String file : e.installedFiles) v.claimed.add(ModVault.key(file));
            for (String path : e.rpfPatchRollbacks) patches.add(patchTarget(path));
            if (!e.dlcPackNames.isEmpty()) patches.add("update/update.rpf");
        }
        v.claimed.addAll(patches);
    }

    // The Direct reconciler scans game/mods too. Never let it register Separated DLC in the base RPF.
    static synchronized boolean excludeSeparated(Context c,File game,Set<String> names) {
        try {
            if (c==null || game==null || !new File(c.getFilesDir(),"D4Trainer/Mods").isDirectory()) return true;
            ModMirror mirror=new ModVault(c.getFilesDir(),game,0,Collections.emptyList()).mirror;
            if (mirror.journal.exists()) {
                mirror=new ModVault(c.getFilesDir(),game,0,
                    OpenIVModSync.collectActiveModsDirs(c,game.getAbsolutePath())).mirror;
                mirror.recover();
            }
            mirror.excludeDlcs(names);
            return true;
        } catch (Exception ex) {
            Log.w("D4Mods","Skipping DLC reconciliation until recovery",ex);
            return false;
        }
    }

    // The Direct synchronizer must not change an archive owned by Separated
    // outside its transaction. It would also invalidate the uninstall stamp.
    static synchronized boolean ownsModsUpdate(Context c, File game) {
        if (c==null || game==null) return false;
        try {
            return new ModVault(c.getFilesDir(),game,0,Collections.emptyList()).mirror.ownsUpdate();
        } catch (Exception ex) {
            Log.w("D4Mods","Cannot establish update.rpf ownership",ex);
            return true;
        }
    }

    public static void addRoots(Context c, File game, ArrayList<String> roots) {
        if (!new File(c.getFilesDir(),"D4Trainer/Mods").isDirectory()) return;
        try {
            ModVault v = new ModVault(c.getFilesDir(),game,GameVersionDetector.getDetectedVersion(c),roots);
            boolean mounted=false;
            for (String path:roots) if (new File(path).getCanonicalFile().equals(v.mirror.mods)) mounted=true;
            Set<String> used = new HashSet<>();
            for (ModVault.Pack p : v.read(false)) {
                if (!p.enabled()) continue;
                if (ModMirror.shared(p)) {
                    if (!mounted && v.mirror.mods.isDirectory() && v.mirror.mods.equals(v.mirror.mods.getCanonicalFile())) {
                        roots.add(v.mirror.mods.getPath());
                        mounted=true;
                    }
                    continue;
                }
                if (roots.size()>=36) continue; // legacy private overlays only
                try {
                    Set<String> next = new HashSet<>(used);
                    v.validate(p,next);
                    roots.add(p.files.getAbsolutePath());
                    used = next;
                } catch (IOException invalid) { Log.w("D4Mods","Skipped "+p.name(),invalid); }
            }
        } catch (Exception ex) { Log.w("D4Mods","Separate mods unavailable",ex); }
    }

    static ModVault.Editor editor(Context c,AtomicBoolean stop) {
        return new ModVault.Editor() {
            public void register(File update,List<String> dlcs) throws IOException {
                ModVault.check(stop);
                int result=ModsRpf7.patchUpdateRpfDlcList(c,null,update,dlcs,true,null,null);
                if (result!=0 && result!=1) throw new IOException("Cannot register DLC in mods/update/update.rpf");
                ModVault.check(stop);
            }
            public void extract(File archive,String entry,File output) throws IOException {
                if (!ModsRpf7.extractRpfEntryToFile(c,null,archive,entry,output,stop))
                    throw new IOException("Missing nested RPF: "+entry);
            }
            public int patch(File archive,String path,Map<String,File> changes) throws IOException {
                Map<String,ModsRpf7.RpfEntryPatch> entries=new LinkedHashMap<>();
                for (Map.Entry<String,File> item : changes.entrySet())
                    entries.put(item.getKey(),ModsRpf7.RpfEntryPatch.fromFile(item.getValue()));
                // The entire unpublished directory is discarded on failure. No second rollback copy.
                return ModsRpf7.patchRpfEntries(c,null,archive,path,entries,null,stop);
            }
        };
    }

    private static void installed(String name) {
        ModsEngine.get().appendLog("Separated → game/mods/: "+name+tr(" installed. Restart game."," terpasang. Mulai ulang game."," instalado. Reinicia el juego."));
    }

    static synchronized boolean route(Context c, Uri uri, String name, AtomicBoolean stop, long size,boolean isolated) throws IOException {
        try {
            ModVault.compatible(name);
            if (!isolated || !ModVault.standalone(name)) return false;
            ModVault v = vault(c,GameFolders.game(c),true);
            v.read(true);
            try (InputStream in = c.getContentResolver().openInputStream(uri)) {
                if (in==null) throw new IOException("Cannot open "+name);
                v.install(name,in,size>0?size:-1,stop);
            }
            installed(name);
            return true;
        } catch (IOException | RuntimeException ex) {
            ModsRpf7.checkCancelled(stop);
            throw new ModsRpf7.ArchiveException(name,ex.toString());
        }
    }

    static synchronized boolean explicitZip(Context c,File game,File source,String name,AtomicBoolean stop) throws IOException {
        if (!ModVault.lower(name).endsWith(".zip")) return false;
        try (ZipFile zip=new ZipFile(source)) {
            if (!ModVault.explicit(zip)) return false;
            ModVault v=vault(c,game,true);
            v.read(true);
            v.install(name,null,0,stop,zip,null,editor(c,stop));
            installed(name);
            return true;
        } catch (IOException | RuntimeException ex) {
            ModsRpf7.checkCancelled(stop);
            throw new ModsRpf7.ArchiveException(name,ex.toString());
        }
    }

    static synchronized void installPlan(Context c,File game,String name,Map<String,File> files,List<String> dlc,
            Map<String,Map<String,ModsRpf7.RpfEntryPatch>> changes,AtomicBoolean stop,File work) throws IOException {
        try {
            ModVault v=vault(c,game,true);
            v.read(true);
            ModVault.Plan plan=new ModVault.Plan();
            plan.dlc.addAll(dlc);
            plan.replacements.putAll(files);
            for (String archive : changes.keySet()) {
                for (Map.Entry<String,ModsRpf7.RpfEntryPatch> entry : changes.get(archive).entrySet()) {
                    ModVault.check(stop);
                    ModsRpf7.RpfEntryPatch item=entry.getValue();
                    File file=item.file;
                    if (file==null) {
                        ModVault.space(work,item.bytes.length);
                        file=File.createTempFile("patch-",".tmp",work);
                        java.nio.file.Files.write(file.toPath(),item.bytes);
                    }
                    plan.patch(archive,entry.getKey(),file);
                }
            }
            v.install(name,null,0,stop,null,plan,editor(c,stop));
            installed(name);
        } catch (IOException | RuntimeException ex) {
            ModsRpf7.checkCancelled(stop);
            throw new ModsRpf7.ArchiveException(name,ex.toString());
        }
    }

    static String rootRpf(File game,String name) throws IOException {
        if (!ModVault.rootArchive(name)) return null;
        String[] files = game.list((dir,file)->file.equalsIgnoreCase(name));
        if (files==null || files.length!=1 || !new File(game,files[0]).isFile())
            throw new ModsRpf7.ArchiveException(name,"Missing original game archive");
        return files[0];
    }

    static void checkEntries(List<ModsEngine.ArchiveEntryRef> entries) throws IOException {
        for (ModsEngine.ArchiveEntryRef e : entries) ModVault.compatible(e.normPath);
    }

    static void checkArchive(Context c,File file,String lowerName) throws IOException {
        if (!lowerName.endsWith(".zip") && !lowerName.endsWith(".oiv")) return;
        try (ZipFile zip = new ZipFile(file)) {
            ModVault.dependencies(zip,GameVersionDetector.getDetectedVersion(c));
        } catch (IOException | IllegalArgumentException ex) {
            throw new ModsRpf7.ArchiveException(lowerName,ex.toString());
        }
    }

    static synchronized void beforeDirect(Context c,File game,Map<String,File> files,List<String> dlc,
            Map<String,Map<String,ModsRpf7.RpfEntryPatch>> changes) throws IOException {
        try {
            ModVault v = vault(c,game,false);
            v.read(true);
            Set<String> oldPatches = new HashSet<>();
            claimDirect(c,game,v,oldPatches);
            Set<String> taken = v.occupied(null);
            for (Map.Entry<String,File> entry : files.entrySet()) {
                String path = entry.getKey();
                ModVault.safe(path);
                ModVault.compatible(path);
                v.available(path,taken);
                if (ModVault.lower(path).endsWith(".rpf")) ModVault.validateRpf(entry.getValue());
                if (!new File(game,path).getCanonicalPath().startsWith(game.getCanonicalPath()+File.separator))
                    throw new IOException("Invalid game path: "+path);
            }
            for (String target : changes.keySet()) {
                if (v.mirror.existing(target)!=null) throw new IOException("OpenIV conflict: "+target);
                ModVault.safe(target);
                if (!oldPatches.contains(ModVault.key(target))) v.available(target,taken);
                for (String item : changes.get(target).keySet()) ModVault.compatible(item);
            }
            if (!dlc.isEmpty() && v.mirror.ownsUpdate())
                throw new IOException("DLC list managed by Separated. Use Separated for this package.");
            if (!dlc.isEmpty() && !oldPatches.contains("update/update.rpf") && !changes.containsKey("update/update.rpf"))
                v.available("update/update.rpf",taken);
        } catch (IOException ex) { throw new ModsRpf7.ArchiveException("Direct Installation",ex.getMessage()); }
    }

    static void checkBackups(ModsManifest.ModEntry mod) throws IOException {
        for (ModsManifest.BackupItem item : mod.backups)
            if (!new File(item.backupPath).isFile()) throw new IOException("Missing backup: "+item.relPath);
        for (String path : mod.rpfPatchRollbacks) patchTarget(path);
    }
}
