package com.d4trainer.plus;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Outline;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.graphics.drawable.StateListDrawable;
import android.net.Uri;
import android.os.Build;
import android.text.TextPaint;
import android.text.TextUtils;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewOutlineProvider;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ScrollView;
import android.widget.TextView;
import android.widget.Toast;

/**
 * Shared minimalist Obsidian Frosted-Glass design system for the entire D4 Launcher
 * (Landing, Settings, Mods, Save Manager, Custom Ratio, Dialogs, Friends) & Trainer overlays.
 * Optimized for 60/120 FPS with zero per-frame allocations in paint/draw paths.
 */
public final class LauncherUiTheme {
    // Refined obsidian frosted-glass palette
    public static final int BG_OBSIDIAN     = 0xFF07090F;
    public static final int BG_SCRIM        = 0xB806080C;
    public static final int CARD_BG         = 0xEE10141D;
    public static final int CARD_SURFACE    = 0xE6161C27;
    public static final int CARD_SURFACE_HI = 0xF0202A3A;
    public static final int PILL_BG         = 0xB8121722;
    public static final int PILL_BG_ACTIVE  = 0xE61C2E48;
    public static final int PILL_BG_PRESSED = 0xE625354D;
    public static final int STROKE_SUBTLE   = 0x28FFFFFF;
    public static final int STROKE_HAIRLINE = 0x1AFFFFFF;
    public static final int STROKE_ACTIVE   = 0xCC5AA8FF;
    public static final int STROKE_DANGER   = 0xCCFF6B6B;
    public static final int ACCENT          = 0xFF5AA8FF;
    public static final int ACCENT_SOFT     = 0xFF82C4FF;
    public static final int ACCENT_GREEN    = 0xFF3FD68C;
    public static final int ACCENT_AMBER    = 0xFFFFBE55;
    public static final int ACCENT_RED      = 0xFFFF6B6B;
    public static final int TEXT_PRIMARY    = 0xFFF5F7FA;
    public static final int TEXT_SECONDARY  = 0xFFA2ACBD;
    public static final int TEXT_MUTED      = 0xFF727F96;
    public static final int DIVIDER         = 0x1AFFFFFF;

    // Row transition targets (matched in GtaFrontend$Row.refresh)
    public static final int ROW_BG_IDLE     = 0x8A131823;
    public static final int ROW_BG_SELECTED = 0xEB1C2D46;

    private static Typeface sRegularFont;
    private static Typeface sMediumFont;

    private LauncherUiTheme() {}

    public static Typeface uiFont(boolean medium) {
        if (medium) {
            if (sMediumFont == null) {
                sMediumFont = Typeface.create("sans-serif-medium", Typeface.NORMAL);
            }
            return sMediumFont;
        }
        if (sRegularFont == null) {
            sRegularFont = Typeface.create("sans-serif", Typeface.NORMAL);
        }
        return sRegularFont;
    }

    public static int dp(Context ctx, float dp) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : 2.5f;
        return Math.max(1, Math.round(dp * d));
    }

    public static float dpF(Context ctx, float dp) {
        float d = ctx != null ? ctx.getResources().getDisplayMetrics().density : 2.5f;
        return dp * d;
    }

    public static GradientDrawable cardDrawable(Context ctx, int fillColor, int strokeColor, float radiusDp) {
        GradientDrawable gd = new GradientDrawable();
        gd.setColor(fillColor);
        gd.setCornerRadius(dpF(ctx, radiusDp));
        if ((strokeColor >>> 24) > 0) {
            gd.setStroke(Math.max(1, dp(ctx, 1f)), strokeColor);
        }
        return gd;
    }

    public static StateListDrawable pillDrawable(Context ctx, int normalFill, int pressedFill, int strokeColor, float radiusDp) {
        GradientDrawable normal = cardDrawable(ctx, normalFill, strokeColor, radiusDp);
        GradientDrawable pressed = cardDrawable(ctx, pressedFill, ACCENT, radiusDp);
        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[]{android.R.attr.state_pressed}, pressed);
        sld.addState(new int[]{}, normal);
        return sld;
    }

    public static TextView makePillButton(Context ctx, String text, boolean accent, View.OnClickListener onClick) {
        TextView tv = new TextView(ctx);
        tv.setText(text);
        tv.setTextSize(13.5f);
        tv.setTypeface(uiFont(true));
        tv.setTextColor(accent ? 0xFF080C12 : TEXT_PRIMARY);
        tv.setGravity(Gravity.CENTER);
        tv.setSingleLine(true);
        int ph = dp(ctx, 16f);
        int pv = dp(ctx, 11f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setMinimumHeight(dp(ctx, 44f));
        if (accent) {
            tv.setBackground(pillDrawable(ctx, ACCENT, 0xFF7EC0FF, 0x00000000, 22f));
        } else {
            tv.setBackground(pillDrawable(ctx, CARD_SURFACE, PILL_BG_PRESSED, STROKE_SUBTLE, 22f));
        }
        tv.setClickable(true);
        if (onClick != null) tv.setOnClickListener(onClick);
        return tv;
    }

    public static View makeDivider(Context ctx) {
        View v = new View(ctx);
        v.setBackgroundColor(DIVIDER);
        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.MATCH_PARENT, Math.max(1, dp(ctx, 1f)));
        v.setLayoutParams(lp);
        return v;
    }

    // -------------------------------------------------------------------------
    // Landing Screen Overhaul
    // -------------------------------------------------------------------------

    public static void styleLandingRoot(View root) {
        if (root == null) return;
        root.setBackgroundColor(BG_OBSIDIAN);
    }

    private static float effectiveWideDp(Context ctx) {
        if (ctx == null) return 800f;
        android.util.DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
        float dens = Math.max(1f, dm.density);
        float wideDp = Math.max(dm.widthPixels, dm.heightPixels) / dens;
        float fontScale = Math.max(1f, dm.scaledDensity / dens);
        return wideDp / fontScale;
    }

    public static void styleBumper(TextView tv) {
        if (tv == null) return;
        Context ctx = tv.getContext();
        float effWide = effectiveWideDp(ctx);
        tv.setTypeface(uiFont(true));
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, effWide < 800f ? 9.5f : 10f);
        tv.setTextColor(0xFF94A1B8);
        tv.setLetterSpacing(effWide < 700f ? 0.03f : 0.06f);
        tv.setSingleLine(true);
        tv.setIncludeFontPadding(false);
        int ph = dp(ctx, effWide < 700f ? 6f : (effWide < 800f ? 7f : 8f));
        int pv = dp(ctx, effWide < 800f ? 3f : 3.5f);
        tv.setPadding(ph, pv, ph, pv);
        tv.setBackground(cardDrawable(ctx, 0x8A121722, 0x22FFFFFF, 10f));
    }

    public static void paintLandingTab(TextView tab, boolean active) {
        if (tab == null) return;
        Context ctx = tab.getContext();
        float effWide = effectiveWideDp(ctx);
        tab.setTypeface(uiFont(true));
        tab.setTextSize(TypedValue.COMPLEX_UNIT_SP, effWide < 700f ? 10.5f : (effWide < 800f ? 11.5f : 12.5f));
        tab.setLetterSpacing(effWide < 700f ? 0.04f : (effWide < 800f ? 0.06f : 0.09f));
        tab.setAllCaps(true);
        tab.setTextScaleX(1.0f);
        tab.setSingleLine(true);
        tab.setIncludeFontPadding(false);
        float padDp = effWide < 700f ? 8f : (effWide < 800f ? 10f : 14f);
        int ph = dp(ctx, padDp);
        tab.setPadding(ph, 0, ph, 0);

        Drawable bg = tab.getBackground();
        GradientDrawable gd;
        if (bg instanceof GradientDrawable) {
            gd = (GradientDrawable) bg;
        } else {
            gd = new GradientDrawable();
            gd.setCornerRadius(dpF(ctx, 18f));
            tab.setBackground(gd);
        }
        if (active) {
            tab.setTextColor(0xFF090D14);
            gd.setColor(0xF5F2F6FC);
            gd.setStroke(0, 0);
            tab.setElevation(dpF(ctx, 2f));
        } else {
            tab.setTextColor(0xFFB4C0D4);
            gd.setColor(0x4A121824);
            gd.setStroke(Math.max(1, dp(ctx, 1f)), 0x1EFFFFFF);
            tab.setElevation(0f);
        }
    }

    public static void styleAccountChip(View chip, TextView name, TextView detail) {
        if (chip == null) return;
        Context ctx = chip.getContext();
        chip.setBackground(pillDrawable(ctx, 0x99101520, 0xCC1A2436, 0x24FFFFFF, 22f));
        chip.setPadding(dp(ctx, 14f), dp(ctx, 5f), dp(ctx, 6f), dp(ctx, 5f));
        if (name != null) {
            name.setTypeface(uiFont(true));
            name.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
            name.setTextColor(TEXT_PRIMARY);
            name.setTextScaleX(1.0f);
            name.setSingleLine(true);
            name.setIncludeFontPadding(false);
        }
        if (detail != null) {
            detail.setTypeface(uiFont(false));
            detail.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
            detail.setTextColor(0xFF8C99B0);
            detail.setSingleLine(true);
            detail.setIncludeFontPadding(false);
            detail.setEllipsize(TextUtils.TruncateAt.END);
        }
    }

    /**
     * Responsively adapts landingPage horizontal padding and topBar spacing/height so all 3 tabs
     * (ONLINE | STORY | SANDBOX), L1/R1 bumpers, the expanded Join Channel chip, and the SIGN IN
     * card fit cleanly on 640-1200dp+ landscape screens without horizontal overflow or clipping.
     */
    public static void tuneTopBarLayout(View landingPage, ViewGroup topBar) {
        if (topBar == null) return;
        Context ctx = topBar.getContext();
        if (ctx == null) return;
        android.util.DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
        float dens = Math.max(1f, dm.density);
        float shortDp = Math.min(dm.widthPixels, dm.heightPixels) / dens;
        boolean compact = shortDp < 600f;
        float effWide = effectiveWideDp(ctx);

        if (landingPage != null && compact && effWide < 840f) {
            int hPad = dp(ctx, effWide < 700f ? 14f : (effWide < 780f ? 18f : 22f));
            landingPage.setPadding(hPad, landingPage.getPaddingTop(), hPad, landingPage.getPaddingBottom());
        }

        topBar.setMinimumHeight(dp(ctx, compact ? 44f : 52f));
        ViewGroup.LayoutParams barLp = topBar.getLayoutParams();
        if (barLp != null) {
            barLp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
            topBar.setLayoutParams(barLp);
        }

        // Children 0..4 are: L1, onlineTab, storyTab, sandboxTab, R1
        int childCount = topBar.getChildCount();
        int outerGap = dp(ctx, effWide < 700f ? 5f : (effWide < 800f ? 7f : 9f));
        int tabGap = dp(ctx, effWide < 700f ? 4f : 6f);
        int tabH = dp(ctx, effWide < 700f ? 32f : 34f);
        for (int i = 1; i <= 4 && i < childCount; i++) {
            View child = topBar.getChildAt(i);
            if (child == null) continue;
            if (i <= 3 && child instanceof TextView) {
                TextView tv = (TextView) child;
                tv.setSingleLine(true);
                tv.setIncludeFontPadding(false);
            }
            ViewGroup.LayoutParams clp = child.getLayoutParams();
            if (clp instanceof LinearLayout.LayoutParams) {
                LinearLayout.LayoutParams lp = (LinearLayout.LayoutParams) clp;
                if (i == 1 || i == 4) {
                    lp.leftMargin = outerGap;
                } else {
                    lp.leftMargin = tabGap;
                }
                if (i <= 3) {
                    lp.height = tabH;
                }
                child.setLayoutParams(lp);
            }
        }
    }

    public static void styleHeroCard(
            final View card,
            final View coverView,
            View heroBox,
            TextView heroHeading,
            TextView heroBody) {
        if (card == null) return;
        final Context ctx = card.getContext();
        final float cardRadius = dpF(ctx, 18f);
        android.util.DisplayMetrics dm = ctx.getResources().getDisplayMetrics();
        float minSideDp = Math.min(dm.widthPixels, dm.heightPixels) / Math.max(1f, dm.density);
        boolean tightHeight = minSideDp < 420f;

        card.setBackgroundColor(0xFF0C1018);
        card.setOutlineProvider(new ViewOutlineProvider() {
            @Override
            public void getOutline(View view, Outline outline) {
                outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), cardRadius);
            }
        });
        card.setClipToOutline(true);
        card.setElevation(dpF(ctx, 8f));
        if (Build.VERSION.SDK_INT >= 23) {
            GradientDrawable rim = new GradientDrawable();
            rim.setColor(0x00000000);
            rim.setCornerRadius(cardRadius);
            rim.setStroke(Math.max(1, dp(ctx, 1f)), 0x26FFFFFF);
            card.setForeground(rim);
        }

        // Auto-upgrade the hero scrim view (child index 2 of landingCard FrameLayout)
        if (card instanceof ViewGroup && ((ViewGroup) card).getChildCount() > 2) {
            View maybeScrim = ((ViewGroup) card).getChildAt(2);
            if (maybeScrim != null && !(maybeScrim instanceof android.widget.ImageView)
                    && !(maybeScrim instanceof ViewGroup)) {
                GradientDrawable grad = new GradientDrawable(
                        GradientDrawable.Orientation.BOTTOM_TOP,
                        new int[]{0xEE07090F, 0x8A0A0E17, 0x1607090F});
                maybeScrim.setBackground(grad);
            }
        }

        if (coverView != null) {
            final float coverRadius = dpF(ctx, 11f);
            coverView.setOutlineProvider(new ViewOutlineProvider() {
                @Override
                public void getOutline(View view, Outline outline) {
                    outline.setRoundRect(0, 0, view.getWidth(), view.getHeight(), coverRadius);
                }
            });
            coverView.setClipToOutline(true);
            coverView.setElevation(dpF(ctx, 6f));
            // Keep cover art compact on short landscape displays so it never crowds Play / Grand Theft Auto V
            ViewGroup.LayoutParams clp = coverView.getLayoutParams();
            if (clp instanceof android.widget.FrameLayout.LayoutParams) {
                android.widget.FrameLayout.LayoutParams flp = (android.widget.FrameLayout.LayoutParams) clp;
                if (tightHeight) {
                    flp.width = dp(ctx, 82f);
                    flp.leftMargin = dp(ctx, 20f);
                    flp.topMargin = dp(ctx, 14f);
                } else {
                    flp.width = dp(ctx, 126f);
                    flp.leftMargin = dp(ctx, 22f);
                    flp.topMargin = dp(ctx, 18f);
                }
                coverView.setLayoutParams(flp);
            }
        }

        if (heroHeading != null) {
            heroHeading.setTypeface(uiFont(true));
            heroHeading.setAllCaps(false);
            heroHeading.setTextScaleX(1.0f);
            heroHeading.setLetterSpacing(0.0f);
            heroHeading.setIncludeFontPadding(true);
            heroHeading.setSingleLine(false);
            heroHeading.setMaxLines(2);
            heroHeading.setEllipsize(null);
            heroHeading.setTextSize(TypedValue.COMPLEX_UNIT_SP, tightHeight ? 21f : 26f);
            heroHeading.setTextColor(0xFFF8FAFE);
            heroHeading.setPadding(0, dp(ctx, 2f), dp(ctx, 12f), dp(ctx, 2f));
            heroHeading.setShadowLayer(dpF(ctx, 3f), 0f, dpF(ctx, 1f), 0x66000000);
            heroHeading.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }
        if (heroBody != null) {
            heroBody.setTypeface(uiFont(false));
            heroBody.setTextScaleX(1.0f);
            heroBody.setIncludeFontPadding(true);
            heroBody.setSingleLine(false);
            heroBody.setMaxLines(2);
            heroBody.setEllipsize(null);
            heroBody.setMaxWidth(Integer.MAX_VALUE);
            heroBody.setTextSize(TypedValue.COMPLEX_UNIT_SP, tightHeight ? 13f : 14.5f);
            heroBody.setTextColor(0xFFC2CEE0);
            heroBody.setLineSpacing(0f, 1.18f);
            heroBody.setPadding(0, dp(ctx, 2f), dp(ctx, 12f), dp(ctx, 4f));
            heroBody.setShadowLayer(dpF(ctx, 2.5f), 0f, dpF(ctx, 1f), 0x66000000);
            heroBody.setLayoutParams(new LinearLayout.LayoutParams(
                    ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT));
        }

        // Give heroBox full horizontal width and safe bottom/side clearance beyond cardRadius
        if (heroBox instanceof LinearLayout) {
            LinearLayout ll = (LinearLayout) heroBox;
            ll.setClipChildren(false);
            ll.setClipToPadding(false);
            ll.setPadding(0, 0, 0, dp(ctx, 2f));
            ViewGroup.LayoutParams hlp = ll.getLayoutParams();
            if (hlp instanceof android.widget.FrameLayout.LayoutParams) {
                android.widget.FrameLayout.LayoutParams flp = (android.widget.FrameLayout.LayoutParams) hlp;
                flp.width = ViewGroup.LayoutParams.MATCH_PARENT;
                flp.height = ViewGroup.LayoutParams.WRAP_CONTENT;
                flp.gravity = Gravity.BOTTOM | Gravity.START;
                flp.leftMargin = dp(ctx, 22f);
                flp.rightMargin = dp(ctx, 22f);
                flp.bottomMargin = dp(ctx, tightHeight ? 18f : 22f);
                ll.setLayoutParams(flp);
            }
            if (ll.getChildCount() > 0 && !"d4t_accent_bar".equals(ll.getChildAt(0).getTag())) {
                View bar = new View(ctx);
                bar.setTag("d4t_accent_bar");
                bar.setBackground(cardDrawable(ctx, ACCENT, 0, 2f));
                LinearLayout.LayoutParams blp = new LinearLayout.LayoutParams(dp(ctx, 26f), dp(ctx, 2.5f));
                blp.bottomMargin = dp(ctx, 6f);
                ll.addView(bar, 0, blp);
            }
        }

        // Minimalist Dual-Version Status Badge floating cleanly at top-right of the Hero Card
        // (zero topBar horizontal contention/clipping even on compact 720dp landscape phones!)
        addDataVersionBadgeToCard(card, ctx);
    }

    public static void styleLandingBottomLine(TextView tv) {
        if (tv == null) return;
        Context ctx = tv.getContext();
        tv.setTypeface(uiFont(false));
        tv.setIncludeFontPadding(true);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tv.setTextColor(0xFF96A3B8);
        tv.setPadding(0, dp(ctx, 2f), dp(ctx, 8f), dp(ctx, 2f));
    }

    // -------------------------------------------------------------------------
    // Settings Screen & Dual-Pane Frosted Glass Overhaul
    // -------------------------------------------------------------------------

    public static void styleSettingsBackdrop(View scrim) {
        if (scrim == null) return;
        GradientDrawable grad = new GradientDrawable(
                GradientDrawable.Orientation.TOP_BOTTOM,
                new int[]{0xD206080E, 0xBE090D16, 0xE206080E});
        scrim.setBackground(grad);
    }

    public static void styleSettingsHeaderBadge(TextView tab) {
        if (tab == null) return;
        Context ctx = tab.getContext();
        tab.setTypeface(uiFont(true));
        tab.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        tab.setTextColor(ACCENT_SOFT);
        tab.setAllCaps(true);
        tab.setLetterSpacing(0.16f);
        tab.setTextScaleX(1.0f);
        tab.setGravity(Gravity.CENTER);
        tab.setPadding(dp(ctx, 14f), dp(ctx, 5.5f), dp(ctx, 14f), dp(ctx, 5.5f));
        tab.setBackground(cardDrawable(ctx, 0x99142338, 0x555AA8FF, 14f));
        ViewGroup.LayoutParams lp = tab.getLayoutParams();
        if (lp instanceof LinearLayout.LayoutParams) {
            LinearLayout.LayoutParams llp = (LinearLayout.LayoutParams) lp;
            llp.width = ViewGroup.LayoutParams.WRAP_CONTENT;
            llp.weight = 0f;
            tab.setLayoutParams(llp);
        }
    }

    public static void styleSettingsSidebar(View leftCol) {
        if (leftCol == null) return;
        Context ctx = leftCol.getContext();
        leftCol.setBackground(cardDrawable(ctx, 0xC60C1018, 0x22FFFFFF, 18f));
        int p = dp(ctx, 12f);
        leftCol.setPadding(p, p, p, p);
    }

    public static void styleSettingsRightPane(View scrollView) {
        if (scrollView == null) return;
        Context ctx = scrollView.getContext();
        scrollView.setBackground(cardDrawable(ctx, 0xC20D121B, 0x22FFFFFF, 18f));
        int p = dp(ctx, 12f);
        scrollView.setPadding(p, p, p, p);
        if (scrollView instanceof ViewGroup) {
            ((ViewGroup) scrollView).setClipToPadding(false);
        }
        if (scrollView instanceof ScrollView) {
            scrollView.setVerticalScrollBarEnabled(false);
            scrollView.setOverScrollMode(View.OVER_SCROLL_NEVER);
        }
        ViewGroup.LayoutParams lp = scrollView.getLayoutParams();
        if (lp instanceof LinearLayout.LayoutParams) {
            ((LinearLayout.LayoutParams) lp).topMargin = dp(ctx, 8f);
            scrollView.setLayoutParams(lp);
        }
    }

    public static void bumpRightColumnGap(View rightCol) {
        if (rightCol == null) return;
        ViewGroup.LayoutParams lp = rightCol.getLayoutParams();
        if (lp instanceof LinearLayout.LayoutParams) {
            ((LinearLayout.LayoutParams) lp).leftMargin = dp(rightCol.getContext(), 12f);
            rightCol.setLayoutParams(lp);
        }
    }

    public static void styleFriendsPanel(View panel) {
        if (panel == null) return;
        Context ctx = panel.getContext();
        panel.setTag(com.thegwchr.fuzzy.AppExitManager.TAG_FRIENDS_PANEL);
        panel.setBackground(cardDrawable(ctx, 0xEC0D111A, 0x28FFFFFF, 18f));
        panel.setElevation(dpF(ctx, 14f));
    }

    // -------------------------------------------------------------------------
    // Shared GtaFrontend Components (Titles, Headers, Descriptions, Rows, Sliders, Pills, Modals)
    // -------------------------------------------------------------------------

    public static void styleTitle(TextView tv) {
        if (tv == null) return;
        Context ctx = tv.getContext();
        tv.setTypeface(uiFont(true));
        tv.setAllCaps(false);
        tv.setTextScaleX(1.0f);
        tv.setLetterSpacing(-0.01f);
        tv.setTextColor(0xFFF6F8FC);
        tv.setShadowLayer(dpF(ctx, 4f), 0f, dpF(ctx, 1f), 0x55000000);
    }

    public static void styleSectionHeader(TextView tv) {
        if (tv == null) return;
        Context ctx = tv.getContext();
        tv.setTypeface(uiFont(true));
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11f);
        tv.setTextColor(0xFF7D8CA6);
        tv.setAllCaps(true);
        tv.setLetterSpacing(0.15f);
        tv.setTextScaleX(1.0f);
        tv.setGravity(Gravity.START | Gravity.CENTER_VERTICAL);
        tv.setPadding(dp(ctx, 6f), dp(ctx, 14f), dp(ctx, 6f), dp(ctx, 6f));
    }

    public static void styleDescriptionBox(TextView tv) {
        if (tv == null) return;
        Context ctx = tv.getContext();
        tv.setTypeface(uiFont(false));
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tv.setTextColor(0xFFA6B2C7);
        tv.setLineSpacing(0f, 1.24f);
        tv.setBackground(cardDrawable(ctx, 0xAD0D121C, 0x1EFFFFFF, 14f));
        tv.setPadding(dp(ctx, 14f), dp(ctx, 10f), dp(ctx, 14f), dp(ctx, 10f));
    }

    public static void styleLauncherRow(View row, boolean selected) {
        if (row == null) return;
        paintLauncherRow(row, null, null,
                selected ? ROW_BG_SELECTED : ROW_BG_IDLE,
                selected ? 0xFFFFFFFF : 0xFFE4EAF3,
                selected, row.isEnabled());
    }

    /**
     * Backward-compatible overload.
     */
    public static void paintLauncherRow(View row, int bgColor) {
        paintLauncherRow(row, null, null, bgColor, 0xFFFFFFFF,
                bgColor == ROW_BG_SELECTED || ((bgColor & 0x00FFFFFF) == 0x00FFFFFF),
                row == null || row.isEnabled());
    }

    /**
     * Zero-allocation rounded frosted-glass row painter used by GtaFrontend$Row.paint(bg, text).
     * Reuses the row's existing GradientDrawable across every animation frame for locked 60/120 FPS.
     */
    public static void paintLauncherRow(
            View row, TextView label, TextView value,
            int bgColor, int textColor, boolean selected, boolean enabled) {
        if (row == null) return;
        Context ctx = row.getContext();
        Drawable existing = row.getBackground();
        GradientDrawable gd;
        if (existing instanceof GradientDrawable) {
            gd = (GradientDrawable) existing;
        } else {
            gd = new GradientDrawable();
            gd.setCornerRadius(dpF(ctx, 12f));
            row.setBackground(gd);
        }

        gd.setColor(bgColor);
        int strokeW = Math.max(1, dp(ctx, selected && enabled ? 1.2f : 1f));
        int strokeColor = !enabled ? 0x10FFFFFF : (selected ? 0xCC5AA8FF : 0x18FFFFFF);
        gd.setStroke(strokeW, strokeColor);

        if (label != null) {
            label.setTextColor(textColor);
            Typeface targetTf = uiFont(selected && enabled);
            if (label.getTypeface() != targetTf) {
                label.setTypeface(targetTf);
            }
        }
        if (value != null) {
            int valColor;
            if (!enabled) {
                valColor = 0xFF5A6376;
            } else if (selected) {
                valColor = ACCENT_SOFT;
            } else {
                valColor = 0xFF96A3B8;
            }
            value.setTextColor(valColor);
            Typeface valTf = uiFont(selected && enabled);
            if (value.getTypeface() != valTf) {
                value.setTypeface(valTf);
            }
        }
    }

    /**
     * Zero-allocation anti-aliased pill slider bar with glowing circular knob.
     */
    public static void drawSliderBar(
            View bar, Canvas canvas, Paint paint, RectF rect,
            float fraction, boolean selected, boolean enabled) {
        if (bar == null || canvas == null || paint == null || rect == null) return;
        float w = bar.getWidth();
        float h = bar.getHeight();
        if (w <= 0f || h <= 0f) return;

        Context ctx = bar.getContext();
        paint.setAntiAlias(true);
        paint.setStyle(Paint.Style.FILL);

        float frac = Math.max(0f, Math.min(1f, fraction));
        float knobR = Math.min(h * 0.44f, dpF(ctx, 5.5f));
        float trackH = Math.min(h * 0.34f, dpF(ctx, 4.5f));
        float trackR = trackH * 0.5f;
        float cy = h * 0.5f;
        float left = knobR;
        float right = Math.max(left + 1f, w - knobR);
        float fillX = left + (right - left) * frac;

        // Track background
        paint.setColor(selected ? 0x3DFFFFFF : 0x24FFFFFF);
        rect.set(left, cy - trackR, right, cy + trackR);
        canvas.drawRoundRect(rect, trackR, trackR, paint);

        // Progress fill
        int fillColor = !enabled ? 0xFF4D5668 : (selected ? ACCENT : 0xFF94A7C2);
        paint.setColor(fillColor);
        rect.set(left, cy - trackR, Math.max(left + trackH, fillX), cy + trackR);
        canvas.drawRoundRect(rect, trackR, trackR, paint);

        // Subtle focus halo + crisp circular knob
        if (selected && enabled) {
            paint.setColor(0x3D5AA8FF);
            canvas.drawCircle(fillX, cy, knobR * 1.45f, paint);
        }
        paint.setColor(!enabled ? 0xFF6B7487 : (selected ? 0xFFFFFFFF : 0xFFDCE4F0));
        canvas.drawCircle(fillX, cy, knobR, paint);
    }

    /**
     * Upgrades bottom action pills (Back, Select, Settings, Social Club, Refresh) to sleek glass capsules.
     */
    public static void styleActionPill(View pill, String glyph, boolean padLook, float uiScale) {
        if (pill == null) return;
        Context ctx = pill.getContext();
        float effWide = effectiveWideDp(ctx);
        boolean tight = effWide < 680f;
        boolean primary = "A".equals(glyph);
        if (padLook) {
            pill.setBackground(cardDrawable(ctx, 0xCC0D121B, 0x20FFFFFF, 18f));
        } else if (primary) {
            pill.setBackground(pillDrawable(ctx, 0xCC193354, 0xEB224470, 0x8A5AA8FF, 20f));
        } else {
            pill.setBackground(pillDrawable(ctx, 0xB8111622, 0xE61C293E, 0x26FFFFFF, 20f));
        }
        int phL = Math.round(dp(ctx, tight ? 7f : (padLook ? 10f : 9f)) * uiScale);
        int phR = Math.round(dp(ctx, tight ? 11f : 15f) * uiScale);
        int pv = Math.round(dp(ctx, 7f) * uiScale);
        pill.setPadding(phL, pv, phR, pv);

        if (pill instanceof TextView) {
            TextView tv = (TextView) pill;
            tv.setTypeface(uiFont(primary));
            tv.setTextColor(primary ? 0xFFFFFFFF : 0xFFE8EEF7);
            tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f * uiScale);
            tv.setSingleLine(true);
            tv.setEllipsize(TextUtils.TruncateAt.END);
            if (tight) {
                tv.setCompoundDrawablePadding(Math.round(dp(ctx, 6f) * uiScale));
            }
        } else if (pill instanceof LinearLayout) {
            LinearLayout ll = (LinearLayout) pill;
            if (ll.getChildCount() > 1 && ll.getChildAt(1) instanceof TextView) {
                TextView lbl = (TextView) ll.getChildAt(1);
                lbl.setTypeface(uiFont(primary));
                lbl.setTextColor(primary ? 0xFFFFFFFF : 0xFFE8EEF7);
                lbl.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f * uiScale);
                lbl.setSingleLine(true);
                lbl.setEllipsize(TextUtils.TruncateAt.END);
            }
            if (!padLook && ll.getChildCount() > 0 && ll.getChildAt(0) instanceof TextView) {
                TextView badge = (TextView) ll.getChildAt(0);
                badge.setTextColor(primary ? 0xFFFFFFFF : 0xFFD4DFEE);
                badge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 11.5f * uiScale);
                badge.setTypeface(uiFont(true));
                GradientDrawable disc = new GradientDrawable();
                disc.setShape(GradientDrawable.OVAL);
                disc.setColor(primary ? 0x525AA8FF : 0x22FFFFFF);
                disc.setStroke(Math.max(1, dp(ctx, 1f)), primary ? 0x995AA8FF : 0x2EFFFFFF);
                badge.setBackground(disc);
                int sz = Math.round(dp(ctx, 22f) * uiScale);
                ViewGroup.LayoutParams blp = badge.getLayoutParams();
                if (blp != null) {
                    blp.width = sz;
                    blp.height = sz;
                    badge.setLayoutParams(blp);
                }
            }
        }
    }

    /**
     * Refined subtle glyph disc for TextView-based hint pills (Landing bottom bar).
     */
    public static Drawable makeMinimalGlyphDisc(final Context ctx, final String glyph, final int sizePx) {
        final boolean primary = "A".equals(glyph);
        final int sz = Math.max(1, Math.round(sizePx * 0.78f));
        Drawable d = new Drawable() {
            private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final Paint txtPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            {
                bgPaint.setStyle(Paint.Style.FILL);
                bgPaint.setColor(primary ? 0x525AA8FF : 0x24FFFFFF);
                ringPaint.setStyle(Paint.Style.STROKE);
                ringPaint.setStrokeWidth(Math.max(1f, dpF(ctx, 1f)));
                ringPaint.setColor(primary ? 0x995AA8FF : 0x33FFFFFF);
                txtPaint.setColor(0xFFF5F8FC);
                txtPaint.setTypeface(uiFont(true));
                txtPaint.setTextAlign(Paint.Align.CENTER);
            }
            @Override
            public void draw(Canvas canvas) {
                android.graphics.Rect b = getBounds();
                float cx = b.exactCenterX();
                float cy = b.exactCenterY();
                float r = Math.min(b.width(), b.height()) * 0.39f;
                canvas.drawCircle(cx, cy, r, bgPaint);
                canvas.drawCircle(cx, cy, r, ringPaint);
                txtPaint.setTextSize(r * 1.12f);
                Paint.FontMetrics fm = txtPaint.getFontMetrics();
                float ty = cy - (fm.ascent + fm.descent) * 0.5f;
                canvas.drawText(glyph != null ? glyph : "", cx, ty, txtPaint);
            }
            @Override public void setAlpha(int alpha) {}
            @Override public void setColorFilter(android.graphics.ColorFilter cf) {}
            @Override public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
            @Override public int getIntrinsicWidth() { return sz; }
            @Override public int getIntrinsicHeight() { return sz; }
        };
        d.setBounds(0, 0, sz, sz);
        return d;
    }

    /**
     * Wraps GtaFrontend$Builder centered modal dialog content in a sleek frosted glass card.
     */
    public static void styleDialogCard(View contentCol, TextView titleView, View divider) {
        if (contentCol == null) return;
        Context ctx = contentCol.getContext();
        contentCol.setBackground(cardDrawable(ctx, 0xEE0F131D, 0x28FFFFFF, 20f));
        int ph = dp(ctx, 24f);
        int pv = dp(ctx, 22f);
        contentCol.setPadding(ph, pv, ph, pv);
        if (titleView != null) {
            titleView.setTypeface(uiFont(true));
            titleView.setTextSize(TypedValue.COMPLEX_UNIT_SP, 20f);
            titleView.setTextColor(TEXT_PRIMARY);
            titleView.setAllCaps(false);
            titleView.setTextScaleX(1.0f);
            titleView.setLetterSpacing(-0.01f);
        }
        if (divider != null) {
            divider.setBackgroundColor(DIVIDER);
        }
    }

    public static void styleDialogEditText(EditText et) {
        if (et == null) return;
        Context ctx = et.getContext();
        et.setBackground(cardDrawable(ctx, 0xD4141A26, 0x33FFFFFF, 12f));
        et.setTextColor(TEXT_PRIMARY);
        et.setHintTextColor(TEXT_MUTED);
        et.setTypeface(uiFont(false));
        et.setTextSize(TypedValue.COMPLEX_UNIT_SP, 14f);
        et.setPadding(dp(ctx, 14f), dp(ctx, 11f), dp(ctx, 14f), dp(ctx, 11f));
    }

    public static void stylePanelCard(View panel) {
        if (panel == null) return;
        Context ctx = panel.getContext();
        panel.setBackground(cardDrawable(ctx, 0xD40E121B, 0x24FFFFFF, 16f));
    }

    /**
     * Adds the frosted-glass "Join Channel" Telegram chip directly to the LEFT of the SIGN IN
     * card, expanding smoothly to the left into the empty spacer between R1 and SIGN IN so the
     * full description displays completely intact (never truncated/ellipsized, never overlapping
     * R1 or clipping SIGN IN across 640-1200dp+ landscape screens).
     * Clicking redirects to https://t.me/d4projectv.
     */
    public static void addTelegramChannelChip(ViewGroup topBar) {
        if (topBar == null) return;
        final Context ctx = topBar.getContext();
        if (ctx == null) return;

        float effWide = effectiveWideDp(ctx);
        boolean narrow = effWide < 740f;
        boolean mid = !narrow && effWide < 840f;

        // Replace the bare empty spacer (weight=1) between R1 and SIGN IN with a weighted
        // FrameLayout slot so L1..R1 and SIGN IN always receive their exact full width first,
        // and Join Channel expands LEFT into all remaining space (wrapping cleanly onto 2 full
        // untruncated lines only on ultra-narrow displays or large font scales).
        int count = topBar.getChildCount();
        if (count > 0) {
            View last = topBar.getChildAt(count - 1);
            if (last != null && !(last instanceof ViewGroup) && !(last instanceof TextView)) {
                ViewGroup.LayoutParams lp = last.getLayoutParams();
                if (lp instanceof LinearLayout.LayoutParams && ((LinearLayout.LayoutParams) lp).weight > 0f) {
                    topBar.removeViewAt(count - 1);
                }
            }
        }

        final int badgeSz = dp(ctx, narrow ? 25f : (mid ? 28f : 30f));
        final int badgeGap = dp(ctx, narrow ? 6f : (mid ? 8f : 9f));
        final int badgeReservePx = badgeSz + badgeGap;

        final TextView header = new TextView(ctx);
        header.setText("Join Channel");
        header.setTypeface(uiFont(true));
        header.setTextSize(TypedValue.COMPLEX_UNIT_SP, narrow ? 11.5f : (mid ? 12f : 12.5f));
        header.setTextColor(TEXT_PRIMARY);
        header.setTextScaleX(1.0f);
        header.setSingleLine(true);
        header.setEllipsize(null);
        header.setIncludeFontPadding(false);

        final TextView detail = new TextView(ctx);
        detail.setText("Get the latest D4 Project news and updates");
        detail.setTypeface(uiFont(false));
        detail.setTextSize(TypedValue.COMPLEX_UNIT_SP, narrow ? 9.0f : (mid ? 9.8f : 10.5f));
        detail.setTextColor(0xFFA2B0C6);
        detail.setSingleLine(false);
        detail.setMaxLines(2);
        detail.setEllipsize(null);
        detail.setIncludeFontPadding(false);

        LinearLayout chip = new LinearLayout(ctx) {
            @Override
            protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
                if (MeasureSpec.getMode(widthMeasureSpec) != MeasureSpec.UNSPECIFIED) {
                    int avail = MeasureSpec.getSize(widthMeasureSpec)
                            - getPaddingLeft() - getPaddingRight() - badgeReservePx;
                    if (avail > 0) {
                        header.setMaxWidth(avail);
                        detail.setMaxWidth(avail);
                    }
                }
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
            }
        };
        chip.setTag("d4t_tg_chip");
        chip.setOrientation(LinearLayout.HORIZONTAL);
        chip.setGravity(Gravity.CENTER_VERTICAL);
        chip.setClickable(true);
        chip.setFocusable(false);
        chip.setBackground(pillDrawable(ctx, 0x99101520, 0xCC1A2436, 0x24FFFFFF, 22f));
        chip.setPadding(
                dp(ctx, narrow ? 6f : (mid ? 7f : 8f)),
                dp(ctx, narrow ? 4f : 5f),
                dp(ctx, narrow ? 10f : (mid ? 12f : 14f)),
                dp(ctx, narrow ? 4f : 5f));

        TelegramBadgeView badge = new TelegramBadgeView(ctx);
        LinearLayout.LayoutParams badgeLp = new LinearLayout.LayoutParams(badgeSz, badgeSz);
        badgeLp.rightMargin = badgeGap;
        chip.addView(badge, badgeLp);

        LinearLayout textCol = new LinearLayout(ctx);
        textCol.setOrientation(LinearLayout.VERTICAL);
        textCol.setGravity(Gravity.START);
        textCol.addView(header);
        textCol.addView(detail);
        chip.addView(textCol);

        chip.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                try {
                    Intent intent = new Intent(Intent.ACTION_VIEW, Uri.parse("https://t.me/d4projectv"));
                    intent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                    ctx.startActivity(intent);
                } catch (Throwable t) {
                    try {
                        Toast.makeText(ctx, "https://t.me/d4projectv", Toast.LENGTH_SHORT).show();
                    } catch (Throwable ignored) {}
                }
            }
        });

        android.widget.FrameLayout slot = new android.widget.FrameLayout(ctx);
        slot.setClipChildren(false);
        slot.setClipToPadding(false);
        android.widget.FrameLayout.LayoutParams chipLp = new android.widget.FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.END | Gravity.CENTER_VERTICAL);
        slot.addView(chip, chipLp);

        LinearLayout.LayoutParams slotLp = new LinearLayout.LayoutParams(
                0, LinearLayout.LayoutParams.WRAP_CONTENT, 1.0f);
        slotLp.leftMargin = dp(ctx, narrow ? 6f : 10f);
        slotLp.rightMargin = dp(ctx, 8f);
        topBar.addView(slot, slotLp);
    }

    /**
     * Creates the landing bottom bar container with responsive overflow protection:
     * on standard screens all pills keep full spacious margins and untruncated text; on compact
     * ~640dp landscape screens, large fontScale, verbose locales, or when Social Club + Play Anyway
     * are shown together, margins/horizontal text scale/ellipsize adapt cleanly so Select never
     * clips off-screen.
     */
    public static LinearLayout createLandingBottomBar(Context ctx) {
        return new ResponsiveBottomBar(ctx);
    }

    /**
     * Pure-Java horizontal budget allocator for bottom-bar pills (directly unit-tested).
     * Guarantees the rightmost Select pill keeps its full requested width while capping other
     * pills only when total width exceeds availPx.
     *
     * @return per-pill max widths (same length as otherWidthsPx); <=0 means uncapped.
     */
    static int[] computeBottomBarPillCaps(
            int availPx, int selectWidthPx, int[] otherWidthsPx, int[] otherMinWidthsPx, int gapPx) {
        int n = otherWidthsPx != null ? otherWidthsPx.length : 0;
        int[] caps = new int[n];
        if (n == 0 || availPx <= 0) return caps;

        int totalGaps = Math.max(0, gapPx) * (selectWidthPx > 0 ? n : Math.max(0, n - 1));
        int budgetForOthers = Math.max(0, availPx - Math.max(0, selectWidthPx) - totalGaps);
        int sumOthers = 0;
        for (int i = 0; i < n; i++) {
            sumOthers += Math.max(0, otherWidthsPx[i]);
        }
        if (sumOthers <= budgetForOthers) {
            return caps; // Everything fits naturally — no caps needed
        }

        int[] mins = new int[n];
        int sumMins = 0;
        for (int i = 0; i < n; i++) {
            int w = Math.max(0, otherWidthsPx[i]);
            int m = (otherMinWidthsPx != null && i < otherMinWidthsPx.length)
                    ? Math.max(0, Math.min(w, otherMinWidthsPx[i]))
                    : Math.min(w, 1);
            mins[i] = m;
            sumMins += m;
        }

        if (budgetForOthers <= sumMins && sumMins > 0) {
            int assigned = 0;
            for (int i = 0; i < n; i++) {
                int cap = (int) (((long) mins[i] * budgetForOthers) / sumMins);
                caps[i] = Math.max(1, cap);
                assigned += caps[i];
            }
            // Trim rounding remainder from widest pill so sum <= budgetForOthers
            while (assigned > budgetForOthers) {
                int widest = -1;
                for (int i = 0; i < n; i++) {
                    if (caps[i] > 1 && (widest < 0 || caps[i] > caps[widest])) widest = i;
                }
                if (widest < 0) break;
                caps[widest]--;
                assigned--;
            }
            return caps;
        }

        // Distribute excess above mins proportionally to each pill's shrinkable slack
        int slackBudget = budgetForOthers - sumMins;
        int totalSlack = Math.max(1, sumOthers - sumMins);
        int assigned = 0;
        for (int i = 0; i < n; i++) {
            int w = Math.max(0, otherWidthsPx[i]);
            int slack = Math.max(0, w - mins[i]);
            int cap = mins[i] + (int) (((long) slack * slackBudget) / totalSlack);
            caps[i] = Math.min(w, Math.max(mins[i], cap));
            assigned += caps[i];
        }
        while (assigned > budgetForOthers) {
            int widest = -1;
            for (int i = 0; i < n; i++) {
                if (caps[i] > mins[i] && (widest < 0 || (caps[i] - mins[i]) > (caps[widest] - mins[widest]))) {
                    widest = i;
                }
            }
            if (widest < 0) break;
            caps[widest]--;
            assigned--;
        }
        return caps;
    }

    private static final class ResponsiveBottomBar extends LinearLayout {
        ResponsiveBottomBar(Context ctx) {
            super(ctx);
            setOrientation(HORIZONTAL);
        }

        @Override
        protected void onMeasure(int widthMeasureSpec, int heightMeasureSpec) {
            int mode = MeasureSpec.getMode(widthMeasureSpec);
            int availW = MeasureSpec.getSize(widthMeasureSpec) - getPaddingLeft() - getPaddingRight();
            if (mode == MeasureSpec.UNSPECIFIED || availW <= 0) {
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
                return;
            }

            Context ctx = getContext();
            float effWide = effectiveWideDp(ctx);
            int normalGap = dp(ctx, effWide < 640f ? 5f : (effWide < 740f ? 6f : 10f));
            int compactGap = dp(ctx, 4f);
            int tightGap = dp(ctx, 3f);

            int count = getChildCount();
            java.util.ArrayList<View> pills = new java.util.ArrayList<View>(count);
            for (int i = 0; i < count; i++) {
                View c = getChildAt(i);
                if (c == null || c.getVisibility() == GONE) continue;
                ViewGroup.LayoutParams rawLp = c.getLayoutParams();
                if (rawLp instanceof LinearLayout.LayoutParams && ((LinearLayout.LayoutParams) rawLp).weight > 0f) {
                    continue; // Weighted status bottomLine absorbs leftover space
                }
                pills.add(c);
            }

            int pillCount = pills.size();
            if (pillCount == 0) {
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
                return;
            }

            int unspecW = MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);
            int unspecH = MeasureSpec.makeMeasureSpec(0, MeasureSpec.UNSPECIFIED);

            // Reset to clean natural baseline before measuring
            for (int i = 0; i < pillCount; i++) {
                View p = pills.get(i);
                setPillLeftMargin(p, normalGap);
                setPillTextScaleAndCap(p, 1.0f, Integer.MAX_VALUE);
            }

            int naturalTotal = measurePillsTotalWidth(pills, unspecW, unspecH);
            if (naturalTotal <= availW) {
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
                return;
            }

            // Stage 1: Compact inter-pill margins first (zero text alteration)
            for (int i = 0; i < pillCount; i++) {
                setPillLeftMargin(pills.get(i), i == 0 ? tightGap : compactGap);
            }
            int stage1Total = measurePillsTotalWidth(pills, unspecW, unspecH);
            if (stage1Total <= availW) {
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
                return;
            }

            // Stage 2: Tighter margins + gentle horizontal textScaleX compression (down to 0.82f)
            int gapsTotal = tightGap * Math.max(0, pillCount - 1);
            int textBudget = Math.max(1, availW - gapsTotal);
            int rawContent = Math.max(1, stage1Total - (tightGap + compactGap * Math.max(0, pillCount - 1)));
            float scaleX = Math.max(0.82f, Math.min(0.95f, (float) textBudget / (float) rawContent));
            for (int i = 0; i < pillCount; i++) {
                View p = pills.get(i);
                setPillLeftMargin(p, i == 0 ? 0 : tightGap);
                setPillTextScaleAndCap(p, scaleX, Integer.MAX_VALUE);
            }
            int stage2Total = measurePillsTotalWidth(pills, unspecW, unspecH);
            if (stage2Total <= availW) {
                super.onMeasure(widthMeasureSpec, heightMeasureSpec);
                return;
            }

            // Stage 3: Guarantee rightmost Select pill ("pad:A") never clips off-screen;
            // allocate remaining width across the other pills with clean END ellipsize.
            int selectIdx = pillCount - 1;
            View selectPill = pills.get(selectIdx);
            selectPill.measure(unspecW, unspecH);
            int selectW = selectPill.getMeasuredWidth();
            int otherCount = selectIdx;
            if (otherCount > 0) {
                int[] otherW = new int[otherCount];
                int[] otherMinW = new int[otherCount];
                for (int i = 0; i < otherCount; i++) {
                    View p = pills.get(i);
                    p.measure(unspecW, unspecH);
                    otherW[i] = p.getMeasuredWidth();
                    otherMinW[i] = computePillMinWidth(ctx, p);
                }
                int[] caps = computeBottomBarPillCaps(availW, selectW, otherW, otherMinW, tightGap);
                for (int i = 0; i < otherCount; i++) {
                    if (caps[i] > 0 && caps[i] < otherW[i]) {
                        setPillTextScaleAndCap(pills.get(i), scaleX, caps[i]);
                    }
                }
            }

            super.onMeasure(widthMeasureSpec, heightMeasureSpec);
        }

        private static int measurePillsTotalWidth(java.util.List<View> pills, int unspecW, int unspecH) {
            int total = 0;
            for (int i = 0; i < pills.size(); i++) {
                View p = pills.get(i);
                p.measure(unspecW, unspecH);
                int lm = 0;
                int rm = 0;
                ViewGroup.LayoutParams lp = p.getLayoutParams();
                if (lp instanceof MarginLayoutParams) {
                    lm = ((MarginLayoutParams) lp).leftMargin;
                    rm = ((MarginLayoutParams) lp).rightMargin;
                }
                total += p.getMeasuredWidth() + lm + rm;
            }
            return total;
        }

        private static void setPillLeftMargin(View pill, int leftMarginPx) {
            ViewGroup.LayoutParams lp = pill.getLayoutParams();
            if (lp instanceof MarginLayoutParams) {
                ((MarginLayoutParams) lp).leftMargin = leftMarginPx;
            }
        }

        private static int computePillMinWidth(Context ctx, View pill) {
            int basePad = pill.getPaddingLeft() + pill.getPaddingRight();
            if (pill instanceof TextView) {
                TextView tv = (TextView) pill;
                Drawable[] ds = tv.getCompoundDrawables();
                int iconW = (ds != null && ds.length > 0 && ds[0] != null)
                        ? ds[0].getBounds().width() + tv.getCompoundDrawablePadding()
                        : 0;
                return basePad + iconW + dp(ctx, 28f);
            }
            if (pill instanceof LinearLayout) {
                // Trainer toggle pill: keep switch + ON/OFF badge visible and allow label to shrink
                LinearLayout ll = (LinearLayout) pill;
                int nonLabelW = basePad;
                for (int i = 1; i < ll.getChildCount(); i++) {
                    View ch = ll.getChildAt(i);
                    if (ch != null && ch.getVisibility() != GONE) {
                        int mw = ch.getMeasuredWidth();
                        ViewGroup.LayoutParams clp = ch.getLayoutParams();
                        int ml = (clp instanceof MarginLayoutParams) ? ((MarginLayoutParams) clp).leftMargin : 0;
                        nonLabelW += mw + ml;
                    }
                }
                return nonLabelW + dp(ctx, 24f);
            }
            return dp(ctx, 48f);
        }

        private static void setPillTextScaleAndCap(View pill, float scaleX, int maxPillWidthPx) {
            if (pill instanceof TextView) {
                TextView tv = (TextView) pill;
                if (Math.abs(tv.getTextScaleX() - scaleX) > 0.005f) {
                    tv.setTextScaleX(scaleX);
                }
                if (tv.getEllipsize() != TextUtils.TruncateAt.END) {
                    tv.setEllipsize(TextUtils.TruncateAt.END);
                }
                if (tv.getMaxWidth() != maxPillWidthPx) {
                    tv.setMaxWidth(maxPillWidthPx);
                }
            } else if (pill instanceof LinearLayout) {
                LinearLayout ll = (LinearLayout) pill;
                int nonLabelW = ll.getPaddingLeft() + ll.getPaddingRight();
                for (int i = 0; i < ll.getChildCount(); i++) {
                    View ch = ll.getChildAt(i);
                    if (ch == null || ch.getVisibility() == GONE) continue;
                    if (ch instanceof TextView) {
                        TextView tv = (TextView) ch;
                        if (Math.abs(tv.getTextScaleX() - scaleX) > 0.005f) {
                            tv.setTextScaleX(scaleX);
                        }
                    }
                    if (i > 0) {
                        ViewGroup.LayoutParams clp = ch.getLayoutParams();
                        int ml = (clp instanceof MarginLayoutParams) ? ((MarginLayoutParams) clp).leftMargin : 0;
                        nonLabelW += ch.getMeasuredWidth() + ml;
                    }
                }
                if (ll.getChildCount() > 0 && ll.getChildAt(0) instanceof TextView) {
                    TextView label = (TextView) ll.getChildAt(0);
                    int targetLabelMax = (maxPillWidthPx == Integer.MAX_VALUE)
                            ? Integer.MAX_VALUE
                            : Math.max(1, maxPillWidthPx - nonLabelW);
                    if (label.getEllipsize() != TextUtils.TruncateAt.END) {
                        label.setEllipsize(TextUtils.TruncateAt.END);
                    }
                    if (label.getMaxWidth() != targetLabelMax) {
                        label.setMaxWidth(targetLabelMax);
                    }
                }
            }
        }
    }

    /**
     * Populates the Launcher bottom-bar left utility group directly to the left of SETTINGS:
     *   [EXIT GAME]  [TRAINER  (● ON / ○ OFF)]  [≡ Settings] ...
     * - Places the TRAINER ON/OFF toggle pill immediately beside SETTINGS.
     * - Places EXIT GAME immediately beside the TRAINER toggle pill.
     * Matches SETTINGS pill dimensions/typography identically, uses zero-allocation vector drawing,
     * and supports both touch and D-pad/gamepad focus.
     */
    public static View addExitGamePill(final Activity activity, ViewGroup bottomBar) {
        if (activity == null || bottomBar == null) return null;
        final Context ctx = bottomBar.getContext();
        float smallDp = ctx.getResources().getConfiguration().smallestScreenWidthDp;
        float uiScale = Math.max(0.72f, Math.min(1.0f, smallDp / 760f));
        float effWide = effectiveWideDp(ctx);
        int pillGap = dp(ctx, effWide < 640f ? 4f : (effWide < 740f ? 6f : 10f));

        final TextView pill = new TextView(ctx);
        pill.setTag(com.thegwchr.fuzzy.AppExitManager.TAG_EXIT_GAME);
        pill.setText("EXIT GAME");
        pill.setGravity(Gravity.CENTER_VERTICAL);
        pill.setTypeface(uiFont(false));
        pill.setTextColor(0xFFE8EEF7);
        pill.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f * uiScale);
        pill.setSingleLine(true);
        pill.setEllipsize(TextUtils.TruncateAt.END);
        pill.setAllCaps(false);
        pill.setIncludeFontPadding(false);
        pill.setMinHeight(0);
        pill.setMinimumHeight(0);
        pill.setMinWidth(0);
        pill.setMinimumWidth(0);
        pill.setStateListAnimator(null);

        int phL = Math.round(dp(ctx, 9f) * uiScale);
        int phR = Math.round(dp(ctx, effWide < 740f ? 12f : 15f) * uiScale);
        int pv = Math.round(dp(ctx, 7f) * uiScale);
        pill.setPadding(phL, pv, phR, pv);

        int discSz = Math.round(dp(ctx, 30f) * uiScale);
        Drawable powerIcon = makePowerIconDisc(ctx, discSz);
        pill.setCompoundDrawables(powerIcon, null, null, null);
        pill.setCompoundDrawablePadding(Math.round(dp(ctx, effWide < 740f ? 7f : 10f) * uiScale));

        pill.setBackground(exitPillDrawable(ctx));
        pill.setTextColor(new android.content.res.ColorStateList(
                new int[][]{
                        new int[]{android.R.attr.state_pressed},
                        new int[]{android.R.attr.state_focused},
                        new int[]{android.R.attr.state_selected},
                        new int[]{}
                },
                new int[]{0xFFFFFFFF, 0xFFFFFFFF, 0xFFFFFFFF, 0xFFE8EEF7}
        ));
        pill.setClickable(true);
        // Keep unfocusable while idle so Android never auto-focuses EXIT GAME at startup
        // (pressing A immediately after launch must always launch PLAY). AppExitManager enables
        // focusability explicitly when the user navigates onto EXIT GAME with D-pad/Left-Stick.
        pill.setFocusable(false);
        pill.setFocusableInTouchMode(false);
        if (Build.VERSION.SDK_INT >= 26) {
            pill.setDefaultFocusHighlightEnabled(false);
        }

        pill.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                boolean active = hasFocus || v.isSelected();
                if (!hasFocus && v.isSelected()) {
                    v.setSelected(false);
                    active = false;
                }
                if (!active) {
                    v.setFocusable(false);
                    v.setFocusableInTouchMode(false);
                }
                pill.setTypeface(uiFont(active));
                pill.setElevation(active ? dpF(ctx, 4f) : 0f);
            }
        });

        pill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                com.thegwchr.fuzzy.AppExitManager.exitGameNow(activity);
            }
        });

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = pillGap;
        bottomBar.addView(pill, lp);

        com.thegwchr.fuzzy.AppExitManager.registerExitPill(pill);

        // Add Trainer ON/OFF toggle pill immediately to the right of EXIT GAME (directly beside SETTINGS)
        addTrainerTogglePill(activity, bottomBar, uiScale, effWide, discSz, pv, pillGap);
        return pill;
    }

    /**
     * Adds the sleek frosted-glass "TRAINER" ON/OFF toggle pill immediately beside SETTINGS.
     * Clicking (or D-pad focus + A) persistently turns the D4 Trainer ON or OFF and applies
     * the change immediately in both the Launcher overlay and subsequent game launches.
     */
    private static View addTrainerTogglePill(
            final Activity activity,
            ViewGroup bottomBar,
            float uiScale,
            float effWide,
            int discSz,
            int pv,
            int pillGap) {
        final Context ctx = bottomBar.getContext();
        final boolean[] state = new boolean[]{ D4ServiceHelper.isTrainerEnabled(ctx) };

        final LinearLayout pill = new LinearLayout(ctx);
        pill.setTag(com.thegwchr.fuzzy.AppExitManager.TAG_TRAINER_TOGGLE);
        pill.setOrientation(LinearLayout.HORIZONTAL);
        pill.setGravity(Gravity.CENTER_VERTICAL);
        pill.setMinimumHeight(0);
        pill.setMinimumWidth(0);
        pill.setStateListAnimator(null);

        int phL = Math.round(dp(ctx, effWide < 740f ? 10f : 13f) * uiScale);
        int phR = Math.round(dp(ctx, effWide < 740f ? 9f : 11f) * uiScale);
        pill.setPadding(phL, pv, phR, pv);

        final TextView label = new TextView(ctx);
        label.setText("TRAINER");
        label.setTypeface(uiFont(false));
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13.5f * uiScale);
        label.setSingleLine(true);
        label.setEllipsize(TextUtils.TruncateAt.END);
        label.setAllCaps(true);
        label.setIncludeFontPadding(false);

        final int switchH = Math.max(1, Math.round(discSz * 0.78f));
        final int switchW = Math.max(dp(ctx, 22f), Math.round(dp(ctx, 30f) * uiScale));
        final TrainerToggleSwitchView sw = new TrainerToggleSwitchView(ctx);
        sw.setChecked(state[0]);

        final TextView badge = new TextView(ctx);
        badge.setTypeface(uiFont(true));
        badge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f * uiScale);
        badge.setLetterSpacing(0.04f);
        badge.setSingleLine(true);
        badge.setIncludeFontPadding(false);
        badge.setGravity(Gravity.CENTER);
        badge.setMinWidth(Math.round(dp(ctx, 24f) * uiScale));

        pill.addView(label, new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT));

        LinearLayout.LayoutParams swLp = new LinearLayout.LayoutParams(switchW, switchH);
        swLp.leftMargin = Math.round(dp(ctx, effWide < 740f ? 6f : 8f) * uiScale);
        pill.addView(sw, swLp);

        LinearLayout.LayoutParams badgeLp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        badgeLp.leftMargin = Math.round(dp(ctx, 4f) * uiScale);
        pill.addView(badge, badgeLp);

        final StateListDrawable bgOn = trainerPillDrawable(ctx, true);
        final StateListDrawable bgOff = trainerPillDrawable(ctx, false);

        final Runnable applyVisual = new Runnable() {
            @Override
            public void run() {
                boolean on = state[0];
                boolean active = pill.isFocused() || pill.isSelected();
                pill.setBackground(on ? bgOn : bgOff);
                label.setTextColor(active ? 0xFFFFFFFF : (on ? 0xFFF2F6FC : 0xFFA6B2C4));
                label.setTypeface(uiFont(active));
                sw.setChecked(on);
                badge.setText(on ? "ON" : "OFF");
                badge.setTextColor(on ? ACCENT_GREEN : 0xFF8492A8);
            }
        };
        applyVisual.run();

        pill.setClickable(true);
        pill.setFocusable(false);
        pill.setFocusableInTouchMode(false);
        if (Build.VERSION.SDK_INT >= 26) {
            pill.setDefaultFocusHighlightEnabled(false);
        }

        pill.setOnFocusChangeListener(new View.OnFocusChangeListener() {
            @Override
            public void onFocusChange(View v, boolean hasFocus) {
                boolean active = hasFocus || v.isSelected();
                if (!hasFocus && v.isSelected()) {
                    v.setSelected(false);
                    active = false;
                }
                if (!active) {
                    v.setFocusable(false);
                    v.setFocusableInTouchMode(false);
                }
                applyVisual.run();
                pill.setElevation(active ? dpF(ctx, 4f) : 0f);
            }
        });

        pill.setOnClickListener(new View.OnClickListener() {
            @Override
            public void onClick(View v) {
                com.thegwchr.fuzzy.AppExitManager.playAcceptSoundSafe();
                boolean next = !state[0];
                state[0] = D4ServiceHelper.setTrainerEnabled(activity, next);
                applyVisual.run();
            }
        });

        LinearLayout.LayoutParams lp = new LinearLayout.LayoutParams(
                LinearLayout.LayoutParams.WRAP_CONTENT, LinearLayout.LayoutParams.WRAP_CONTENT);
        lp.leftMargin = pillGap;
        bottomBar.addView(pill, lp);

        com.thegwchr.fuzzy.AppExitManager.registerTrainerPill(pill);
        return pill;
    }

    private static StateListDrawable trainerPillDrawable(Context ctx, boolean on) {
        GradientDrawable focused = cardDrawable(
                ctx,
                on ? 0xEB132A2E : 0xEB1C2D46,
                on ? ACCENT_GREEN : ACCENT,
                20f);
        focused.setStroke(Math.max(2, dp(ctx, 1.8f)), on ? ACCENT_GREEN : ACCENT);
        GradientDrawable pressed = cardDrawable(
                ctx,
                on ? 0xEB163234 : 0xE61C293E,
                on ? ACCENT_GREEN : ACCENT,
                20f);
        GradientDrawable normal = cardDrawable(
                ctx,
                on ? 0xC4101C24 : 0xB8111622,
                on ? 0x5A3FD68C : 0x26FFFFFF,
                20f);
        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[]{android.R.attr.state_pressed}, pressed);
        sld.addState(new int[]{android.R.attr.state_focused}, focused);
        sld.addState(new int[]{android.R.attr.state_selected}, focused);
        sld.addState(new int[]{}, normal);
        return sld;
    }

    /**
     * Zero-allocation compact vector ON/OFF capsule toggle switch for the Launcher Trainer pill.
     */
    private static final class TrainerToggleSwitchView extends View {
        private final Paint mTrackPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mStrokePaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mKnobPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF mTrackRect = new RectF();
        private final float mStrokePx;
        private boolean mChecked = true;

        TrainerToggleSwitchView(Context ctx) {
            super(ctx);
            mStrokePx = Math.max(1f, dpF(ctx, 1f));
            mTrackPaint.setStyle(Paint.Style.FILL);
            mStrokePaint.setStyle(Paint.Style.STROKE);
            mStrokePaint.setStrokeWidth(mStrokePx);
            mKnobPaint.setStyle(Paint.Style.FILL);
        }

        void setChecked(boolean checked) {
            if (mChecked == checked) return;
            mChecked = checked;
            invalidate();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            int w = getWidth();
            int h = getHeight();
            if (w <= 0 || h <= 0) return;

            float trackH = Math.min(h * 0.70f, w * 0.56f);
            float cy = h * 0.5f;
            float top = cy - trackH * 0.5f;
            float bot = cy + trackH * 0.5f;
            float inset = mStrokePx * 0.5f;
            float r = trackH * 0.5f;

            mTrackRect.set(inset, top, w - inset, bot);
            mTrackPaint.setColor(mChecked ? 0xCC2BB874 : 0x38FFFFFF);
            mStrokePaint.setColor(mChecked ? 0xFF4BE39B : 0x45FFFFFF);
            canvas.drawRoundRect(mTrackRect, r, r, mTrackPaint);
            canvas.drawRoundRect(mTrackRect, r, r, mStrokePaint);

            float knobR = Math.max(2f, trackH * 0.36f);
            float pad = Math.max(2f, (trackH - knobR * 2f) * 0.5f);
            float cx = mChecked ? (w - inset - pad - knobR) : (inset + pad + knobR);
            mKnobPaint.setColor(mChecked ? 0xFFFFFFFF : 0xFFCFD8E6);
            canvas.drawCircle(cx, cy, knobR, mKnobPaint);
        }
    }

    private static StateListDrawable exitPillDrawable(Context ctx) {
        GradientDrawable focused = cardDrawable(ctx, 0xEB2F151D, ACCENT_RED, 20f);
        focused.setStroke(Math.max(2, dp(ctx, 1.8f)), 0xFFFF7A7A);
        GradientDrawable pressed = cardDrawable(ctx, 0xEB3B1A24, ACCENT_RED, 20f);
        GradientDrawable normal = cardDrawable(ctx, 0xB8111622, 0x26FFFFFF, 20f);
        StateListDrawable sld = new StateListDrawable();
        sld.addState(new int[]{android.R.attr.state_pressed}, pressed);
        sld.addState(new int[]{android.R.attr.state_focused}, focused);
        sld.addState(new int[]{android.R.attr.state_selected}, focused);
        sld.addState(new int[]{}, normal);
        return sld;
    }

    /**
     * Zero-allocation vector power-symbol circular disc matching makeMinimalGlyphDisc() dimensions.
     */
    private static Drawable makePowerIconDisc(final Context ctx, final int sizePx) {
        final int sz = Math.max(1, Math.round(sizePx * 0.78f));
        Drawable d = new Drawable() {
            private final Paint bgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final Paint ringPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final Paint symPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            private final RectF arcRect = new RectF();
            {
                bgPaint.setStyle(Paint.Style.FILL);
                bgPaint.setColor(0x30FF6B6B);
                ringPaint.setStyle(Paint.Style.STROKE);
                ringPaint.setStrokeWidth(Math.max(1f, dpF(ctx, 1f)));
                ringPaint.setColor(0x66FF6B6B);
                symPaint.setStyle(Paint.Style.STROKE);
                symPaint.setStrokeCap(Paint.Cap.ROUND);
                symPaint.setColor(0xFFF5F8FC);
            }
            @Override
            public void draw(Canvas canvas) {
                android.graphics.Rect b = getBounds();
                float cx = b.exactCenterX();
                float cy = b.exactCenterY();
                float r = Math.min(b.width(), b.height()) * 0.39f;
                canvas.drawCircle(cx, cy, r, bgPaint);
                canvas.drawCircle(cx, cy, r, ringPaint);

                float iconR = r * 0.50f;
                symPaint.setStrokeWidth(Math.max(1.5f, r * 0.19f));
                arcRect.set(cx - iconR, cy - iconR * 0.92f, cx + iconR, cy + iconR * 1.08f);
                // IEC 5009 power ring (270-degree open top arc) + vertical stem
                canvas.drawArc(arcRect, -55f, 290f, false, symPaint);
                canvas.drawLine(cx, cy - iconR * 1.18f, cx, cy - iconR * 0.12f, symPaint);
            }
            @Override public void setAlpha(int alpha) {}
            @Override public void setColorFilter(android.graphics.ColorFilter cf) {}
            @Override public int getOpacity() { return android.graphics.PixelFormat.TRANSLUCENT; }
            @Override public int getIntrinsicWidth() { return sz; }
            @Override public int getIntrinsicHeight() { return sz; }
        };
        d.setBounds(0, 0, sz, sz);
        return d;
    }

    private static java.lang.ref.WeakReference<TextView> sVersionBadgeRef;

    private static void addDataVersionBadgeToCard(View card, Context ctx) {
        if (!(card instanceof android.widget.FrameLayout) || ctx == null) return;
        android.widget.FrameLayout fl = (android.widget.FrameLayout) card;
        if (fl.findViewWithTag("d4t_data_ver_badge") != null) return;
        // Zero UI-thread FUSE directory scan: read tiny cached state file (<0.1ms) and probe async
        int initialVer = GameVersionDetector.getFastCachedOrStateVersion(ctx);
        TextView badge = new TextView(ctx);
        badge.setTag("d4t_data_ver_badge");
        badge.setText(GameVersionDetector.getStatusBadgeTextCached());
        badge.setTypeface(uiFont(true));
        badge.setTextSize(TypedValue.COMPLEX_UNIT_SP, 10.5f);
        badge.setLetterSpacing(0.03f);
        badge.setTextColor(initialVer == GameVersionDetector.VERSION_1_73_0 ? ACCENT_GREEN : ACCENT_SOFT);
        badge.setSingleLine(true);
        badge.setGravity(Gravity.CENTER_VERTICAL);
        badge.setPadding(dp(ctx, 11f), dp(ctx, 5.5f), dp(ctx, 11f), dp(ctx, 5.5f));
        badge.setBackground(cardDrawable(ctx, 0xCC0D121B, STROKE_SUBTLE, 14f));
        badge.setElevation(dpF(ctx, 3f));
        android.widget.FrameLayout.LayoutParams lp = new android.widget.FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.WRAP_CONTENT, ViewGroup.LayoutParams.WRAP_CONTENT,
                Gravity.TOP | Gravity.END);
        lp.topMargin = dp(ctx, 14f);
        lp.rightMargin = dp(ctx, 14f);
        fl.addView(badge, lp);
        sVersionBadgeRef = new java.lang.ref.WeakReference<TextView>(badge);
        GameVersionDetector.onLauncherResumeAsync(ctx);
    }

    public static void refreshDataVersionBadge(Context ctx) {
        if (ctx == null || sVersionBadgeRef == null) return;
        final TextView badge = sVersionBadgeRef.get();
        if (badge == null) return;
        final String text = GameVersionDetector.getStatusBadgeTextCached();
        final int col = GameVersionDetector.is173Cached() ? ACCENT_GREEN : ACCENT_SOFT;
        badge.post(new Runnable() {
            @Override public void run() {
                badge.setText(text);
                badge.setTextColor(col);
            }
        });
    }

    /**
     * Lightweight, zero-allocation vector Telegram paper-plane circular badge (matches 30dp account avatar).
     */
    private static final class TelegramBadgeView extends View {
        private final Paint mBgPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mRimPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mPlaneMain = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mPlaneMid = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Paint mPlaneDark = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final Path mPathMain = new Path();
        private final Path mPathMid = new Path();
        private final Path mPathDark = new Path();
        private float mCx, mCy, mR;

        TelegramBadgeView(Context ctx) {
            super(ctx);
            mRimPaint.setStyle(Paint.Style.STROKE);
            mRimPaint.setColor(0x80FFFFFF);
            mRimPaint.setStrokeWidth(Math.max(1f, dpF(ctx, 1f)));
            mPlaneMain.setColor(0xFFFFFFFF);
            mPlaneMain.setStyle(Paint.Style.FILL);
            mPlaneMid.setColor(0xFFC8DAEA);
            mPlaneMid.setStyle(Paint.Style.FILL);
            mPlaneDark.setColor(0xFFA9C9DD);
            mPlaneDark.setStyle(Paint.Style.FILL);
        }

        @Override
        protected void onSizeChanged(int w, int h, int oldw, int oldh) {
            super.onSizeChanged(w, h, oldw, oldh);
            float sz = Math.min(w, h);
            mCx = w * 0.5f;
            mCy = h * 0.5f;
            mR = sz * 0.5f - mRimPaint.getStrokeWidth() * 0.5f;
            mBgPaint.setShader(new LinearGradient(
                    0f, 0f, 0f, sz,
                    0xFF37AEE2, 0xFF1E96C8,
                    Shader.TileMode.CLAMP));

            // Official Telegram paper-plane geometry normalized to [0..1]
            float ox = (w - sz) * 0.5f;
            float oy = (h - sz) * 0.5f;

            // Main white wings
            mPathMain.reset();
            mPathMain.moveTo(ox + sz * 0.21f, oy + sz * 0.495f);
            mPathMain.lineTo(ox + sz * 0.77f, oy + sz * 0.275f);
            mPathMain.lineTo(ox + sz * 0.675f, oy + sz * 0.755f);
            mPathMain.lineTo(ox + sz * 0.495f, oy + sz * 0.620f);
            mPathMain.lineTo(ox + sz * 0.415f, oy + sz * 0.695f);
            mPathMain.lineTo(ox + sz * 0.395f, oy + sz * 0.560f);
            mPathMain.close();

            // Inner folded wing shadow
            mPathMid.reset();
            mPathMid.moveTo(ox + sz * 0.395f, oy + sz * 0.560f);
            mPathMid.lineTo(ox + sz * 0.695f, oy + sz * 0.350f);
            mPathMid.lineTo(ox + sz * 0.455f, oy + sz * 0.590f);
            mPathMid.lineTo(ox + sz * 0.415f, oy + sz * 0.695f);
            mPathMid.close();

            // Lower fold crease
            mPathDark.reset();
            mPathDark.moveTo(ox + sz * 0.415f, oy + sz * 0.695f);
            mPathDark.lineTo(ox + sz * 0.455f, oy + sz * 0.590f);
            mPathDark.lineTo(ox + sz * 0.495f, oy + sz * 0.620f);
            mPathDark.close();
        }

        @Override
        protected void onDraw(Canvas canvas) {
            if (mR <= 0f) return;
            canvas.drawCircle(mCx, mCy, mR, mBgPaint);
            canvas.drawCircle(mCx, mCy, mR, mRimPaint);
            canvas.drawPath(mPathMain, mPlaneMain);
            canvas.drawPath(mPathMid, mPlaneMid);
            canvas.drawPath(mPathDark, mPlaneDark);
        }
    }
}
