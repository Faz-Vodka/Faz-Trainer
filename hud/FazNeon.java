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
                o.inSampleSize = 4; // 256 px is enough for the button and badge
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

    /** Menu header. brand.sh writes "f" for the badge and "F" for the title. */
    public static void draw(Canvas c, String s, float x, float y, Paint p) {
        if ("F".equals(s)) {
            int color = p.getColor();
            Typeface face = p.getTypeface();
            p.setColor(0xFFF5F1EE);
            p.setTypeface(Typeface.create(Typeface.DEFAULT_BOLD, Typeface.BOLD_ITALIC));
            c.drawText("VODFA", x, y, p);
            p.setTypeface(face);
            p.setColor(color);
            return;
        }
        if (!"f".equals(s) || logo == null) {
            c.drawText(s, x, y, p);
            return;
        }
        float size = p.getTextSize() * 1.9f, cx = x + p.measureText("f") / 2, cy = y - p.getTextSize() * 0.36f;
        c.drawBitmap(logo, null, new RectF(cx - size / 2, cy - size / 2, cx + size / 2, cy + size / 2), BMP);
    }
}
