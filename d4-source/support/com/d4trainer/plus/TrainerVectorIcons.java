package com.d4trainer.plus;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import java.util.Locale;

/**
 * Lightweight, zero-allocation Canvas Vector Icon & Vehicle Silhouette Renderer for D4 Trainer v2.3.
 *
 * Uses shared static Paint/Path/RectF primitives (UI-thread only) with ZERO PNG/bitmap bloat,
 * delivering razor-sharp icons at any DPI and UI scale across all 6 modern themes.
 */
public final class TrainerVectorIcons {
    // UI & Category Icons
    public static final int ICON_CAR           = 0;
    public static final int ICON_PIN           = 1;
    public static final int ICON_CROSSHAIR     = 2;
    public static final int ICON_CLOUDSUN      = 3;
    public static final int ICON_CUBE          = 4;
    public static final int ICON_GEAR          = 5;
    public static final int ICON_USER          = 6;
    public static final int ICON_CLOCK         = 7;
    public static final int ICON_GLOBE         = 8;
    public static final int ICON_WRENCH        = 9;
    public static final int ICON_PUZZLE        = 10;
    public static final int ICON_BOLT          = 11;
    public static final int ICON_GAUGE         = 12;
    public static final int ICON_TRASH         = 13;
    public static final int ICON_CAR_PLUS      = 14;
    public static final int ICON_PLAY          = 15;
    public static final int ICON_SEARCH        = 16;
    public static final int ICON_BACK          = 17;
    public static final int ICON_MINIMIZE      = 18;
    public static final int ICON_EXPAND        = 19;
    public static final int ICON_CLOSE         = 20;
    public static final int ICON_STAR          = 21;
    public static final int ICON_STAR_FILLED   = 22;
    public static final int ICON_CHECK_CIRCLE  = 23;
    public static final int ICON_INFO_CIRCLE   = 24;
    public static final int ICON_CHEVRON_RIGHT = 25;
    public static final int ICON_CHEVRON_LEFT  = 26;
    public static final int ICON_SHIELD        = 27;
    public static final int ICON_SLIDER        = 28;
    public static final int ICON_PALETTE       = 29;
    public static final int ICON_DOOR          = 30;
    public static final int ICON_GAMEPAD       = 31;
    public static final int ICON_LOCK          = 32;
    public static final int ICON_MENU_GRID     = 33;
    public static final int ICON_POWER         = 34;

    // Vehicle Class Silhouette Types
    public static final int VEH_SUPER     = 0;
    public static final int VEH_SPORTS    = 1;
    public static final int VEH_SEDAN     = 2;
    public static final int VEH_MUSCLE    = 3;
    public static final int VEH_SUV       = 4;
    public static final int VEH_MOTO      = 5;
    public static final int VEH_OFFROAD   = 6;
    public static final int VEH_HELI      = 7;
    public static final int VEH_PLANE     = 8;
    public static final int VEH_BOAT      = 9;
    public static final int VEH_EMERGENCY = 10;
    public static final int VEH_TRUCK     = 11;

    private static final Paint P_FILL   = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Paint P_STROKE = new Paint(Paint.ANTI_ALIAS_FLAG);
    private static final Path  PATH     = new Path();
    private static final RectF RF       = new RectF();
    private static final RectF RF2      = new RectF();

    static {
        P_FILL.setStyle(Paint.Style.FILL);
        P_STROKE.setStyle(Paint.Style.STROKE);
        P_STROKE.setStrokeCap(Paint.Cap.ROUND);
        P_STROKE.setStrokeJoin(Paint.Join.ROUND);
    }

    private TrainerVectorIcons() {}

    public static void drawIcon(Canvas c, int icon, float cx, float cy, float sizePx, int color, float dp) {
        if (c == null || sizePx <= 2f) return;
        float r = sizePx * 0.5f;
        float sw = Math.max(1.8f, dp * 1.55f);
        P_FILL.setColor(color);
        P_STROKE.setColor(color);
        P_STROKE.setStrokeWidth(sw);

        switch (icon) {
            case ICON_CAR:
                drawCarFront(c, cx, cy, r, color, dp);
                break;
            case ICON_PIN:
                drawPin(c, cx, cy, r, color);
                break;
            case ICON_CROSSHAIR:
                drawCrosshair(c, cx, cy, r, sw);
                break;
            case ICON_CLOUDSUN:
                drawCloudSun(c, cx, cy, r, sw);
                break;
            case ICON_CUBE:
                drawCube(c, cx, cy, r, sw);
                break;
            case ICON_GEAR:
                drawGear(c, cx, cy, r, color);
                break;
            case ICON_USER:
                drawUser(c, cx, cy, r, sw);
                break;
            case ICON_CLOCK:
                drawClock(c, cx, cy, r, sw);
                break;
            case ICON_GLOBE:
                drawGlobe(c, cx, cy, r, sw);
                break;
            case ICON_WRENCH:
                drawWrench(c, cx, cy, r, sw);
                break;
            case ICON_PUZZLE:
                drawPuzzle(c, cx, cy, r);
                break;
            case ICON_BOLT:
                drawBolt(c, cx, cy, r);
                break;
            case ICON_GAUGE:
                drawGauge(c, cx, cy, r, sw);
                break;
            case ICON_TRASH:
                drawTrash(c, cx, cy, r, sw);
                break;
            case ICON_CAR_PLUS:
                drawCarPlus(c, cx, cy, r, sw, dp);
                break;
            case ICON_PLAY:
                drawPlay(c, cx, cy, r);
                break;
            case ICON_SEARCH:
                drawSearch(c, cx, cy, r, sw);
                break;
            case ICON_BACK:
                drawBackArrow(c, cx, cy, r, sw);
                break;
            case ICON_MINIMIZE:
                c.drawLine(cx - r * 0.65f, cy, cx + r * 0.65f, cy, P_STROKE);
                break;
            case ICON_EXPAND:
                PATH.reset();
                PATH.moveTo(cx - r * 0.56f, cy - r * 0.22f);
                PATH.lineTo(cx, cy + r * 0.36f);
                PATH.lineTo(cx + r * 0.56f, cy - r * 0.22f);
                c.drawPath(PATH, P_STROKE);
                break;
            case ICON_CLOSE: {
                float d = r * 0.55f;
                c.drawLine(cx - d, cy - d, cx + d, cy + d, P_STROKE);
                c.drawLine(cx + d, cy - d, cx - d, cy + d, P_STROKE);
                break;
            }
            case ICON_STAR:
                drawStar(c, cx, cy, r, false, sw);
                break;
            case ICON_STAR_FILLED:
                drawStar(c, cx, cy, r, true, sw);
                break;
            case ICON_CHECK_CIRCLE:
                drawCheckCircle(c, cx, cy, r, color, sw);
                break;
            case ICON_INFO_CIRCLE:
                drawInfoCircle(c, cx, cy, r, sw);
                break;
            case ICON_CHEVRON_RIGHT:
                PATH.reset();
                PATH.moveTo(cx - r * 0.28f, cy - r * 0.62f);
                PATH.lineTo(cx + r * 0.36f, cy);
                PATH.lineTo(cx - r * 0.28f, cy + r * 0.62f);
                c.drawPath(PATH, P_STROKE);
                break;
            case ICON_CHEVRON_LEFT:
                PATH.reset();
                PATH.moveTo(cx + r * 0.28f, cy - r * 0.62f);
                PATH.lineTo(cx - r * 0.36f, cy);
                PATH.lineTo(cx + r * 0.28f, cy + r * 0.62f);
                c.drawPath(PATH, P_STROKE);
                break;
            case ICON_SHIELD:
                drawShield(c, cx, cy, r, sw);
                break;
            case ICON_SLIDER:
                drawSliders(c, cx, cy, r, sw);
                break;
            case ICON_PALETTE:
                drawPalette(c, cx, cy, r, sw);
                break;
            case ICON_DOOR:
                drawDoor(c, cx, cy, r, sw);
                break;
            case ICON_GAMEPAD:
                drawGamepad(c, cx, cy, r, sw);
                break;
            case ICON_LOCK:
                drawLock(c, cx, cy, r, sw);
                break;
            case ICON_POWER:
                drawPower(c, cx, cy, r, sw);
                break;
            case ICON_MENU_GRID:
            default:
                drawMenuGrid(c, cx, cy, r, dp);
                break;
        }
    }

    private static void drawCarFront(Canvas c, float cx, float cy, float r, int color, float dp) {
        // Sleek filled front car silhouette matching reference image
        PATH.reset();
        PATH.moveTo(cx - r * 0.72f, cy - r * 0.04f);
        PATH.lineTo(cx - r * 0.50f, cy - r * 0.62f);
        PATH.lineTo(cx + r * 0.50f, cy - r * 0.62f);
        PATH.lineTo(cx + r * 0.72f, cy - r * 0.04f);
        PATH.lineTo(cx + r * 0.88f, cy + r * 0.08f);
        PATH.lineTo(cx + r * 0.88f, cy + r * 0.50f);
        PATH.lineTo(cx - r * 0.88f, cy + r * 0.50f);
        PATH.lineTo(cx - r * 0.88f, cy + r * 0.08f);
        PATH.close();
        c.drawPath(PATH, P_FILL);

        // Wheels (bottom left & right nubs)
        RF.set(cx - r * 0.76f, cy + r * 0.44f, cx - r * 0.42f, cy + r * 0.78f);
        c.drawRoundRect(RF, dp * 1.4f, dp * 1.4f, P_FILL);
        RF.set(cx + r * 0.42f, cy + r * 0.44f, cx + r * 0.76f, cy + r * 0.78f);
        c.drawRoundRect(RF, dp * 1.4f, dp * 1.4f, P_FILL);

        // Windshield & headlights cutout contrast
        int cutCol = (TrainerDesignTokens.colorLuma(color) > 120) ? 0xE00E1624 : 0xD0FFFFFF;
        P_FILL.setColor(cutCol);
        PATH.reset();
        PATH.moveTo(cx - r * 0.52f, cy - r * 0.06f);
        PATH.lineTo(cx - r * 0.38f, cy - r * 0.46f);
        PATH.lineTo(cx + r * 0.38f, cy - r * 0.46f);
        PATH.lineTo(cx + r * 0.52f, cy - r * 0.06f);
        PATH.close();
        c.drawPath(PATH, P_FILL);

        c.drawCircle(cx - r * 0.54f, cy + r * 0.24f, r * 0.14f, P_FILL);
        c.drawCircle(cx + r * 0.54f, cy + r * 0.24f, r * 0.14f, P_FILL);
        P_FILL.setColor(color);
    }

    private static void drawPin(Canvas c, float cx, float cy, float r, int color) {
        RF.set(cx - r * 0.64f, cy - r * 0.88f, cx + r * 0.64f, cy + r * 0.40f);
        PATH.reset();
        PATH.arcTo(RF, 155f, 230f, true);
        PATH.lineTo(cx, cy + r * 0.94f);
        PATH.close();
        c.drawPath(PATH, P_FILL);
        int holeCol = (TrainerDesignTokens.colorLuma(color) > 120) ? 0xEE0E1624 : 0xE0FFFFFF;
        P_FILL.setColor(holeCol);
        c.drawCircle(cx, cy - r * 0.24f, r * 0.25f, P_FILL);
        P_FILL.setColor(color);
    }

    private static void drawCrosshair(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        c.drawCircle(cx, cy, r * 0.66f, P_STROKE);
        c.drawLine(cx, cy - r * 0.96f, cx, cy - r * 0.34f, P_STROKE);
        c.drawLine(cx, cy + r * 0.34f, cx, cy + r * 0.96f, P_STROKE);
        c.drawLine(cx - r * 0.96f, cy, cx - r * 0.34f, cy, P_STROKE);
        c.drawLine(cx + r * 0.34f, cy, cx + r * 0.96f, cy, P_STROKE);
        c.drawCircle(cx, cy, r * 0.13f, P_FILL);
    }

    private static void drawCloudSun(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(Math.max(1.5f, sw * 0.90f));
        // Sun peeking top-right
        float sx = cx + r * 0.22f, sy = cy - r * 0.28f;
        RF.set(sx - r * 0.34f, sy - r * 0.34f, sx + r * 0.34f, sy + r * 0.34f);
        c.drawArc(RF, 210f, 185f, false, P_STROKE);
        c.drawLine(sx, sy - r * 0.52f, sx, sy - r * 0.70f, P_STROKE);
        c.drawLine(sx + r * 0.42f, sy - r * 0.38f, sx + r * 0.56f, sy - r * 0.50f, P_STROKE);
        c.drawLine(sx + r * 0.54f, sy, sx + r * 0.72f, sy, P_STROKE);
        c.drawLine(sx - r * 0.40f, sy - r * 0.38f, sx - r * 0.52f, sy - r * 0.50f, P_STROKE);
        // Cloud front
        PATH.reset();
        PATH.moveTo(cx - r * 0.56f, cy + r * 0.66f);
        PATH.lineTo(cx + r * 0.48f, cy + r * 0.66f);
        RF.set(cx + r * 0.16f, cy + r * 0.08f, cx + r * 0.76f, cy + r * 0.66f);
        PATH.arcTo(RF, 90f, -180f, false);
        RF2.set(cx - r * 0.44f, cy - r * 0.22f, cx + r * 0.32f, cy + r * 0.52f);
        PATH.arcTo(RF2, -20f, -165f, false);
        RF.set(cx - r * 0.84f, cy + r * 0.06f, cx - r * 0.24f, cy + r * 0.66f);
        PATH.arcTo(RF, 240f, -150f, false);
        PATH.close();
        c.drawPath(PATH, P_STROKE);
    }

    private static void drawCube(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        float dx = r * 0.78f, dy = r * 0.42f;
        PATH.reset();
        PATH.moveTo(cx, cy - r * 0.88f);
        PATH.lineTo(cx + dx, cy - dy);
        PATH.lineTo(cx + dx, cy + dy);
        PATH.lineTo(cx, cy + r * 0.88f);
        PATH.lineTo(cx - dx, cy + dy);
        PATH.lineTo(cx - dx, cy - dy);
        PATH.close();
        c.drawPath(PATH, P_STROKE);
        c.drawLine(cx, cy, cx, cy + r * 0.88f, P_STROKE);
        c.drawLine(cx, cy, cx + dx, cy - dy, P_STROKE);
        c.drawLine(cx, cy, cx - dx, cy - dy, P_STROKE);
    }

    private static void drawGear(Canvas c, float cx, float cy, float r, int color) {
        c.drawCircle(cx, cy, r * 0.60f, P_FILL);
        P_STROKE.setStrokeWidth(r * 0.32f);
        P_STROKE.setStrokeCap(Paint.Cap.SQUARE);
        for (int i = 0; i < 8; i++) {
            double ang = i * (Math.PI / 4.0);
            float cos = (float) Math.cos(ang);
            float sin = (float) Math.sin(ang);
            c.drawLine(cx + cos * r * 0.50f, cy + sin * r * 0.50f,
                       cx + cos * r * 0.78f, cy + sin * r * 0.78f, P_STROKE);
        }
        P_STROKE.setStrokeCap(Paint.Cap.ROUND);
        int holeCol = (TrainerDesignTokens.colorLuma(color) > 120) ? 0xEE0E1624 : 0xE0FFFFFF;
        P_FILL.setColor(holeCol);
        c.drawCircle(cx, cy, r * 0.28f, P_FILL);
        P_FILL.setColor(color);
    }

    private static void drawUser(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        c.drawCircle(cx, cy - r * 0.36f, r * 0.34f, P_FILL);
        RF.set(cx - r * 0.74f, cy + r * 0.14f, cx + r * 0.74f, cy + r * 1.18f);
        PATH.reset();
        PATH.arcTo(RF, 180f, 180f, true);
        PATH.close();
        c.drawPath(PATH, P_FILL);
    }

    private static void drawClock(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        c.drawCircle(cx, cy, r * 0.80f, P_STROKE);
        c.drawLine(cx, cy, cx, cy - r * 0.45f, P_STROKE);
        c.drawLine(cx, cy, cx + r * 0.36f, cy + r * 0.18f, P_STROKE);
    }

    private static void drawGlobe(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(Math.max(1.5f, sw * 0.9f));
        c.drawCircle(cx, cy, r * 0.80f, P_STROKE);
        c.drawLine(cx - r * 0.78f, cy, cx + r * 0.78f, cy, P_STROKE);
        RF.set(cx - r * 0.38f, cy - r * 0.80f, cx + r * 0.38f, cy + r * 0.80f);
        c.drawOval(RF, P_STROKE);
    }

    private static void drawWrench(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(Math.max(2.0f, sw * 1.15f));
        c.drawLine(cx - r * 0.56f, cy + r * 0.56f, cx + r * 0.24f, cy - r * 0.24f, P_STROKE);
        P_STROKE.setStrokeWidth(sw);
        RF.set(cx - r * 0.02f, cy - r * 0.82f, cx + r * 0.82f, cy + r * 0.02f);
        c.drawArc(RF, -10f, 260f, false, P_STROKE);
    }

    private static void drawPuzzle(Canvas c, float cx, float cy, float r) {
        RF.set(cx - r * 0.62f, cy - r * 0.48f, cx + r * 0.46f, cy + r * 0.60f);
        c.drawRoundRect(RF, r * 0.18f, r * 0.18f, P_FILL);
        c.drawCircle(cx - r * 0.08f, cy - r * 0.62f, r * 0.25f, P_FILL);
        c.drawCircle(cx + r * 0.62f, cy + r * 0.06f, r * 0.25f, P_FILL);
    }

    private static void drawBolt(Canvas c, float cx, float cy, float r) {
        PATH.reset();
        PATH.moveTo(cx + r * 0.16f, cy - r * 0.90f);
        PATH.lineTo(cx - r * 0.56f, cy + r * 0.08f);
        PATH.lineTo(cx - r * 0.02f, cy + r * 0.08f);
        PATH.lineTo(cx - r * 0.20f, cy + r * 0.90f);
        PATH.lineTo(cx + r * 0.56f, cy - r * 0.10f);
        PATH.lineTo(cx + r * 0.02f, cy - r * 0.10f);
        PATH.close();
        c.drawPath(PATH, P_FILL);
    }

    private static void drawGauge(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        RF.set(cx - r * 0.82f, cy - r * 0.62f, cx + r * 0.82f, cy + r * 1.02f);
        c.drawArc(RF, 190f, 160f, false, P_STROKE);
        // Needle pointing right-up
        c.drawLine(cx, cy + r * 0.26f, cx + r * 0.46f, cy - r * 0.26f, P_STROKE);
        c.drawCircle(cx, cy + r * 0.26f, r * 0.16f, P_FILL);
        // Subtle tick marks
        c.drawCircle(cx - r * 0.52f, cy - r * 0.04f, r * 0.08f, P_FILL);
        c.drawCircle(cx, cy - r * 0.36f, r * 0.08f, P_FILL);
        c.drawCircle(cx + r * 0.52f, cy - r * 0.04f, r * 0.08f, P_FILL);
    }

    private static void drawTrash(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        // Lid bar + handle
        c.drawLine(cx - r * 0.72f, cy - r * 0.50f, cx + r * 0.72f, cy - r * 0.50f, P_STROKE);
        c.drawLine(cx - r * 0.26f, cy - r * 0.74f, cx + r * 0.26f, cy - r * 0.74f, P_STROKE);
        // Bin body
        PATH.reset();
        PATH.moveTo(cx - r * 0.56f, cy - r * 0.48f);
        PATH.lineTo(cx - r * 0.44f, cy + r * 0.78f);
        PATH.lineTo(cx + r * 0.44f, cy + r * 0.78f);
        PATH.lineTo(cx + r * 0.56f, cy - r * 0.48f);
        c.drawPath(PATH, P_STROKE);
        // Inner vertical slats
        P_STROKE.setStrokeWidth(Math.max(1.4f, sw * 0.78f));
        c.drawLine(cx - r * 0.18f, cy - r * 0.20f, cx - r * 0.14f, cy + r * 0.52f, P_STROKE);
        c.drawLine(cx + r * 0.18f, cy - r * 0.20f, cx + r * 0.14f, cy + r * 0.52f, P_STROKE);
    }

    private static void drawCarPlus(Canvas c, float cx, float cy, float r, float sw, float dp) {
        drawCarFront(c, cx - r * 0.10f, cy + r * 0.04f, r * 0.80f, P_FILL.getColor(), dp);
        float px = cx + r * 0.60f, py = cy - r * 0.54f;
        float pr = r * 0.28f;
        P_STROKE.setStrokeWidth(Math.max(1.6f, sw * 0.9f));
        c.drawLine(px - pr, py, px + pr, py, P_STROKE);
        c.drawLine(px, py - pr, px, py + pr, P_STROKE);
    }

    private static void drawPlay(Canvas c, float cx, float cy, float r) {
        PATH.reset();
        PATH.moveTo(cx - r * 0.44f, cy - r * 0.62f);
        PATH.lineTo(cx + r * 0.64f, cy);
        PATH.lineTo(cx - r * 0.44f, cy + r * 0.62f);
        PATH.close();
        c.drawPath(PATH, P_FILL);
    }

    private static void drawSearch(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        float gr = r * 0.54f;
        float gx = cx - r * 0.14f, gy = cy - r * 0.14f;
        c.drawCircle(gx, gy, gr, P_STROKE);
        c.drawLine(gx + gr * 0.72f, gy + gr * 0.72f, cx + r * 0.78f, cy + r * 0.78f, P_STROKE);
    }

    private static void drawBackArrow(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        c.drawLine(cx - r * 0.58f, cy, cx + r * 0.64f, cy, P_STROKE);
        PATH.reset();
        PATH.moveTo(cx - r * 0.04f, cy - r * 0.54f);
        PATH.lineTo(cx - r * 0.62f, cy);
        PATH.lineTo(cx - r * 0.04f, cy + r * 0.54f);
        c.drawPath(PATH, P_STROKE);
    }

    private static void drawStar(Canvas c, float cx, float cy, float r, boolean filled, float sw) {
        PATH.reset();
        float inner = r * 0.42f;
        for (int i = 0; i < 10; i++) {
            double ang = -Math.PI / 2.0 + i * (Math.PI / 5.0);
            float rad = ((i & 1) == 0) ? r * 0.88f : inner;
            float x = cx + (float) Math.cos(ang) * rad;
            float y = cy + (float) Math.sin(ang) * rad;
            if (i == 0) PATH.moveTo(x, y);
            else PATH.lineTo(x, y);
        }
        PATH.close();
        if (filled) {
            c.drawPath(PATH, P_FILL);
        } else {
            P_STROKE.setStrokeWidth(Math.max(1.5f, sw * 0.88f));
            c.drawPath(PATH, P_STROKE);
        }
    }

    private static void drawCheckCircle(Canvas c, float cx, float cy, float r, int color, float sw) {
        c.drawCircle(cx, cy, r * 0.84f, P_FILL);
        int ckCol = (TrainerDesignTokens.colorLuma(color) > 125) ? 0xFF0A131E : 0xFFFFFFFF;
        P_STROKE.setColor(ckCol);
        P_STROKE.setStrokeWidth(Math.max(1.8f, sw * 0.95f));
        PATH.reset();
        PATH.moveTo(cx - r * 0.38f, cy + r * 0.02f);
        PATH.lineTo(cx - r * 0.10f, cy + r * 0.32f);
        PATH.lineTo(cx + r * 0.42f, cy - r * 0.28f);
        c.drawPath(PATH, P_STROKE);
        P_STROKE.setColor(color);
    }

    private static void drawInfoCircle(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(Math.max(1.4f, sw * 0.78f));
        c.drawCircle(cx, cy, r * 0.82f, P_STROKE);
        c.drawCircle(cx, cy - r * 0.34f, Math.max(1.2f, r * 0.12f), P_FILL);
        c.drawLine(cx, cy - r * 0.08f, cx, cy + r * 0.44f, P_STROKE);
    }

    private static void drawShield(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        PATH.reset();
        PATH.moveTo(cx, cy - r * 0.86f);
        PATH.lineTo(cx + r * 0.72f, cy - r * 0.52f);
        PATH.lineTo(cx + r * 0.66f, cy + r * 0.14f);
        PATH.quadTo(cx + r * 0.48f, cy + r * 0.68f, cx, cy + r * 0.90f);
        PATH.quadTo(cx - r * 0.48f, cy + r * 0.68f, cx - r * 0.66f, cy + r * 0.14f);
        PATH.lineTo(cx - r * 0.72f, cy - r * 0.52f);
        PATH.close();
        c.drawPath(PATH, P_STROKE);
    }

    private static void drawSliders(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(Math.max(1.6f, sw * 0.85f));
        float y1 = cy - r * 0.42f, y2 = cy + r * 0.42f;
        c.drawLine(cx - r * 0.78f, y1, cx + r * 0.78f, y1, P_STROKE);
        c.drawLine(cx - r * 0.78f, y2, cx + r * 0.78f, y2, P_STROKE);
        c.drawCircle(cx + r * 0.24f, y1, r * 0.22f, P_FILL);
        c.drawCircle(cx - r * 0.24f, y2, r * 0.22f, P_FILL);
    }

    private static void drawPalette(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        c.drawCircle(cx, cy, r * 0.76f, P_STROKE);
        c.drawCircle(cx - r * 0.30f, cy - r * 0.20f, r * 0.13f, P_FILL);
        c.drawCircle(cx + r * 0.12f, cy - r * 0.32f, r * 0.13f, P_FILL);
        c.drawCircle(cx + r * 0.34f, cy + r * 0.08f, r * 0.13f, P_FILL);
    }

    private static void drawDoor(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        PATH.reset();
        PATH.moveTo(cx - r * 0.60f, cy + r * 0.64f);
        PATH.lineTo(cx - r * 0.60f, cy - r * 0.12f);
        PATH.lineTo(cx - r * 0.16f, cy - r * 0.68f);
        PATH.lineTo(cx + r * 0.64f, cy - r * 0.68f);
        PATH.lineTo(cx + r * 0.64f, cy + r * 0.64f);
        PATH.close();
        c.drawPath(PATH, P_STROKE);
        c.drawLine(cx + r * 0.12f, cy + r * 0.06f, cx + r * 0.42f, cy + r * 0.06f, P_STROKE);
    }

    private static void drawGamepad(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        RF.set(cx - r * 0.86f, cy - r * 0.46f, cx + r * 0.86f, cy + r * 0.46f);
        c.drawRoundRect(RF, r * 0.40f, r * 0.40f, P_STROKE);
        c.drawLine(cx - r * 0.52f, cy, cx - r * 0.24f, cy, P_STROKE);
        c.drawLine(cx - r * 0.38f, cy - r * 0.14f, cx - r * 0.38f, cy + r * 0.14f, P_STROKE);
        c.drawCircle(cx + r * 0.30f, cy - r * 0.10f, r * 0.10f, P_FILL);
        c.drawCircle(cx + r * 0.48f, cy + r * 0.10f, r * 0.10f, P_FILL);
    }

    private static void drawLock(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(sw);
        RF.set(cx - r * 0.38f, cy - r * 0.82f, cx + r * 0.38f, cy - r * 0.06f);
        c.drawArc(RF, 180f, 180f, false, P_STROKE);
        RF.set(cx - r * 0.58f, cy - r * 0.16f, cx + r * 0.58f, cy + r * 0.78f);
        c.drawRoundRect(RF, r * 0.16f, r * 0.16f, P_STROKE);
    }

    private static void drawPower(Canvas c, float cx, float cy, float r, float sw) {
        P_STROKE.setStrokeWidth(Math.max(1.8f, sw * 1.05f));
        float ar = r * 0.72f;
        RF.set(cx - ar, cy - ar + r * 0.08f, cx + ar, cy + ar + r * 0.08f);
        c.drawArc(RF, -52f, 284f, false, P_STROKE);
        c.drawLine(cx, cy - r * 0.86f, cx, cy - r * 0.14f, P_STROKE);
    }

    private static void drawMenuGrid(Canvas c, float cx, float cy, float r, float dp) {
        float gap = r * 0.16f;
        float b = r * 0.52f;
        float rad = Math.max(1.5f, dp * 1.6f);
        RF.set(cx - gap - b, cy - gap - b, cx - gap, cy - gap);
        c.drawRoundRect(RF, rad, rad, P_FILL);
        RF.set(cx + gap, cy - gap - b, cx + gap + b, cy - gap);
        c.drawRoundRect(RF, rad, rad, P_FILL);
        RF.set(cx - gap - b, cy + gap, cx - gap, cy + gap + b);
        c.drawRoundRect(RF, rad, rad, P_FILL);
        RF.set(cx + gap, cy + gap, cx + gap + b, cy + gap + b);
        c.drawRoundRect(RF, rad, rad, P_FILL);
    }

    /**
     * Resolves semantically accurate vector icon for ANY real D4 Trainer menu item.
     */
    public static int resolveIconForItem(e.d item, String submenuId) {
        if (item == null) return ICON_MENU_GRID;
        String id = item.a != null ? item.a : "";
        String sub = item.e != null ? item.e : "";

        // Root Main Menu categories
        if ("main_player".equals(id) || "main_players".equals(id)) return ICON_USER;
        if ("main_vehicle".equals(id))  return ICON_CAR;
        if ("main_teleport".equals(id)) return ICON_PIN;
        if ("main_weapon".equals(id))   return ICON_CROSSHAIR;
        if ("main_weather".equals(id))  return ICON_CLOUDSUN;
        if ("main_time".equals(id))     return ICON_CLOCK;
        if ("main_spooner".equals(id))  return ICON_CUBE;
        if ("main_misc".equals(id))     return ICON_WRENCH;
        if ("ext_main_world".equals(id)) return ICON_GLOBE;
        if ("main_settings".equals(id)) return ICON_GEAR;
        if ("ext_main_exit_game".equals(id)) return ICON_POWER;

        // Token-based matching (split on '_') so that substrings never mis-match:
        // e.g. "pl_MODEL" must NOT match "del", "PRESET" must NOT match "reset", "noshake" must NOT match "nos".
        // Runs once per item inside ensureLayout() (cached in sIconId) so allocation here is irrelevant for per-frame cost.
        final String[] tk = id.split("_");

        // Add-ons / Mods / DLC
        if (id.contains("addon") || sub.contains("addon") || id.contains("mods")) return ICON_PUZZLE;
        // Model changer / ped model / skin
        if (hasTok(tk, "model") || hasTok(tk, "ped") || hasTok(tk, "skin")) return ICON_USER;
        // Nitrous / Boost / Speed
        if (hasTok(tk, "nos") || id.contains("nitro") || id.contains("boost")) {
            return (item.f == 4 || item.f == 6) ? ICON_GAUGE : ICON_BOLT;
        }
        if (id.contains("speed") || id.contains("torque") || id.contains("mult")) return ICON_GAUGE;
        // Delete / Clear / Remove / Reset
        if (hasTokPrefix(tk, "del") || hasTokPrefix(tk, "delete") || hasTokPrefix(tk, "clear")
                || hasTok(tk, "rem") || hasTokPrefix(tk, "remove") || hasTok(tk, "reset")
                || id.contains("disable_all")) {
            return ICON_TRASH;
        }
        // Doors / Customs / Colors / Themes
        if (id.contains("door") || sub.equals("veh_doors")) return ICON_DOOR;
        if (id.contains("col_") || id.contains("theme") || id.contains("neon") || id.contains("rainbow") || id.contains("custom")) {
            return ICON_PALETTE;
        }
        // Gamepad
        if (id.contains("gp_") || id.contains("gamepad") || id.contains("classic_nav")) return ICON_GAMEPAD;
        // Shield / God / Armor / Invincible
        if (id.contains("god") || id.contains("armor") || id.contains("proof") || id.contains("seatbelt") || id.contains("invinc")) {
            return ICON_SHIELD;
        }
        // Teleport
        if (id.startsWith("tp_") || id.startsWith("ext_tp") || id.contains("tp_closest")) {
            return id.contains("veh") ? ICON_CAR_PLUS : ICON_PIN;
        }
        // Vehicle spawner / vehicles
        if (id.startsWith("veh_") || sub.startsWith("veh_")) {
            if (id.contains("spawn")) return ICON_CAR;
            if (item.f == 4 || item.f == 6) return ICON_GAUGE;
            return ICON_CAR;
        }
        // Weapons
        if (id.startsWith("wpn_") || id.startsWith("ext_wpn")) return ICON_CROSSHAIR;
        // Weather / Time
        if (id.startsWith("wth_") || id.startsWith("ext_wth")) return ICON_CLOUDSUN;
        if (id.startsWith("time_") || id.startsWith("ext_t_")) return ICON_CLOCK;
        // Spooner
        if (id.startsWith("spn_") || id.startsWith("ext_spn")) return ICON_CUBE;
        // Player
        if (id.startsWith("pl_") || id.startsWith("ext_pl")) return ICON_USER;
        // Settings / Sliders
        if (id.startsWith("set_") || (submenuId != null && submenuId.startsWith("settings"))) {
            return (item.f == 4 || item.f == 6) ? ICON_SLIDER : ICON_GEAR;
        }
        if (item.f == 4 || item.f == 6) return ICON_SLIDER;
        if (item.f == 10) return ICON_INFO_CIRCLE;
        return ICON_WRENCH;
    }

    private static boolean hasTok(String[] tk, String t) {
        for (int i = 0; i < tk.length; i++) if (tk[i].equals(t)) return true;
        return false;
    }

    private static boolean hasTokPrefix(String[] tk, String p) {
        for (int i = 0; i < tk.length; i++) if (tk[i].startsWith(p)) return true;
        return false;
    }

    /**
     * Classifies a vehicle category or model code into one of 12 crisp vector silhouettes.
     */
    public static int classifyVehicle(String catName, String modelCode) {
        String c = (catName != null) ? catName.toLowerCase(Locale.ROOT) : "";
        String m = (modelCode != null) ? modelCode.toLowerCase(Locale.ROOT) : "";
        if (c.contains("super") || c.contains("open wheel")) return VEH_SUPER;
        if (c.contains("sport")) return VEH_SPORTS;
        if (c.contains("muscle")) return VEH_MUSCLE;
        if (c.contains("moto") || c.contains("cycle") || c.contains("bike")) return VEH_MOTO;
        if (c.contains("off-road") || c.contains("offroad")) return VEH_OFFROAD;
        if (c.contains("heli")) return VEH_HELI;
        if (c.contains("plane") || c.contains("jet")) return VEH_PLANE;
        if (c.contains("boat")) return VEH_BOAT;
        if (c.contains("emerg") || c.contains("police")) return VEH_EMERGENCY;
        if (c.contains("suv") || c.contains("van")) return VEH_SUV;
        if (c.contains("comm") || c.contains("indust") || c.contains("mil") || c.contains("serv") || c.contains("util") || c.contains("train")) {
            return VEH_TRUCK;
        }
        if (m.contains("bati") || m.contains("akuma") || m.contains("hakuchou") || m.contains("sanchez") || m.contains("faggio")) return VEH_MOTO;
        if (m.contains("buzzard") || m.contains("savage") || m.contains("maverick") || m.contains("frogger")) return VEH_HELI;
        if (m.contains("hydra") || m.contains("lazer") || m.contains("luxor") || m.contains("titan")) return VEH_PLANE;
        if (m.contains("police") || m.contains("fbi") || m.contains("sheriff") || m.contains("ambulance")) return VEH_EMERGENCY;
        return VEH_SEDAN;
    }

    /**
     * Draws a crisp side-profile vector vehicle silhouette inside a vehicle card thumbnail box.
     * Zero heap allocations per frame.
     */
    public static void drawVehicleSilhouette(
            Canvas c, int vehClass, float cx, float cy, float w, float h,
            int accentColor, int mutedColor, float dp) {
        if (c == null || w <= 4f || h <= 4f) return;
        float rx = w * 0.42f;
        float ry = h * 0.36f;
        float wheelR = Math.max(dp * 3.0f, ry * 0.42f);
        int bodyCol = TrainerDesignTokens.blendColor(accentColor, 0xFFE2ECF8, 0.46f);
        int glassCol = TrainerDesignTokens.withAlpha(0xFF0A1220, 0xCC);
        int wheelCol = TrainerDesignTokens.blendColor(mutedColor, 0xFF0B111C, 0.45f);
        int rimCol = TrainerDesignTokens.withAlpha(accentColor, 0xD8);

        P_FILL.setColor(bodyCol);
        P_STROKE.setColor(bodyCol);
        P_STROKE.setStrokeWidth(Math.max(1.6f, dp * 1.4f));

        switch (vehClass) {
            case VEH_SUPER: {
                // Sleek low wedge supercar + rear spoiler
                PATH.reset();
                PATH.moveTo(cx - rx, cy + ry * 0.35f);
                PATH.lineTo(cx - rx * 0.92f, cy - ry * 0.10f);
                PATH.lineTo(cx - rx * 0.36f, cy - ry * 0.62f);
                PATH.lineTo(cx + rx * 0.34f, cy - ry * 0.56f);
                PATH.lineTo(cx + rx * 0.88f, cy - ry * 0.18f);
                PATH.lineTo(cx + rx, cy + ry * 0.35f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                // Rear wing
                c.drawLine(cx - rx * 0.86f, cy - ry * 0.14f, cx - rx * 0.98f, cy - ry * 0.50f, P_STROKE);
                c.drawLine(cx - rx * 1.04f, cy - ry * 0.50f, cx - rx * 0.72f, cy - ry * 0.46f, P_STROKE);
                // Canopy window
                P_FILL.setColor(glassCol);
                PATH.reset();
                PATH.moveTo(cx - rx * 0.28f, cy - ry * 0.46f);
                PATH.lineTo(cx + rx * 0.26f, cy - ry * 0.42f);
                PATH.lineTo(cx + rx * 0.46f, cy - ry * 0.10f);
                PATH.lineTo(cx - rx * 0.38f, cy - ry * 0.10f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                drawWheels(c, cx - rx * 0.54f, cx + rx * 0.56f, cy + ry * 0.38f, wheelR, wheelCol, rimCol);
                break;
            }
            case VEH_SPORTS:
            case VEH_MUSCLE: {
                float hoodH = (vehClass == VEH_MUSCLE) ? -ry * 0.24f : -ry * 0.14f;
                PATH.reset();
                PATH.moveTo(cx - rx * 0.96f, cy + ry * 0.35f);
                PATH.lineTo(cx - rx * 0.92f, cy - ry * 0.16f);
                PATH.lineTo(cx - rx * 0.44f, cy - ry * 0.68f);
                PATH.lineTo(cx + rx * 0.22f, cy - ry * 0.66f);
                PATH.lineTo(cx + rx * 0.52f, cy + hoodH);
                PATH.lineTo(cx + rx * 0.96f, cy + hoodH + ry * 0.12f);
                PATH.lineTo(cx + rx * 0.98f, cy + ry * 0.35f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                P_FILL.setColor(glassCol);
                PATH.reset();
                PATH.moveTo(cx - rx * 0.38f, cy - ry * 0.52f);
                PATH.lineTo(cx + rx * 0.18f, cy - ry * 0.50f);
                PATH.lineTo(cx + rx * 0.40f, cy - ry * 0.12f);
                PATH.lineTo(cx - rx * 0.52f, cy - ry * 0.12f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                drawWheels(c, cx - rx * 0.54f, cx + rx * 0.56f, cy + ry * 0.38f, wheelR, wheelCol, rimCol);
                break;
            }
            case VEH_SUV:
            case VEH_OFFROAD: {
                float lift = (vehClass == VEH_OFFROAD) ? -ry * 0.10f : 0f;
                PATH.reset();
                PATH.moveTo(cx - rx * 0.90f, cy + ry * 0.32f + lift);
                PATH.lineTo(cx - rx * 0.86f, cy - ry * 0.72f + lift);
                PATH.lineTo(cx + rx * 0.24f, cy - ry * 0.72f + lift);
                PATH.lineTo(cx + rx * 0.48f, cy - ry * 0.22f + lift);
                PATH.lineTo(cx + rx * 0.94f, cy - ry * 0.14f + lift);
                PATH.lineTo(cx + rx * 0.94f, cy + ry * 0.32f + lift);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                P_FILL.setColor(glassCol);
                RF.set(cx - rx * 0.72f, cy - ry * 0.56f + lift, cx + rx * 0.34f, cy - ry * 0.14f + lift);
                c.drawRoundRect(RF, dp * 1.5f, dp * 1.5f, P_FILL);
                float wr = (vehClass == VEH_OFFROAD) ? wheelR * 1.18f : wheelR * 1.04f;
                drawWheels(c, cx - rx * 0.52f, cx + rx * 0.54f, cy + ry * 0.36f, wr, wheelCol, rimCol);
                break;
            }
            case VEH_MOTO: {
                drawWheels(c, cx - rx * 0.58f, cx + rx * 0.58f, cy + ry * 0.34f, wheelR * 1.06f, wheelCol, rimCol);
                P_STROKE.setColor(bodyCol);
                P_STROKE.setStrokeWidth(Math.max(2.2f, dp * 2.1f));
                // Frame & tank & forks
                PATH.reset();
                PATH.moveTo(cx - rx * 0.58f, cy + ry * 0.34f);
                PATH.lineTo(cx - rx * 0.12f, cy - ry * 0.14f);
                PATH.lineTo(cx + rx * 0.32f, cy - ry * 0.36f);
                PATH.lineTo(cx + rx * 0.58f, cy + ry * 0.34f);
                c.drawPath(PATH, P_STROKE);
                // Seat & fairing
                c.drawLine(cx - rx * 0.66f, cy - ry * 0.12f, cx + rx * 0.22f, cy - ry * 0.26f, P_STROKE);
                c.drawLine(cx + rx * 0.24f, cy - ry * 0.56f, cx + rx * 0.42f, cy - ry * 0.44f, P_STROKE);
                break;
            }
            case VEH_HELI: {
                // Top rotor
                P_STROKE.setColor(accentColor);
                c.drawLine(cx - rx * 0.92f, cy - ry * 0.72f, cx + rx * 0.72f, cy - ry * 0.72f, P_STROKE);
                c.drawLine(cx - rx * 0.10f, cy - ry * 0.72f, cx - rx * 0.10f, cy - ry * 0.42f, P_STROKE);
                // Fuselage + tail boom
                P_FILL.setColor(bodyCol);
                RF.set(cx - rx * 0.38f, cy - ry * 0.44f, cx + rx * 0.68f, cy + ry * 0.30f);
                c.drawRoundRect(RF, ry * 0.42f, ry * 0.42f, P_FILL);
                PATH.reset();
                PATH.moveTo(cx - rx * 0.30f, cy - ry * 0.18f);
                PATH.lineTo(cx - rx * 0.94f, cy - ry * 0.26f);
                PATH.lineTo(cx - rx * 0.98f, cy - ry * 0.56f);
                PATH.lineTo(cx - rx * 0.80f, cy - ry * 0.04f);
                PATH.lineTo(cx - rx * 0.30f, cy + ry * 0.06f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                // Cockpit glass
                P_FILL.setColor(glassCol);
                RF.set(cx + rx * 0.08f, cy - ry * 0.32f, cx + rx * 0.56f, cy + ry * 0.04f);
                c.drawRoundRect(RF, ry * 0.22f, ry * 0.22f, P_FILL);
                // Skids
                P_STROKE.setColor(mutedColor);
                c.drawLine(cx - rx * 0.28f, cy + ry * 0.54f, cx + rx * 0.64f, cy + ry * 0.54f, P_STROKE);
                c.drawLine(cx - rx * 0.08f, cy + ry * 0.30f, cx - rx * 0.08f, cy + ry * 0.54f, P_STROKE);
                c.drawLine(cx + rx * 0.34f, cy + ry * 0.30f, cx + rx * 0.34f, cy + ry * 0.54f, P_STROKE);
                break;
            }
            case VEH_PLANE: {
                PATH.reset();
                PATH.moveTo(cx - rx * 0.96f, cy + ry * 0.04f);
                PATH.lineTo(cx - rx * 0.80f, cy - ry * 0.66f);
                PATH.lineTo(cx - rx * 0.44f, cy - ry * 0.16f);
                PATH.lineTo(cx + rx * 0.72f, cy - ry * 0.14f);
                PATH.lineTo(cx + rx * 1.00f, cy + ry * 0.08f);
                PATH.lineTo(cx + rx * 0.72f, cy + ry * 0.24f);
                PATH.lineTo(cx - rx * 0.72f, cy + ry * 0.24f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                // Swept wing
                P_FILL.setColor(accentColor);
                PATH.reset();
                PATH.moveTo(cx - rx * 0.16f, cy + ry * 0.06f);
                PATH.lineTo(cx + rx * 0.36f, cy + ry * 0.06f);
                PATH.lineTo(cx - rx * 0.08f, cy + ry * 0.66f);
                PATH.lineTo(cx - rx * 0.34f, cy + ry * 0.66f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                break;
            }
            case VEH_BOAT: {
                PATH.reset();
                PATH.moveTo(cx - rx * 0.92f, cy + ry * 0.06f);
                PATH.lineTo(cx + rx * 0.96f, cy - ry * 0.04f);
                PATH.lineTo(cx + rx * 0.62f, cy + ry * 0.46f);
                PATH.lineTo(cx - rx * 0.80f, cy + ry * 0.46f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                // Cabin windshield
                PATH.reset();
                PATH.moveTo(cx - rx * 0.32f, cy + ry * 0.02f);
                PATH.lineTo(cx + rx * 0.08f, cy - ry * 0.44f);
                PATH.lineTo(cx + rx * 0.42f, cy + ry * 0.00f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                P_STROKE.setColor(accentColor);
                c.drawLine(cx - rx * 0.92f, cy + ry * 0.66f, cx + rx * 0.84f, cy + ry * 0.66f, P_STROKE);
                break;
            }
            case VEH_EMERGENCY: {
                drawSedanBody(c, cx, cy, rx, ry, bodyCol, glassCol, wheelR, wheelCol, rimCol, dp);
                // Lightbar on roof
                P_FILL.setColor(accentColor);
                RF.set(cx - rx * 0.18f, cy - ry * 0.86f, cx + rx * 0.16f, cy - ry * 0.62f);
                c.drawRoundRect(RF, dp * 1.4f, dp * 1.4f, P_FILL);
                break;
            }
            case VEH_TRUCK: {
                // Trailer/cargo box + front cab
                RF.set(cx - rx * 0.96f, cy - ry * 0.72f, cx + rx * 0.24f, cy + ry * 0.30f);
                c.drawRoundRect(RF, dp * 2f, dp * 2f, P_FILL);
                PATH.reset();
                PATH.moveTo(cx + rx * 0.30f, cy + ry * 0.30f);
                PATH.lineTo(cx + rx * 0.30f, cy - ry * 0.56f);
                PATH.lineTo(cx + rx * 0.74f, cy - ry * 0.52f);
                PATH.lineTo(cx + rx * 0.96f, cy - ry * 0.08f);
                PATH.lineTo(cx + rx * 0.96f, cy + ry * 0.30f);
                PATH.close();
                c.drawPath(PATH, P_FILL);
                P_FILL.setColor(glassCol);
                RF.set(cx + rx * 0.44f, cy - ry * 0.42f, cx + rx * 0.82f, cy - ry * 0.10f);
                c.drawRoundRect(RF, dp * 1.2f, dp * 1.2f, P_FILL);
                drawWheels(c, cx - rx * 0.60f, cx + rx * 0.62f, cy + ry * 0.36f, wheelR * 1.04f, wheelCol, rimCol);
                break;
            }
            case VEH_SEDAN:
            default:
                drawSedanBody(c, cx, cy, rx, ry, bodyCol, glassCol, wheelR, wheelCol, rimCol, dp);
                break;
        }
    }

    private static void drawSedanBody(Canvas c, float cx, float cy, float rx, float ry,
                                      int bodyCol, int glassCol, float wheelR, int wheelCol, int rimCol, float dp) {
        P_FILL.setColor(bodyCol);
        PATH.reset();
        PATH.moveTo(cx - rx * 0.96f, cy + ry * 0.34f);
        PATH.lineTo(cx - rx * 0.90f, cy - ry * 0.10f);
        PATH.lineTo(cx - rx * 0.48f, cy - ry * 0.66f);
        PATH.lineTo(cx + rx * 0.28f, cy - ry * 0.66f);
        PATH.lineTo(cx + rx * 0.56f, cy - ry * 0.14f);
        PATH.lineTo(cx + rx * 0.96f, cy - ry * 0.06f);
        PATH.lineTo(cx + rx * 0.96f, cy + ry * 0.34f);
        PATH.close();
        c.drawPath(PATH, P_FILL);

        P_FILL.setColor(glassCol);
        PATH.reset();
        PATH.moveTo(cx - rx * 0.40f, cy - ry * 0.52f);
        PATH.lineTo(cx + rx * 0.22f, cy - ry * 0.52f);
        PATH.lineTo(cx + rx * 0.44f, cy - ry * 0.14f);
        PATH.lineTo(cx - rx * 0.56f, cy - ry * 0.14f);
        PATH.close();
        c.drawPath(PATH, P_FILL);

        drawWheels(c, cx - rx * 0.54f, cx + rx * 0.56f, cy + ry * 0.38f, wheelR, wheelCol, rimCol);
    }

    private static void drawWheels(Canvas c, float x1, float x2, float y, float r, int tireCol, int rimCol) {
        P_FILL.setColor(tireCol);
        c.drawCircle(x1, y, r, P_FILL);
        c.drawCircle(x2, y, r, P_FILL);
        P_FILL.setColor(rimCol);
        c.drawCircle(x1, y, r * 0.46f, P_FILL);
        c.drawCircle(x2, y, r * 0.46f, P_FILL);
    }
}
