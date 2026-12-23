// SPDX-License-Identifier: GPL-3.0-only. FazTrainer, 2026-12-22: ENB-style colour layer and its menu.
package com.d4trainer.overlay;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.view.View;
import com.d4trainer.plus.D4ExtClient;
import java.io.File;
import java.io.FileOutputStream;
import java.io.RandomAccessFile;

public final class FazEnb extends View {
    /** on, darkness, haze, temperature, green-magenta, vignette, cinema bars */
    static final int[] DEF = {0, 0, 0, 0, 0, 30, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 4, 0};
    static final String[] FILTERS = {"Default", "cinema", "NG_filmic01", "Bloom", "MP_corona_switch",
            "hud_def_desat_Trevor", "REDMIST", "stoned", "underwater", "UFO"};

    private final Paint paint = new Paint();
    private int[] v = DEF.clone();
    private String probe = "";
    private String fg = "";
    private final Runnable poll = new Runnable() {
        @Override public void run() {
            int[] n = load(getContext());
            if (!java.util.Arrays.equals(n, v)) { v = n; invalidate(); }
            String t = "tidak tertangkap";
            try (RandomAccessFile r = new RandomAccessFile(new File(getContext().getFilesDir(), "faz_vk.txt"), "r")) {
                t = String.valueOf(r.readLine());
            } catch (Exception ignored) { }
            if (!t.equals(probe)) { probe = t; invalidate(); }
            String g = "";
            if (new File(getContext().getFilesDir(), "faz_fg.on").exists()) {
                try (RandomAccessFile r = new RandomAccessFile(new File(getContext().getFilesDir(), "faz_fg.txt"), "r")) {
                    g = String.valueOf(r.readLine());
                } catch (Exception ignored) { g = "FG2x: menunggu"; }
            }
            if (!g.equals(fg)) { fg = g; invalidate(); }
            postDelayed(this, 1000);
        }
    };

    FazEnb(Context c) { super(c); }

    @Override protected void onAttachedToWindow() { super.onAttachedToWindow(); post(poll); }
    @Override protected void onDetachedFromWindow() { removeCallbacks(poll); super.onDetachedFromWindow(); }

    private void fill(Canvas c, int alpha, int r, int g, int b) {
        if (alpha > 0) c.drawColor(Color.argb(alpha, r, g, b));
    }

    @Override protected void onDraw(Canvas c) {
        if (!fg.isEmpty() && !fg.startsWith("FG2x aktif")) {
            paint.setColor(Color.WHITE);
            paint.setTextSize(24f);
            c.drawText(fg, getWidth() * 0.3f, 150f, paint);
        }
        if (v[0] != 1) return;
        int w = getWidth(), h = getHeight();
        fill(c, v[1] * 2, 0, 0, 0);
        fill(c, v[2], 255, 255, 255);
        if (v[3] > 0) fill(c, v[3] / 2, 255, 140, 0); else fill(c, -v[3] / 2, 0, 110, 255);
        if (v[4] > 0) fill(c, v[4] / 3, 0, 255, 90); else fill(c, -v[4] / 3, 255, 0, 200);
        if (v[5] > 0 && w > 0) {
            paint.setShader(new RadialGradient(w / 2f, h / 2f, (float) Math.hypot(w, h) / 2f,
                    new int[]{0, 0, Color.argb(v[5] * 230 / 100, 0, 0, 0)},
                    new float[]{0f, 0.5f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, w, h, paint);
            paint.setShader(null);
        }
        paint.setColor(Color.WHITE);
        paint.setTextSize(28f);
        if (probe.startsWith("fx=-") || v[16] == 1) c.drawText(probe, w * 0.05f, h - 20f, paint);
        if (v[6] > 0) {
            float bar = h * v[6] / 100f;
            paint.setColor(Color.BLACK);
            c.drawRect(0, 0, w, bar, paint);
            c.drawRect(0, h - bar, w, h, paint);
        }
    }

    static int[] load(Context c) {
        int[] v = DEF.clone();
        try (RandomAccessFile r = new RandomAccessFile(new File(c.getFilesDir(), "faz_enb.cfg"), "r")) {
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
        try (FileOutputStream o = new FileOutputStream(new File(c.getFilesDir(), "faz_enb.cfg"))) {
            o.write(b.toString().getBytes());
        } catch (Exception ignored) { }
    }

    public static void register(final c.v host) {
        if (host.e.f("faz_enb") != null || host.e.f("main") == null) return;
        host.e.a.put("faz_enb", new e.l("faz_enb", "VodFa ENB", "main"));
        e.b link = new e.b("faz_enb_link", "main", "VodFa ENB", 1);
        link.f = "faz_enb";
        link.e = "main > VodFa ENB";
        link.a(e.j.a);
        link.h = "Atur warna dan suasana layar";
        link.i = "enb grafis warna vignette filter";
        e.d item = new e.d(link);
        host.e.h(item);
        e.l main = host.e.f("main");
        if (main.d.remove(item)) main.d.add(0, item);  // paling atas
        toggle(host, 0, "Aktifkan ENB");
        e.b gen = row("faz_fg_on", "Framegen 2x", 2);
        gen.r = new File(host.a.getFilesDir(), "faz_fg.on").exists();
        host.e.h(new e.d(gen));
        host.f.d("faz_fg_on", new e.c() {
            @Override public void b(e.d d) {
                File on = new File(host.a.getFilesDir(), "faz_fg.on");
                new File(host.a.getFilesDir(), "faz_fg.try").delete();
                new File(host.a.getFilesDir(), "faz_fg.txt").delete();
                if (!d.r) on.delete();
                else try { on.createNewFile(); } catch (Exception x) { host.w("Gagal: " + x.getMessage()); }
                host.w(!d.r ? "Framegen mati"
                        : new File(host.a.getFilesDir(), "Lossless.dll").exists() ? "Framegen nyala" : "Impor Lossless.dll dulu");
            }
        });
        e.b dll = row("faz_enb_dll", "Impor Lossless.dll", 2);
        dll.r = new File(host.a.getFilesDir(), "Lossless.dll").exists();
        host.e.h(new e.d(dll));
        host.f.d("faz_enb_dll", new e.c() {
            @Override public void b(e.d d) {
                // Imported once is enough; ask again only if it is missing or the game could not load it.
                boolean have = new File(host.a.getFilesDir(), "Lossless.dll").exists();
                d.r = have;
                if (have && !dllFailed(host.a)) { host.w("Lossless.dll sudah diimpor"); return; }
                try {
                    host.a.startActivity(new android.content.Intent(host.a, FazImport.class)
                            .addFlags(android.content.Intent.FLAG_ACTIVITY_NEW_TASK));
                } catch (Exception x) {
                    host.w("Gagal membuka: " + x.getMessage());
                }
            }
        });
        e.b f = row("faz_enb_filter", "Filter warna game (mode cerita)", 5);
        f.b(0, FILTERS);
        host.e.h(new e.d(f));
        host.f.d("faz_enb_filter", new e.c() {
            @Override public void b(e.d d) {
                if (D4ExtClient.isOnlineSession()) { host.w("Tidak tersedia online"); return; }
                int i = Math.max(0, Math.min(FILTERS.length - 1, d.t));
                D4ExtClient.execAsync("ext_timecycle:" + (i == 0 ? "clear" : FILTERS[i]), false, null);
            }
        });
        slider(host, 18, "Tampilan NORT", 0, 100);
        slider(host, 7, "Penajaman", 0, 100);
        slider(host, 8, "Bloom", 0, 100);
        slider(host, 14, "Ambient occlusion", 0, 100);
        slider(host, 15, "Depth of field", 0, 100);
        slider(host, 17, "Sumber kedalaman", 0, 4);
        slider(host, 16, "Lihat kedalaman (0/1)", 0, 1);
        slider(host, 9, "Eksposur", -100, 100);
        slider(host, 10, "Kontras", -50, 50);
        slider(host, 11, "Saturasi", -100, 100);
        slider(host, 12, "Vibrance", -100, 100);
        slider(host, 13, "Tonemap sinematik", 0, 100);
        slider(host, 1, "Kegelapan", 0, 60);
        slider(host, 2, "Kabut cerah", 0, 60);
        slider(host, 3, "Suhu (biru - hangat)", -100, 100);
        slider(host, 4, "Rona (magenta - hijau)", -100, 100);
        slider(host, 5, "Vignette", 0, 100);
        slider(host, 6, "Bar sinematik", 0, 15);
    }

    private static boolean dllFailed(Context c) {
        try (RandomAccessFile r = new RandomAccessFile(new File(c.getFilesDir(), "faz_vk.txt"), "r")) {
            String s = String.valueOf(r.readLine());
            return s.contains("dll: tidak") || s.contains("dll: shader") || s.contains("dll: gagal");
        } catch (Exception e) { return false; }
    }

    private static e.b row(String id, String title, int type) {
        e.b b = new e.b(id, "faz_enb", title, type);
        b.e = "faz_enb > " + title;
        b.a(e.j.a);
        b.h = title;
        b.i = "enb " + title;
        return b;
    }

    private static void toggle(final c.v host, final int key, String title) {
        e.b b = row("faz_enb_" + key, title, 2);
        b.r = load(host.a)[key] == 1;
        host.e.h(new e.d(b));
        host.f.d("faz_enb_" + key, new e.c() {
            @Override public void b(e.d d) { save(host.a, key, d.r ? 1 : 0); }
        });
    }

    private static void slider(final c.v host, final int key, String title, int min, int max) {
        e.b b = row("faz_enb_" + key, title, 4);
        b.p = "";
        b.c(min, max, 1, 0, load(host.a)[key]);
        host.e.h(new e.d(b));
        host.f.d("faz_enb_" + key, new e.c() {
            @Override public void b(e.d d) { save(host.a, key, (int) Math.round(d.s)); }
        });
    }
}
