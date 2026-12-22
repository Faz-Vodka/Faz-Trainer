package com.d4trainer.plus;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import java.io.*;
import java.security.MessageDigest;
import java.util.zip.*;

/** Validate the two offset profiles, independently of launcher branding and version. */
public final class EngineCheck {
    private EngineCheck() {}
    private static final String[] LIBS={"libgtav.so","libgt61.so"};
    private static final String[] EXPECTED={
        "feadcb04e7036b96e01ca1e8917070e8840269607c1c72f91e977d7919ca4cba",
        "9c5b02a295d38f94fbd93598f0ead2360701c45a1ffde835abd6051b60929d25"};
    static String inspect(String base,String[] splits,String extracted) throws Exception {
        byte[] buf=new byte[65536];
        MessageDigest md=MessageDigest.getInstance("SHA-256");
        for(int i=0;i<LIBS.length;i++) {
            boolean found=false;
            for(int n=-1;n<(splits==null?0:splits.length);n++) {
                String apk=n<0?base:splits[n];
                if(apk==null) continue;
                try(ZipFile z=new ZipFile(apk)) {
                    ZipEntry entry=z.getEntry("lib/arm64-v8a/"+LIBS[i]);
                    if(entry==null) continue;
                    try(InputStream in=z.getInputStream(entry)) {
                        if(!matches(in,buf,md,EXPECTED[i])) return "MISMATCH "+LIBS[i];
                    }
                    found=true;
                    break;
                }
            }
            if(!found && extracted!=null) {
                File f=new File(extracted,LIBS[i]);
                if(f.isFile()) try(InputStream in=new FileInputStream(f)){
                    if(!matches(in,buf,md,EXPECTED[i])) return "MISMATCH "+LIBS[i];
                    found=true;
                }
            }
            if(!found) return "MISSING "+LIBS[i];
        }
        return "MATCH ARM64 1.73.0 + 1.61.1";
    }
    private static boolean matches(InputStream in,byte[] buf,MessageDigest md,String expected) throws IOException {
        md.reset();
        for(int n;(n=in.read(buf))!=-1;) md.update(buf,0,n);
        byte[] bytes=md.digest();
        for(int i=0;i<bytes.length;i++)
            if((bytes[i]&255)!=Integer.parseInt(expected.substring(i*2,i*2+2),16)) return false;
        return true;
    }
    public static String check(Context context){
        // Runs on d4t-fingerprint only. Retry transient APK reads, never accept a different library.
        for(int n=0;n<2;n++) try {
            ApplicationInfo info=context.getPackageManager().getApplicationInfo(context.getPackageName(),0);
            return inspect(info.sourceDir,info.splitSourceDirs,info.nativeLibraryDir);
        } catch(IOException transientError) {
            if(n==1) return "UNREADABLE "+transientError.getClass().getSimpleName();
            android.os.SystemClock.sleep(180);
        } catch(Exception error) { return "CHECK FAILED "+error.getClass().getSimpleName(); }
        return "UNREADABLE";
    }
}
