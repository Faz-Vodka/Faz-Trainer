// SPDX-License-Identifier: GPL-3.0-only. FazTrainer, 2026-12-22: image logo for the trainer button.
package com.d4trainer.overlay;

import android.content.Context;
import android.graphics.*;
import android.view.View;
import java.io.InputStream;

public final class FazNeon {
    private static Bitmap logo;
    private static final Paint BMP = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);

    static Bitmap logo(Context c) {
        if (logo == null) {
            try (InputStream in = c.getAssets().open("fazfonts/logo.png")) {
                BitmapFactory.Options o = new BitmapFactory.Options();
                o.inSampleSize = 2; // 512 px is sharp at any button size
                logo = BitmapFactory.decodeStream(in, null, o);
            } catch (java.io.IOException ignored) { }
        }
        return logo;
    }

    /** Floating button: only the logo, sized by the trainer's "Button Size" setting. */
    public static void orb(View view, Canvas c) {
        Bitmap b = logo(view.getContext());
        if (b == null) return;
        float w = view.getWidth(), h = view.getHeight(), s = Math.min(w, h);
        c.drawBitmap(b, null, new RectF((w - s) / 2, (h - s) / 2, (w + s) / 2, (h + s) / 2), BMP);
    }

    /** Menu header monogram ("F" is the marker written by brand.sh). */
    public static void draw(Canvas c, String s, float x, float y, Paint p) {
        if (s == null || !s.equals("F") || logo == null) {
            c.drawText(s, x, y, p);
            return;
        }
        float size = p.getTextSize() * 1.9f, cx = x + p.measureText("F") / 2, cy = y - p.getTextSize() * 0.36f;
        c.drawBitmap(logo, null, new RectF(cx - size / 2, cy - size / 2, cx + size / 2, cy + size / 2), BMP);
    }
}
