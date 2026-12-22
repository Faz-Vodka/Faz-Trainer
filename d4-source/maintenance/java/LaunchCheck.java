package com.d4trainer.plus;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.Context;
import android.content.Intent;
import com.thegwchr.fuzzy.PedDlcSupport;
import java.io.File;
import java.util.ArrayList;
import java.util.Locale;
import java.util.LinkedHashMap;
import java.util.concurrent.atomic.AtomicBoolean;

/** Check the selected game directory after the launcher has synced active mods. */
public final class LaunchCheck {
    private static final String[] PATHS = {"update/android/dlcpacks", "update/x64/dlcpacks",
            "android/dlcpacks", "x64/dlcpacks", "dlcpacks"};
    private static final AtomicBoolean checking = new AtomicBoolean();
    private static final String HEAVY = "d4tLargePlayerAssets";
    private static boolean launchingHeavy;
    private PackCheck player;
    private boolean activeMods;

    public static void applyProfile(Intent game) {
        // Overwrite external extras after the launcher copied them. This flag
        // only affects allocation policy. Every configured archive stays live.
        game.putExtra(HEAVY, launchingHeavy);
    }

    static boolean heavy(Context context) {
        return context instanceof Activity && ((Activity)context).getIntent() != null
                && ((Activity)context).getIntent().getBooleanExtra(HEAVY,false);
    }

    private void start(Runnable launch) {
        launchingHeavy = player != null && player.heavy();
        try { launch.run(); } finally { launchingHeavy = false; }
    }

    public static Runnable afterSync(Activity activity, Runnable launch) {
        return () -> {
            if (!checking.compareAndSet(false,true)) return;
            Thread worker = new Thread(() -> {
                String problem = null;
                LaunchCheck scan = new LaunchCheck();
                try {
                    problem = scan.inspect(activity.getApplicationContext());
                } catch (RuntimeException | LinkageError ignored) {
                    // A missing storage provider or unsupported reader is not a corruption verdict.
                }
                // Reuse the completed scan as an Auto hint for the next session.
                try {
                    android.content.SharedPreferences p=activity.getSharedPreferences("launcher",0);
                    boolean heavy=scan.activeMods || (scan.player!=null && scan.player.heavy());
                    if(p.getBoolean("d4HeavyLast",false)!=heavy)
                        p.edit().putBoolean("d4HeavyLast",heavy).apply();
                } catch(RuntimeException unavailable) {}
                String result = problem;
                activity.runOnUiThread(() -> {
                    checking.set(false);
                    if (activity.isFinishing() || activity.isDestroyed()) return;
                    if (result != null) warn(activity, result, () -> scan.start(launch));
                    else scan.start(launch);
                });
            }, "D4-pack-check");
            try { worker.start(); }
            catch (RuntimeException unavailable) { checking.set(false); launch.run(); }
        };
    }

    private static File find(File parent, String name) {
        File exact = new File(parent, name);
        if (exact.exists()) return exact;
        String[] names = parent.list();
        if (names != null) for (String item : names)
            if (name.equalsIgnoreCase(item)) return new File(parent, item);
        return exact;
    }

    private String inspect(Context context) {
        File game = GameVersionDetector.resolveGameDir(context);
        if (game == null || !game.isDirectory()) return null;
        ArrayList<File> roots = new ArrayList<>();
        if (!OpenIVModSync.isOpenIvDisabled(context)) {
            ArrayList<String> paths = OpenIVModSync.collectActiveModsDirs(context, game.getAbsolutePath());
            com.thegwchr.fuzzy.ModMethods.addRoots(context,game,paths);
            for (String path : paths)
                roots.add(new File(path));
        }
        activeMods=!roots.isEmpty();
        roots.add(game);
        for (File root : roots) {
            File current = find(root, "androidv.rpf");
            if (!current.isFile()) continue;
            player = new PackCheck();
            String problem = player.inspect(context,current,false);
            if (problem != null) return describe(current,problem);
            break;
        }
        PackCheck check = new PackCheck();
        ArrayList<File> packs = new ArrayList<>();
        LinkedHashMap<String,File> parts = new LinkedHashMap<>();
        File heist = null;
        File dismemberment = null;
        LinkedHashMap<String,File> anatomy = new LinkedHashMap<>();
        for (File root : roots) {
            for (String path : PATHS) {
                File dir = root;
                for (String step : path.split("/")) {
                    dir = find(dir, step);
                    if (!dir.isDirectory()) break;
                }
                if (!dir.isDirectory()) continue;
                packs.add(dir);
                File addon = find(dir,"dismemberment");
                if (addon.isDirectory()) {
                    String[] names = addon.list();
                    if (names != null) for (String name : names) {
                        String key = name.toLowerCase(Locale.ROOT);
                        if (!key.matches("dlc[0-9]*\\.rpf")) continue;
                        if (dismemberment == null) dismemberment = addon;
                        anatomy.putIfAbsent(key,new File(addon,name));
                    }
                }
                File pack = find(dir, "mpheist4");
                if (!pack.isDirectory()) continue;
                String[] list = pack.list();
                if (list == null) continue;
                if (heist == null) heist = pack;
                for (String item : list) {
                    String key = item.toLowerCase(Locale.ROOT);
                    if (key.matches("dlc[0-9]*\\.rpf")) parts.putIfAbsent(key, new File(pack,item));
                }
            }
        }
        if (heist != null) {
            if (!parts.containsKey("dlc.rpf")) return new File(heist, "dlc.rpf").getPath();
            String issue = check.heistIssue(context, parts.values());
            if (issue != null) return heist.getPath()+"\n"+issue;
        }
        if (dismemberment != null) {
            if (!anatomy.containsKey("dlc.rpf")) return new File(dismemberment,"dlc.rpf").getPath();
            String issue=check.requiredIssue(context,anatomy.values(),"dismemberment.rpf");
            if (issue!=null) return dismemberment.getPath()+"\n"+issue;
        }
        for (File root : roots) {
            for (String path : new String[]{"update/update.rpf","update.rpf","x64v.rpf"}) {
                File file = new File(root,path);
                String problem = check.inspect(context,file,false);
                if (problem != null) return describe(file,problem);
            }
        }
        // Prioritize add-ons over large root replacements, and never traverse stock DLC trees.
        for (File dir : packs) {
            String[] names = dir.list();
            if (names == null) continue;
            for (String name : names) {
                if (check.exhausted()) return null;
                String lower = name.toLowerCase(Locale.ROOT);
                if (lower.startsWith(".") || lower.equals("mpheist4") || lower.equals("dismemberment") ||
                        lower.endsWith(".disabled") || PedDlcSupport.isStockDlcPackName(lower)) continue;
                File folder = new File(dir,name);
                if (!folder.isDirectory()) continue;
                File file = find(folder, "dlc.rpf");
                String problem = check.inspect(context,file,false);
                if (problem != null) return describe(file,problem);
            }
        }
        return null;
    }

    private static String describe(File file, String item) {
        String path = file.getPath();
        return path + (item.equals(file.getName()) ? "" : "\n" + item);
    }

    private static void warn(Activity activity, String detail, Runnable launch) {
        boolean id = D4TLocale.isIndonesian(), es = D4TLocale.isSpanish();
        String title = id ? "Periksa data game" : es ? "Revisa los datos del juego" : D4TLocale.tr("Check game data");
        String message = id ? "Arsip tidak lengkap atau rusak. Nonaktifkan mod terkait atau pulihkan data yang sesuai dengan versi game. Melanjutkan bisa menyebabkan crash."
                : es ? "El archivo está incompleto o dañado. Desactiva el mod o restaura los datos de esta versión. El juego podría cerrarse si continúas."
                : D4TLocale.tr("Incomplete or damaged archive. Disable the related mod or restore matching game data. Continuing may crash the game.");
        new AlertDialog.Builder(activity).setTitle(title).setMessage(message + "\n\n" + detail)
                .setPositiveButton(android.R.string.cancel, null)
                .setNegativeButton(id ? "Tetap lanjutkan" : es ? "Continuar" : D4TLocale.tr("Continue anyway"),
                        (dialog, which) -> launch.run()).show();
    }
}
