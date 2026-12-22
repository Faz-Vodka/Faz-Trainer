package com.thegwchr.fuzzy;

import android.content.Context;
import java.io.*;
import java.util.Arrays;

public final class UpdatePackageChecks {
    static void expectMismatch(byte[] data, long size) throws IOException {
        try {
            UpdatePackage.copyExact(new ByteArrayInputStream(data), new ByteArrayOutputStream(), size);
        } catch (IOException expected) { return; }
        throw new AssertionError("Accepted a different byte count");
    }

    public static void main(String[] args) throws IOException {
        for (int n : new int[]{1,65535,65536,65537,524291}) {
            byte[] data = new byte[n];
            for(int i=0;i<n;i++) data[i]=(byte)(i*31);
            ByteArrayOutputStream out=new ByteArrayOutputStream();
            UpdatePackage.copyExact(new ByteArrayInputStream(data),out,n);
            if(!Arrays.equals(data,out.toByteArray())) throw new AssertionError("Changed APK contents");
            expectMismatch(data,n+1);
            expectMismatch(data,n-1);
        }
        System.out.println("PASS 15 installer copy checks including truncated and excess bytes");
    }

    public static void android(Context fixture) throws Exception {
        Context game=fixture.createPackageContext("com.d4trainer.gtav",0);
        File apk=new File(game.getApplicationInfo().sourceDir);
        if(UpdatePackage.validate(game,apk,37)!=apk.length()) throw new AssertionError("release size");
        reject(game,apk,26,"version");
        reject(fixture,apk,37,"different app");
        File incomplete=File.createTempFile("incomplete",".apk",fixture.getCacheDir());
        try (FileInputStream input=new FileInputStream(apk); FileOutputStream output=new FileOutputStream(incomplete)) {
            byte[] prefix=new byte[4096];
            output.write(prefix,0,input.read(prefix));
        }
        try { reject(game,incomplete,37,"incomplete"); }
        finally { incomplete.delete(); }
        android.content.pm.PackageManager pm=fixture.getPackageManager();
        int flags=android.content.pm.PackageManager.GET_SIGNING_CERTIFICATES;
        if(UpdatePackage.matches(pm.getPackageInfo(game.getPackageName(),flags).signingInfo,
                pm.getPackageInfo(fixture.getPackageName(),flags).signingInfo))
            throw new AssertionError("Accepted debug certificate");
    }
    static void reject(Context context, File apk, int code, String why) throws Exception {
        try { UpdatePackage.validate(context,apk,code); }
        catch(IOException e) { if(e.getMessage().contains(why)) return; throw e; }
        throw new AssertionError("Accepted "+why);
    }
}
