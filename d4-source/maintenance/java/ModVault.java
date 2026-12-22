package com.thegwchr.fuzzy;

import java.io.*;
import java.nio.charset.StandardCharsets;
import java.nio.file.*;
import java.security.*;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.Pattern;
import java.util.zip.*;

/** File-only portion of the installer. Called by the import worker, never the render loop. */
final class ModVault {
    static final int LIMIT = 256, MAX_FILES = 4096;
    private static final int MAX_ZIP_ENTRIES = 16384;
    private static final long RESERVE = 16L << 20;
    private static final String DLC = "update/android/dlcpacks/";
    private static final String ASSET_EXT = "(rpf|yft|ydd|ytd|ydr|ycd|ybn|ymap|ytyp|ypt|ymt|ynv|yvr|ywr|yld|yed|ymf|ynd|yfd|ypdb|meta|dat|dat151|dat54|xml|awc|rel|gxt2|nametable|oac|cfg|ini|cut)";
    private static final String NEW_DLC_RE = "update/android/dlcpacks/[a-z0-9_.+-]{1,96}/dlc[0-9]*\\.rpf";
    private static final String HYBRID_Y_EXT = ".*\\.(ymt|ymf|ytyp|ymap|yvr|ywr|ynd|yfd|ypdb)";
    // Reuse immutable patterns across ZIP entries. Matchers stay local to each call.
    private static final Pattern X64_ARCHIVE = Pattern.compile("x64[a-w]\\.rpf");
    private static final Pattern UNSUPPORTED_SCRIPT = Pattern.compile("(?s).*\\.(asi|exe|dll|cs|csx|vb|lua|ysc|js|vbs|so|jar|pyd|py|cleo|bat|cmd|ps1)$");
    private static final Pattern ROOT_ARCHIVE = Pattern.compile("(android[a-w]|common)\\.rpf");
    private static final Pattern UNSAFE_PATH = Pattern.compile("(?s).*[\\\\:\\p{Cntrl}].*");
    private static final Pattern ASSET_PATH = Pattern.compile("(android|common|update)/.+\\." + ASSET_EXT);
    private static final Pattern EXTRA_META = Pattern.compile(".*\\.(txt|md|nfo|rtf|pdf|url|html|htm|png|jpe?g|webp|bmp|gif|svg|exr|hdr|tga|dds|mtl)$");
    private static final Pattern FULL_PARSER = Pattern.compile(".*\\.(oiv|zip|7z|rar|obj|fbx|glb|gltf|dae|blend|stl|ply)$");
    private static final Pattern EXPLICIT_ENTRY = Pattern.compile("(game/)?(mods/|android/|common/|x64/|update/|dlcpacks/).*");
    final File game, root;
    final ModMirror mirror;
    Editor currentEditor;
    final int version;
    final Set<String> claimed = new HashSet<>();
    final List<String> external;
    final List<Pack> packs = new ArrayList<>();

    static String lower(String name) { return name.toLowerCase(Locale.ROOT); }

    static String key(String path) {
        String s = lower(path.replace('\\','/'));
        if (s.startsWith("game/")) s = s.substring(5);
        if (s.startsWith("mods/")) s = s.substring(5);
        if (s.equals("update.rpf") || s.equals("update2.rpf")) return "update/" + s;
        if (s.startsWith("dlcpacks/")) return "update/android/" + s;
        if (s.startsWith("android/dlcpacks/")) return "update/" + s;
        if (s.startsWith("update/64/")) s="update/android/"+s.substring(10);
        if (s.startsWith("x64/")) s = "android/" + s.substring(4);
        if (s.startsWith("android/dlcpacks/")) return "update/" + s;
        if (s.startsWith("update/x64/")) return "update/android/" + s.substring(11);
        if (X64_ARCHIVE.matcher(s).matches()) return "android" + s.substring(3);
        return s;
    }

    static void compatible(String name) throws IOException {
        String n = lower(name.trim());
        if (UNSUPPORTED_SCRIPT.matcher(n).matches())
            throw new IOException("Script Hook V / .NET / external scripts unsupported on Android: " + name);
    }

    static void dependencies(ZipFile zip, int version) throws IOException {
        Enumeration<? extends ZipEntry> entries = zip.entries();
        boolean seen = false;
        while (entries.hasMoreElements()) {
            ZipEntry e = entries.nextElement();
            if (e.isDirectory()) continue;
            compatible(e.getName());
            if (!lower(e.getName()).equals("d4mod.properties")) continue;
            if (seen || e.getSize() < 0 || e.getSize() > 8192) throw new IOException("Invalid d4mod.properties");
            seen = true;
            Properties p = new Properties();
            try (InputStream in = zip.getInputStream(e)) {
                byte[] data = new byte[(int)e.getSize()];
                new DataInputStream(in).readFully(data);
                CRC32 crc = new CRC32();
                crc.update(data);
                if (in.read() != -1 || crc.getValue() != e.getCrc()) throw new IOException("Invalid manifest CRC");
                p.load(new ByteArrayInputStream(data));
            }
            String dep = p.getProperty("requires","").trim();
            if (!dep.isEmpty() && !dep.equalsIgnoreCase("assets"))
                throw new IOException("Unsupported dependency on Android: " + dep);
            String v = p.getProperty("gameVersion","").trim();
            if (!v.isEmpty() && !(version == 1 && v.equals("1.61.1") || version == 2 && v.equals("1.73.0")))
                throw new IOException("Requires game version " + v);
        }
    }

    static void space(File folder, long bytes) throws IOException {
        long free = folder.getUsableSpace();
        if (free > 0 && free - RESERVE < Math.max(bytes, 0)) throw new IOException("Insufficient storage: " + folder);
    }

    static void check(AtomicBoolean stop) throws IOException {
        if (stop != null && stop.get()) throw new InterruptedIOException("Cancelled");
    }

    static void copy(InputStream in, File dst, long size, long expectedCrc, byte[] buffer, AtomicBoolean stop)
            throws IOException {
        check(stop);
        File parent = dst.getParentFile();
        if (!parent.isDirectory() && !parent.mkdirs()) throw new IOException("Cannot create " + parent);
        space(parent, size);
        if (!dst.createNewFile()) throw new IOException("Duplicate file: " + dst.getName());
        boolean done = false;
        try {
            CRC32 crc = expectedCrc < 0 ? null : new CRC32();
            try (FileOutputStream out = new FileOutputStream(dst)) {
                long n = 0, next = 8L << 20;
                int got;
                while ((got = in.read(buffer)) != -1) {
                    check(stop);
                    n += got;
                    if (size >= 0 && n > size) throw new IOException("Unexpected size: " + dst.getName());
                    if (size < 0 && n >= next) { space(parent, 0); next = n + (8L << 20); }
                    if (crc != null) crc.update(buffer,0,got);
                    out.write(buffer,0,got);
                }
                if ((size >= 0 && n != size) || (crc != null && crc.getValue() != expectedCrc))
                    throw new IOException("Incomplete or corrupt file: " + dst.getName());
                out.getFD().sync();
            }
            done = true;
        } finally { if (!done) dst.delete(); }
    }

    static void backup(File source, File target, AtomicBoolean stop) throws IOException {
        try (InputStream in = new FileInputStream(source)) {
            copy(in,target,source.length(),-1,new byte[131072],stop);
        }
    }

    // Android shared storage may reject the NIO atomic option even for a local rename.
    // Never copy over a live RPF or remove it before a successful replacement.
    static void moveLocal(File src, File dst, boolean replace) throws IOException {
        if (Files.isSymbolicLink(src.toPath()) || Files.isSymbolicLink(dst.toPath()) ||
                (!replace && dst.exists())) throw new IOException("Unsafe move: "+dst);
        try {
            if (replace) Files.move(src.toPath(),dst.toPath(),StandardCopyOption.ATOMIC_MOVE,StandardCopyOption.REPLACE_EXISTING);
            else Files.move(src.toPath(),dst.toPath(),StandardCopyOption.ATOMIC_MOVE);
        } catch (IOException | UnsupportedOperationException error) {
            renameLocal(src,dst,replace,error);
        }
    }

    static void renameLocal(File src,File dst,boolean replace,Exception cause) throws IOException {
        if (!src.exists() || Files.isSymbolicLink(src.toPath()) || Files.isSymbolicLink(dst.toPath()) ||
                (!replace && dst.exists()) || (replace && !src.getParentFile().equals(dst.getParentFile())) ||
                !src.renameTo(dst))
            throw new IOException("Cannot rename "+src+" to "+dst+". Check free space, storage access and volume.",cause);
    }

    static void publish(File tmp, File target) throws IOException {
        if (!tmp.getParentFile().equals(target.getParentFile()) || !tmp.isFile() || tmp.equals(target))
            throw new IOException("Invalid replacement path");
        try {
            moveLocal(tmp,target,true);
        } catch (IOException failure) { tmp.delete(); throw failure; }
    }

    static void validateRpf(File file) throws IOException {
        try (RandomAccessFile in = new RandomAccessFile(file,"r")) {
            long length = in.length();
            int magic = Integer.reverseBytes(in.readInt());
            int count = Integer.reverseBytes(in.readInt());
            int names = Integer.reverseBytes(in.readInt());
            if (magic != 0x52504637 || count < 1 || count > 300000 || names < 0 || names > (32<<20)
                    || 16L + count * 16L + names > length)
                throw new IOException("Invalid RPF7: " + file.getName());
            int enc = Integer.reverseBytes(in.readInt());
            if (enc == 0x0ffffff9 || enc == 0x0fefffff) return; // AES / NG: opaque table
            if (enc != 0 && enc != 0x4e45504f && enc != 0x0fffffff) throw new IOException("Unknown RPF7 encoding");
            byte[] block = new byte[Math.min(count,1024)*16];
            java.nio.ByteBuffer b = java.nio.ByteBuffer.wrap(block).order(java.nio.ByteOrder.LITTLE_ENDIAN);
            byte[] header = new byte[16];
            for (int first=0;first<count;first+=1024) {
                int n = Math.min(count-first,1024);
                in.readFully(block,0,n*16);
                for (int i=0;i<n*16;i+=16) {
                    int w0=b.getInt(i), w1=b.getInt(i+4);
                    long w2=Integer.toUnsignedLong(b.getInt(i+8));
                    if (w1==0x7fffff00) {
                        if (w2+Integer.toUnsignedLong(b.getInt(i+12))>count) throw new IOException("Invalid RPF7 directory");
                        continue;
                    }
                    if (i==0 && first==0) throw new IOException("Missing RPF7 root");
                    long offset = ((w1>>>8)&0x7fffff)*512L;
                    long bytes = (w0>>>16) | ((w1&255)<<16);
                    if (w1>=0 && bytes==0) bytes=w2;
                    if (w1<0 && bytes==0xffffff) {
                        long pos=in.getFilePointer();
                        in.seek(offset);
                        in.readFully(header);
                        in.seek(pos);
                        bytes=header[0]=='R' && header[1]=='S' && header[2]=='C' && header[3]=='7' ? 16 :
                            (header[7]&255L) | ((header[14]&255L)<<8) | ((header[5]&255L)<<16) | ((header[2]&255L)<<24);
                    }
                    if (bytes>0 && (offset==0 || bytes>length-offset)) throw new IOException("Truncated RPF7 entry "+(first+i/16));
                }
            }
        }
    }

    static boolean rootArchive(String name) { return ROOT_ARCHIVE.matcher(lower(name)).matches(); }

    static boolean standalone(String path) {
        String k=key(path);
        return rootArchive(k) || k.equals("update/update.rpf") || k.equals("update/update2.rpf");
    }

    static void safe(String path) throws IOException {
        if (path.isEmpty() || path.length() > 300 || UNSAFE_PATH.matcher(path).matches())
            throw new IOException("Invalid path: " + path);
        String[] parts = path.split("/",-1);
        if (parts.length > 17) throw new IOException("Path too deep");
        for (String part : parts)
            if (part.isEmpty() || part.startsWith(".") || !part.equals(part.trim()))
                throw new IOException("Invalid path: " + path);
    }

    String resolve(String path) throws IOException {
        safe(path);
        String k = key(path);
        if (!standalone(k) && !ASSET_PATH.matcher(k).matches())
            throw new IOException("Separate: existing resource paths only. Use Direct Installation for " + path);
        File f = game;
        for (String segment : k.split("/")) {
            File child = new File(f,segment);
            if (!child.exists()) {
                String[] names = f.list((dir,n) -> n.equalsIgnoreCase(segment));
                if (names == null || names.length != 1) throw new IOException("Missing original: " + k + ". Use Direct Installation.");
                child = new File(f,names[0]);
            }
            if (Files.isSymbolicLink(child.toPath())) throw new IOException("Invalid link: " + k);
            f = child;
        }
        if (!f.isFile() || !f.getCanonicalPath().startsWith(game.getPath()+File.separator))
            throw new IOException("Missing original: " + k);
        return game.toPath().relativize(f.toPath()).toString().replace(File.separatorChar,'/');
    }

    static final class Pack {
        final File dir, disabled;
        File files;
        final Properties meta;
        final List<String> paths = new ArrayList<>();
        String problem;
        Pack(File dir, Properties meta) {
            this.dir = dir;
            File legacy = new File(dir,"files");
            this.files = legacy.isDirectory() ? legacy : new File(dir,"mods");
            this.disabled = new File(dir,"disabled");
            this.meta = meta;
        }
        String name() { return meta.getProperty("name",dir.getName()); }
        boolean enabled() { return !disabled.exists(); }
    }

    ModVault(File home, File folder, int version, List<String> other) throws IOException {
        game = folder.getCanonicalFile();
        if (!game.isDirectory()) throw new IOException("Game folder unavailable");
        this.version = version;
        external = new ArrayList<>(other);
        root = new File(home.getCanonicalFile(),"D4Trainer/Mods/" + UUID.nameUUIDFromBytes(game.getPath().getBytes(StandardCharsets.UTF_8)));
        mirror=new ModMirror(this);
    }

    List<Pack> read(boolean clean) throws IOException {
        packs.clear();
        if (clean) mirror.recover();
        if (!root.exists()) return packs;
        File[] dirs = root.listFiles();
        if (dirs == null) throw new IOException("Cannot list Mods");
        Arrays.sort(dirs);
        for (File d : dirs) {
            String id = d.getName();
            if (clean && id.matches("\\.(work|pending|removed)-[a-f0-9-]{36}")) {
                // Only a matching private transaction directory authorizes cleanup in the game folder.
                File external=new File(mirror.store,id.startsWith(".work-")?id:id.substring(id.indexOf('-')+1));
                if (!external.getCanonicalFile().equals(external) || Files.isSymbolicLink(external.toPath()))
                    throw new IOException("Unsafe staging folder");
                erase(external);
                if (!external.exists()) erase(d);
                continue;
            }
            if (!id.matches("[a-f0-9-]{36}") || !d.isDirectory() || Files.isSymbolicLink(d.toPath())) continue;
            Pack pack = new Pack(d,new Properties());
            packs.add(pack);
            File info = new File(d,"mod.properties");
            try (InputStream in = new FileInputStream(info)) {
                if (info.length() > (8L << 20)) throw new IOException("Invalid metadata");
                pack.meta.load(in);
                if (ModMirror.shared(pack)) pack.files=mirror.mods;
                int count = Integer.parseInt(pack.meta.getProperty("count","0"));
                if (count < 1 || count > MAX_FILES) throw new IOException("Invalid file count");
                for (int i=0;i<count;i++) {
                    String path = pack.meta.getProperty("path."+i,"");
                    safe(path);
                    pack.paths.add(path);
                }
                int required = Integer.parseInt(pack.meta.getProperty("version"));
                if (required != 0 && required != version) throw new IOException("Game version mismatch");
            } catch (IOException | IllegalArgumentException ex) { pack.problem = ex.toString(); }
        }
        return packs;
    }

    void available(String path, Set<String> taken) throws IOException {
        String k = key(path);
        if (!taken.add(k)) throw new IOException("Mod conflict: " + k);
        if (mirror.existing(path)!=null) throw new IOException("OpenIV conflict: "+path);
        if (claimed.contains(k)) throw new IOException("Direct mod conflict: "+path);
        // Non-OpenIV legacy roots can block a write but are never editable.
        for (String base:external) {
            File dir=new File(base);
            if (dir.getName().equalsIgnoreCase("mods")) continue;
            if (new File(dir,path).isFile() || new File(dir,k).isFile() ||
                    new File(dir,k.replace("android","x64")).isFile() ||
                    (k.startsWith("update/") && new File(dir,k.substring(7)).isFile()) ||
                    (k.startsWith(DLC) && (new File(dir,"x64/"+k.substring(15)).isFile() ||
                        new File(dir,k.substring(15)).isFile())))
                throw new IOException("OpenIV conflict: "+k);
        }
    }

    Set<String> occupied(Pack except) {
        Set<String> taken = new HashSet<>(claimed);
        for (Pack p : packs) if (p != except && p.enabled())
            for (String path : p.paths) taken.add(key(path));
        return taken;
    }

    void validate(Pack p, Set<String> taken) throws IOException {
        if (p.problem != null) throw new IOException(p.problem);
        if (ModMirror.shared(p)) {
            mirror.validate(p);
            return;
        }
        int i = 0;
        for (String path : p.paths) {
            File src = new File(p.files,path);
            if (!src.isFile() || !Long.toString(src.length()).equals(p.meta.getProperty("size."+i++))
                    || !new File(game,path).isFile()) throw new IOException("Missing or changed file: " + path);
            available(path,taken);
        }
    }

    static void erase(File f) {
        if (!Files.isSymbolicLink(f.toPath()) && f.isDirectory()) {
            File[] children = f.listFiles();
            if (children != null) for (File c : children) erase(c);
        }
        f.delete();
    }

    void change(Pack p, boolean enable, boolean remove) throws IOException {
        if (!packs.contains(p) || !p.dir.isDirectory()) throw new IOException("Refresh Mods Manager");
        if (ModMirror.shared(p)) {
            mirror.change(p,false,enable && !remove,remove,currentEditor,null,new byte[131072]);
            return;
        }
        if (remove) {
            File tomb = new File(root,".removed-"+p.dir.getName());
            moveLocal(p.dir,tomb,false);
            packs.remove(p);
            erase(tomb);
            if (tomb.exists()) throw new IOException("Removed. Cleanup pending.");
        } else if (enable) {
            validate(p,occupied(p));
            Files.deleteIfExists(p.disabled.toPath());
        } else if (!p.disabled.exists() && !p.disabled.createNewFile()) throw new IOException("Cannot disable");
    }

    private static boolean validResourceHeader(String path, File file) throws IOException {
        String p = lower(path);
        if (!p.matches(".*\\.y[a-z]+")) return true;
        if (file.length() <= 16) return false;
        boolean hybrid = p.matches(HYBRID_Y_EXT);
        try (DataInputStream data = new DataInputStream(new FileInputStream(file))) {
            int magic = data.readInt();
            if (magic == 0x52534337) return true; // RSC7
            if (!hybrid) return false;
            if (magic == 0x5053494e || magic == 0x52424630) return true; // PSO / RBF
            int b0 = (magic >>> 24) & 0xff, b1 = (magic >>> 16) & 0xff, b2 = (magic >>> 8) & 0xff, b3 = magic & 0xff;
            if (b0 == 0xef && b1 == 0xbb && b2 == 0xbf) return b3 == '<';
            return b0 == '<' || ((b0 == ' ' || b0 == '\t' || b0 == '\r' || b0 == '\n') && (b1 == '<' || b2 == '<' || b3 == '<'));
        }
    }

    private void add(Pack p, String name, InputStream in, long size, long crc, Set<String> taken,
                     byte[] buffer, AtomicBoolean stop) throws IOException {
        add(p, name, in, size, crc, taken, buffer, stop, false);
    }

    private void add(Pack p, String name, InputStream in, long size, long crc, Set<String> taken,
                     byte[] buffer, AtomicBoolean stop, boolean allowNew) throws IOException {
        int i = p.paths.size();
        if (i >= MAX_FILES) throw new IOException("Too many files");
        safe(name);
        String k=key(name);
        String path;
        if (k.matches(NEW_DLC_RE)) {
            path = k;
        } else {
            try {
                path = resolve(name);
            } catch (IOException missing) {
                if (!allowNew || !ASSET_PATH.matcher(k).matches()) throw missing;
                File requested = new File(game,k);
                if (requested.exists() || Files.isSymbolicLink(requested.toPath())) throw missing;
                File dest = requested.getCanonicalFile();
                if (!dest.equals(requested) || !dest.getPath().startsWith(game.getPath() + File.separator)) throw missing;
                path = k;
            }
        }
        if (!taken.add(k)) throw new IOException("Duplicate file: "+k);
        File file = new File(p.files,path);
        if (file.getPath().getBytes(StandardCharsets.UTF_8).length >= 512) throw new IOException("Path too long");
        copy(in,file,size,crc,buffer,stop);
        if (file.length() == 0) throw new IOException("Empty resource: " + name);
        if (lower(path).endsWith(".rpf")) validateRpf(file);
        else if (!validResourceHeader(path, file)) throw new IOException("Invalid RSC7: "+name);
        record(p,path,file);
    }

    private static void record(Pack p,String path,File file) throws IOException {
        int i = p.paths.size();
        if (i >= MAX_FILES) throw new IOException("Too many files");
        p.paths.add(path);
        p.meta.setProperty("path."+i,path);
        p.meta.setProperty("size."+i,Long.toString(file.length()));
    }

    interface Editor {
        default void register(File update,List<String> dlcs) throws IOException { throw new IOException("DLC editor unavailable"); }
        void extract(File archive,String entry,File output) throws IOException;
        int patch(File archive,String path,Map<String,File> changes) throws IOException;
    }

    // Group by archive before copying. The editor never receives an original as a writable target.
    static final class Plan {
        final Map<String,File> replacements = new LinkedHashMap<>();
        final Map<String,Map<String,File>> patches = new LinkedHashMap<>();
        final Set<String> dlc=new LinkedHashSet<>();
        int count;
        void patch(String archive,String entry,File data) throws IOException {
            safe(archive);
            safe(entry);
            compatible(entry);
            if (!lower(archive).endsWith(".rpf") || ++count>MAX_FILES || !data.isFile() || data.length()==0)
                throw new IOException("Invalid or excessive RPF changes: "+entry);
            Map<String,File> group = patches.computeIfAbsent(key(archive),k -> new LinkedHashMap<>());
            if (group.put(lower(entry),data)!=null) throw new IOException("Duplicate RPF entry: "+entry);
        }
    }

    static void edit(Editor editor,File archive,String path,Map<String,File> changes,
                             File work,AtomicBoolean stop,int depth) throws IOException {
        check(stop);
        if (depth>4) throw new IOException("RPF nesting too deep");
        validateRpf(archive);
        Map<String,File> direct = new LinkedHashMap<>();
        Map<String,Map<String,File>> children = new LinkedHashMap<>();
        for (Map.Entry<String,File> item : changes.entrySet()) {
            String entry = item.getKey();
            int cut = entry.indexOf(".rpf/");
            if (cut<0) {
                if (entry.endsWith(".rpf")) validateRpf(item.getValue());
                direct.put(entry,item.getValue());
            } else {
                String child = entry.substring(0,cut+4);
                children.computeIfAbsent(child,k -> new LinkedHashMap<>()).put(entry.substring(cut+5),item.getValue());
            }
        }
        for (String child : children.keySet()) {
            check(stop);
            if (direct.containsKey(child)) throw new IOException("Conflicting nested RPF: "+child);
            File folder = new File(work,UUID.randomUUID().toString());
            if (!folder.mkdir()) throw new IOException("Cannot stage nested archive");
            File tmp = new File(folder,new File(child).getName());
            editor.extract(archive,child,tmp);
            edit(editor,tmp,child,children.get(child),work,stop,depth+1);
            direct.put(child,tmp);
        }
        check(stop);
        long extra=0;
        for (File f : direct.values()) extra = Math.addExact(extra,f.length()+512);
        space(work,extra);
        if (editor.patch(archive,path,direct)!=direct.size())
            throw new IOException("Missing or incompatible entries in "+path);
        check(stop);
        validateRpf(archive);
        for (String child : children.keySet()) Files.delete(direct.get(child).toPath());
    }

    private void apply(Pack p,Plan plan,Editor editor,File work,Set<String> taken,byte[] buffer,
                       AtomicBoolean stop,boolean allowNew) throws IOException {
        for (Map.Entry<String,File> item : plan.replacements.entrySet()) {
            compatible(item.getKey());
            try (InputStream input = new FileInputStream(item.getValue())) {
                add(p,item.getKey(),input,item.getValue().length(),-1,taken,buffer,stop,allowNew);
            }
        }
        mirror.prepare(p,plan,buffer,stop);
    }

    // Accept an outer distribution folder, e.g. "New hair/mods/x64v.rpf/...".
    static String archivePath(String path) throws IOException {
        path=path.replace((char)92,'/');
        safe(path);
        String k=lower(path);
        int mods=k.indexOf("/mods/");
        int archive=k.indexOf(".rpf/");
        if (mods>=0 && (archive<0 || mods<archive)) return path.substring(mods+6);
        if (k.startsWith("mods/")) return path.substring(5);
        if (k.contains(".rpf/")) {
            String[] segments=path.split("/");
            for (int i=0;i<segments.length;i++) {
                String n=lower(segments[i]);
                if (n.equals("update") || n.equals("android") || n.equals("x64") || n.equals("dlcpacks")
                        || n.endsWith(".rpf")) return String.join("/",Arrays.copyOfRange(segments,i,segments.length));
            }
        }
        return path;
    }

    static boolean isJunk(String path) {
        String k = lower(path.replace((char)92,'/'));
        return k.startsWith("__macosx/") || k.contains("/__macosx/")
                || k.equals(".ds_store") || k.endsWith("/.ds_store")
                || k.equals("thumbs.db") || k.endsWith("/thumbs.db")
                || k.equals("desktop.ini") || k.endsWith("/desktop.ini");
    }

    static boolean isExtraMeta(String path) {
        String k = lower(path.replace((char)92,'/'));
        return !k.contains(".rpf/") && (k.equalsIgnoreCase("d4mod.properties")
                || EXTRA_META.matcher(k).matches());
    }

    static boolean needsFullParser(String path) {
        String k = lower(path.replace((char)92,'/'));
        if (k.contains(".rpf/")) return false;
        if (k.equals("assembly.xml") || k.endsWith("/assembly.xml")
                || k.equals("setup2.xml") || k.endsWith("/setup2.xml")
                || k.equals("content.xml") || k.endsWith("/content.xml")) return true;
        return FULL_PARSER.matcher(k).matches();
    }

    private static boolean isExplicitEntry(String raw) {
        String path = lower(raw.replace((char)92,'/'));
        return path.contains("/mods/") || path.contains(".rpf/") || standalone(path)
                || EXPLICIT_ENTRY.matcher(path).matches();
    }

    static boolean explicit(ZipFile zip) {
        boolean found = false;
        Enumeration<? extends ZipEntry> list=zip.entries();
        while (list.hasMoreElements()) {
            ZipEntry e=list.nextElement();
            if (e.isDirectory()) continue;
            String raw=e.getName();
            if (isJunk(raw) || isExtraMeta(raw)) continue;
            if (needsFullParser(raw)) return false;
            if (!isExplicitEntry(raw)) return false;
            found = true;
        }
        return found;
    }

    void install(String name, InputStream in, long size, AtomicBoolean stop) throws IOException {
        install(name,in,size,stop,null,null,null);
    }

    void install(String name,InputStream in,long size,AtomicBoolean stop,ZipFile cached,Plan prepared,
                 Editor editor) throws IOException {
        compatible(name);
        boolean rawStandalone = prepared==null && cached==null && !lower(name).endsWith(".zip");
        if (rawStandalone) safe(name);
        String displayName = name.replace('\r',' ').replace('\n',' ').trim();
        if (displayName.isEmpty()) displayName = "mod";
        if (editor!=null) currentEditor=editor;
        if (packs.size() >= LIMIT) throw new IOException("Maximum "+LIMIT+" separate mods");
        String id = UUID.randomUUID().toString();
        File pending = new File(root,".pending-"+id);
        File payload=new File(mirror.store,id);
        if (Files.isSymbolicLink(mirror.store.toPath()) || !mirror.store.getCanonicalFile().equals(mirror.store)
                || payload.exists() || Files.isSymbolicLink(payload.toPath())) throw new IOException("Unsafe staging folder");
        if (!pending.mkdirs()) throw new IOException("Cannot create Mods directory");
        try {
            Pack p = new Pack(pending,new Properties());
            p.files=payload;
            Set<String> taken = new HashSet<>();
            byte[] buffer = new byte[131072];
            File work=new File(pending,"work");
            if (!work.mkdir()) throw new IOException("Cannot create staging folder");
            Plan plan=prepared==null ? new Plan() : prepared;
            if (prepared==null && (cached!=null || lower(name).endsWith(".zip"))) {
                File archive = new File(work,"source.zip");
                if (cached==null) copy(in,archive,size,-1,buffer,stop);
                try (ZipFile local = cached==null ? new ZipFile(archive) : null) {
                    ZipFile z=cached==null ? local : cached;
                    if (z.size() > MAX_ZIP_ENTRIES) throw new IOException("Archive too large");
                    dependencies(z,version);
                    Enumeration<? extends ZipEntry> entries = z.entries();
                    while (entries.hasMoreElements()) {
                        check(stop);
                        ZipEntry e = entries.nextElement();
                        String path = e.getName();
                        if (e.isDirectory() || isJunk(path) || isExtraMeta(path)) continue;
                        String slash=lower(path.replace((char)92,'/'));
                        boolean explicitMod=slash.startsWith("mods/") || slash.contains("/mods/");
                        path=archivePath(path);
                        int cut=lower(path).indexOf(".rpf/");
                        try (InputStream entry = z.getInputStream(e)) {
                            if (cut<0) add(p,path,entry,e.getSize(),e.getCrc(),taken,buffer,stop,explicitMod);
                            else {
                                File data=new File(work,"asset-"+plan.count);
                                copy(entry,data,e.getSize(),e.getCrc(),buffer,stop);
                                plan.patch(path.substring(0,cut+4),path.substring(cut+5),data);
                            }
                        }
                    }
                }
                if (cached==null) Files.delete(archive.toPath());
            } else if (prepared==null) {
                if (!standalone(name)) throw new IOException("Unsupported resource: "+name);
                add(p,name,in,size,-1,taken,buffer,stop,false);
            }
            apply(p,plan,editor,work,taken,buffer,stop,prepared!=null);
            erase(work);
            if (work.exists()) throw new IOException("Cannot clear staging files");
            if (p.paths.isEmpty()) throw new IOException("No resources");
            p.meta.setProperty("count",Integer.toString(p.paths.size()));
            p.meta.setProperty("version",Integer.toString(version));
            p.meta.setProperty("name",displayName);
            p.meta.setProperty("installedAt",Long.toString(System.currentTimeMillis()));
            try (FileOutputStream out = new FileOutputStream(new File(pending,"mod.properties"))) {
                p.meta.store(out,null);
                out.getFD().sync();
            }
            if (new File(pending,"mod.properties").length() > (8L << 20)) throw new IOException("Mod metadata too large");
            check(stop);
            mirror.change(p,true,true,false,editor,stop,buffer);
        } finally {
            if (!mirror.journal.exists()) {
                if (payload.exists()) erase(payload);
                if (!payload.exists() && pending.exists()) erase(pending);
            }
        }
    }
}
