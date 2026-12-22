package com.thegwchr.fuzzy;

import java.io.*;
import java.nio.file.*;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import static com.thegwchr.fuzzy.ModVault.*;

/** Publishes ordinary game/mods paths. Only the importer and manager rebuild archives. */
final class ModMirror {
    static final String UPDATE = "update/update.rpf";
    final ModVault vault;
    final File mods, store, index, journal;
    private final List<File[]> moves = new ArrayList<>();

    ModMirror(ModVault v) throws IOException {
        vault=v;
        String[] names=v.game.list((parent,n)->n.equalsIgnoreCase("mods"));
        if (names!=null && names.length>1) throw new IOException("Ambiguous mods folders");
        mods=(names!=null && names.length==1) ? new File(v.game,names[0]) : new File(v.game,"mods");
        store=new File(v.game,".d4-separated");
        index=new File(v.root,"mirror.properties");
        journal=new File(v.root,"moving");
    }

    private static void plain(File f) throws IOException {
        if (!f.getAbsoluteFile().equals(f.getCanonicalFile()) || Files.isSymbolicLink(f.toPath()))
            throw new IOException("Unsafe mod path: "+f);
    }
    private static void mkdir(File dir) throws IOException {
        plain(dir);
        if (!dir.isDirectory() && !dir.mkdirs()) throw new IOException("Cannot create "+dir);
    }
    private static Properties load(File f) throws IOException {
        Properties result=new Properties();
        if (f.isFile()) try (InputStream in=new BufferedInputStream(new FileInputStream(f))) {
            result.load(in);
        }
        return result;
    }
    static void save(Properties data,File dest) throws IOException {
        try (FileOutputStream out=new FileOutputStream(dest)) {
            data.store(out,null);
            out.getFD().sync();
        }
    }
    // Resolve the same physical file as OpenIV, including aliases and case-sensitive
    // Android volumes. Cache directory names only during this import/toggle.
    private final Map<File,Map<String,String>> listings=new HashMap<>();
    private final Map<File,String> expected=new LinkedHashMap<>();
    private int cachedNames;
    private void resetListings() { listings.clear(); cachedNames=0; }
    private Set<File> roots() throws IOException {
        Set<File> dirs=new LinkedHashSet<>();
        dirs.add(mods);
        for (String name:vault.external) {
            File f=new File(name).getAbsoluteFile();
            if (!f.getName().equalsIgnoreCase("mods")) continue;
            plain(f);
            if (f.equals(vault.game)) throw new IOException("Invalid mods root");
            dirs.add(f);
        }
        return dirs;
    }
    private File locate(File root,String relative,boolean destination) throws IOException {
        File dir=root;
        plain(dir);
        for (String part:relative.split("/")) {
            if (!dir.exists()) {
                if (!destination) return null;
                dir=new File(dir,part);
                continue;
            }
            if (!dir.isDirectory()) throw new IOException("Not a folder: "+dir);
            Map<String,String> entries=listings.get(dir);
            if (entries==null) {
                String[] names=dir.list();
                if (names==null) throw new IOException("Cannot inspect "+dir);
                entries=new HashMap<>();
                for (String n:names) if (entries.put(lower(n),n)!=null) entries.put(lower(n),"");
                if (listings.size()<128 && cachedNames+names.length<=8192) {
                    listings.put(dir,entries);
                    cachedNames+=names.length;
                }
            }
            String name=entries.get(lower(part));
            if (name==null) {
                if (!destination) return null;
                name=part;
            }
            if (name.isEmpty()) throw new IOException("Ambiguous mod path: "+relative);
            dir=new File(dir,name);
            plain(dir);
        }
        if ((!destination || dir.exists()) && !dir.isFile()) throw new IOException("Invalid mod file: "+dir);
        return dir;
    }
    File existing(String path) throws IOException {
        String k=key(path);
        safe(k);
        Set<String> candidates=new LinkedHashSet<>();
        candidates.add(k);
        if (k.equals(UPDATE) || k.equals("update/update2.rpf")) candidates.add(k.substring(7));
        if (k.startsWith("android")) candidates.add("x64"+k.substring(7));
        if (k.startsWith("update/android/")) {
            candidates.add("update/x64/"+k.substring(15));
            candidates.add("update/64/"+k.substring(15));
            if (k.startsWith("update/android/dlcpacks/")) {
                candidates.add(k.substring(7));
                candidates.add("x64/"+k.substring(15));
                candidates.add(k.substring(15));
            }
        }
        File found=null;
        for (File root:roots()) for (String rel:candidates) {
            File f=locate(root,rel,false);
            if (f==null || f.equals(found)) continue;
            if (found!=null) throw new IOException("Multiple active copies: "+found+" and "+f);
            found=f;
        }
        return found;
    }
    private File livePath(String path,Properties state) throws IOException {
        File f=existing(path);
        String recorded=state.getProperty("live/"+key(path));
        File live=f!=null ? f : locate(mods,path,true);
        if (recorded!=null && !live.getPath().equals(recorded))
            throw new IOException("Managed mod moved or missing: "+recorded);
        return live;
    }
    void validate(Pack p) throws IOException {
        resetListings();
        Properties state=load(index);
        for (String path:p.paths) verify(livePath(path,state),state.getProperty(key(path)));
    }
    boolean ownsUpdate() throws IOException { return journal.exists() || load(index).containsKey(UPDATE); }

    void excludeDlcs(Set<String> names) throws IOException {
        for (String path:load(index).stringPropertyNames()) {
            if (path.startsWith("update/android/dlcpacks/") && path.endsWith("/dlc.rpf"))
                names.add(path.split("/")[3]);
        }
    }

    private static String stamp(File file) {
        return file.length()+"/"+file.lastModified();
    }
    private static void verify(File file,String expected) throws IOException {
        plain(file);
        if (!file.isFile() || !stamp(file).equals(expected))
            throw new IOException("Mod file changed outside Mods Manager: "+file);
    }
    private static void rename(File src,File dest) throws IOException {
        plain(src);
        mkdir(dest.getParentFile());
        plain(dest);
        if (dest.exists()) throw new IOException("Refusing to overwrite: "+dest);
        moveLocal(src,dest,false);
    }
    private void move(File src,File dest) {
        moves.add(new File[]{src,dest});
    }
    // Only app-private metadata can describe an interrupted transaction. Never journal a game original.
    private void checkEndpoint(File f) throws IOException {
        plain(f);
        Set<File> allowed=roots();
        allowed.add(store);
        allowed.add(vault.root);
        for (File parent : allowed)
            if (f.getPath().startsWith(parent.getPath()+File.separator)) return;
        throw new IOException("Invalid mod transaction path");
    }
    void recover() throws IOException {
        if (!journal.isFile()) return;
        Properties log=load(journal);
        int count=Integer.parseInt(log.getProperty("count"));
        for (int i=count-1;i>=0;i--) {
            File src=new File(log.getProperty("s"+i)), dest=new File(log.getProperty("d"+i));
            checkEndpoint(src);
            checkEndpoint(dest);
            if (!src.exists() && dest.exists()) rename(dest,src);
        }
        Files.delete(journal.toPath());
    }
    private void commit(File tmp,AtomicBoolean stop) throws IOException {
        Properties log=new Properties();
        int i=0;
        for (File[] pair : moves) {
            checkEndpoint(pair[0]); checkEndpoint(pair[1]);
            log.setProperty("s"+i,pair[0].getPath());
            log.setProperty("d"+i,pair[1].getPath());
            i++;
        }
        log.setProperty("count",Integer.toString(i));
        File pending=new File(tmp,"journal");
        save(log,pending);
        check(stop);
        // Fail before publishing any file if a user or another installer edited a source.
        for (Map.Entry<File,String> e:expected.entrySet()) verify(e.getKey(),e.getValue());
        check(stop);
        rename(pending,journal);
        try {
            for (File[] pair : moves) rename(pair[0],pair[1]);
            Files.delete(journal.toPath());
        } finally { recover(); }
    }

    static boolean shared(Pack pack) { return "2".equals(pack.meta.getProperty("mirror")); }
    static boolean patch(Pack pack,int i) { return pack.meta.containsKey("patch."+i); }
    static String id(Pack pack) { return pack.dir.getName().replace(".pending-",""); }
    File parked(Pack p) { return new File(store,id(p)); }

    private static boolean findIgnoreCaseFile(File rootDir, String rel) {
        File cur = rootDir;
        for (String seg : rel.split("/")) {
            File child = new File(cur, seg);
            if (!child.exists()) {
                String[] names = cur.list((dir, n) -> n.equalsIgnoreCase(seg));
                if (names == null || names.length != 1) return false;
                child = new File(cur, names[0]);
            }
            if (Files.isSymbolicLink(child.toPath())) return false;
            cur = child;
        }
        return cur.isFile();
    }

    private boolean hasDlc(String dlcName) {
        String rel = "update/android/dlcpacks/" + dlcName + "/dlc.rpf";
        return findIgnoreCaseFile(vault.game, rel) || findIgnoreCaseFile(mods, rel);
    }

    // Persist only the entry payloads needed to rebuild a shared archive after a toggle.
    void prepare(Pack p,Plan plan,byte[] buffer,AtomicBoolean stop) throws IOException {
        resetListings();
        p.meta.setProperty("mirror","2");
        Set<String> dlcs=new LinkedHashSet<>();
        for (String path:p.paths) {
            String k=key(path);
            if (k.matches("update/android/dlcpacks/[^/]+/dlc\\.rpf") && !findIgnoreCaseFile(vault.game,k))
                dlcs.add(k.split("/")[3]);
        }
        for (String path:p.paths) {
            String k=key(path);
            if (k.matches("update/android/dlcpacks/[^/]+/dlc[0-9]+\\.rpf")) {
                String d=k.split("/")[3];
                if (!dlcs.contains(d) && !hasDlc(d))
                    throw new IOException("Missing main dlc.rpf: "+path);
            }
        }
        for (String name:plan.dlc) {
            String d=lower(name);
            if (!dlcs.contains(d) && !hasDlc(d))
                throw new IOException("Missing DLC archive: "+name);
        }
        if (!dlcs.isEmpty()) {
            p.meta.setProperty("dlc",String.join("/",dlcs));
            plan.patches.computeIfAbsent(UPDATE,k->new LinkedHashMap<>());
        }
        int seq=0;
        for (Map.Entry<String,Map<String,File>> group:plan.patches.entrySet()) {
            String k=key(group.getKey());
            String path=existing(k)==null ? vault.resolve(k) : k;
            for (Pack active:vault.packs) if (active.enabled()) {
                for (String other:active.paths) if (key(other).equals(k)) { path=other; break; }
            }
            for (String other:p.paths) if (key(other).equals(k))
                throw new IOException("Whole archive and patch in the same package: "+k);
            if (p.paths.size()>=MAX_FILES)
                throw new IOException("Conflicting or excessive archive targets: "+path);
            int i=p.paths.size();
            p.paths.add(path);
            p.meta.setProperty("path."+i,path);
            p.meta.setProperty("patch."+i,Integer.toString(group.getValue().size()));
            int j=0;
            for (Map.Entry<String,File> item:group.getValue().entrySet()) {
                File src=item.getValue(), dst=new File(p.dir,"item-"+i+"-"+j);
                if (++seq>MAX_FILES) throw new IOException("Too many patches");
                if (src.getParentFile().equals(new File(p.dir,"work"))) rename(src,dst);
                else try (InputStream in=new FileInputStream(src)) {
                    copy(in,dst,src.length(),-1,buffer,stop);
                }
                p.meta.setProperty("entry."+i+"."+j,item.getKey());
                p.meta.setProperty("length."+i+"."+j,Long.toString(dst.length()));
                j++;
            }
        }
    }

    private static final class Group {
        final Map<String,File> changes=new LinkedHashMap<>();
        final Set<String> dlcs=new LinkedHashSet<>();
        Pack whole;
        boolean edited() { return !changes.isEmpty() || !dlcs.isEmpty(); }
        boolean empty() { return whole==null && !edited(); }

        void include(Pack p,int i,String path) throws IOException {
            if (!shared(p) || p.problem!=null) throw new IOException("Conflicting package: "+p.name());
            if (!patch(p,i)) {
                if (whole!=null) throw new IOException("Duplicate file: "+path);
                whole=p;
                return;
            }
            int count=Integer.parseInt(p.meta.getProperty("patch."+i));
            if (count<0 || count>MAX_FILES || changes.size()+count>MAX_FILES*2) throw new IOException("Too many entries");
            for (int n=0;n<count;n++) {
                String entry=p.meta.getProperty("entry."+i+"."+n);
                safe(entry);
                File item=new File(p.dir,"item-"+i+"-"+n);
                if (!item.isFile() || !Long.toString(item.length()).equals(p.meta.getProperty("length."+i+"."+n)))
                    throw new IOException("Missing mod data: "+entry);
                if (changes.put(lower(entry),item)!=null) throw new IOException("Mod conflict: "+path+"/"+entry);
            }
            String dlc=p.meta.getProperty("dlc","");
            if (key(path).equals(UPDATE) && !dlc.isEmpty())
                Collections.addAll(dlcs,dlc.split("/"));
        }
    }

    private Group collect(String path,Pack selected,boolean include) throws IOException {
        Group g=new Group();
        for (Pack p:vault.packs) if (p!=selected && p.enabled()) {
            for (int i=0;i<p.paths.size();i++) if (key(p.paths.get(i)).equals(key(path))) {
                g.include(p,i,path);
                break;
            }
        }
        if (include) g.include(selected,selected.paths.indexOf(path),path);
        return g;
    }

    private void compose(String path,Pack selected,boolean was,boolean enable,Properties state,
                         File stage,Editor editor,byte[] buffer,AtomicBoolean stop) throws IOException {
        String k=key(path);
        File live=livePath(path,state);
        plain(live);
        if (live.exists()) expected.put(live,stamp(live));
        Group old=collect(path,selected,was), next=collect(path,selected,enable);
        if (old.empty() && next.empty()) return;
        if (enable && vault.claimed.contains(k)) throw new IOException("Direct mod conflict: "+path);
        if (next.empty() && k.startsWith("update/android/dlcpacks/") && k.endsWith("/dlc.rpf") &&
                !findIgnoreCaseFile(vault.game,k)) {
            String prefix=k.substring(0,k.length()-"dlc.rpf".length());
            for (Pack other:vault.packs) if (other!=selected && other.enabled())
                for (String file:other.paths) if (key(file).startsWith(prefix))
                    throw new IOException("DLC still needed by "+other.name());
        }
        if (!enable && old.whole==selected && next.edited() && !state.containsKey("base/"+k))
            throw new IOException("Remove the dependent patches first: "+path);
        if (enable && !old.empty() && next.whole==selected)
            throw new IOException("Cannot replace an archive with active patches: "+path);
        if (next.edited() && !next.dlcs.isEmpty() && next.changes.containsKey("common/data/dlclist.xml"))
            throw new IOException("DLC registration conflicts with a full dlclist.xml replacement");
        for (String entry:next.changes.keySet()) {
            for (int at=entry.indexOf(".rpf/");at>=0;at=entry.indexOf(".rpf/",at+5))
                if (next.changes.containsKey(entry.substring(0,at+4)))
                    throw new IOException("Conflicting nested archive: "+entry);
        }
        String prior=state.getProperty(k);
        if (!old.empty()) verify(live,prior);
        else if (prior!=null) throw new IOException("Refresh Mods Manager: "+path);

        // A whole-file replacement is parked by rename, never stored twice when used alone.
        File original=new File(vault.game,path);
        String basePath=state.getProperty("source/"+k,path);
        safe(basePath);
        if (!key(basePath).equals(k)) throw new IOException("Invalid mod source");
        File saved=new File(store,"base/"+basePath);
        String baseKey="base/"+k;
        boolean manual=state.containsKey(baseKey);
        if (manual) {
            verify(saved,state.getProperty(baseKey));
            expected.put(saved,state.getProperty(baseKey));
        }
        if (old.empty() && live.exists()) {
            if (!next.edited() || !live.isFile() || saved.exists())
                throw new IOException("OpenIV conflict: "+path);
            validateRpf(live);
            state.setProperty(baseKey,stamp(live));
            state.setProperty("source/"+k,path);
            move(live,saved);
            original=live;
        } else if (manual) original=saved;
        if (!old.empty()) {
            if (!old.edited()) move(live,new File(parked(old.whole),path));
            else move(live,new File(stage,"old/"+path));
        }
        if (next.empty()) {
            state.remove(k);
            state.remove("live/"+k);
            state.remove("source/"+k);
            if (manual) {
                move(saved,live);
                state.remove(baseKey);
            }
            return;
        }
        if (next.whole!=null) {
            original=old.whole==next.whole && !old.edited()?live:new File(parked(next.whole),path);
            plain(original);
            int i=0;
            while (i<next.whole.paths.size() && !key(next.whole.paths.get(i)).equals(k)) ++i;
            if (!original.isFile() || !Long.toString(original.length()).equals(next.whole.meta.getProperty("size."+i)))
                throw new IOException("Missing replacement: "+path);
        }
        // Add only the selected deltas to the live archive. The untouched base is
        // needed only for a removal, never to initialize a second active copy.
        Group edits=next;
        if (enable && !old.empty() && next.whole!=selected) {
            original=live;
            edits=new Group();
            edits.include(selected,selected.paths.indexOf(path),path);
        }
        File output=original;
        if (next.edited()) {
            if (editor==null) throw new IOException("RPF editor unavailable");
            if (original.equals(new File(vault.game,path))) original=new File(vault.game,vault.resolve(path));
            plain(original);
            expected.putIfAbsent(original,stamp(original));
            output=new File(stage,"new/"+path);
            long size=original.length(), time=original.lastModified();
            try (InputStream in=new FileInputStream(original)) { copy(in,output,size,-1,buffer,stop); }
            if (size!=original.length() || time!=original.lastModified()) throw new IOException("Changed archive: "+path);
            if (!edits.changes.isEmpty()) edit(editor,output,path,edits.changes,stage,stop,0);
            if (!edits.dlcs.isEmpty()) {
                check(stop);
                validateRpf(output);
                editor.register(output,new ArrayList<>(edits.dlcs));
                validateRpf(output);
            }
        }
        if (live.getPath().getBytes(java.nio.charset.StandardCharsets.UTF_8).length>=512)
            throw new IOException("Path too long");
        state.setProperty(k,stamp(output));
        state.setProperty("live/"+k,live.getPath());
        move(output,live);
    }

    void change(Pack p,boolean install,boolean enable,boolean remove,Editor editor,
                AtomicBoolean stop,byte[] buffer) throws IOException {
        if (p.problem!=null) throw new IOException(p.problem);
        boolean was=!install && p.enabled();
        if (!install && !remove && was==enable) return;
        moves.clear();
        resetListings();
        expected.clear();
        plain(mods); plain(store);
        String token=UUID.randomUUID().toString();
        File stage=new File(store,".work-"+token), tmp=new File(vault.root,".work-"+token);
        File tomb=new File(vault.root,".removed-"+id(p));
        mkdir(tmp);
        try {
            mkdir(stage);
            Properties state=load(index);
            if (was || enable) for (String path:p.paths) {
                check(stop);
                compose(path,p,was,enable,state,stage,editor,buffer,stop);
            }
            if (index.exists()) move(index,new File(tmp,"previous"));
            if (!state.isEmpty()) {
                File next=new File(tmp,"next");
                save(state,next);
                move(next,index);
            }
            if (install) move(p.dir,new File(vault.root,id(p)));
            else if (remove) move(p.dir,tomb);
            else if (enable) move(p.disabled,new File(tmp,"disabled"));
            else {
                File off=new File(tmp,"disabled");
                Files.createFile(off.toPath());
                move(off,p.disabled);
            }
            commit(tmp,stop);
            if (remove) {
                vault.packs.remove(p);
                erase(parked(p));
                if (!parked(p).exists()) erase(tomb);
            }
        } finally {
            resetListings();
            if (!journal.exists()) {
                erase(stage);
                if (!stage.exists()) erase(tmp);
            }
        }
    }
}
