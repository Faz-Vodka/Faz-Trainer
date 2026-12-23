// SPDX-License-Identifier: GPL-3.0-only. FazTrainer, 2026-12-22: HUD settings inside the trainer menu.
package com.d4trainer.overlay;

import android.content.Context;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;

public final class FazMenu {
    /** on, x%, y%, size%, opacity%, fps, graph, lows, system, memory, diagnosis, drag */
    static final int[] DEF = {1, 6, 0, 80, 88, 1, 1, 1, 1, 1, 1, 0};

    static File file(Context c) { return new File(c.getFilesDir(), "faz_hud.cfg"); }

    static int[] load(Context c) {
        int[] v = DEF.clone();
        try (RandomAccessFile r = new RandomAccessFile(file(c), "r")) {
            String[] s = r.readLine().trim().split(" ");
            for (int i = 0; i < Math.min(s.length, v.length); i++) v[i] = Integer.parseInt(s[i]);
        } catch (Exception ignored) { }
        return v;
    }

    static void save(Context c, int key, int value) {
        int[] v = load(c);
        v[key] = value;
        StringBuilder b = new StringBuilder();
        for (int n : v) b.append(n).append(' ');
        try (FileOutputStream o = new FileOutputStream(file(c))) {
            o.write(b.toString().getBytes());
        } catch (Exception ignored) { }
    }

    public static void register(final c.v host) {
        if (host.e.f("faz_hud") != null || host.e.f("main") == null) return;
        host.e.a.put("faz_hud", new e.l("faz_hud", "VodFa HUD", "main"));
        e.b link = new e.b("faz_hud_link", "main", "VodFa HUD", 1);
        link.f = "faz_hud";
        link.e = "main > VodFa HUD";
        link.a(e.j.a);
        link.h = "Posisi, ukuran, dan isi HUD";
        link.i = "hud fps posisi ukuran";
        e.d item = new e.d(link);
        host.e.h(item);
        e.l main = host.e.f("main");
        if (main.d.remove(item)) main.d.add(0, item);
        toggle(host, 0, "Tampilkan HUD");
        toggle(host, 11, "Geser HUD dengan jari");
        slider(host, 1, "Posisi horizontal", 0, 100, "%");
        slider(host, 2, "Posisi vertikal", 0, 100, "%");
        slider(host, 3, "Ukuran", 30, 300, "%");
        slider(host, 4, "Ketebalan latar", 0, 100, "%");
        toggle(host, 5, "FPS");
        toggle(host, 6, "Grafik frame time");
        toggle(host, 7, "1% dan 0.1% low");
        toggle(host, 8, "Info sistem");
        toggle(host, 9, "Memori game");
        toggle(host, 10, "Diagnosis performa");
    }

    private static e.b row(String id, String title, int type) {
        e.b b = new e.b(id, "faz_hud", title, type);
        b.e = "faz_hud > " + title;
        b.a(e.j.a);
        b.h = title;
        b.i = "hud " + title;
        return b;
    }

    private static void toggle(final c.v host, final int key, String title) {
        e.b b = row("faz_" + key, title, 2);
        b.r = load(host.a)[key] == 1;
        host.e.h(new e.d(b));
        host.f.d("faz_" + key, new e.c() {
            @Override public void b(e.d d) { save(host.a, key, d.r ? 1 : 0); }
        });
    }

    private static void slider(final c.v host, final int key, String title, int min, int max, String unit) {
        e.b b = row("faz_" + key, title, 4);
        b.p = unit;
        b.c(min, max, 1, 0, load(host.a)[key]);
        host.e.h(new e.d(b));
        host.f.d("faz_" + key, new e.c() {
            @Override public void b(e.d d) { save(host.a, key, (int) Math.round(d.s)); }
        });
    }
}
