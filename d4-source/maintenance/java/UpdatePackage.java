package com.thegwchr.fuzzy;

import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import android.content.pm.PackageInfo;
import android.content.pm.PackageInstaller;
import android.content.pm.PackageManager;
import android.content.pm.Signature;
import android.content.pm.SigningInfo;
import android.os.Build;
import java.io.*;
import java.util.Arrays;

/** Preflight the single-APK update. Android still verifies the package at commit. */
public final class UpdatePackage {
    private UpdatePackage() {}

    static boolean matches(SigningInfo installed, SigningInfo candidate) {
        if (installed == null || candidate == null) return false;
        Signature[] old = installed.getApkContentsSigners();
        Signature[] next = candidate.getApkContentsSigners();
        if (old == null || next == null || old.length == 0 || old.length != next.length) return false;
        if (old.length > 1) return Arrays.asList(next).containsAll(Arrays.asList(old));
        if (old[0].equals(next[0])) return true;
        Signature[] history = candidate.getSigningCertificateHistory();
        return history != null && Arrays.asList(history).contains(old[0]);
    }

    static long validate(Context context, File apk, int expected) throws Exception {
        long size = apk.length();
        if (size <= 0 || !apk.isFile()) throw new IOException("Missing APK. Download the update again.");
        PackageManager pm = context.getPackageManager();
        String name = context.getPackageName();
        PackageInfo next = pm.getPackageArchiveInfo(apk.getAbsolutePath(), PackageManager.GET_SIGNING_CERTIFICATES);
        if (next == null || next.applicationInfo == null || next.signingInfo == null)
            throw new IOException("Invalid or incomplete APK. Download the signed file again.");
        if (!name.equals(next.packageName)) throw new IOException("Update is for a different app.");
        if (next.applicationInfo.minSdkVersion > Build.VERSION.SDK_INT)
            throw new IOException("Update requires Android API " + next.applicationInfo.minSdkVersion + " or later.");
        PackageInfo here = pm.getPackageInfo(name, PackageManager.GET_SIGNING_CERTIFICATES);
        long version = next.getLongVersionCode();
        if (version != expected || version < here.getLongVersionCode())
            throw new IOException("Unexpected APK version. Download the current release.");
        if (!matches(here.signingInfo, next.signingInfo))
            throw new IOException("Different APK signing certificate. Get an update from the same publisher.");
        return size;
    }

    static void copyExact(InputStream in, OutputStream out, long bytes) throws IOException {
        byte[] buffer = new byte[65536];
        while (bytes > 0) {
            int n = in.read(buffer, 0, (int)Math.min(bytes, buffer.length));
            if (n <= 0) throw new EOFException("Incomplete APK. Download the update again.");
            out.write(buffer, 0, n);
            bytes -= n;
        }
        if (in.read() != -1) throw new IOException("APK changed during installation. Retry the download.");
    }

    public static void install(Context context, File apk, int expected, Intent result) throws Exception {
        long bytes = validate(context, apk, expected);
        PackageInstaller installer = context.getPackageManager().getPackageInstaller();
        PackageInstaller.SessionParams params = new PackageInstaller.SessionParams(
                PackageInstaller.SessionParams.MODE_FULL_INSTALL);
        params.setAppPackageName(context.getPackageName());
        params.setSize(bytes);
        int id = installer.createSession(params);
        boolean committed = false;
        try (PackageInstaller.Session session = installer.openSession(id)) {
            try (InputStream in = new FileInputStream(apk);
                 OutputStream out = session.openWrite("base.apk", 0, bytes)) {
                copyExact(in, out, bytes);
                session.fsync(out);
            }
            PendingIntent callback = PendingIntent.getBroadcast(context, id, result,
                    PendingIntent.FLAG_UPDATE_CURRENT | PendingIntent.FLAG_MUTABLE);
            session.commit(callback.getIntentSender());
            committed = true;
        } finally {
            if (!committed) {
                try { installer.abandonSession(id); } catch (RuntimeException ignored) {}
            }
        }
    }
}
